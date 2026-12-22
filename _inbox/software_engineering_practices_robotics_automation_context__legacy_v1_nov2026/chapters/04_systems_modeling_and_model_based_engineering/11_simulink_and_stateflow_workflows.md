## Simulink and Stateflow Workflows


### Overview

**Simulink** is a block-diagram environment from MathWorks for modeling, simulating, and analyzing dynamic systems in continuous time, discrete time, or hybrid combinations. **Stateflow** is a companion tool that adds **finite state machines, flow charts, truth tables, and state-transition tables** to Simulink models, allowing event-driven and mode-based logic to sit alongside signal-flow dynamics. Together they support a full model-based design workflow: requirements, architecture, plant and controller modeling, simulation, verification, code generation, and hardware testing.

In robotics and automation, the pair is used to model actuators and plants (motors, joints, mobile bases), design controllers (PID, state feedback, model predictive control), implement supervisory logic (operating modes, fault handling, sequencing), and generate embedded code for microcontrollers, PLCs, or ROS-based platforms.

**Key Points**

- A Simulink model is a hierarchical graph of blocks connected by signals, executed by a **solver** under a defined **sample-time** scheme.
- Stateflow charts are executed as blocks inside Simulink and are driven by input signals, events, and temporal conditions.
- The standard workflow is: requirements, architecture, plant model, controller model, simulation and analysis, verification, code generation, and **MIL, SIL, PIL, HIL** testing.
- Project structure practices (model referencing, libraries, data dictionaries, Simulink Projects) matter as much as diagram content for scaling to teams.
- Generated code fidelity depends on solver settings, data types, sample times, and code generator configuration, so equivalence testing across stages is essential.
- Product names, block libraries, menu paths, and API details change between MATLAB releases, so confirm them against the documentation for the installed release.

---

### Simulink Fundamentals

#### Model Elements

| Element | Description |
| --- | --- |
| **Block** | A function with inputs, outputs, and optionally internal state (Gain, Integrator, Transfer Fcn, etc.) |
| **Signal** | A typed, dimensioned, time-varying value carried by a line between blocks |
| **Subsystem** | A hierarchical grouping of blocks; can be *virtual* (organizational only) or *atomic* (executes as a unit) |
| **Model Reference** | A block that instantiates another model file, enabling independent compilation and reuse |
| **Bus** | A composite signal grouping several signals; defined by a bus object or a bus creator |
| **Library** | A collection of reusable blocks; instances are linked to the library definition |
| **Data dictionary** | A file storing shared data objects (parameters, signals, buses) outside the model workspace |

#### Execution Semantics

A Simulink simulation proceeds in two phases:

1. **Compilation:** the model is analyzed; data types, dimensions, and sample times are propagated; blocks are sorted into an execution order based on data dependencies.
2. **Simulation loop:** the solver advances time, and blocks are updated in the sorted order at each step.

For a continuous-time system, the plant is described by state-space equations:

$$\dot{x}(t) = f(x(t), u(t), t), \qquad y(t) = g(x(t), u(t), t)$$

A **fixed-step** solver such as forward Euler approximates:

$$x_{k+1} = x_k + h\, f(x_k, u_k, t_k)$$

where $h$ is the step size. A **variable-step** solver adapts $h$ to control local error, which is efficient for simulation but is usually not what generated real-time code uses.

For a discrete-time controller sampled at period $T_s$:

$$x_{k+1} = A_d x_k + B_d u_k, \qquad y_k = C_d x_k + D_d u_k$$

#### Solver Selection

| Solver Type | Typical Use | Notes |
| --- | --- | --- |
| **Fixed-step, discrete** | Pure discrete controllers, code generation | No continuous states |
| **Fixed-step, continuous (ode1, ode3, ode4)** | Real-time simulation, HIL, embedded plant models | Step size chosen for accuracy and stability |
| **Variable-step (ode45, ode23t, ode15s)** | Offline simulation of plants | `ode15s` and `ode23t` suit stiff systems |
| **Variable-step with zero-crossing detection** | Models with switching, contact, saturation | Zero-crossing detection can be costly; tune per model |

For a stable simulation with an explicit fixed-step method, $h$ must be small relative to the fastest plant dynamics. For a linear mode with eigenvalue $\lambda$, forward Euler stability requires:

$$|1 + h\lambda| \le 1$$

Recommended step sizes depend on the plant, so verify by comparing against a smaller step or a variable-step reference.

#### Sample Times

| Sample Time | Meaning |
| --- | --- |
| Continuous | Updated at every solver step |
| Discrete $T_s$ | Updated every $T_s$ seconds |
| Inherited | Determined from connected blocks |
| Triggered / function-call | Updated when an event or call occurs |
| Constant | Computed once |

Multi-rate systems (for example, a 1 kHz current loop and a 100 Hz velocity loop) require care with **rate transitions**, whose insertion affects data integrity and latency.

---

### Stateflow Fundamentals

#### Core Concepts

| Concept | Description |
| --- | --- |
| **State** | A mode of behavior with optional `entry`, `during`, `exit` actions |
| **Transition** | Edge between states with label syntax `event [condition] {condition_action} / transition_action` |
| **Junction** | Connective junction for decision logic and merging paths |
| **Event** | Trigger for chart execution or transitions (input, local, or output) |
| **Data** | Typed variables: input, output, local, constant, parameter, data store |
| **Hierarchy** | Substates nested in superstates |
| **Parallel (AND) decomposition** | Concurrent substates active simultaneously |
| **Exclusive (OR) decomposition** | Exactly one substate active at a time |
| **History junction** | Resumes the last active substate on re-entry |
| **Temporal logic** | Operators such as `after(n, tick)`, `before`, `every`, `at` |
| **Graphical function** | Reusable flow-chart-style function inside a chart |
| **MATLAB function / Simulink function** | Embedded textual or diagram-based function |
| **Truth table / State transition table** | Tabular representation of decision logic |

#### Chart Semantics

Execution follows defined ordering rules: transitions leaving a state are evaluated in a defined order (by default, geometric order unless explicit execution order is set), and the first valid transition is taken. Active states run `during` actions when no transition fires. Parallel states execute in a defined order determined by their placement or explicit ordering.

**Action language:** charts use either **MATLAB** or **C** as the action language, chosen per chart. This affects operator syntax and available functions, and it should be fixed early in a project.

Formally, a chart can be viewed as a hierarchical extended state machine:

$$\mathcal{S} = (Q, \Sigma, \delta, q_0, V, \mathcal{A})$$

where $Q$ is the set of states, $\Sigma$ the set of events, $\delta$ the guarded transition relation over $Q \times \Sigma \times \text{Guards}$, $q_0$ the initial state, $V$ the data variables, and $\mathcal{A}$ the action set.

#### State Machine Example: Mobile Robot Mode Logic

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Navigating: startCmd [batt > 0.25]
    Navigating --> Avoiding: obstacle
    Avoiding --> Navigating: clear
    Navigating --> Docking: batt <= 0.20
    Docking --> Charging: docked
    Charging --> Idle: batt >= 0.95
    Navigating --> Fault: sensorFault
    Avoiding --> Fault: sensorFault
    Fault --> Idle: reset
```

**Explanation:** This is the mode logic that would be implemented as a Stateflow chart. Guards are in square brackets and events label the transitions. In Stateflow, each state would contain `entry` and `during` actions that set output signals such as the commanded speed.

#### Stateflow Label Syntax Example

A state label uses this pattern:

```plaintext
Navigating
entry: speedCmd = 1.0; modeOut = 2;
during: speedCmd = min(speedCmd, speedLimit);
exit: speedCmd = 0;
```

A transition label uses this pattern:

```plaintext
obstacle [dist < 0.5] {nAvoid = nAvoid + 1;} / flashLed = 1;
```

**Explanation:** `[dist < 0.5]` is the guard, `{...}` is a condition action executed when the condition is true (even if the transition path is later abandoned), and `/ ...` is a transition action executed when the transition is taken. Action language details depend on whether the chart uses MATLAB or C.

#### Temporal Logic Example

```plaintext
Docking
entry: dockTimer = 0;
during: dockTimer = dockTimer + 1;

Docking --> Fault : [after(30, sec)]
```

**Explanation:** `after(30, sec)` triggers the transition when the state has been active for 30 seconds of model time. Absolute-time temporal logic requires the chart to have a compatible sample time, and it imposes restrictions on code generation for some targets. Consult the documentation of the installed release.

---

### Workflow Overview

```mermaid
flowchart TD
    A[Requirements] --> B[System architecture and interfaces]
    B --> C[Plant model]
    B --> D[Controller and supervisory model]
    C --> E[Closed-loop simulation: MIL]
    D --> E
    E --> F[Analysis: linearization, tuning, robustness]
    F --> G[Verification: tests, coverage, property proving]
    G -->|fail| D
    G -->|pass| H[Code generation]
    H --> I[SIL testing]
    I --> J[PIL testing]
    J --> K[HIL testing]
    K --> L[Deployment to target hardware]
    A -.traceability.-> G
    G -.results.-> A
```

**Explanation:** The V-model-like flow moves from requirements to deployment. Traceability links between requirements, model elements, tests, and generated code support evidence collection.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<title>Model-Based Design Verification Stages (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">Model-Based Design Verification Stages (svg_diagram)</text>
<rect x="20" y="60" width="120" height="70" fill="#eef" stroke="#333" stroke-width="2" />
<text x="80" y="88" text-anchor="middle" font-weight="bold">MIL</text>
<text x="80" y="106" text-anchor="middle" font-size="11">controller model +</text>
<text x="80" y="120" text-anchor="middle" font-size="11">plant model</text>
<rect x="170" y="60" width="120" height="70" fill="#efe" stroke="#333" stroke-width="2" />
<text x="230" y="88" text-anchor="middle" font-weight="bold">SIL</text>
<text x="230" y="106" text-anchor="middle" font-size="11">generated code on</text>
<text x="230" y="120" text-anchor="middle" font-size="11">host + plant model</text>
<rect x="320" y="60" width="120" height="70" fill="#ffe" stroke="#333" stroke-width="2" />
<text x="380" y="88" text-anchor="middle" font-weight="bold">PIL</text>
<text x="380" y="106" text-anchor="middle" font-size="11">code on target</text>
<text x="380" y="120" text-anchor="middle" font-size="11">processor</text>
<rect x="470" y="60" width="120" height="70" fill="#fee" stroke="#333" stroke-width="2" />
<text x="530" y="88" text-anchor="middle" font-weight="bold">HIL</text>
<text x="530" y="106" text-anchor="middle" font-size="11">target hardware +</text>
<text x="530" y="120" text-anchor="middle" font-size="11">real-time plant sim</text>
<rect x="620" y="60" width="80" height="70" fill="#f4f4f4" stroke="#333" stroke-width="2" />
<text x="660" y="88" text-anchor="middle" font-weight="bold">Field</text>
<text x="660" y="106" text-anchor="middle" font-size="11">real robot</text>
<line x1="140" y1="95" x2="168" y2="95" stroke="#333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="290" y1="95" x2="318" y2="95" stroke="#333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="440" y1="95" x2="468" y2="95" stroke="#333" stroke-width="2" marker-end="url(#arrS)" />
<line x1="590" y1="95" x2="618" y2="95" stroke="#333" stroke-width="2" marker-end="url(#arrS)" />
<text x="360" y="175" text-anchor="middle" font-size="12">Increasing realism, cost, and difficulty of fault injection control</text>
<line x1="60" y1="190" x2="660" y2="190" stroke="#333" stroke-width="2" marker-end="url(#arrS)" />
<text x="360" y="230" text-anchor="middle" font-size="12">Equivalence testing compares outputs of each stage against the MIL reference</text>
</svg>

**Explanation:** Each stage replaces one more part of the simulation with real artifacts. Comparing outputs between stages against the MIL reference reveals numerical, timing, and integration discrepancies introduced by code generation or the target.

---

### Stage 1: Requirements and Architecture

- **Requirements capture** may be done in a requirements tool or in Simulink Requirements. Individual requirements are given identifiers and are **linked** to model elements and tests.
- **Architecture modeling** can be done with **System Composer**, which models components, ports, and interfaces at the system level before detailed implementation. Components are later refined into Simulink or Stateflow implementations or linked to external code.
- **Interface definition:** define buses, enumerations, and units in a shared data dictionary before building components, so teams agree on signal semantics.

**Best practice:** Establish naming conventions, data types, and units at this stage, since retrofitting them later is costly.

---

### Stage 2: Plant Modeling

The plant model represents the physical system: dynamics, actuators, sensors, and environment.

#### DC Motor Example

The electrical and mechanical equations are:

$$L \frac{di}{dt} = v - R i - K_e \omega$$



$$J \frac{d\omega}{dt} = K_t i - b\,\omega - \tau_{load}$$

with armature current $i$, terminal voltage $v$, angular velocity $\omega$, resistance $R$, inductance $L$, back-EMF constant $K_e$, torque constant $K_t$, rotor inertia $J$, viscous friction $b$, and load torque $\tau_{load}$. In the Laplace domain, with $\tau_{load}=0$, the transfer function from voltage to speed is:

$$G(s) = \frac{\omega(s)}{V(s)} = \frac{K_t}{(Ls + R)(Js + b) + K_t K_e}$$

This can be implemented with **Integrator** and **Gain** blocks (signal-based), a **Transfer Fcn** block, a **State-Space** block, or **Simscape Electrical** components (physical-network modeling).

#### Modeling Approaches

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Signal-based (Simulink blocks)** | Explicit equations as block diagrams | Full control, more manual work |
| **Physical-network (Simscape)** | Acausal components connected by physical ports | Faster to build multi-domain models; solver setup matters |
| **Multibody (Simscape Multibody)** | Rigid-body dynamics from CAD or URDF-like descriptions | Convenient for manipulators; computational cost grows with complexity |
| **Data-driven** | Identified models (system identification, neural networks) | Depends on data coverage |
| **Co-simulation / FMU** | Import external simulators through FMI | Interface and step-size synchronization issues |

Plant fidelity should match the purpose: a simple model suffices for early controller structure, while HIL testing needs a real-time-capable model with a fixed-step solver.

#### Model Parameterization in MATLAB

```matlab
% Parameters stored in a script or data dictionary
R  = 1.2;     % ohm
L  = 0.5e-3;  % henry
Kt = 0.05;    % N*m/A
Ke = 0.05;    % V*s/rad
J  = 2e-5;    % kg*m^2
b  = 1e-5;    % N*m*s/rad

% Transfer function for quick analysis
s  = tf('s');
G  = Kt / ((L*s + R)*(J*s + b) + Kt*Ke);

% Step response and stability margins
figure; step(G); grid on;
```

**Explanation:** The script defines motor parameters and builds a transfer function using Control System Toolbox commands for analysis. The numeric parameter values are illustrative and must come from datasheets or identification of the actual motor.

---

### Stage 3: Controller Design

#### Discrete PID Controller

A discrete PID controller with backward-Euler integration and derivative filtering:

$$u_k = K_p e_k + K_i T_s \sum_{j=0}^{k} e_j + K_d \frac{e_k - e_{k-1}}{T_s}$$

An equivalent recursive form with anti-windup clamping is common in implementations. Anti-windup limits the integrator when the actuator saturates, preventing the integral term from growing while output cannot respond.

#### Designing and Tuning in the Workflow

| Task | Typical Tool |
| --- | --- |
| Linearize the plant at an operating point | `linearize`, Model Linearizer |
| Tune PID gains for a target bandwidth and phase margin | PID Tuner, `pidtune` |
| Design state feedback or LQR | Control System Toolbox: `lqr`, `place` |
| Model predictive control | Model Predictive Control Toolbox |
| Gain scheduling across operating points | Lookup tables, LPV modeling |
| Robustness and margin analysis | `margin`, Robust Control Toolbox |

```matlab
% Tune a PID for the motor transfer function G at a chosen crossover frequency
wc = 200;                           % target crossover in rad/s (design choice)
C  = pidtune(G, 'PID', wc);         % returns a PID controller object
T  = feedback(C*G, 1);              % closed-loop transfer function
figure; step(T); grid on;
S  = stepinfo(T);                   % overshoot, settling time, rise time
disp(S)
```

**Explanation:** `pidtune` computes gains for the requested bandwidth. The result must still be validated in the full nonlinear model with saturation, delays, and quantization. Results such as overshoot and settling time depend on the plant model and are not universal.

#### Implementing the Controller in Simulink

A typical controller subsystem contains:

1. Error computation (setpoint minus measurement).
2. PID block (discrete, with saturation limits and anti-windup enabled) or hand-built equivalent.
3. Output saturation to the actuator range.
4. Fault-handling and mode inputs from the supervisory Stateflow chart.

Set the controller sample time explicitly (for example, $T_s = 1$ ms), and set data types deliberately if targeting fixed-point hardware.

---

### Stage 4: Supervisory Logic with Stateflow

Stateflow implements discrete decision logic that coordinates control modes. In a robot drive system, a chart might handle enable/disable, homing, normal operation, and fault reactions.

#### Design Guidelines

- **Separate signal processing from mode logic:** keep continuous or high-rate math in Simulink blocks, and mode transitions in charts.
- **Use enumerated data types** (`Simulink.defineIntEnumType` or class-based enumerations) for modes, so states are readable in logs and code.
- **Make transitions explicit:** avoid implicit priority through geometry by setting execution order or using explicit guard exclusivity.
- **Bound loops and avoid unbounded recursion** in charts intended for embedded code.
- **Prefer temporal logic to hand-rolled counters** where supported, but confirm code generation compatibility.
- **Use graphical or MATLAB functions** for repeated logic, rather than copying transitions.
- **Keep charts small:** decompose large charts into hierarchical states, atomic subcharts, or separate charts reused through libraries.

#### Enumerated Mode Definition

```matlab
% Define an enumeration for robot modes (saved as RobotMode.m for class-based enums)
classdef RobotMode < Simulink.IntEnumType
    enumeration
        Idle(0)
        Homing(1)
        Running(2)
        Fault(3)
    end
    methods (Static)
        function retVal = getDefaultValue()
            retVal = RobotMode.Idle;
        end
    end
end
```

**Explanation:** Class-based enumerations give named values that appear in Stateflow, Simulink signals, and generated code. The `getDefaultValue` method defines the default used for initialization.

#### Stateflow Chart Logic (Textual Illustration)

```plaintext
Chart inputs:  enableCmd (boolean), homeDone (boolean), faultIn (boolean)
Chart output:  mode (RobotMode), driveEnable (boolean)

State Idle:
    entry:  mode = RobotMode.Idle; driveEnable = false;
    Idle -> Homing      [enableCmd && ~faultIn]

State Homing:
    entry:  mode = RobotMode.Homing; driveEnable = true;
    Homing -> Running   [homeDone]
    Homing -> Fault     [faultIn || after(10, sec)]

State Running:
    entry:  mode = RobotMode.Running;
    Running -> Idle     [~enableCmd]
    Running -> Fault    [faultIn]

State Fault:
    entry:  mode = RobotMode.Fault; driveEnable = false;
    Fault -> Idle       [~faultIn && ~enableCmd]
```

**Explanation:** This is a description of chart content, not a file to import. The `Fault` state places outputs in a safe condition on entry. The exit guard requires the fault to clear and the enable command to be released, which prevents an immediate restart into motion.

---

### Stage 5: Integration and Closed-Loop Simulation (MIL)

**Model-in-the-loop (MIL)** connects the controller and Stateflow logic to the plant model and runs closed-loop simulations against scenarios.

#### Programmatic Simulation

```matlab
mdl = 'robot_drive';
load_system(mdl);

% Configure fixed-step solver for the controller and plant
set_param(mdl, 'SolverType', 'Fixed-step', ...
               'Solver', 'ode4', ...
               'FixedStep', '1e-4', ...
               'StopTime', '5');

% Run a simulation and retrieve logged signals
simOut = sim(mdl);
speed  = simOut.logsout.getElement('speed').Values;

figure; plot(speed.Time, speed.Data); grid on;
xlabel('Time (s)'); ylabel('Speed (rad/s)');
```

**Explanation:** `sim` returns a `SimulationOutput` object holding logged signals. Signal names, logging configuration, and model names are assumptions of this example. Parameter names for `set_param` follow the Simulink model configuration and can vary by release.

#### Parameter Sweeps and Scenario Testing

```matlab
loads = [0 0.02 0.05];     % N*m load torque values (illustrative)
in(numel(loads)) = Simulink.SimulationInput(mdl);
for k = 1:numel(loads)
    in(k) = Simulink.SimulationInput(mdl);
    in(k) = in(k).setVariable('tauLoad', loads(k));
end
outs = parsim(in);         % parallel simulations when Parallel Computing Toolbox is available
```

**Explanation:** `Simulink.SimulationInput` objects define per-run variables, and `parsim` runs them in parallel if the toolbox and workers are available; otherwise runs execute serially. The model must reference `tauLoad` as a workspace or model variable for `setVariable` to take effect.

#### Debugging Techniques

| Technique | Purpose |
| --- | --- |
| Simulation Data Inspector | Compare and visualize logged signals across runs |
| Signal logging and scopes | Observe signals during simulation |
| Simulink debugger | Step through block execution |
| Stateflow animation and debugger | Highlight active states and step through transitions |
| Model Advisor | Check modeling guidelines and configuration issues |
| Algebraic loop diagnostics | Identify and break unintended feedback without delay |

An **algebraic loop** occurs when a signal path feeds back on itself within the same time step without a state or delay, producing an implicit equation the solver must iterate on. Break unintended loops with a Unit Delay or Memory block and check that the added delay is acceptable for the design.

---

### Stage 6: Verification and Validation

| Activity | Description | Typical Tooling |
| --- | --- | --- |
| **Requirements-based testing** | Test cases derived from and linked to requirements | Simulink Test, Test Manager |
| **Coverage analysis** | Decision, condition, and MC/DC coverage of the model | Simulink Coverage |
| **Design error detection** | Static analysis finding overflow, division by zero, dead logic | Simulink Design Verifier |
| **Property proving** | Formal proof of assertions on the model | Simulink Design Verifier |
| **Guideline checking** | Compliance with modeling standards (for example, MAB, ISO 26262-oriented checks) | Model Advisor, Model Advisor Edit-Time Checks |
| **Back-to-back testing** | Compare MIL, SIL, PIL outputs | Simulink Test equivalence tests |
| **Regression testing** | Automated re-run of all tests after changes | Test Manager, CI integration |
| **Monte Carlo and robustness testing** | Random parameter variation | Parameter sweeps, statistics |

#### Test Assessments and Assertions

Requirements-based tests use **test sequence** and **test assessment** blocks to define inputs and verify outputs symbolically:

```plaintext
Test Sequence (illustrative pseudo-listing)
step Enable:      enableCmd = true;   until(mode == RobotMode.Running) within 3 sec
step HoldSpeed:   setpoint = 100;     for 2 sec
Assessment:       verify(abs(speed - setpoint) < 0.05 * setpoint) after 1 sec of HoldSpeed
Assessment:       verify(current <= currentLimit) always
```

**Explanation:** This is illustrative pseudo-notation that conveys the structure of a scenario: ordered steps with durations and verification conditions. Actual block syntax and available temporal operators depend on the release and toolboxes installed.

#### Running Tests from a Script

```matlab
import matlab.unittest.TestRunner
% Simulink Test harness executed through the Test Manager API
sltest.testmanager.load('tests/robot_drive_tests.mldatx');
results = sltest.testmanager.run;
sltest.testmanager.report(results, 'reports/results.pdf');
```

**Explanation:** The Test Manager API loads test files, runs them, and creates a report. File names are placeholders. Scripting this step allows CI systems to run the test suite headlessly.

#### Coverage Interpretation

Structural coverage metrics show which logic has been exercised. **Modified condition/decision coverage (MC/DC)** requires that each condition in a decision independently affect the outcome. Coverage is a measure of test thoroughness, not of correctness: unreachable or missing logic may show as uncovered, and high coverage does not guarantee the requirements are complete.

---

### Stage 7: Code Generation

#### Generators and Targets

| Product | Output |
| --- | --- |
| **Simulink Coder** | C/C++ from Simulink models, suitable for rapid prototyping and real-time targets |
| **Embedded Coder** | Optimized, readable C/C++ for production embedded systems with traceability and coding-standard support |
| **HDL Coder** | VHDL/Verilog for FPGA and ASIC |
| **PLC Coder** | IEC 61131-3 Structured Text and Ladder for PLCs |
| **GPU Coder** | CUDA code for NVIDIA GPUs |
| **ROS Toolbox** | ROS and ROS 2 node generation, with messages, publishers, and subscribers modeled as blocks |
| **Simulink Compiler / Real-Time targets** | Deployment to real-time hardware for prototyping |

Product availability, target support, and licensing vary by MATLAB release.

#### Preparing a Model for Code Generation

1. **Use a fixed-step solver.** Generated code executes with a fixed base rate.
2. **Set discrete sample times** for the controller; avoid continuous states in production code unless the target integrates them.
3. **Choose data types explicitly.** Prefer fixed-width integers or single precision as required by the target; avoid implicit doubles on targets without FPU support.
4. **Manage data objects.** Represent tunable parameters and signals as `Simulink.Parameter` and `Simulink.Signal` objects with storage classes so generated code exposes them as desired.
5. **Avoid unsupported blocks.** Blocks such as Scope and To Workspace are typically excluded or ignored in generated code; use only code-generation-compatible blocks in the deployed part.
6. **Separate deployed logic from test harness.** Model the plant and test stimulus outside the unit under test, using model referencing or subsystem boundaries.

#### Configuration Example

```matlab
mdl = 'robot_controller';
load_system(mdl);

set_param(mdl, 'SystemTargetFile', 'ert.tlc');       % Embedded Coder target
set_param(mdl, 'GenerateReport', 'on');              % code generation report
set_param(mdl, 'GenCodeOnly', 'on');                 % generate without building
set_param(mdl, 'CodeInterfacePackaging', 'Reusable function');
set_param(mdl, 'ProdHWDeviceType', 'ARM Compatible->ARM Cortex');

slbuild(mdl);                                        % generate code
```

**Explanation:** `ert.tlc` selects the Embedded Coder system target file. The parameter names and the allowed values (for example, the device type string) follow the release's configuration set and can change between versions, so verify them by inspecting the model's configuration parameters. The generated files are typically placed in a build folder named after the model and target.

#### Generated Code Structure (Typical)

For a model with a single base rate, Embedded Coder typically produces:

| Element | Role |
| --- | --- |
| `model.c` / `model.h` | Model logic: initialize, step, and terminate functions |
| `model_types.h` | Data types and structures |
| `model_data.c` | Parameters and constants |
| `ert_main.c` | Example main program with a scheduler |
| Interface structures | Inputs, outputs, states, parameters as C structs |

A typical usage pattern:

```c
#include "robot_controller.h"

int main(void) {
    robot_controller_initialize();
    for (;;) {
        /* Called by a hardware timer ISR at the model's base rate */
        robot_controller_U.setpoint = read_setpoint();
        robot_controller_U.speed    = read_speed();
        robot_controller_step();
        write_pwm(robot_controller_Y.pwm);
    }
}
```

**Explanation:** The names `robot_controller_U` and `robot_controller_Y` follow a naming convention where `U` holds external inputs and `Y` holds external outputs. Actual identifiers depend on the model name and configuration. In a real system, `robot_controller_step` is invoked from a periodic timer interrupt or a real-time scheduler rather than from a busy loop.

#### Stateflow Code Generation Notes

- Charts generate C code with state variables (often enumerated or integer) and transition logic in a step function.
- Enumerated data types improve readability and traceability.
- Traceability comments link code back to model elements when the report options are enabled.
- Recursion, dynamically sized data, and some MATLAB functions may be unsupported or restricted for production targets.

---

### Stage 8: X-in-the-Loop Testing

| Stage | What Runs | Purpose | Limitations |
| --- | --- | --- | --- |
| **MIL** | Controller model with plant model | Algorithm and logic validation | Idealized numerics, no code |
| **SIL** | Generated code compiled for host, with plant model | Detect code-generation and numerical differences | Host arithmetic and timing differ from target |
| **PIL** | Generated code on target processor, plant on host | Check compiler, word size, and processor arithmetic | Not real time; communication-limited |
| **HIL** | Target hardware with real-time plant simulator | Check I/O, timing, and interrupts under realistic signals | Plant model fidelity and I/O emulation limits |
| **Vehicle/robot testing** | Real hardware in the real environment | Final validation | Cost, safety, repeatability |

#### Back-to-Back Tolerance

Equivalence tests compare outputs between stages with a tolerance. For floating-point code, a typical criterion is:

$$|y_{MIL}(t_k) - y_{SIL}(t_k)| \le \epsilon_{abs} + \epsilon_{rel}\,|y_{MIL}(t_k)|$$

Tolerance values must be justified by the accuracy needs of the application. Differences may arise from data type conversions, rounding modes, solver approximations, and library implementations. For fixed-point implementations, quantization error is bounded by the least significant bit weight $2^{-f}$ for $f$ fractional bits, and results should be evaluated against that bound.

#### HIL Timing Considerations

The generated task must complete within its sample period. For a task with period $T_s$ and measured worst-case execution time $C$:

$$U = \frac{C}{T_s} < 1$$

and, with several tasks on one core, utilization should be compared against a schedulability bound appropriate to the scheduling policy. Execution time must be measured on the target, since host measurements do not transfer.

---

### Model Architecture and Project Management

#### Scaling Practices

| Practice | Benefit |
| --- | --- |
| **Model referencing** | Independent build and test of components; incremental compile |
| **Libraries and linked blocks** | Reuse with central updates |
| **Data dictionaries** | Shared data definitions; avoids base-workspace clutter |
| **Simulink Projects** | Project paths, startup and shutdown scripts, dependency analysis, Git integration |
| **Test harnesses** | Isolated test environments attached to units |
| **Variants** | Variant subsystems and variant models for configurations (for example, different robot models) |
| **Naming and style guidelines** | Readable, consistent models (for example, industry guidelines such as MathWorks Advisory Board guidelines) |
| **Continuous integration** | Automated build, test, and code generation on every commit |

#### Version Control

Simulink models are stored as `.slx` files (a zipped package of XML parts) or legacy `.mdl` text files. Binary-like `.slx` files produce poor line-based diffs, so teams use the built-in **Simulink model comparison and merge** tools, and they adopt conventions such as short-lived branches, single owners per model, and modular architectures that reduce merge conflicts.

#### Continuous Integration Example

```mermaid
flowchart LR
    A[Commit] --> B[Load project and check dependencies]
    B --> C[Model Advisor checks]
    C --> D[Run unit tests and coverage]
    D --> E[Generate code]
    E --> F[SIL equivalence tests]
    F --> G[Static analysis of generated code]
    G --> H[Archive reports and artifacts]
    C -->|fail| X[Reject build]
    D -->|fail| X
    F -->|fail| X
    G -->|fail| X
```

**Explanation:** Each stage acts as a gate. A failure at any point rejects the build, and reports are archived for traceability.

```matlab
% Example headless CI entry script (runs via matlab -batch)
proj = openProject('RobotDrive.prj');
results = runtests('tests');          % MATLAB unit tests
assertSuccess(results);
sltest.testmanager.load('tests/model_tests.mldatx');
r = sltest.testmanager.run;
if any([r.getTestResults.Outcome] ~= sltest.testmanager.TestResultOutcomes.Passed)
    error('Simulink tests failed');
end
slbuild('robot_controller');
```

**Explanation:** The script opens the project, runs MATLAB tests and Simulink tests, and generates code only if tests pass. The outcome enumeration and result-access syntax should be verified against the installed release.

---

### Robotics-Specific Workflows

#### Manipulator Control

- Import robot descriptions (for example, URDF) into **Simscape Multibody** or **Robotics System Toolbox** for kinematic and dynamic modeling.
- Use **rigid body tree** models to compute forward and inverse kinematics and Jacobians:

$$\dot{x} = J(q)\,\dot{q}, \qquad \tau = M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q)$$

- Implement joint-level control (PID, computed torque) in Simulink, with a Stateflow chart handling homing, enable, and fault modes.
- Validate in simulation with contact and payload variations before generating code.

#### Mobile Robots

- Model differential-drive kinematics:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \omega$$



$$v = \frac{r}{2}(\omega_R + \omega_L), \qquad \omega = \frac{r}{L}(\omega_R - \omega_L)$$

where $r$ is wheel radius and $L$ is the distance between wheels.

- Implement path following (for example, pure pursuit), obstacle avoidance, and behavior-mode logic with Stateflow.
- Use **Navigation Toolbox** and **ROS Toolbox** for planning, localization, and ROS connectivity.

#### ROS Integration

| Capability | Description |
| --- | --- |
| Publish/subscribe blocks | Simulink blocks exchange ROS 2 messages with a running ROS network |
| Message-based signals | Bus signals matching ROS message structures |
| Node generation | Generate a standalone ROS 2 node from a model |
| Co-simulation with Gazebo | Connect Simulink with a Gazebo simulation |

Message types, QoS options, and supported ROS distributions depend on the installed toolbox release. Time synchronization between Simulink simulation time and ROS time requires configuration, particularly for simulated clocks.

#### PLC and Industrial Automation

Charts and block diagrams can be exported as IEC 61131-3 code through PLC Coder. The generated code needs adaptation to the PLC vendor's runtime and I/O mapping, and PLC scan-cycle semantics differ from Simulink's continuous-time simulation model.

---

### Numerical and Modeling Pitfalls

- **Algebraic loops** from feedback without delay, which slow simulation or fail to converge.
- **Zero-crossing chatter** in models with rapid switching, which causes small solver steps or stalled simulation.
- **Stiff dynamics** with a non-stiff solver, causing tiny steps or instability.
- **Fixed-step size too large** for plant dynamics, causing numerical instability or aliasing.
- **Wrong sample-time inheritance**, leading to blocks running at unexpected rates.
- **Missing rate transitions** in multi-rate designs, causing data integrity issues or unexpected latency.
- **Implicit data type conversions** that hide overflow or precision loss.
- **Saturation without anti-windup**, giving large overshoot after actuator limits.
- **Charts with implicit transition priority**, creating behavior that depends on drawing geometry.
- **Overuse of base-workspace variables**, which makes models hard to reproduce.
- **Absolute-time temporal logic in code generation** without confirming the target supports it.
- **Simulation-only blocks left in deployed models**, breaking code generation or adding overhead.
- **Assuming MIL results transfer directly to hardware**: sensor noise, quantization, latency, and I/O timing on the real system may differ from the model, so behavior may vary.

---

### Best Practices Summary

1. Define interfaces, units, and data types before detailed design.
2. Separate the **unit under design** from the plant and test environment.
3. Keep mode logic in Stateflow and signal processing in Simulink blocks.
4. Use enumerations, buses, and data dictionaries for shared definitions.
5. Fix solver, sample times, and data types early, especially for code generation targets.
6. Link requirements, model elements, and tests for traceability.
7. Automate testing, coverage, guideline checks, and code generation in CI.
8. Validate generated code with back-to-back tests against the MIL reference.
9. Measure execution time and memory on the target processor.
10. Version models with model-aware comparison and merge tools, and pin the MATLAB release used for generation.

---

### Conclusion

Simulink and Stateflow support an end-to-end model-based design workflow in which requirements, architecture, plant models, controllers, and supervisory logic are built, simulated, verified, and translated into embedded code within one connected environment. Effective use depends on disciplined interface definition, careful solver and sample-time configuration, clean separation of design and test artifacts, systematic verification with coverage and back-to-back testing, and automation in continuous integration. Simulation success does not guarantee correct behavior on hardware, so timing, numerics, sensor and actuator behavior, and environmental assumptions require validation at the SIL, PIL, HIL, and field levels. Block names, configuration parameters, API syntax, and toolbox availability vary by MATLAB release, so confirm details against the documentation of the installed version.

**Next Steps**

**Related Topics**

- Simscape, Simscape Multibody, and physical-network modeling for robots
- System Composer and architecture modeling for MBSE
- Stateflow advanced features: atomic subcharts, temporal logic, state transition tables
- Simulink Test, Coverage, and Design Verifier workflows
- Embedded Coder configuration, code interfaces, and MISRA compliance
- Fixed-point design and data type optimization
- Real-time HIL with Speedgoat and other real-time targets
- ROS Toolbox and ROS 2 node generation from Simulink
- FMI/FMU co-simulation and model exchange
- Model predictive control and gain scheduling in Simulink
- Simulink Projects, Git integration, and CI pipelines
- Model-based safety analysis and ISO 26262 / IEC 61508 workflows
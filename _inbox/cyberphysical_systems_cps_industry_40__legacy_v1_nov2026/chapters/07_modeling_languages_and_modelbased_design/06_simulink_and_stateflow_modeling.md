## Simulink and Stateflow Modeling


### Overview

**Simulink** is a block-diagram environment from MathWorks for modeling, simulating, and analyzing dynamic systems. It is built on MATLAB and represents systems as interconnected blocks whose signals flow from outputs to inputs. **Stateflow** is a Simulink-integrated environment for modeling **reactive, event-driven, and supervisory logic** using finite state machines, flow charts, truth tables, and state-transition tables.

Together they support **Model-Based Design (MBD)**: a workflow in which an executable model serves as the central artifact through requirements, design, simulation, verification, automatic code generation, and hardware testing. In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, this typically means a controller (drive, PLC logic, robot, process control) modeled in Simulink and Stateflow, connected to a plant model, then deployed to an embedded target or PLC.

**Key Points**

- Simulink is **causal** and signal-based: every block has defined inputs and outputs, and data flows along lines. Physical (acausal) modeling is available through the companion Simscape family.
- Stateflow adds **hierarchical, parallel, and event-driven** behavior that block diagrams express poorly, such as mode logic, sequencing, and fault handling.
- Models can be simulated in **continuous time, discrete time, or hybrid** combinations, using variable-step or fixed-step solvers.
- A model can be converted to **C/C++, HDL, or IEC 61131-3 Structured Text** with add-on products (Simulink Coder, Embedded Coder, HDL Coder, Simulink PLC Coder). Product availability, licensing, and target support depend on the MathWorks release, so verify against current documentation.
- Simulink models can exchange data with other tools through **FMI/FMU** export and import, and through co-simulation.

### Historical Context and Positioning

| Aspect | Description |
| --- | --- |
| Origin | Simulink was introduced by MathWorks in the early 1990s as an extension of MATLAB for block-diagram simulation |
| Stateflow | Introduced later in the 1990s to add statechart semantics (based on Harel statecharts with Simulink-specific execution rules) |
| Primary domains | Automotive, aerospace, industrial automation, robotics, power electronics, medical devices |
| Design philosophy | Simulate early, generate code from the verified model, and test against the same model |

Dates reflect the general public record. Consult MathWorks documentation for release-specific details.

### Simulink Fundamentals

#### Core Building Elements

| Element | Description |
| --- | --- |
| **Block** | Function with inputs, outputs, and possibly internal states (Gain, Integrator, Transfer Fcn, PID Controller, etc.) |
| **Signal line** | Carries data (scalar, vector, matrix, bus, or structured) between blocks |
| **Subsystem** | Groups blocks; can be virtual (visual only), atomic (executes as a unit), enabled, triggered, or function-call driven |
| **Model reference** | Includes one model inside another to support modularity and separate compilation |
| **Library / Library link** | Reusable block collections with propagated updates |
| **Bus** | Bundles heterogeneous signals into one line, defined by a bus object |
| **Data dictionary** | Stores parameters, signal objects, and types outside the model file |
| **Variant** | Selects among alternative implementations by condition (`Variant Subsystem`, `Variant Source`) |

#### Block Categories

| Category | Representative Blocks | Use |
| --- | --- | --- |
| Sources | Constant, Step, Sine Wave, From Workspace | Excitation and reference inputs |
| Sinks | Scope, To Workspace, Display | Observation and logging |
| Continuous | Integrator, Derivative, Transfer Fcn, State-Space | Plant dynamics |
| Discrete | Unit Delay, Discrete-Time Integrator, Zero-Order Hold | Sampled-data control |
| Math Operations | Sum, Gain, Product, Saturation | Arithmetic |
| Logic and Bit Operations | Relational Operator, Logical Operator | Decisions |
| Signal Routing | Mux, Demux, Switch, Multiport Switch | Selection and routing |
| Discontinuities | Saturation, Dead Zone, Rate Limiter, Relay | Nonlinear behavior |
| Lookup Tables | n-D Lookup Table | Characteristic maps |
| Ports and Subsystems | Enabled/Triggered/Function-Call Subsystem, If, Switch Case | Conditional execution |
| User-Defined | MATLAB Function, Interpreted MATLAB Function, S-Function | Custom code |

### Simulation Engine

#### Solvers

The solver advances model time and computes states.

| Solver Type | Behavior | Typical Use |
| --- | --- | --- |
| **Fixed-step (discrete)** | Constant step size | Code generation, real-time targets, purely discrete controllers |
| **Fixed-step (continuous, e.g., ode1, ode3, ode4)** | Constant step with an explicit method | Simple continuous plants at real-time rates |
| **Variable-step non-stiff (e.g., ode45)** | Adaptive step size | General continuous dynamics |
| **Variable-step stiff (e.g., ode15s, ode23t)** | Implicit adaptive methods | Stiff systems with widely separated time constants |

For an explicit fixed-step forward-Euler solver (`ode1`), the state update is:

$$x_{k+1} = x_k + h \, f(x_k, u_k, t_k)$$

where $h$ is the step size. Stability requires a sufficiently small $h$ relative to the fastest dynamics. For a first-order system $\dot{x} = -a x$ with $a > 0$, forward Euler is stable when:

$$|1 - a h| < 1 \;\Longleftrightarrow\; h < \frac{2}{a}$$

Higher-order methods such as `ode4` (fourth-order Runge-Kutta) improve accuracy for a given step size, but stiff dynamics may still demand implicit solvers. Solver behavior can vary by release and model configuration.

#### Execution Order and Sample Times

- Simulink sorts blocks by **data dependency** at compile time to determine execution order.
- Every block has a **sample time**: continuous, discrete (with a period and offset), inherited, or triggered.
- **Multi-rate** models contain several discrete rates. Rate transitions require care (Rate Transition blocks) to preserve determinism and data integrity.
- **Algebraic loops** occur when a block's output depends directly on its own input through direct feedthrough. Simulink either solves them iteratively or reports an error, and inserting a unit delay is a common structural fix.

#### Zero-Crossing Detection

Variable-step solvers detect **zero crossings** of signals (for example, a Saturation limit being hit) so that the solver locates discontinuities precisely. Many zero crossings in quick succession can cause very small steps; this is a common cause of slow simulation.

### Example: Discrete PI Controller with First-Order Plant

Consider a plant $G(s) = \dfrac{K}{\tau s + 1}$ regulated by a discrete PI controller with sample time $T_s$.

The plant model:

$$\tau \dot{y}(t) + y(t) = K u(t)$$

The PI control law in discrete form (backward Euler integration):

$$u_k = K_p e_k + K_i T_s \sum_{j=0}^{k} e_j, \qquad e_k = r_k - y_k$$

with anti-windup handled by saturating $u_k$ within actuator limits.

```mermaid
flowchart LR
    R[Reference r] --> SUM((Sum))
    SUM -->|e| PI[Discrete PI Controller]
    PI -->|u| SAT[Saturation]
    SAT -->|u_sat| ZOH[Zero-Order Hold]
    ZOH --> PLANT["Plant K/(tau s + 1)"]
    PLANT -->|y| SENS[Sensor]
    SENS -->|y_meas| SUM
    SENS --> SCOPE[Scope / Logging]
```

#### Scripted Model Construction (MATLAB)

Models can be built and run programmatically, which supports automation and version control.

```plaintext
% Create and configure a model programmatically
mdl = 'pi_loop';
new_system(mdl); open_system(mdl);

add_block('simulink/Sources/Step',           [mdl '/Ref']);
add_block('simulink/Math Operations/Sum',    [mdl '/Sum'],  'Inputs','+-');
add_block('simulink/Discrete/Discrete PID Controller', [mdl '/PI'], ...
          'Controller','PI','P','2.0','I','5.0','SampleTime','0.01');
add_block('simulink/Continuous/Transfer Fcn',[mdl '/Plant'], ...
          'Numerator','[1]','Denominator','[0.5 1]');
add_block('simulink/Sinks/Scope',            [mdl '/Scope']);

add_line(mdl,'Ref/1','Sum/1');
add_line(mdl,'Sum/1','PI/1');
add_line(mdl,'PI/1','Plant/1');
add_line(mdl,'Plant/1','Scope/1');
add_line(mdl,'Plant/1','Sum/2','autorouting','on');

set_param(mdl,'Solver','ode4','FixedStep','0.001','StopTime','5');
sim(mdl);
```

Block library paths, parameter names, and property values (for example, the Discrete PID Controller's parameter names) vary between releases. Treat this as a representative sketch and verify names against the installed version.

**Output**

For a step reference, the closed loop with an integral term reaches zero steady-state error for a constant reference. A typical validation check confirms the final value of $y$ approaches $r$, and that overshoot and settling time meet the specification. The exact response depends on the chosen gains, $\tau$, $K$, and $T_s$.

### Stateflow Fundamentals

Stateflow models **discrete, event-driven logic** using states and transitions. Its notation is based on Harel statecharts, extended with Simulink-specific semantics and MATLAB or C action language.

#### Core Elements

| Element | Description |
| --- | --- |
| **State** | A mode of operation with optional `entry`, `during`, `exit`, and `bind` actions |
| **Transition** | Directed link with an optional label of the form `event[condition]{condition_action}/transition_action` |
| **Default transition** | Marks the initial substate on entry |
| **Junction** | Connective node for merging and branching transitions (decision logic) |
| **History junction** | Returns to the most recently active substate |
| **Hierarchy (superstate / substate)** | Nests states to structure complexity |
| **Decomposition** | **Exclusive (OR)**: one substate active at a time. **Parallel (AND)**: several substates active concurrently |
| **Event** | Input, output, or local trigger for transitions |
| **Data** | Local, input, output, parameter, constant, or data-store memory |
| **Graphical function / MATLAB function / Simulink function** | Reusable logic inside a chart |
| **Truth table** | Decision table for condition/action rules |
| **State transition table** | Tabular equivalent of a state machine |

#### Chart Activation

| Chart Type | Behavior |
| --- | --- |
| **Classic** | Full Stateflow semantics, C or MATLAB action language |
| **MATLAB (chart with MATLAB action language)** | Actions written in MATLAB syntax |
| **Continuous-time** | Allows states to define differential equations (`du`), integrated by the solver |

A chart executes when it is triggered: at every sample hit (inherited or periodic), on an input event, or on a function call. Behavior on entry, during, and exit follows defined ordering rules, so execution order should be studied before building complex charts.

#### Transition Label Syntax

```plaintext
event [condition] { condition_action } / transition_action
```

For example:

```plaintext
Idle -> Running:   START [temperature < 80] { counter = 0; } / motor_enable = 1;
Running -> Fault:  [overcurrent == 1] / motor_enable = 0; fault_code = 3;
```

The label syntax shown follows the general Stateflow grammar. Details such as action-language syntax differ between C and MATLAB action languages.

### Example: Machine Mode Controller

A production machine has the modes `Idle`, `Starting`, `Running`, `Faulted`, and `EmergencyStop`.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: start_cmd [interlocks_ok]
    Starting --> Running: after(2, sec)
    Running --> Idle: stop_cmd
    Running --> Faulted: [overcurrent || overtemp]
    Faulted --> Idle: reset_cmd [fault_cleared]
    Idle --> EmergencyStop: estop
    Starting --> EmergencyStop: estop
    Running --> EmergencyStop: estop
    Faulted --> EmergencyStop: estop
    EmergencyStop --> Idle: estop_released and reset_cmd
```

A representative Stateflow chart (MATLAB action language) implementing part of this logic:

```plaintext
State: Starting
    entry: motor_enable = 0; precharge = 1;
    during: (none)
    exit:  precharge = 0;

Transition: Starting -> Running
    label: after(2, sec)
    action: motor_enable = 1;

Transition: Running -> Faulted
    label: [overcurrent || overtemp]
    action: motor_enable = 0; alarm = 1;

Transition: {any state} -> EmergencyStop
    label: estop
    action: motor_enable = 0; brake_engage = 1;
```

Because the `EmergencyStop` transition originates from several states, a common Stateflow pattern places these states inside a **superstate** so that one transition from the superstate covers all substates, which reduces clutter and error. Transition priority (execution order) matters when multiple transitions are enabled simultaneously, so it should be reviewed explicitly. Temporal logic operators such as `after`, `before`, `at`, and `every` are available, and the exact set and behavior depend on the chart configuration and release.

### Integrating Simulink and Stateflow

A typical CPS controller separates:

- **Continuous or sampled control law** (Simulink blocks): PID, observers, filters.
- **Supervisory logic** (Stateflow): mode selection, sequencing, protection.
- **Plant model**: Simulink, Simscape, or an imported FMU.

```mermaid
flowchart TD
    REQ[Requirements] --> ARCH[Model Architecture]
    ARCH --> CTRL[Controller Model]
    ARCH --> PLANT[Plant Model]
    subgraph CTRL_SUB[Controller]
        SF[Stateflow Chart: modes and supervision]
        CL[Simulink Control Law: PID, filters]
        SF -->|mode, enable| CL
        CL -->|status, limits| SF
    end
    CTRL --> CTRL_SUB
    CTRL_SUB -->|actuator commands| PLANT
    PLANT -->|sensor signals| CTRL_SUB
```

Data typically flows between Stateflow and Simulink through chart **input and output data**, **events**, and **function calls**. Charts may also call Simulink functions, and Simulink subsystems can be triggered from chart events.

### Simscape and Physical Modeling

**Simscape** and its libraries (Electrical, Multibody, Fluids, Driveline) provide **acausal physical modeling** within Simulink. Simscape uses physical connection ports with across and through variables, analogous to Modelica connectors, and a network-based solver.

| Aspect | Simulink (base) | Simscape |
| --- | --- | --- |
| Modeling style | Causal block diagram | Acausal physical network |
| Connections | Signal lines | Physical connections (conserving ports) |
| Typical use | Controllers, algorithms | Plants: motors, hydraulics, thermal |
| Bridging | Simulink-PS and PS-Simulink converter blocks | Convert between signals and physical signals |

Product scope, block names, and licensing depend on the release and installed toolboxes.

### Code Generation and Deployment

| Product | Output | Typical Target |
| --- | --- | --- |
| **Simulink Coder** | C/C++ from Simulink and Stateflow | Generic real-time and rapid prototyping targets |
| **Embedded Coder** | Optimized, readable C/C++ with traceability | Production microcontrollers and ECUs |
| **HDL Coder** | VHDL/Verilog | FPGA and ASIC |
| **Simulink PLC Coder** | IEC 61131-3 Structured Text and ladder | PLCs from multiple vendors |
| **Simulink Real-Time** | Real-time execution on dedicated target hardware | HIL and rapid control prototyping |

A common code-generation flow:

1. Configure a **fixed-step solver** and target hardware settings.
2. Assign data types (fixed-point or floating-point) and storage classes.
3. Generate code and review the **code generation report** for traceability.
4. Verify generated code against the model through **software-in-the-loop (SIL)** and **processor-in-the-loop (PIL)** tests.
5. Integrate with hand-written code such as drivers and the operating system.

Generated code behavior, optimization, and supported constructs vary by product, target, and release. Not every block or chart feature is supported for every code-generation target.

### Verification and Validation

| Activity | Tool / Technique | Purpose |
| --- | --- | --- |
| **Requirements traceability** | Requirements Toolbox | Link requirements to model elements and tests |
| **Model testing** | Simulink Test, test harnesses | Automated test cases and baseline comparison |
| **Coverage analysis** | Simulink Coverage | Measure decision, condition, and MC/DC coverage |
| **Formal verification** | Simulink Design Verifier | Prove properties, generate tests, detect dead logic (support varies by construct and release) |
| **Model standards checking** | Model Advisor | Check against guidelines such as MAAB, and standards such as ISO 26262, IEC 61508, DO-178C |
| **Back-to-back testing** | SIL/PIL | Compare model and generated-code results |
| **Hardware-in-the-loop** | Simulink Real-Time and other HIL platforms | Test controller code against a real-time plant |

The certification suitability of any tool workflow depends on the applicable standard, the project's tool qualification plan, and the vendor's certification artifacts. [Unverified: whether a given workflow satisfies a specific certification authority without additional qualification evidence.]

### Interoperability

| Mechanism | Description |
| --- | --- |
| **FMI / FMU** | Export a Simulink model as an FMU or import FMUs (for example, from Modelica tools) for co-simulation or model exchange |
| **Co-simulation** | Couple Simulink with external solvers or tools over defined interfaces |
| **S-Function** | Integrate custom C/C++ code or legacy models |
| **OPC UA / industrial protocols** | Connect models to plant data or controllers through supporting toolboxes and blocks |
| **SysML / AUTOSAR / other** | Link architecture models and standards-based software frameworks with supporting products |
| **Python / MATLAB APIs** | Script, batch-run, and integrate models into pipelines |

Interface maturity and supported versions (for example, FMI 2.0 versus 3.0) depend on the release.

### Application to CPS and Industry 4.0

| Use Case | Contribution |
| --- | --- |
| **Motor and drive control** | Field-oriented control, current and speed loops, fault handling |
| **Robot and motion control** | Kinematics, trajectory generation, state-based sequencing |
| **Process control** | PID and model-predictive control (with supporting toolboxes) on plant models |
| **Virtual commissioning** | Plant model coupled to real or emulated PLC code |
| **Predictive maintenance** | Fault-injection models and signal processing for detection algorithms |
| **Digital twin** | Calibrated simulation models linked to operational data |
| **Supervisory logic** | Stateflow for production-cell sequencing and safety interlocks |

### Best Practices

- **Model the plant and controller separately** so that the controller can be reused and generated as code independently.
- **Use fixed-step, single-rate structures** where possible for real-time code, and manage multi-rate transitions explicitly.
- **Keep charts structured**: use hierarchy, avoid deeply nested transitions, and define transition priorities deliberately.
- **Prefer state transition tables or truth tables** for large rule sets, which are easier to review and analyze.
- **Define interfaces with bus objects and data dictionaries** to keep types, units, and ranges consistent.
- **Use model references and libraries** for modularity and team development.
- **Assign explicit data types** and check for overflow and precision loss in fixed-point designs.
- **Follow modeling guidelines** (for example, MAAB or organizational standards) and check them with the Model Advisor.
- **Avoid algebraic loops** and unnecessary continuous states in controller models destined for code generation.
- **Version-control models** (with the project and source-control integration) and compare using model differencing tools.
- **Automate regression tests** and run them in continuous integration where licensing and infrastructure allow.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Algebraic loops | Errors or slow, unpredictable simulation | Insert unit delays; restructure feedthrough |
| Wrong solver for the problem | Instability, inaccurate results, or slow runs | Match solver to stiffness; use fixed-step for code generation |
| Excessive zero crossings | Very small steps, long simulations | Reduce or disable unnecessary crossings; smooth discontinuities |
| Unspecified transition order in Stateflow | Nondeterministic-looking behavior | Set explicit execution order and review with the chart animation |
| Unintended state activity (`during` actions) | Logic errors | Study entry/during/exit ordering |
| Sample-time mismatches | Data races, aliasing, or unexpected delays | Use Rate Transition blocks and consistent sample-time design |
| Floating-point in fixed-point targets | Code generation issues or inefficiency | Set data types early and review generated code |
| Model diverges from generated code | Verification gaps | Perform SIL/PIL back-to-back tests |
| Relying on simulation-only constructs | Code generation errors | Check code generation compatibility early |
| Large monolithic charts | Poor maintainability and review | Partition into hierarchical charts and functions |

### Comparison with Related Approaches

| Approach | Style | Relationship |
| --- | --- | --- |
| **Modelica** | Acausal, equation-based, open language | Better for multi-domain physical plants; exchangeable via FMI |
| **SysML** | System-level structure and requirements | Provides architecture; Simulink provides executable behavior |
| **UML/MARTE, AADL** | Software and platform architecture | Model the architecture that hosts the Simulink-generated code |
| **IEC 61499 / IEC 61131-3** | Industrial automation programming | Target of code generation or manual implementation |
| **LabVIEW** | Graphical dataflow programming | Alternative graphical environment, more test-and-measurement oriented |
| **Scade** | Synchronous dataflow and state machines | Alternative for safety-critical code generation with a qualified generator |

### Conclusion

Simulink provides a block-diagram environment for simulating and designing continuous, discrete, and hybrid dynamic systems, and Stateflow supplies the state-machine formalism needed for supervisory, mode, and event-driven behavior. Combined with physical modeling (Simscape), automatic code generation, and integrated verification tools, they support a complete Model-Based Design workflow from requirements to embedded deployment. For CPS and Industry 4.0, they are commonly used for controller design, virtual commissioning, HIL testing, and digital twin development. Effective use depends on sound solver and sample-time choices, structured charts with explicit execution ordering, disciplined data typing, and continuous verification that the generated code matches the validated model.

### Related Topics

- Simulink solver theory: stiffness, step-size control, and zero-crossing detection
- Stateflow semantics: execution order, event broadcasting, and temporal logic
- Simscape and acausal physical modeling in Simulink
- Fixed-point design and numerical precision
- Simulink Coder, Embedded Coder, and PLC Coder workflows
- Software-in-the-loop, processor-in-the-loop, and hardware-in-the-loop testing
- Requirements traceability and model-based testing
- Formal verification of Simulink and Stateflow models
- FMI export/import and co-simulation with Modelica tools
- Model architecture and modularity patterns for large-scale models
- Virtual commissioning with PLC code and plant models
- Comparison of Simulink/Stateflow with Scade and other safety-critical toolchains
## Modelica and Acausal Physical Modeling


### Overview

**Modelica** is a free, object-oriented, equation-based modeling language for describing the dynamic behavior of complex physical and cyber-physical systems. It is developed and maintained by the non-profit **Modelica Association**, which also maintains the **Modelica Standard Library (MSL)** and the **Functional Mock-up Interface (FMI)** standard. Modelica models are expressed as **declarative equations** rather than as assignment-based procedural code, and components from different physical domains (mechanical, electrical, thermal, hydraulic, pneumatic, control) can be connected in one model.

**Acausal modeling** (also called non-causal or physical modeling) means that model equations are written without prescribing which variables are inputs and which are outputs. The tool decides the computational order when the model is compiled. This mirrors how physical laws are stated: Ohm's law $v = R \cdot i$ relates voltage and current without saying which one is "computed from" the other.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, Modelica is widely used to build **plant models** (motors, drives, hydraulics, thermal processes, conveyors, robots) for control design, virtual commissioning, hardware-in-the-loop (HIL) testing, and **digital twin** development.

**Key Points**

- Modelica is a **language specification**, not a tool. Multiple implementations exist (commercial and open source), and feature coverage varies by tool and version.
- Models are built from **equations** and **connectors**. Connections generate equations automatically, following physical conservation laws.
- **Acausal** modeling improves reuse: the same component can be used in different directions (e.g., a motor driving a load, or a load back-driving a motor).
- The tool performs **symbolic manipulation** (equation sorting, index reduction, tearing) to convert a model into a solvable system of differential-algebraic equations (DAEs).
- Modelica supports **hybrid modeling**: continuous-time dynamics combined with discrete events, state machines, and clocked synchronous behavior.
- Models can be exported as **FMUs** via FMI for co-simulation and model exchange with other tools.

### Historical Context

| Period | Milestone |
| --- | --- |
| Mid-1990s | Research on object-oriented, equation-based modeling (e.g., Dymola, ObjectMath, Omola, Allan) motivates a common language |
| 1996-1997 | Modelica design effort begins under the Scandinavian/European research community; version 1.0 appears in 1997 |
| 2000 | Modelica Association is formed |
| 2000s-2010s | Modelica Standard Library grows; adoption in automotive, aerospace, energy, and building simulation |
| 2011 onward | FMI standard (developed in the MODELISAR project and maintained by the Modelica Association) enables tool-independent model exchange |
| 2010s-2020s | Language revisions (3.x series) add clocked synchronous features, state machines, and library refinements |

These dates reflect the general public record. Consult the Modelica Association for exact specification revisions.

### Causal versus Acausal Modeling

| Aspect | Causal (Block-Diagram) Modeling | Acausal (Physical) Modeling |
| --- | --- | --- |
| Basic element | Block with defined inputs and outputs | Component with physical ports (connectors) |
| Relations | Assignments: $y = f(u)$ | Equations: $f(x, \dot{x}, y, u, t) = 0$ |
| Connection semantics | Signal flows from output to input | Physical coupling; conservation laws applied |
| Reuse | Direction is fixed at design time | Direction is resolved by the compiler |
| Typical tools | Simulink, LabVIEW | Modelica-based tools, Simscape, 20-sim |
| Best suited for | Signal processing, controllers | Plant physics, multi-domain systems |

In practice, both styles coexist. Controllers are often modeled causally (using `input`/`output` connectors and blocks), and plants are modeled acausally.

### Core Language Concepts

#### Classes and Specialized Class Kinds

Everything in Modelica is a **class**. Specialized keywords restrict what a class may contain.

| Keyword | Purpose |
| --- | --- |
| `model` | General-purpose component with equations; may be instantiated |
| `block` | Component with fixed causality (all connectors are `input` or `output`) |
| `connector` | Interface definition; contains no equations |
| `record` | Data container only (no equations) |
| `type` | Alias or restricted type, often with units |
| `package` | Namespace and library container |
| `function` | Algorithmic, side-effect-free computation |
| `class` | Unrestricted base form |

#### Variables and Prefixes

| Prefix / Attribute | Meaning |
| --- | --- |
| `parameter` | Constant during a simulation run, changeable between runs |
| `constant` | Fixed at compile time |
| `input` / `output` | Causal interface signals |
| `flow` | Flow variable in a connector (summed to zero at a connection) |
| `stream` | Variable carrying transported quantities in bidirectional flow |
| `discrete` | Changes only at events |
| `start`, `fixed` | Initial value and whether it is an initialization constraint |
| `unit`, `min`, `max`, `nominal`, `displayUnit` | Attributes for physical unit checking, bounds, and scaling |

#### Equations Versus Algorithms

- The `equation` section contains **declarative equations**, which may be reordered by the compiler.
- The `algorithm` section contains **ordered assignment statements**, used in functions and where sequential logic is needed.
- The number of equations must equal the number of unknowns for a model to be **balanced**.

#### Simple Example: A First-Order System

```plaintext
model FirstOrder
  parameter Real k = 1.0   "Gain";
  parameter Real T = 0.5   "Time constant (s)";
  input  Real u            "Input signal";
  output Real y(start = 0) "Output signal";
equation
  T * der(y) + y = k * u;
end FirstOrder;
```

The operator `der(y)` denotes the time derivative $\dot{y}$. The single equation corresponds to:

$$T \dot{y}(t) + y(t) = k \, u(t)$$

The equation is not an assignment: the tool is free to solve it for $\dot{y}$, $y$, or $u$, depending on which variables are known in a given context.

### Connectors and the Physical Connection Semantics

The central mechanism of acausal modeling is the **connector**, which defines the variables shared at an interface. Modelica distinguishes two kinds of connector variables:

- **Potential (across) variables**: equal at all connected points (e.g., voltage, temperature, pressure, angle).
- **Flow (through) variables**: sum to zero at a connection point, as conservation demands (e.g., current, heat flow, mass flow, torque).

```plaintext
connector Pin "Electrical connector"
  Modelica.Units.SI.Voltage v   "Potential";
  flow Modelica.Units.SI.Current i "Flow";
end Pin;

connector Flange "1-D rotational mechanical connector"
  Modelica.Units.SI.Angle phi   "Potential";
  flow Modelica.Units.SI.Torque tau "Flow";
end Flange;
```

When components are connected with `connect(a, b)`, the compiler generates:

$$a.v = b.v \qquad\text{(potentials equal)}$$



$$a.i + b.i = 0 \qquad\text{(flows sum to zero)}$$

For $N$ connectors joined at a node, all potentials are equal and the sum of flows is zero, which reproduces **Kirchhoff's laws** in electrical circuits and analogous conservation laws in other domains.

The two-sign convention for `flow` variables is that flow into a component is positive. Exact modeling conventions in the Modelica specification and library documentation should be followed for consistent signs.

#### Domain Analogies

| Domain | Potential (Effort) | Flow | Storage (Energy) |
| --- | --- | --- | --- |
| Electrical | Voltage $v$ | Current $i$ | Capacitor, inductor |
| Translational mechanics | Position $s$ / Force (analogy-dependent) | Force $F$ | Mass, spring |
| Rotational mechanics | Angle $\varphi$ | Torque $\tau$ | Inertia, torsional spring |
| Thermal | Temperature $T$ | Heat flow $\dot{Q}$ | Heat capacity |
| Hydraulic / fluid | Pressure $p$ | Mass or volume flow $\dot{m}$ | Volume, accumulator |

The choice of which quantity is "potential" and which is "flow" is a modeling convention in Modelica libraries (position and force are chosen for mechanics), and different analogies (e.g., force-current vs. force-voltage) exist in the literature.

### Building a Multi-Domain Model: DC Motor Driving a Load

A DC motor couples electrical and rotational mechanical domains. The governing equations are:

$$v = R\,i + L\,\frac{di}{dt} + k_e\,\omega$$



$$\tau_m = k_t\,i$$



$$J\,\frac{d\omega}{dt} = \tau_m - \tau_{load} - b\,\omega$$

where $v$ is armature voltage, $i$ armature current, $R$ resistance, $L$ inductance, $k_e$ back-EMF constant, $k_t$ torque constant, $\omega$ angular velocity, $J$ inertia, and $b$ viscous friction. For an ideal motor in SI units, $k_e = k_t$.

#### Modelica Implementation (Using the Modelica Standard Library)

```plaintext
model DCMotorWithLoad
  import Modelica.Electrical.Analog.Basic.*;
  import Modelica.Electrical.Analog.Sources.ConstantVoltage;
  import Modelica.Electrical.Analog.Basic.EMF;
  import Modelica.Mechanics.Rotational.Components.Inertia;
  import Modelica.Mechanics.Rotational.Sources.ConstantTorque;

  ConstantVoltage source(V = 24)         "Supply";
  Resistor        R(R = 0.5)             "Armature resistance";
  Inductor        L(L = 0.002)           "Armature inductance";
  EMF             emf(k = 0.05)          "Electromechanical converter";
  Ground          gnd;
  Inertia         rotor(J = 1e-4)        "Rotor inertia";
  ConstantTorque  load(tau_constant = -0.02) "External load torque";
equation
  connect(source.p, R.p);
  connect(R.n, L.p);
  connect(L.n, emf.p);
  connect(emf.n, source.n);
  connect(source.n, gnd.p);
  connect(emf.flange, rotor.flange_a);
  connect(rotor.flange_b, load.flange);
end DCMotorWithLoad;
```

The listing is a representative sketch. Exact component names, parameter names (for example the sign convention of `tau_constant`), and import paths differ between Modelica Standard Library versions, so verify them against the library version in use.

Two properties of this model illustrate acausality:

- No block specifies "voltage in, speed out." The `EMF` component provides equations relating $v$, $i$, $\omega$, and $\tau$, and the tool determines the computational order.
- If the load is replaced with a driving source (making the rotor back-drive the motor), the same `EMF` and `Inertia` components work unchanged, and the motor acts as a generator.

```mermaid
flowchart LR
    V[ConstantVoltage] --> R[Resistor]
    R --> L[Inductor]
    L --> E[EMF: electro-mechanical converter]
    E -->|Flange: phi, tau| I[Inertia: rotor]
    I -->|Flange: phi, tau| T[ConstantTorque: load]
    E --> G[Ground]
    V --> G
```

#### Steady-State Check

At steady state, $di/dt = 0$ and $d\omega/dt = 0$. Suppose $b$ is small enough to neglect, the load torque magnitude is $\tau_{load} = 0.02\ \text{N·m}$, $k_t = 0.05\ \text{N·m/A}$, $R = 0.5\ \Omega$, $k_e = 0.05\ \text{V·s/rad}$, and $v = 24\ \text{V}$.

The steady-state current follows from the torque balance:

$$i = \frac{\tau_{load}}{k_t} = \frac{0.02}{0.05} = 0.4\ \text{A}$$

The steady-state speed follows from the voltage equation:

$$\omega = \frac{v - R\,i}{k_e} = \frac{24 - 0.5 \times 0.4}{0.05} = \frac{23.8}{0.05} = 476\ \text{rad/s}$$

**Output**

The motor settles near $\omega \approx 476\ \text{rad/s}$ (about 4546 rpm) with an armature current of about $0.4\ \text{A}$, under the idealized assumptions of no friction, no saturation, and a constant supply. A simulation should reproduce these values, which serves as a useful validation check.

### From Equations to Simulation: The Compilation Pipeline

A Modelica tool does not simulate the equations as written. It transforms the model through several stages.

```mermaid
flowchart TD
    A[Modelica Source] --> B[Parsing and Type Checking]
    B --> C[Instantiation and Flattening]
    C --> D[Connection Equation Generation]
    D --> E[Flat Hybrid DAE]
    E --> F[Symbolic Processing]
    F --> F1[Alias Elimination]
    F --> F2[Index Reduction]
    F --> F3[BLT Sorting and Tearing]
    F1 --> G[Simplified Equation System]
    F2 --> G
    F3 --> G
    G --> H[C Code Generation]
    H --> I[Solver: ODE/DAE Integration with Event Handling]
    I --> J[Simulation Results]
```

| Stage | Description |
| --- | --- |
| **Flattening** | Expands the class hierarchy into one set of variables and equations |
| **Connection equations** | Generates potential-equality and flow-sum equations from `connect` |
| **Alias elimination** | Removes trivial equations such as $a = b$ |
| **Index reduction** | Differentiates selected equations to convert high-index DAEs into solvable form (e.g., Pantelides algorithm, dummy derivatives) |
| **BLT transformation** | Reorders equations into block lower triangular form to expose independent subsystems and algebraic loops |
| **Tearing** | Reduces the size of nonlinear algebraic loops by selecting tearing variables |
| **Code generation and solving** | Emits code and integrates with ODE/DAE solvers, detecting state and time events |

#### DAE Form and Index

A Modelica model in general produces a hybrid **differential-algebraic equation** system:

$$F\big(\dot{x}(t),\, x(t),\, y(t),\, u(t),\, p,\, t\big) = 0$$

where $x$ are differentiated state variables, $y$ are algebraic variables, $u$ are inputs, and $p$ are parameters. The **differentiation index** measures how many times equations must be differentiated to obtain an ODE. Rigid mechanical constraints (for example, two masses rigidly coupled) commonly produce **high-index** systems. Index reduction handles this automatically in capable tools, though robustness and the need for manual reformulation vary by tool. [Inference: practical behavior on difficult high-index problems depends on the specific tool and solver settings.]

### Hybrid Modeling: Events, Discrete Behavior, and State Machines

Physical systems in manufacturing include switching (relays, valves, contact, friction, saturation), which make dynamics **hybrid**.

```plaintext
model BouncingBall
  parameter Real e = 0.8  "Coefficient of restitution";
  parameter Real g = 9.81 "Gravity (m/s2)";
  Real h(start = 1, fixed = true) "Height (m)";
  Real v(start = 0, fixed = true) "Velocity (m/s)";
equation
  der(h) = v;
  der(v) = -g;
  when h < 0 then
    reinit(v, -e * pre(v));
  end when;
end BouncingBall;
```

Key hybrid constructs:

- **`when` equations**: executed at the instant a condition becomes true (an event).
- **`if` equations / expressions**: conditional equations with structural changes (the condition should be based on parameters or, if time-varying, used carefully to avoid chattering).
- **`pre(x)`**: the value of a discrete variable just before the current event.
- **`reinit`**: resets a continuous state at an event.
- **`sample`, `edge`, `change`**: event-generating operators for periodic or edge-triggered behavior.
- **State machines** (Modelica 3.3 onward) and **clocked synchronous** language elements (`Clock`, `sample(u, clock)`, `hold`, `previous`) support controller modeling with well-defined sampled-data semantics. Tool support for these features varies.

A practical caution is that **event-dense or chattering models** (for instance, a switching condition that toggles at every step) can slow simulation drastically or stall. Smoothing, hysteresis, or regularized friction models are common remedies.

### Object-Oriented Features

| Feature | Description | CPS Use |
| --- | --- | --- |
| **Inheritance** (`extends`) | Reuse equations and variables from base classes | Common base for drives, sensors, valves |
| **Composition** | Assemble models from component instances | Build a production cell from machine models |
| **Modification** | Override parameters at instantiation (`Resistor R(R = 10)`) | Configure product variants |
| **Replaceable components** (`replaceable`, `redeclare`) | Swap sub-models with compatible interfaces | Interchange a simple and a detailed motor model |
| **Arrays and for-loops** | Vectorized components and equations | Discretized pipes, multi-axis machines |
| **Packages and imports** | Namespaces and library structure | Organize domain libraries |
| **Annotations** | Diagrams, documentation, experiment setup, tool hints | Graphical editing and reproducibility |

```plaintext
model DriveWithReplaceableMotor
  replaceable model Motor = SimpleMotor constrainedby BaseMotor;
  Motor motor;
  Modelica.Mechanics.Rotational.Components.Inertia load(J = 0.01);
equation
  connect(motor.flange, load.flange_a);
end DriveWithReplaceableMotor;
```

Replaceable models let a study begin with a simplified motor and later swap in a higher-fidelity version without altering the surrounding system. The class names above are illustrative placeholders.

### The Modelica Standard Library and Ecosystem

The **Modelica Standard Library (MSL)** provides free, tested components. Major sub-packages include:

| Package | Contents |
| --- | --- |
| `Modelica.Blocks` | Continuous, discrete, logic, and nonlinear signal blocks; sources |
| `Modelica.Electrical` | Analog, digital, machines, power electronics, multi-phase |
| `Modelica.Mechanics` | Rotational, translational, and multibody (3-D) mechanics |
| `Modelica.Thermal` | Heat transfer, fluid heat flow |
| `Modelica.Fluid` | Pipes, pumps, valves, volumes, media models |
| `Modelica.Magnetic` | Magnetic circuits |
| `Modelica.StateGraph` | Discrete sequencing (Grafcet-like) |
| `Modelica.Media` | Thermophysical property models |
| `Modelica.Units` | SI unit and type definitions |
| `Modelica.Math`, `Modelica.Utilities` | Mathematical functions, file and system utilities |

Beyond the MSL, domain libraries exist for buildings, power systems, vehicles, thermal-hydraulics, and robotics. Library maturity, licensing, and maintenance vary, so verify each library's status and compatibility with your tool.

### Tools

| Tool | Notes |
| --- | --- |
| **OpenModelica** | Open-source environment (OpenModelica Connection Editor, OMEdit, scripting); developed by the Open Source Modelica Consortium |
| **Dymola** | Commercial, Dassault Systèmes; long-established in automotive and aerospace |
| **Wolfram System Modeler** | Commercial, integrated with Wolfram Language |
| **SimulationX** | Commercial multi-domain simulation tool |
| **OPTIMICA / Modelon Impact** | Commercial, cloud- and workflow-oriented |
| **MapleSim** | Commercial, based on Maple symbolic engine |

Specification coverage, library support, solver options, and performance differ across tools, and product names and ownership change over time, so confirm current status before adoption.

### Modelica and FMI: Model Exchange and Co-Simulation

The **Functional Mock-up Interface (FMI)** is a tool-independent standard for packaging a simulation model or co-simulation slave as a **Functional Mock-up Unit (FMU)**, a ZIP archive containing an XML description (`modelDescription.xml`), C code or binaries, and resources.

| FMI Mode | Description | Typical Use |
| --- | --- | --- |
| **Model Exchange** | The FMU exposes derivatives and event indicators; the importer supplies the solver | Embedding a plant model in another tool's solver |
| **Co-Simulation** | The FMU includes its own solver and advances in communication steps | Coupling models from different tools |
| **Scheduled Execution** (FMI 3.0) | Model partitions are scheduled by the importer | Real-time and multi-rate execution |

FMI versions 2.0 and 3.0 differ in capabilities. Verify which version each tool supports.

A typical CPS workflow exports a Modelica plant as an FMU, imports it into a controller-design environment (or a PLC-based virtual commissioning platform), and runs closed-loop simulation.

```mermaid
flowchart LR
    M[Modelica Plant Model] --> X[FMU Export]
    X --> FMU[(FMU Archive)]
    FMU --> CS[Co-Simulation Master]
    CTRL[Controller Model or Real PLC via OPC UA] --> CS
    CS --> RES[Closed-Loop Results]
    CS --> HIL[HIL / Virtual Commissioning]
```

### Application to CPS and Industry 4.0

| Use Case | Contribution of Modelica |
| --- | --- |
| **Virtual commissioning** | Physically based plant models tested against real control code before hardware exists |
| **Digital twins** | Physics-based models calibrated with plant data, combined with parameter estimation |
| **Control design** | Linearization and simulation of plant dynamics for tuning |
| **Fault injection and diagnosis** | Models of degradation or fault modes used for testing monitoring logic |
| **Energy and thermal analysis** | Multi-domain models of drives, compressors, HVAC, and processes |
| **Model-based systems engineering** | Behavioral models linked to system architecture models (e.g., SysML-to-Modelica transformations) |
| **Hardware-in-the-loop** | Real-time-capable plant models on HIL simulators, often through FMI |
| **Design-space exploration** | Parameter sweeps and optimization across configurations |

#### Integration with Other Modeling Approaches

| Approach | Relationship |
| --- | --- |
| **SysML** | SysML defines system architecture and requirements; Modelica supplies executable physical behavior. Tool-supported mappings exist, with maturity depending on the toolchain |
| **AADL / UML-MARTE** | Model the embedded software architecture and timing; Modelica models the physical plant the software controls |
| **Simulink/Simscape** | Alternative causal/physical modeling environment; models can be exchanged via FMI or co-simulation |
| **IEC 61131-3 / IEC 61499** | Control code that closes the loop with the Modelica plant during virtual commissioning |
| **Asset Administration Shell (AAS)** | Can reference simulation models as part of the digital representation of an asset [Inference: standardized mapping practice is still emerging] |

### Best Practices

- **Choose the model purpose first**, then choose the fidelity. A model for control tuning differs from one for thermal design.
- **Use units and attributes** (`unit`, `min`, `max`, `nominal`) consistently; unit checking catches many errors.
- **Check balance**: the number of equations should match the number of unknowns. Tools report over- and under-determined systems.
- **Prefer library components** where possible, and encapsulate custom components with well-defined connectors.
- **Provide good start values and initialization equations**; poor initialization is a frequent cause of solver failure.
- **Set `nominal` values** for variables with widely differing magnitudes to improve numerical scaling.
- **Avoid unnecessary discontinuities**; use smooth approximations or explicit event handling.
- **Validate incrementally**: test each component alone, then subsystems, then the full system, comparing with analytical results or measurements.
- **Version-control Modelica packages** (text files) and pin library versions for reproducibility.
- **Document assumptions** in `info` annotations and record parameter sources (datasheet, measured, estimated).

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Over- or under-determined model | Compilation error or wrong results | Check the equation/variable count and connector balance |
| High-index DAE without recognition | Solver failure or hidden constraint drift | Use tools with index reduction; introduce compliance if physically justified |
| Large algebraic loops | Slow or non-convergent simulation | Restructure equations, use tearing, supply better initial guesses |
| Missing or poor initial conditions | Initialization failure | Specify `start` values and `fixed = true` where appropriate |
| Event chattering | Simulation stalls or slows | Add hysteresis, smoothing, or minimum dwell time |
| Stiffness with an inappropriate solver | Very small steps or instability | Select an implicit solver for stiff dynamics |
| Ignoring unit mismatches | Incorrect scaling | Use `Modelica.Units.SI` types and check units |
| Real-time execution assumptions | Missed deadlines on HIL targets | Use fixed-step solvers, reduce model complexity, and profile |
| Library version drift | Non-reproducible results | Pin library versions and record them with the model |
| Assuming FMU portability | Import failures across tools | Test FMUs in the target tool and check FMI version and platform binaries |

### Conclusion

Modelica combines an object-oriented structure with declarative equations and physical connectors, allowing engineers to assemble multi-domain models directly from the underlying physical laws. Acausal modeling removes the need to fix signal directions in advance, improves component reuse, and shifts the burden of equation ordering to the compiler through symbolic processing such as index reduction and tearing. For CPS and Industry 4.0, Modelica provides the plant-model foundation for virtual commissioning, digital twins, control design, and HIL testing, and it integrates with the wider engineering toolchain through FMI and links to system-level languages such as SysML. Reliable results depend on sound initialization, careful handling of events and stiffness, consistent units, and validation against measured data.

### Related Topics

- Modelica Standard Library sub-packages in depth (Mechanics, Electrical, Fluid, Media)
- Differential-algebraic equations, index, and solver selection
- Pantelides algorithm and dummy-derivative index reduction
- Hybrid systems: events, `when` semantics, and state machines
- Clocked synchronous Modelica for controller modeling
- Functional Mock-up Interface (FMI 2.0 and 3.0) and the System Structure and Parameterization (SSP) standard
- Co-simulation master algorithms and step-size control
- SysML-to-Modelica transformation and requirements-driven simulation
- Parameter estimation, calibration, and uncertainty quantification for digital twins
- Real-time simulation and hardware-in-the-loop with Modelica models
- Simscape and other physical-modeling alternatives
- Virtual commissioning of automation systems
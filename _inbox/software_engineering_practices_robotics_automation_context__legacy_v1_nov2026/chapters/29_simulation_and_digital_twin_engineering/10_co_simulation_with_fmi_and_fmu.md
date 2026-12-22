## Co Simulation with FMI and FMU


The Functional Mock-up Interface (FMI) is a tool-independent standard, maintained by the Modelica Association, for packaging dynamic models and coupling them. A Functional Mock-up Unit (FMU) is the packaged model: a ZIP archive with the extension `.fmu` that holds an XML description, compiled binaries and/or C sources, and resources. In co-simulation, each FMU contains its own solver and is advanced in time by an external program called the master (or importer). The master exchanges coupling variables between FMUs at discrete communication points. This pattern lets a robot's controller, drivetrain, thermal model, and environment, each built in a different tool, run as one system without sharing source code. It is the basis of many digital-twin and hardware-in-the-loop (HIL) workflows.

### Core Concepts

- **FMU (exporter / slave)**: A black-box model with a standardized C API. It exposes variables and a few functions to initialize, step, get/set values, and terminate.
- **Master (importer / simulation environment)**: The program that loads FMUs, wires outputs to inputs, and advances time.
- **Model Exchange (ME)**: The FMU exposes its continuous-time equations $\dot{x} = f(x, u, t)$ and event indicators. The importer supplies the numerical solver.
- **Co-Simulation (CS)**: The FMU embeds its own solver and advances itself over a requested interval. The master sees only inputs and outputs at communication points.
- **Scheduled Execution (SE)** [FMI 3.0]: The importer triggers model partitions (for example, a controller task) from its own scheduler, which suits real-time embedded targets.
- **Communication point**: A time $t_n$ at which the master reads outputs and sets inputs. The **communication step** is $H_n = t_{n+1} - t_n$.
- **Value reference**: An integer handle that identifies a variable in the C API. The names and metadata live in `modelDescription.xml`.
- **Coupling**: A connection $u_j = y_i$ that routes an output of one FMU to an input of another.
- **Direct feedthrough**: An output that depends algebraically on an input at the same instant. Feedthrough on both sides of a connection creates an algebraic loop.
- **Rollback**: Restoring an FMU to a saved state (`fmi2GetFMUstate` / `fmi2SetFMUstate`) so that a rejected step can be repeated with a smaller $H$.

### FMI Versions and Interface Types

| Version | Interface types | Notes |
| --- | --- | --- |
| FMI 1.0 | ME, CS | Original release |
| FMI 2.0 (and 2.0.x maintenance releases) | ME, CS | Most widely supported today. Introduced state get/set, directional derivatives, and `fmi2SetupExperiment` |
| FMI 3.0 (and 3.0.x) | ME, CS, SE | Adds typed arrays, more numeric types, clocks, binary variables, event mode, early return from `doStep`, intermediate updates, terminals and icons, and layered standards |

[Version-dependent] Tool support for FMI 3.0 features varies, so check each tool's declared capabilities before relying on a feature.

Model Exchange gives the importer a single global solver and tighter accuracy control, at the price of exposing model internals. Co-Simulation hides internals and solvers, which protects intellectual property and lets each model use a solver suited to it. The price is a coupling error introduced by the master (analyzed below).

(svg_diagram) Master and FMUs in a co-simulation:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" fill="none" stroke="currentColor" stroke-width="1.5" font-family="sans-serif" font-size="13">
<title>Co-Simulation Master and FMUs (svg_diagram)</title>
<text x="20" y="26" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Co-Simulation Master and FMUs (svg_diagram)</text>
<rect x="290" y="50" width="320" height="90" rx="5" />
<text x="326" y="80" fill="currentColor" stroke="none" font-weight="bold">Co-Simulation Master (importer)</text>
<text x="314" y="102" fill="currentColor" stroke="none" font-size="11">time loop, data routing y to u, step-size control</text>
<text x="336" y="120" fill="currentColor" stroke="none" font-size="11">rollback, logging, real-time pacing</text>
<rect x="40" y="210" width="250" height="90" rx="5" />
<text x="96" y="240" fill="currentColor" stroke="none" font-weight="bold">Controller FMU</text>
<text x="64" y="262" fill="currentColor" stroke="none" font-size="11">in: theta_ref, theta, omega</text>
<text x="64" y="280" fill="currentColor" stroke="none" font-size="11">out: u (own solver / sample logic)</text>
<rect x="610" y="210" width="250" height="90" rx="5" />
<text x="684" y="240" fill="currentColor" stroke="none" font-weight="bold">Plant FMU</text>
<text x="634" y="262" fill="currentColor" stroke="none" font-size="11">in: u</text>
<text x="634" y="280" fill="currentColor" stroke="none" font-size="11">out: theta, omega (own solver)</text>
<line x1="340" y1="140" x2="190" y2="210" marker-start="url(#arr4)" marker-end="url(#arr4)" />
<line x1="560" y1="140" x2="710" y2="210" marker-start="url(#arr4)" marker-end="url(#arr4)" />

<text x="40" y="168" fill="currentColor" stroke="none" font-size="11">1. SetReal inputs</text>

<text x="40" y="184" fill="currentColor" stroke="none" font-size="11">2. DoStep(t, H)</text>

<text x="40" y="200" fill="currentColor" stroke="none" font-size="11">3. GetReal outputs</text>

<text x="680" y="168" fill="currentColor" stroke="none" font-size="11">same call pattern,</text>

<text x="680" y="184" fill="currentColor" stroke="none" font-size="11">ordering set by the</text>

<text x="680" y="200" fill="currentColor" stroke="none" font-size="11">master algorithm</text>

</svg>

### Anatomy of an FMU

An FMU is a ZIP archive with a fixed layout:

```plaintext
FirstOrderLag.fmu                      (ZIP archive)
├── modelDescription.xml               (required: interface, variables, capabilities)
├── binaries/
│   ├── win64/FirstOrderLag.dll        (FMI 2.0 platform folders: win32, win64,
│   ├── linux64/FirstOrderLag.so        linux32, linux64, darwin64)
│   └── darwin64/FirstOrderLag.dylib
├── sources/                           (optional: C sources, lets the importer rebuild)
├── resources/                         (optional: data files such as tables or maps)
├── documentation/                     (optional: index.html, licenses)
└── model.png                          (optional icon)
```

- The library file name must equal the `modelIdentifier` declared in `modelDescription.xml`.
- [Version-dependent] FMI 3.0 uses different platform folder names (for example `x86_64-linux`, `aarch64-linux`, `x86_64-windows`), adds `sources/buildDescription.xml`, and may include `terminalsAndIcons/terminalsAndIcons.xml`.
- The importer passes a `file://` URI of the extracted `resources/` directory to the FMU at instantiation. The FMU reads its data files from there instead of from hard-coded paths.
- An FMU can contain several platform binaries. Binary FMUs are platform-specific, so an FMU lacking a binary for your OS and CPU architecture cannot run there unless sources are included.

### The Model Description

`modelDescription.xml` is the contract between FMU and master. The following FMI 2.0 example describes a minimal co-simulation FMU, a first-order lag $\tau\,\dot{y} = u - y$.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<fmiModelDescription fmiVersion="2.0" modelName="FirstOrderLag"
    guid="{3f2b6c1e-5d4a-4c6e-9a53-0e7a2d9b1c42}"
    description="tau * dy/dt = u - y" generationTool="handwritten"
    variableNamingConvention="flat" numberOfEventIndicators="0">

  <CoSimulation modelIdentifier="FirstOrderLag"
      needsExecutionTool="false"
      canHandleVariableCommunicationStepSize="true"
      canInterpolateInputs="false"
      maxOutputDerivativeOrder="0"
      canBeInstantiatedOnlyOncePerProcess="false"
      canNotUseMemoryManagementFunctions="true"
      canGetAndSetFMUstate="false"
      canSerializeFMUstate="false"
      providesDirectionalDerivative="false"/>

  <DefaultExperiment startTime="0.0" stopTime="1.0" stepSize="0.001"/>

  <ModelVariables>
    <ScalarVariable name="u" valueReference="0" causality="input" variability="continuous">
      <Real start="0.0"/>
    </ScalarVariable>
    <ScalarVariable name="y" valueReference="1" causality="output"
                    variability="continuous" initial="exact">
      <Real start="0.0"/>
    </ScalarVariable>
    <ScalarVariable name="tau" valueReference="2" causality="parameter" variability="fixed">
      <Real start="0.1"/>
    </ScalarVariable>
  </ModelVariables>

  <ModelStructure>
    <Outputs>
      <Unknown index="2" dependencies=""/>   <!-- y has no direct feedthrough from u -->
    </Outputs>
  </ModelStructure>
</fmiModelDescription>
```

The `index` values refer to the 1-based position of the variable in `ModelVariables`, and the `valueReference` values are what the C API uses. This is a minimal sketch, so validate real descriptions against the schema and with an FMU checker.

**Capability flags that matter to a master (FMI 2.0 CS):**

| Flag | Meaning |
| --- | --- |
| `canHandleVariableCommunicationStepSize` | The FMU accepts a different $H$ on each `doStep`. Required for adaptive stepping |
| `canInterpolateInputs` / `maxOutputDerivativeOrder` | The FMU can use input derivatives to interpolate inputs inside a step, and provide output derivatives |
| `canGetAndSetFMUstate` | State snapshots and rollback are supported |
| `canSerializeFMUstate` | A snapshot can be turned into a byte array (checkpointing, migration) |
| `providesDirectionalDerivative` | Jacobian-vector products are available (for Newton-based coupling) |
| `canBeInstantiatedOnlyOncePerProcess` | Two instances need separate processes |
| `needsExecutionTool` | The FMU is a wrapper that needs its authoring tool installed |
| `canNotUseMemoryManagementFunctions` | The FMU does not use the callbacks for allocation, so it manages its own memory |

**Variable attributes.** Every `ScalarVariable` has a causality and a variability, which together determine when it can be set and how it is initialized.

| Causality | Role |
| --- | --- |
| `parameter` | Set before simulation (and during it only if variability is `tunable`) |
| `calculatedParameter` | Computed during initialization from other parameters |
| `input` | Supplied by the master at communication points |
| `output` | Computed by the FMU and read by the master |
| `local` | Internal, not part of the interface |
| `independent` | The independent variable (time) |

| Variability | Role |
| --- | --- |
| `constant` | Never changes |
| `fixed` | Fixed after initialization |
| `tunable` | May change at communication points |
| `discrete` | Changes only at events or communication points |
| `continuous` | May change at any time |

The optional `initial` attribute (`exact`, `approx`, `calculated`) states whether the `start` value is imposed, used as a guess, or computed.

**Model structure** is the dependency information that matters most for master design. For each output, the `dependencies` list says which inputs it depends on algebraically. A missing attribute means "may depend on all inputs", which is the conservative assumption and can create false algebraic loops. Complete dependency information lets the master order the FMUs correctly and detect real loops.

[Version-dependent] In FMI 3.0, variables are declared by type (`Float64`, `Int32`, `Boolean`, `Binary`, `Clock`, and so on) as direct child elements, with an optional `dimension` for arrays, and the `guid` attribute is replaced by `instantiationToken`.

### The FMI 2.0 Co-Simulation Interface

The master drives each FMU through a state machine of C calls.

```mermaid
stateDiagram-v2
    [*] --> Instantiated: fmi2Instantiate
    Instantiated --> Instantiated: fmi2SetupExperiment and set parameters
    Instantiated --> InitializationMode: fmi2EnterInitializationMode
    InitializationMode --> StepComplete: fmi2ExitInitializationMode
    StepComplete --> StepComplete: fmi2DoStep returns fmi2OK
    StepComplete --> StepFailed: fmi2DoStep returns fmi2Discard or fmi2Error
    StepFailed --> StepComplete: restore saved state if supported
    StepComplete --> Terminated: fmi2Terminate
    Terminated --> Instantiated: fmi2Reset
    Terminated --> [*]: fmi2FreeInstance
    Instantiated --> [*]: fmi2FreeInstance
```

**Core calls (FMI 2.0):**

| Call | Purpose |
| --- | --- |
| `fmi2Instantiate(name, fmuType, guid, resourceURI, callbacks, visible, loggingOn)` | Create an instance. The `guid` must match the description |
| `fmi2SetupExperiment(c, tolDefined, tol, startTime, stopDefined, stopTime)` | Declare the experiment bounds before initialization |
| `fmi2EnterInitializationMode` / `fmi2ExitInitializationMode` | Bracket the phase in which start values and initial inputs are set |
| `fmi2SetReal/Integer/Boolean/String(c, vr[], n, values[])` | Set inputs and parameters, in batches |
| `fmi2GetReal/Integer/Boolean/String(c, vr[], n, values[])` | Read outputs, in batches |
| `fmi2DoStep(c, currentCommunicationPoint, communicationStepSize, noSetFMUStatePriorToCurrentPoint)` | Advance the FMU from $t$ to $t + H$ |
| `fmi2GetFMUstate` / `fmi2SetFMUstate` / `fmi2FreeFMUstate` | Snapshot, restore, and release an FMU state |
| `fmi2GetDirectionalDerivative` | Partial derivatives of outputs with respect to inputs |
| `fmi2SetRealInputDerivatives` / `fmi2GetRealOutputDerivatives` | Exchange derivatives for higher-order extrapolation |
| `fmi2GetStatus`, `fmi2GetRealStatus(…, fmi2LastSuccessfulTime, …)` | Query why a step failed or how far it progressed |
| `fmi2Terminate`, `fmi2Reset`, `fmi2FreeInstance` | End, rewind, or destroy the instance |

**Status codes:** `fmi2OK`, `fmi2Warning` (continue, log it), `fmi2Discard` (the step could not be completed as requested and may be retried, for example with a smaller $H$), `fmi2Error` (the instance is unusable until reset), `fmi2Fatal` (the environment is corrupted), and `fmi2Pending` (an asynchronous step is still running).

**Data semantics:**

- After `doStep` returns, the FMU is at $t + H$ and its outputs are the values at the end of the step.
- Inputs set by the master are treated as constant over the next step, unless the FMU supports input derivatives.
- Passing `noSetFMUStatePriorToCurrentPoint = fmi2True` promises that no rollback to earlier points will be requested, so the FMU may free its internal history.

### FMI 3.0 Differences That Affect Co-Simulation

| Aspect | FMI 2.0 | FMI 3.0 |
| --- | --- | --- |
| Instance handle | `fmi2Component` | `fmi3Instance` |
| Experiment setup | Separate `fmi2SetupExperiment` | Arguments moved into `fmi3EnterInitializationMode` |
| Instantiation | `fmi2Instantiate` with a type argument | Separate `fmi3InstantiateModelExchange`, `fmi3InstantiateCoSimulation`, `fmi3InstantiateScheduledExecution` |
| `doStep` result | Status code only | Also reports event-handling need, requested termination, early return, and last successful time |
| Data access | `fmi2GetReal`, scalars only | Typed calls such as `fmi3GetFloat64(…, values, nValues)`, with array dimensions |
| Events in CS | Handled inside the FMU | Optional event mode (`fmi3EnterEventMode`, `fmi3UpdateDiscreteStates`, `fmi3EnterStepMode`) |
| Time-triggered behavior | Not modeled explicitly | `Clock` variables with typed intervals |
| Intermediate data | Only at communication points | Optional `intermediateUpdate` callback and early return |

[Version-dependent] Exact signatures, optional features, and which of them a given tool supports differ between 3.0.x releases and tools. Verify them against the specification and the tool documentation.

### Master Algorithms

Consider subsystems $i = 1, \dots, m$ with $\dot{x}_i = f_i(x_i, u_i)$, $y_i = g_i(x_i, u_i)$, coupled by $u = L\,y$, where $L$ is the routing (connection) matrix. Over a communication step, the master chooses which data each subsystem sees.

**Jacobi (parallel).** Every subsystem receives inputs built from outputs at the same communication point $t_n$, and all can be stepped concurrently:

$$u_i(t) = \sum_j L_{ij}\, y_j(t_n), \qquad t \in [t_n, t_{n+1}]$$

**Gauss-Seidel (sequential).** Subsystems are stepped in a chosen order. A subsystem receives the already-computed end-of-step outputs of earlier subsystems and the start-of-step outputs of later ones:

$$u_i = \sum_{j<i} L_{ij}\, y_j(t_{n+1}) + \sum_{j \ge i} L_{ij}\, y_j(t_n)$$

| Property | Jacobi | Gauss-Seidel |
| --- | --- | --- |
| Parallelism | All FMUs step concurrently | Sequential, or limited to independent branches |
| Effective coupling delay | One full step on every connection | One step only on the connections that go "backward" against the order |
| Order dependence | None | Results depend on the ordering, which should follow the signal flow |
| Typical use | Many weakly coupled FMUs, multi-core speedups | Feed-forward chains and controller-then-plant loops |

```mermaid
sequenceDiagram
    participant M as Master
    participant C as Controller FMU
    participant P as Plant FMU
    loop every communication step H
        M->>P: GetReal theta and omega
        P-->>M: values at t
        M->>C: SetReal theta and omega
        M->>C: DoStep t and H
        M->>C: GetReal u
        C-->>M: u
        M->>P: SetReal u
        M->>P: DoStep t and H
    end
```

The sequence above is Gauss-Seidel with the order controller then plant. The controller's output $u$ is computed from the measurements at $t_n$ and is applied to the plant over the same step. This equals ideal sampled-data control. A Jacobi master would apply to the plant a $u$ computed one step earlier.

#### Accuracy

With constant (zero-order hold) input extrapolation, each input differs from the true signal by $O(H)$ within a step. That gives a local error of $O(H^2)$ and a global coupling error of order $O(H)$ (first order), independent of how accurate each FMU's internal solver is. Higher-order extrapolation can improve the order:

$$u(t) \approx u_n + \dot{u}_n\,(t - t_n)$$

Here the derivative comes from `fmi2GetRealOutputDerivatives` (if available) or from backward differences $\dot{u}_n \approx (u_n - u_{n-1})/H_{n-1}$. The input derivatives are then given to the receiver via `fmi2SetRealInputDerivatives`, which requires `canInterpolateInputs`. The achievable order depends on the smoothness of the signals, so treat the benefit as problem-dependent.

#### Step-Size Control

If FMUs support rollback and variable step sizes, the master can adapt $H$. A common error estimator is **step doubling**: take one step of size $H$ and two steps of size $H/2$ from the same saved state, and compare the outputs. For a method of global order $p$:

$$\varepsilon \approx \frac{\lVert y_{H/2} - y_{H} \rVert}{2^{p} - 1}, \qquad H_{new} = H \cdot \min\!\left(f_{max},\ \max\!\left(f_{min},\ \eta\left(\frac{tol}{\varepsilon}\right)^{1/(p+1)}\right)\right)$$

with a safety factor $\eta$ around 0.8 to 0.95 and growth limits $f_{min}$, $f_{max}$.

```mermaid
flowchart TD
    A["Save FMU states at t_n"] --> B["Step all FMUs by H"]
    B --> C{"All statuses OK"}
    C -- "No: Discard or Error" --> R["Restore states and halve H"]
    R --> B
    C -- Yes --> D["Estimate error by step doubling or Richardson extrapolation"]
    D --> E{"Error within tolerance"}
    E -- No --> R2["Restore states and reduce H"]
    R2 --> B
    E -- Yes --> F["Accept step, route outputs, choose next H"]
    F --> G{"Stop time reached"}
    G -- No --> A
    G -- Yes --> H1["Terminate and free instances"]
```

If any FMU lacks `canGetAndSetFMUstate`, rollback is impossible, and the master must use fixed steps or an estimator that needs no repeated steps. Choose the step so that it also hits every discrete sample time (for example, the greatest common divisor of all controller periods), because FMUs may produce discontinuities at those instants.

#### Algebraic Loops

If outputs depend on inputs through direct feedthrough on both sides of a connection, the coupled system has an algebraic loop that cannot be resolved by simply passing data once. Options:

- **Break the loop with a delay**: Insert a one-step delay. This is simple but adds a coupling error.
- **Fixed-point iteration**: Repeat set, step (with rollback), and get until the coupling variables converge. It converges if the loop gain is a contraction, meaning the spectral radius of the product of the partial derivatives around the loop is below 1.
- **Newton iteration**: Use `fmi2GetDirectionalDerivative` (when `providesDirectionalDerivative` is true) to build the Jacobian of the loop.
- **Merge the models**: Put the tightly coupled parts into one FMU or one tool, and co-simulate only the weakly coupled interfaces.

### Stability of Explicit Coupling: A Worked Example

Consider a robot joint plant and a discrete PD controller exchanged through FMI. The plant is

$$J\dot{\omega} = K u - B\omega, \qquad \dot{\theta} = \omega$$

and the controller computes $u = k_p(r - \theta) - k_d\,\omega$. With $a = B/J$ and $b = K/J$, the exact zero-order-hold discretization of the plant over a communication step $H$ is:

$$\theta_{k+1} = \theta_k + \frac{1 - e^{-aH}}{a}\,\omega_k + \frac{b}{a}\left(H - \frac{1 - e^{-aH}}{a}\right)u, \qquad \omega_{k+1} = e^{-aH}\omega_k + \frac{b}{a}\left(1 - e^{-aH}\right)u$$

Write this as $x_{k+1} = \Phi x_k + \Gamma u$ with $x = [\theta,\ \omega]^T$, and the control law as $u = -K_c\,x$ for $r = 0$ (stability does not depend on $r$).

- **Gauss-Seidel (controller first)**: $x_{k+1} = (\Phi - \Gamma K_c)\,x_k$.
- **Jacobi**: the plant uses the control computed one step earlier:

$$\begin{bmatrix} x_{k+1} \\ u_{k+1} \end{bmatrix} = \begin{bmatrix} \Phi & \Gamma \\ -K_c & 0 \end{bmatrix} \begin{bmatrix} x_k \\ u_k \end{bmatrix}$$

The system is stable when all eigenvalues have magnitude below 1. The script below computes the spectral radius of both schemes for $J = 0.01$, $B = 0.05$, $K = 0.5$ (so $a = 5$, $b = 50$) and gains $k_p = 20$, $k_d = 0.5$.

```python
import numpy as np

A_COEF, B_COEF = 5.0, 50.0     # a = B/J, b = K/J
KP, KD = 20.0, 0.5             # PD gains


def plant_zoh(h: float):
    """Exact zero-order-hold discretization of the joint plant."""
    e = np.exp(-A_COEF * h)
    phi = np.array([[1.0, (1.0 - e) / A_COEF],
                    [0.0, e]])
    gam = (B_COEF / A_COEF) * np.array([[h - (1.0 - e) / A_COEF],
                                        [1.0 - e]])
    return phi, gam


def spectral_radius(m: np.ndarray) -> float:
    return float(np.max(np.abs(np.linalg.eigvals(m))))


for h in (0.010, 0.050):
    phi, gam = plant_zoh(h)
    k = np.array([[KP, KD]])
    a_gauss_seidel = phi - gam @ k
    m_jacobi = np.block([[phi, gam],
                         [-k, np.zeros((1, 1))]])
    print(f"H = {h:.3f} s   Gauss-Seidel: {spectral_radius(a_gauss_seidel):.3f}   "
          f"Jacobi: {spectral_radius(m_jacobi):.3f}")
```

**Output**

Values are rounded, and the last digit may vary slightly with the numerical library:

```plaintext
H = 0.010 s   Gauss-Seidel: 0.869   Jacobi: 0.92x
H = 0.050 s   Gauss-Seidel: 0.856   Jacobi: 1.73x
```

At $H = 10$ ms both schemes are stable, but Jacobi is noticeably less damped because of its extra step of delay. At $H = 50$ ms Gauss-Seidel remains stable (spectral radius about 0.86) while Jacobi is unstable (spectral radius about 1.7). The only difference is the data-exchange pattern. In the full nonlinear system, saturation of $u$ would turn this divergence into a bounded oscillation [Inference], which can still be unacceptable.

**Key lessons:**

- The communication step is a design parameter of the control loop, just like a sampling period.
- The data-exchange pattern adds delay, so apply the same phase-margin reasoning as for controller sampling and computation delay.
- Prefer an order that follows the signal flow (sensor, controller, actuator, plant), or reduce $H$ until the delay is negligible relative to the loop bandwidth.

### Building FMUs

#### From Python with PythonFMU

PythonFMU is an open-source package that wraps a Python class in an FMI 2.0 co-simulation FMU. [Version-dependent] The API and packaging details below follow its documented pattern, so check them against your installed version. The FMU executes through an embedded Python interpreter, so the importing machine must provide a compatible Python environment.

```python
# joint_plant.py
import math
from pythonfmu import Fmi2Causality, Fmi2Slave, Fmi2Variability, Real


class JointPlant(Fmi2Slave):
    author = "Robotics Team"
    description = "Single joint: J*dw/dt = K*u - B*w, dtheta/dt = w"

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.J, self.B, self.K = 0.01, 0.05, 0.5
        self.u = 0.0
        self.theta = 0.0
        self.omega = 0.0
        self.max_internal_step = 1e-3          # internal solver step (not exposed)

        for name in ("J", "B", "K"):
            self.register_variable(Real(name, causality=Fmi2Causality.parameter,
                                        variability=Fmi2Variability.tunable))
        self.register_variable(Real("u", causality=Fmi2Causality.input))
        self.register_variable(Real("theta", causality=Fmi2Causality.output))
        self.register_variable(Real("omega", causality=Fmi2Causality.output))

    def _f(self, theta, omega, u):
        return omega, (self.K * u - self.B * omega) / self.J

    def do_step(self, current_time, step_size):
        n = max(1, math.ceil(step_size / self.max_internal_step))
        h = step_size / n
        th, om, u = self.theta, self.omega, self.u
        for _ in range(n):                      # classical RK4, input held constant
            k1 = self._f(th, om, u)
            k2 = self._f(th + 0.5*h*k1[0], om + 0.5*h*k1[1], u)
            k3 = self._f(th + 0.5*h*k2[0], om + 0.5*h*k2[1], u)
            k4 = self._f(th + h*k3[0], om + h*k3[1], u)
            th += h/6 * (k1[0] + 2*k2[0] + 2*k3[0] + k4[0])
            om += h/6 * (k1[1] + 2*k2[1] + 2*k3[1] + k4[1])
        self.theta, self.omega = th, om
        return True                              # False signals a failed step
```

```python
# joint_controller.py
from pythonfmu import Fmi2Causality, Fmi2Slave, Fmi2Variability, Real


class JointController(Fmi2Slave):
    author = "Robotics Team"
    description = "PD position controller with output saturation"

    def __init__(self, **kwargs):
        super().__init__(**kwargs)
        self.kp, self.kd, self.u_max = 20.0, 0.5, 24.0
        self.theta_ref = self.theta = self.omega = self.u = 0.0

        for name in ("kp", "kd", "u_max"):
            self.register_variable(Real(name, causality=Fmi2Causality.parameter,
                                        variability=Fmi2Variability.tunable))
        for name in ("theta_ref", "theta", "omega"):
            self.register_variable(Real(name, causality=Fmi2Causality.input))
        self.register_variable(Real("u", causality=Fmi2Causality.output,
                                    variability=Fmi2Variability.discrete))

    def do_step(self, current_time, step_size):
        u = self.kp * (self.theta_ref - self.theta) - self.kd * self.omega
        self.u = max(-self.u_max, min(self.u_max, u))   # held until the next step
        return True
```

Build the archives (the output file is named after the class, so check the destination folder):

```bash
pip install pythonfmu fmpy
pythonfmu build -f joint_plant.py
pythonfmu build -f joint_controller.py
```

#### From C

A hand-written FMI 2.0 CS FMU needs the standard headers (`fmi2Functions.h`, `fmi2FunctionTypes.h`, `fmi2TypesPlatform.h`) and must export the full set of FMI 2.0 functions. The excerpt below implements the first-order lag from the model description above. The remaining required functions follow the same pattern: stub the ones for unsupported capabilities so they return `fmi2Error`, and check which functions your target importer requires.

```c
#include <math.h>
#include <stdlib.h>
#include <string.h>
#include "fmi2Functions.h"

#define MODEL_GUID "{3f2b6c1e-5d4a-4c6e-9a53-0e7a2d9b1c42}"
enum { VR_U = 0, VR_Y = 1, VR_TAU = 2 };

typedef struct { double u, y, tau, t; } Lag;

fmi2Component fmi2Instantiate(fmi2String name, fmi2Type type, fmi2String guid,
                              fmi2String resources, const fmi2CallbackFunctions *fn,
                              fmi2Boolean visible, fmi2Boolean logging)
{
    (void)name; (void)resources; (void)fn; (void)visible; (void)logging;
    if (type != fmi2CoSimulation || strcmp(guid, MODEL_GUID) != 0) return NULL;
    Lag *m = (Lag *)calloc(1, sizeof(Lag));   /* canNotUseMemoryManagementFunctions="true" */
    if (m) m->tau = 0.1;
    return m;
}

void fmi2FreeInstance(fmi2Component c) { free(c); }

fmi2Status fmi2SetupExperiment(fmi2Component c, fmi2Boolean tolDef, fmi2Real tol,
                               fmi2Real t0, fmi2Boolean stopDef, fmi2Real tEnd)
{
    (void)tolDef; (void)tol; (void)stopDef; (void)tEnd;
    ((Lag *)c)->t = t0;
    return fmi2OK;
}

fmi2Status fmi2SetReal(fmi2Component c, const fmi2ValueReference vr[],
                       size_t n, const fmi2Real v[])
{
    Lag *m = (Lag *)c;
    for (size_t i = 0; i < n; ++i) {
        switch (vr[i]) {
            case VR_U:   m->u   = v[i]; break;
            case VR_Y:   m->y   = v[i]; break;  /* start value in initialization mode */
            case VR_TAU: m->tau = v[i]; break;
            default: return fmi2Error;
        }
    }
    return fmi2OK;
}

fmi2Status fmi2GetReal(fmi2Component c, const fmi2ValueReference vr[],
                       size_t n, fmi2Real v[])
{
    const Lag *m = (const Lag *)c;
    for (size_t i = 0; i < n; ++i) {
        switch (vr[i]) {
            case VR_U:   v[i] = m->u;   break;
            case VR_Y:   v[i] = m->y;   break;
            case VR_TAU: v[i] = m->tau; break;
            default: return fmi2Error;
        }
    }
    return fmi2OK;
}

fmi2Status fmi2DoStep(fmi2Component c, fmi2Real t, fmi2Real h, fmi2Boolean noSetPrior)
{
    (void)noSetPrior;
    Lag *m = (Lag *)c;
    const double a = exp(-h / m->tau);        /* exact solution for constant u */
    m->y = m->u + (m->y - m->u) * a;
    m->t = t + h;
    return fmi2OK;
}
/* ... fmi2GetVersion, fmi2GetTypesPlatform, fmi2EnterInitializationMode,
       fmi2ExitInitializationMode, fmi2Terminate, fmi2Reset, ... */
```

Package it (Linux example):

```bash
mkdir -p fmu/binaries/linux64
gcc -shared -fPIC -O2 -I fmi2 -o fmu/binaries/linux64/FirstOrderLag.so lag.c -lm
cp modelDescription.xml fmu/
(cd fmu && zip -r ../FirstOrderLag.fmu .)
```

### Writing a Master with FMPy

FMPy is an open-source Python library for working with FMUs. The master below implements both Jacobi and Gauss-Seidel on top of FMPy's FMI 2.0 slave wrapper. [Version-dependent] The wrapper API (`FMU2Slave`, `read_model_description`, `extract`) matches FMPy's documented examples, but verify it against your installed version.

```python
from fmpy import extract, read_model_description
from fmpy.fmi2 import FMU2Slave


class Slave:
    """Hide value references behind variable names."""

    def __init__(self, fmu_path: str, instance_name: str):
        self.md = read_model_description(fmu_path)
        if self.md.coSimulation is None:
            raise ValueError(f"{fmu_path} has no Co-Simulation interface")
        self._vr = {v.name: v.valueReference for v in self.md.modelVariables}
        self.fmu = FMU2Slave(guid=self.md.guid,
                             unzipDirectory=extract(fmu_path),
                             modelIdentifier=self.md.coSimulation.modelIdentifier,
                             instanceName=instance_name)

    def start(self, t0, t_end, start_values):
        self.fmu.instantiate()
        self.fmu.setupExperiment(startTime=t0, stopTime=t_end)
        self.fmu.enterInitializationMode()
        for name, value in start_values.items():
            self.fmu.setReal([self._vr[name]], [value])
        self.fmu.exitInitializationMode()

    def get(self, name):
        return self.fmu.getReal([self._vr[name]])[0]

    def set(self, name, value):
        self.fmu.setReal([self._vr[name]], [value])

    def step(self, t, h):
        self.fmu.doStep(currentCommunicationPoint=t, communicationStepSize=h)

    def stop(self):
        self.fmu.terminate()
        self.fmu.freeInstance()


def cosimulate(slaves, connections, order, t0, t_end, h,
               scheme="gauss-seidel", probes=()):
    """connections: (src_slave, src_var, dst_slave, dst_var) tuples.
    probes: (slave, var) pairs recorded at every communication point."""
    n_steps = int(round((t_end - t0) / h))
    trace = []
    for n in range(n_steps):
        t = t0 + n * h
        trace.append((t, *[slaves[s].get(v) for s, v in probes]))

        if scheme == "jacobi":
            # Read every coupling output once at t_n, then step all FMUs.
            snapshot = {(s, v): slaves[s].get(v) for s, v, _, _ in connections}
            for src, sv, dst, dv in connections:
                slaves[dst].set(dv, snapshot[(src, sv)])
            for slave in slaves.values():
                slave.step(t, h)
        else:
            # Step in signal-flow order; later FMUs see fresh outputs of earlier ones.
            for name in order:
                for src, sv, dst, dv in connections:
                    if dst == name:
                        slaves[name].set(dv, slaves[src].get(sv))
                slaves[name].step(t, h)
    return trace


if __name__ == "__main__":
    slaves = {"controller": Slave("JointController.fmu", "ctrl"),
              "plant": Slave("JointPlant.fmu", "plant")}
    t0, t_end, h = 0.0, 1.0, 0.001
    slaves["controller"].start(t0, t_end, {"theta_ref": 1.0})
    slaves["plant"].start(t0, t_end, {})

    connections = [("plant", "theta", "controller", "theta"),
                   ("plant", "omega", "controller", "omega"),
                   ("controller", "u", "plant", "u")]

    trace = cosimulate(slaves, connections, order=["controller", "plant"],
                       t0=t0, t_end=t_end, h=h, scheme="gauss-seidel",
                       probes=[("plant", "theta")])
    for s in slaves.values():
        s.stop()

    theta = [row[1] for row in trace]
    print(f"peak = {max(theta):.3f} rad, final = {theta[-1]:.3f} rad")
```

**Output**

The closed loop is $\dfrac{1000}{s^2 + 30 s + 1000}$, so $\omega_n \approx 31.6$ rad/s and $\zeta \approx 0.47$. This predicts roughly 18% overshoot. The reference of 1.0 rad should therefore give a peak near 1.18 rad around 0.11 s, with a final value close to 1.0 rad. The exact figures differ slightly because of the communication-step discretization. Running with `scheme="jacobi"` and a much larger step (for example $H = 0.05$ s) should show the divergence predicted by the stability analysis above.

**Quick runs without a custom master.** For one FMU, or for an FMU whose inputs are prerecorded, FMPy provides a high-level call:

```python
from fmpy import simulate_fmu, validate_fmu

problems = validate_fmu("FirstOrderLag.fmu")
assert not problems, problems

result = simulate_fmu("FirstOrderLag.fmu", fmi_type="CoSimulation",
                      start_time=0.0, stop_time=1.0, output_interval=0.001,
                      start_values={"u": 1.0}, output=["y"])
print(result["time"][-1], result["y"][-1])
```

In Co-Simulation mode, FMPy uses `output_interval` as the communication step. [Version-dependent] Parameter names and defaults may change between releases.

### Describing Connections: SSP

Wiring FMUs in code is fine for experiments, but a declarative description is portable. The **System Structure and Parameterization (SSP)** standard, also a Modelica Association Project, packages a system as an `.ssp` archive. Its `SystemStructure.ssd` file lists components (usually FMUs), their connectors, the connections between them, and parameter sets. An illustrative fragment:

```xml
<ssd:SystemStructureDescription xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"
    xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon"
    name="JointLoop" version="1.0">
  <ssd:System name="Loop">
    <ssd:Elements>
      <ssd:Component name="controller" source="resources/JointController.fmu">
        <ssd:Connectors>
          <ssd:Connector name="theta" kind="input"><ssc:Real/></ssd:Connector>
          <ssd:Connector name="u" kind="output"><ssc:Real/></ssd:Connector>
        </ssd:Connectors>
      </ssd:Component>
      <ssd:Component name="plant" source="resources/JointPlant.fmu">
        <ssd:Connectors>
          <ssd:Connector name="theta" kind="output"><ssc:Real/></ssd:Connector>
          <ssd:Connector name="u" kind="input"><ssc:Real/></ssd:Connector>
        </ssd:Connectors>
      </ssd:Component>
    </ssd:Elements>
    <ssd:Connections>
      <ssd:Connection startElement="plant" startConnector="theta"
                      endElement="controller" endConnector="theta"/>
      <ssd:Connection startElement="controller" startConnector="u"
                      endElement="plant" endConnector="u"/>
    </ssd:Connections>
  </ssd:System>
</ssd:SystemStructureDescription>
```

This is a sketch, so consult the SSP schema for required attributes. Tools such as OMSimulator can import and run SSP files. The SSP file describes structure and parameters, and the master algorithm and step settings are usually tool configuration.

### Multi-Rate and Event-Driven Behavior

Real systems mix fast and slow dynamics, such as a 1 kHz joint controller, a 100 Hz planner, and a 10 Hz perception module.

- **Choose a base grid** whose step divides every sample period. Each FMU is then stepped on an integer multiple of the base step.
- **Hold slow outputs constant** between a slow FMU's updates (the ZOH semantics a sampled controller has anyway), and make sure the slow FMU's step starts from inputs that were valid at the start of its period. The master must keep the bookkeeping of which time each FMU has reached, because a slow FMU stepped over $mH$ may otherwise "run ahead" and feed future values to faster FMUs.
- **Sub-stepping inside an FMU** is independent of the communication step. An FMU can integrate with a much smaller internal step (as the plant above does), so the communication step limits only the coupling accuracy and not the internal accuracy.
- **Discrete events inside an FMU** (a collision, a relay switch) occur during `doStep`, and the master sees them only as discontinuities at the next communication point. Reduce $H$ near known events, or use FMI 3.0 event mode and clocks where supported, to handle them at the right time.
- **Early return** [FMI 3.0]: An FMU may return from `doStep` before the full step (for example, at an event), reporting the time reached, so the master can handle the event and continue.

### Real-Time Operation and Digital-Twin Deployment

- **Wall-clock pacing**: To couple the simulation with real hardware or live data, pace the master loop against a monotonic clock using absolute deadlines (sleep until $t_0 + n H$ and do not accumulate sleep errors). The real-time factor is simulated time divided by wall time, and it must stay at or below 1 with margin.
- **HIL**: A real controller or device connects to FMU plant models through I/O adapters, with the master's communication step equal to the I/O period. Execution-time budgets (worst case per step) matter more than average speed.
- **Initializing a twin from measurements**: FMI has no general "inject measured state" call. The portable options are start values for variables with `initial = exact` or `approx`, parameters, and (if supported) restoring a serialized FMU state. Plan the twin's interface so that the quantities to be synchronized are exposed as parameters or inputs.
- **Distributed co-simulation**: FMUs can run in separate processes or on separate machines behind a proxy (gRPC-based FMU proxies exist) or through protocols such as the Distributed Co-Simulation Protocol (DCP). Network latency then becomes part of the coupling delay and must be added to the stability budget.
- **Robotics middleware**: A common pattern is a node that owns the master loop, subscribes to commands and sensor topics, maps them to FMU inputs, and publishes FMU outputs. Drive it from simulated time (a `/clock` topic in ROS 2) when running faster or slower than real time. [Version-dependent] Open-source ROS packages that wrap FMUs exist (for example `fmi_adapter`), but check which FMI types and ROS distributions they support.
- **Data and units**: Keep unit metadata from the model description with logged traces, so results from different FMUs stay comparable.

### Performance

- **Batch calls**: Pass arrays of value references to one `get`/`set` call instead of many scalar calls. Per-call overhead dominates for small models.
- **Parallelize Jacobi**: Step independent FMUs on separate threads. Each FMU instance must be accessed by one thread at a time, and FMUs flagged `canBeInstantiatedOnlyOncePerProcess` need separate processes.
- **Reduce rollback cost**: State snapshots can be expensive. Limit adaptive stepping to cases that need it, and release states (`fmi2FreeFMUstate`) promptly.
- **Choose the grid to match physics**: A communication step much smaller than needed multiplies call overhead without improving accuracy.
- **Check scaling**: Measure the real-time factor against the number of FMUs, and profile whether time is spent in FMU solvers or in master overhead.

### Verification and Validation

1. **Schema and structure checks**: Validate `modelDescription.xml` against the schema and run the Modelica Association's FMU compliance checker (or `fmpy.validate_fmu`) on every FMU in the pipeline.
2. **Reference FMUs**: The Modelica Association's Reference FMUs (such as BouncingBall, Dahlquist, and VanDerPol) are useful for testing a master's call sequence, event handling, and numerical behavior.
3. **Cross-tool checks**: Run the same FMU in two importers and compare traces within a tolerance.
4. **Analytic or monolithic comparison**: Where a coupled system also has an analytic solution or a single-solver (ME or monolithic) implementation, compare it with the co-simulation and quantify the coupling error as a function of $H$. Halving $H$ should roughly halve the error for a first-order scheme.
5. **Stability tests**: Run the stability analysis above (or a numerical equivalent) for the intended $H$ with margin, and test the nominal and worst-case communication steps.
6. **Regression traces**: Store golden input and output traces with the master and FMU versions, and compare automatically in CI.
7. **Determinism**: With the same FMU binaries, fixed step, and single-threaded scheduling, results should repeat exactly. Differences between runs usually point to uninitialized FMU state, thread races, or time-dependent code.

### Security and Intellectual Property

- An FMU binary is native code that runs in the master's process with its privileges. Load only FMUs from trusted sources, verify checksums or signatures in your supply chain, and consider running untrusted FMUs in a separate process or container (some tools offer remote or proxy execution).
- Binary FMUs protect model internals but also hide their behavior. Require declared capability flags, model structure, and test traces as part of the delivery contract with FMU suppliers.
- Source FMUs (with `sources/`) allow rebuilding for a new platform or sanitizer run, at the cost of exposing the code.

### Tooling Landscape

| Role | Examples (non-exhaustive) |
| --- | --- |
| Libraries and masters | FMPy, PyFMI, FMI Library (FMIL), libcosim, OMSimulator, Maestro |
| FMU authoring | Modelica tools (OpenModelica, Dymola, SimulationX), Simulink export, PythonFMU, hand-written C |
| System-level description | SSP-capable tools |
| Test material | Reference FMUs, FMU compliance checker, FMI cross-check results |

[Version-dependent] Which tools support which FMI version, and which optional capabilities, changes between releases.

### Common Pitfalls

- **Ignoring coupling delay**: Treating the communication step as free. It acts like a sampling period and can destabilize an otherwise stable loop.
- **Wrong execution order in Gauss-Seidel**: Stepping the plant before the controller (or the reverse of the signal flow) adds an extra step of delay on the feedback path.
- **Missing dependency information**: Leaving `dependencies` out makes every output depend on every input, which produces false algebraic loops or blocks Gauss-Seidel ordering.
- **Setting values in the wrong state**: Inputs and parameters can only be set in certain states, and an `fmi2Error` from an out-of-order call can corrupt the instance. Follow the state machine.
- **Unaligned communication grid**: A step that does not divide the controllers' sample periods misses or smears the discrete updates.
- **Rollback without capability**: Calling state-restore functions on an FMU with `canGetAndSetFMUstate = false`.
- **Ignoring `fmi2Discard`**: Treating a discarded step as success, or aborting instead of retrying with a smaller step.
- **Platform mismatch**: An FMU with no binary for the target OS or CPU architecture, or a library name that differs from `modelIdentifier`.
- **Non-reentrant FMUs**: Running two instances in one process when `canBeInstantiatedOnlyOncePerProcess` is set.
- **Stale values at initialization**: Reading outputs before `exitInitializationMode` and assuming they are final, or forgetting to supply initial inputs.
- **Unit and sign mismatches**: Connecting variables with different units, frames, or sign conventions, which no tool will catch unless units are checked.
- **Accumulated time error**: Computing time as a repeated sum $t \mathrel{+}= H$ in floating point instead of $t_0 + nH$.
- **Mixing FMI versions** in one workflow without verifying that the tool supports both.

### Design Checklist

1. Decide between Model Exchange and Co-Simulation based on solver control, IP, and performance needs.
2. Collect each FMU's capability flags, step-size support, dependency structure, and supported platforms.
3. Define the connection graph, including units and sign conventions, and identify direct-feedthrough loops.
4. Choose the master algorithm (Jacobi or Gauss-Seidel, with an order that follows the signal flow) and a loop-breaking strategy for algebraic loops.
5. Choose the communication step from the fastest dynamics and all sample periods, and check stability with the delay included.
6. Decide on extrapolation (zero-order hold, or higher order if the FMUs support it).
7. Decide on fixed or adaptive stepping, and confirm rollback support if adaptive.
8. Initialize explicitly: parameters, start values, initial inputs, and stop time.
9. Add logging of all coupling variables, step statuses, and execution times.
10. Validate FMUs and the coupled system (checker, reference comparison, regression traces).
11. For real-time use, budget the worst-case step time and add a deadline-overrun policy.
12. Control the supply chain: trusted sources, versions, checksums, and isolation for untrusted FMUs.

**Key Points**

- An FMU is a ZIP archive with `modelDescription.xml`, binaries or sources, and resources. In co-simulation it carries its own solver and is stepped by a master through a small C API.
- The master's data-exchange pattern (Jacobi or Gauss-Seidel), extrapolation, and communication step determine accuracy and stability. Treat the communication step like a controller sampling period.
- With constant input extrapolation, the coupling error is first order in $H$. Higher-order schemes, adaptive steps, and iteration need FMU support (derivatives, state get/set, directional derivatives).
- The worked example shows that the same models can be stable under Gauss-Seidel and unstable under Jacobi at the same step size, because of an extra step of delay.
- Complete model-structure information and capability flags let the master avoid false algebraic loops and choose valid algorithms.
- SSP describes systems of FMUs declaratively, and FMI 3.0 adds arrays, clocks, event mode, early return, and scheduled execution for tighter integration with real-time and event-driven systems.
- Validate FMUs, check coupled-system stability, and treat FMU binaries as untrusted native code.

**Related Topics**

- FMI 3.0 Clocks, Event Mode, and Scheduled Execution
- Model Exchange Importers and Numerical Solvers
- System Structure and Parameterization (SSP)
- Distributed Co-Simulation Protocol (DCP) and Networked Co-Simulation
- Co-Simulation Stability and Error Analysis
- Hardware-in-the-Loop Integration of FMUs
- Digital Twin Synchronization and State Estimation
- Modelica and Equation-Based Modeling
- Discrete Time Controller Implementation
- Scenario Description Languages (OpenSCENARIO, Scenic)
- Simulation Test Automation and Regression Traces
- Real-Time Scheduling and Deadline Monitoring
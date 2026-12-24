## Functional Mock-up Interface and System Structure and Parameterization


### Overview

The **Functional Mock-up Interface (FMI)** is a tool-independent standard, maintained by the Modelica Association, for exchanging dynamic simulation models and for coupling them in co-simulation. A model packaged according to FMI is a **Functional Mock-up Unit (FMU)**: a ZIP archive with an XML description of the model's interface and a C-callable implementation (compiled binaries, source code, or both).

The **System Structure and Parameterization (SSP)** standard, also maintained by the Modelica Association, complements FMI. It describes how components (typically FMUs) are **connected into a system**, how the system is **hierarchically structured**, and how **parameter values** are assigned and mapped. The result is a tool-neutral system description in an `.ssp` archive.

**Co-simulation refresher.** A *master algorithm* (also called an orchestrator or importer) advances separately developed simulation units, each with its own solver, by repeatedly setting inputs, advancing time over a communication step, and reading outputs. FMI standardizes the unit-side interface for this process. SSP standardizes the description of the whole system that the master executes.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, FMI and SSP are used for:

- **Virtual commissioning**: plant models (conveyors, robots, drives) are exported as FMUs and coupled to virtual PLC or controller code.
- **Hardware-in-the-loop (HIL) and software-in-the-loop (SIL)**: controller code or plant models run as FMUs next to real hardware.
- **Digital twins**: FMUs packaged with parameters, units, and connections that can be re-parameterized from asset data.
- **Supply-chain model exchange**: a supplier delivers a black-box FMU with no source models, and the integrator couples it with its own models.
- **Multi-domain system integration**: mechanics, electrics, thermal, hydraulics, and software models from different tools are assembled into one simulation.

**Key Points**

- An FMU is a ZIP archive containing `modelDescription.xml` (the interface contract), platform binaries or sources, and optional resources and documentation.
- FMI defines **Model Exchange (ME)**, where the importer supplies the numerical solver, and **Co-Simulation (CS)**, where the FMU contains its own solver and exposes a step function. FMI 3.0 adds **Scheduled Execution (SE)** for externally scheduled model partitions.
- `modelDescription.xml` declares every variable's **causality** (input, output, parameter, ...), **variability** (constant, fixed, tunable, discrete, continuous), **type**, **unit**, and **start value**, plus a **model structure** with output-to-input dependencies. Masters use the dependencies to detect **algebraic loops**.
- **Capability flags** (variable step size, state save/restore, input/output derivatives, directional derivatives) determine which master algorithms an FMU supports.
- FMI 3.0 adds **clocks**, **event mode in co-simulation**, **early return**, **intermediate update**, **array variables**, more numeric types, **terminals and icons**, and **structural parameters**. Support for each feature varies by tool.
- SSP separates concerns into `.ssd` (system structure), `.ssv` (parameter values), `.ssm` (parameter mapping), and `.ssb` (signal dictionaries) files, packaged in a single archive.
- FMI and SSP standardize interfaces and descriptions, not numerics. Coupling accuracy, stability, and algebraic-loop handling remain the responsibility of the master.

### Standard Landscape and Versions

| Standard | Purpose | Notes |
| --- | --- | --- |
| **FMI 1.0** | First release (ME and CS) | Largely superseded |
| **FMI 2.0** | De facto industry baseline (ME and CS) | Widest tool support; later 2.0.x patch releases clarify the specification |
| **FMI 3.0** | Current major version | Adds clocks, event handling in CS, arrays, new data types, Scheduled Execution, terminals and icons, and more; check which 3.0.x release and features a tool supports |
| **SSP 1.0** | System structure, parameter sets, mappings, signal dictionaries | Defined to be used with FMI 2.0 and later |
| **SSP 2.0** | Next SSP generation | [Unverified] Intended to align with FMI 3.0 concepts such as terminals, arrays, and clocks; verify the current published version and tool support |
| **Layered Standards (FMI LS-xxx)** | Extensions on top of FMI | Examples include network and bus communication (LS-BUS) and XCP-based access (LS-XCP); [Unverified] exact scope and maturity vary |
| **eFMI** | Related Modelica Association standard for embedded-target code containers | Distinct from FMI, aimed at controller code generation |

Because versions, patch levels, and feature coverage change over time, always confirm the supported FMI/SSP version of each exporting and importing tool.

### FMU Archive Structure

An FMU is a ZIP file with a defined directory layout:

```plaintext
MotorPlant.fmu                     (ZIP archive)
├── modelDescription.xml           (mandatory: interface description)
├── binaries/                      (compiled shared libraries, one folder per platform)
│   ├── win64/MotorPlant.dll              (FMI 2.0 platform naming)
│   ├── linux64/MotorPlant.so
│   └── darwin64/MotorPlant.dylib
├── sources/                       (optional: C source code, build description)
│   ├── fmi2Functions.c / model.c
│   └── buildDescription.xml       (FMI 3.0: source build description)
├── resources/                     (optional: data files, tables, parameter files)
├── documentation/                 (optional: index.html, licenses, images)
└── extra/                         (optional: tool-specific or vendor data)
```

- FMI 2.0 uses platform folder names such as `win64`, `linux64`, and `darwin64`. FMI 3.0 uses platform tuples such as `x86_64-windows`, `x86_64-linux`, `aarch64-linux`, `x86_64-darwin`, and `aarch64-darwin`. [Inference] Verify the exact tuple list against the specification version you target.
- The shared library name matches the `modelIdentifier` declared in `modelDescription.xml`.
- An FMU may be a **binary FMU** (compiled code only, protecting intellectual property), a **source-code FMU** (compiled by the importer for the target platform, useful for embedded or real-time targets), or both.
- Because the FMU's binary is native code executed in the importer's process, an untrusted FMU is a **security risk**. In CPS and industrial environments, third-party FMUs should come from trusted sources and may be run in sandboxes or separate processes.

### FMI Model Description

`modelDescription.xml` is the contract between the FMU and any importer. It is validated against an XML schema provided with the specification.

#### Main Elements (FMI 2.0)

| Element | Content |
| --- | --- |
| `fmiModelDescription` (root) | Attributes: `fmiVersion`, `modelName`, `guid`, `description`, `generationTool`, `generationDateAndTime`, `variableNamingConvention`, `numberOfEventIndicators` |
| `ModelExchange` / `CoSimulation` | Interface type declaration with `modelIdentifier` and capability flags |
| `UnitDefinitions` | Unit definitions as SI base-unit exponents plus offsets and factors |
| `TypeDefinitions` | Reusable type definitions (min, max, unit, nominal) |
| `LogCategories` | Named categories for logging |
| `DefaultExperiment` | Suggested `startTime`, `stopTime`, `tolerance`, `stepSize` |
| `ModelVariables` | List of `ScalarVariable` entries (the interface) |
| `ModelStructure` | `Outputs`, `Derivatives`, `InitialUnknowns` with dependency information |

In FMI 3.0, the identifying token becomes `instantiationToken` (replacing `guid`), variables are declared directly as typed elements (for example `Float64`, `Int32`, `Boolean`, `Clock`) and not as `ScalarVariable` wrappers, and `ModelStructure` refers to variables by **value reference** instead of by list index.

#### Variable Attributes

| Attribute | Values | Meaning |
| --- | --- | --- |
| `valueReference` | Integer | Handle used in `Get`/`Set` calls. Several variables may share one value reference (aliases). |
| `causality` | `parameter`, `calculatedParameter`, `input`, `output`, `local`, `independent` (FMI 3.0 also: `structuralParameter`) | Role of the variable in the interface |
| `variability` | `constant`, `fixed`, `tunable`, `discrete`, `continuous` | When the value may change |
| `initial` | `exact`, `approx`, `calculated` | How the initial value is treated in initialization |
| `start` | Value | Start or initial-guess value |
| `unit`, `min`, `max`, `nominal` | Type attributes | Physical unit and ranges |

**Interpretation of common combinations:**

| Causality | Variability | Typical meaning |
| --- | --- | --- |
| `parameter` | `fixed` | Set before initialization; constant during simulation (mass, gain) |
| `parameter` | `tunable` | May be changed at communication or event points |
| `input` | `continuous` or `discrete` | Value supplied by the importer or master at each step |
| `output` | `continuous` or `discrete` | Value provided to other components |
| `calculatedParameter` | `fixed` or `tunable` | Computed from other parameters during initialization |
| `local` | any | Internal variable, optionally exposed for logging |
| `independent` | `continuous` | The independent variable (time) |

#### Model Structure and Dependencies

For each declared output, the FMU states which inputs (and, for ME, states) it **depends on directly**. The master uses this to determine:

- **Direct feedthrough**: whether an output changes instantaneously when an input changes.
- **Algebraic loops** across FMU connections: a cycle of connections where every component has direct feedthrough along the cycle.
- **Evaluation order** for connected components (Gauss-Seidel-style sequencing).

In FMI 2.0, an `Unknown` entry without a `dependencies` attribute means "depends on all inputs", so omitting the attribute can produce pessimistic algebraic-loop reports. Providing accurate dependency information is an important quality factor for FMU exporters.

### Interface Types

| Interface | Who integrates? | Typical use | FMU contains |
| --- | --- | --- | --- |
| **Model Exchange (ME)** | Importer's solver integrates $\dot x=f(x,u,t)$ | Embedding a model in a larger solver environment, hybrid models with state events | Equations only; the importer evaluates derivatives and event indicators |
| **Co-Simulation (CS)** | FMU's own solver; master calls a step function | Coupling tools with proprietary solvers, black-box plants | Model plus solver |
| **Scheduled Execution (SE)** (FMI 3.0) | Importer schedules *model partitions* (each tied to a clock) on threads | Real-time systems, multicore partitioned execution | Model partitions activated by the importer |

An FMU can support more than one interface type from the same archive. For ME, the mathematical model is a hybrid system:

$$\dot x(t)=f\big(x(t),u(t),p,t\big),\qquad y(t)=g\big(x(t),u(t),p,t\big)$$

with **state events** triggered when an event indicator $z_j(x,u,t)$ crosses zero, **time events** at scheduled times, and **step events** at completed integrator steps.

### Co-Simulation Lifecycle (FMI 2.0)

```mermaid
flowchart TD
    A["fmi2Instantiate"] --> B["Instantiated: set parameters and start values"]
    B --> C["fmi2SetupExperiment: start time, tolerance, stop time"]
    C --> D["fmi2EnterInitializationMode"]
    D --> E["Initialization mode: set inputs, solve initial equations, read outputs"]
    E --> F["fmi2ExitInitializationMode"]
    F --> G["Step complete: set inputs, read outputs"]
    G --> H["fmi2DoStep(t, H, noSetFMUStatePriorToCurrentPoint)"]
    H --> I{"Status"}
    I -->|"fmi2OK"| G
    I -->|"fmi2Discard"| J["Query state or last time; optionally restore saved state and retry with smaller H"]
    J --> G
    I -->|"fmi2Error / fmi2Fatal"| K["Terminate"]
    G --> L["fmi2Terminate"]
    L --> M["fmi2FreeInstance"]
    K --> M
```

Typical master loop per communication step in a Gauss-Seidel arrangement:

1. For each FMU in evaluation order, **set inputs** (`fmi2SetReal`, `fmi2SetInteger`, `fmi2SetBoolean`, `fmi2SetString`).
2. Call **`fmi2DoStep`** with the current communication point and step size.
3. **Get outputs** (`fmi2GetReal`, and so on) and route them to connected inputs.
4. Optionally evaluate error estimates, then accept, reject (state restore), or adapt the step size.

#### Core Function Groups (FMI 2.0)

| Group | Functions (examples) | Purpose |
| --- | --- | --- |
| Lifecycle | `fmi2Instantiate`, `fmi2FreeInstance`, `fmi2SetupExperiment`, `fmi2EnterInitializationMode`, `fmi2ExitInitializationMode`, `fmi2Terminate`, `fmi2Reset` | Create, initialize, finish |
| Data access | `fmi2GetReal/Integer/Boolean/String`, `fmi2SetReal/Integer/Boolean/String` | Exchange variable values by value reference |
| CS stepping | `fmi2DoStep`, `fmi2CancelStep`, `fmi2GetStatus`, `fmi2GetRealStatus`, ... | Advance time; query asynchronous or discarded steps |
| Input/output derivatives | `fmi2SetRealInputDerivatives`, `fmi2GetRealOutputDerivatives` | Higher-order interface smoothing |
| State handling | `fmi2GetFMUstate`, `fmi2SetFMUstate`, `fmi2FreeFMUstate`, `fmi2SerializeFMUstate`, `fmi2DeSerializeFMUstate` | Rollback, checkpointing, iterative coupling |
| Derivatives | `fmi2GetDirectionalDerivative` | Jacobian-vector products for Newton-type coupling |
| ME-specific | `fmi2SetTime`, `fmi2SetContinuousStates`, `fmi2GetDerivatives`, `fmi2GetEventIndicators`, `fmi2NewDiscreteStates`, `fmi2CompletedIntegratorStep` | Integration and event handling by the importer |

**Status codes** returned by most calls: `fmi2OK`, `fmi2Warning`, `fmi2Discard`, `fmi2Error`, `fmi2Fatal`, `fmi2Pending`. A master must check them. Ignoring `fmi2Discard` is a common bug source.

#### Capability Flags (FMI 2.0 Co-Simulation)

| Flag | Meaning | Enables |
| --- | --- | --- |
| `canHandleVariableCommunicationStepSize` | FMU accepts different step sizes per call | Adaptive and event-aligned macro steps |
| `canInterpolateInputs` | FMU interpolates inputs using supplied derivatives | Higher-order input approximation |
| `maxOutputDerivativeOrder` | Highest order of output derivatives the FMU provides | Extrapolation of outputs by the master |
| `canGetAndSetFMUstate` | State snapshot and restore supported | Step rejection, iterative (implicit) coupling |
| `canSerializeFMUstate` | State can be serialized to bytes | Checkpoint to disk, migration between processes |
| `providesDirectionalDerivative` | Jacobian-vector products available | Newton-based coupling |
| `canRunAsynchronuously` | FMU supports pending `doStep` calls (spelling follows the FMI 2.0 schema) | Parallel stepping |
| `canBeInstantiatedOnlyOncePerProcess` | At most one instance per process | Master must use separate processes for multiple instances |
| `canNotUseMemoryManagementFunctions` | FMU does not use importer-provided allocation callbacks | Memory handling constraints |
| `needsExecutionTool` | Requires the original authoring tool at run time | Deployment and licensing impact |

### FMI 3.0: Key Changes

| Topic | FMI 2.0 | FMI 3.0 |
| --- | --- | --- |
| Identification | `guid` | `instantiationToken` |
| Function prefix and naming | `fmi2*` | `fmi3*`, with type-specific variants such as `fmi3GetFloat64`, `fmi3SetInt32` |
| Data types | Real, Integer, Boolean, String, Enumeration | Float32/Float64, Int8..Int64, UInt8..UInt64, Boolean, String, **Binary**, **Clock**, Enumeration |
| Arrays | Not supported (scalars only) | Variables with `Dimension` (fixed or structural-parameter-dependent size) |
| Time and events in CS | Step mode only | **Event mode** in CS, `fmi3EnterEventMode`, `fmi3UpdateDiscreteStates` |
| Early return | Not available | `fmi3DoStep` can return before the requested step end when an event or other condition occurs (`earlyReturn`, `eventHandlingNeeded`, `terminateSimulation` outputs) |
| Intermediate update | Not available | Optional callback for intermediate output access and input injection within a step |
| Clocks | Not available | `Clock` variables with periodic or aperiodic activation, input and output clocks, interval attributes |
| Scheduled Execution | Not available | `fmi3InstantiateScheduledExecution`, `fmi3ActivateModelPartition`, lock and thread-callback mechanisms |
| Initialization | `fmi2SetupExperiment` + `EnterInitializationMode` | `fmi3EnterInitializationMode` takes tolerance, start time, and stop time arguments; no separate setup call |
| Structural parameters | Not available | Parameters that determine array sizes or structure, set in a dedicated configuration mode |
| Dependencies | Variable indices | Value references and optional per-element dependencies |
| Visualization | Limited | **Terminals and icons** (`terminalsAndIcons/terminalsAndIcons.xml`) group variables into connectable bundles with a graphical icon |
| Derivatives | Directional derivatives | Directional and optionally **adjoint** derivatives |

#### FMI 3.0 Co-Simulation Mode Flow

```mermaid
flowchart TD
    A["fmi3InstantiateCoSimulation"] --> B["Instantiated: set parameters"]
    B --> C["fmi3EnterInitializationMode"]
    C --> D["Initialization mode"]
    D --> E["fmi3ExitInitializationMode"]
    E --> F{"hasEventMode?"}
    F -->|"yes"| G["Event mode: fmi3UpdateDiscreteStates, set clocks, set discrete inputs"]
    F -->|"no"| H["Step mode"]
    G --> H
    H --> I["fmi3DoStep"]
    I --> J{"eventHandlingNeeded or earlyReturn?"}
    J -->|"yes"| K["fmi3EnterEventMode: handle events and clock ticks"]
    K --> L["fmi3EnterStepMode"]
    L --> H
    J -->|"no"| H
    H --> M["fmi3Terminate"]
    M --> N["fmi3FreeInstance"]
```

Clocks let an FMU declare periodic or event-driven activation. A discrete-time controller FMU can expose a sample clock (for example a 1 ms period) and have the master activate it precisely at sample instants, instead of approximating sampling with an arbitrary macro step. [Inference] This matters for sampled-data CPS loops where the controller sample time is part of the modeled system.

### Worked Examples

#### Example 1: Minimal FMI 2.0 Co-Simulation `modelDescription.xml`

A DC-motor plant FMU with one input (voltage), one output (speed), and one fixed parameter (inertia):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<fmiModelDescription
    fmiVersion="2.0"
    modelName="MotorPlant"
    guid="{8c4e810f-3df3-4a00-8276-176fa3c9f9e0}"
    description="DC motor with load inertia"
    generationTool="ExampleTool"
    variableNamingConvention="flat"
    numberOfEventIndicators="0">

  <CoSimulation
      modelIdentifier="MotorPlant"
      canHandleVariableCommunicationStepSize="true"
      canGetAndSetFMUstate="true"
      providesDirectionalDerivative="false"
      maxOutputDerivativeOrder="0"/>

  <UnitDefinitions>
    <Unit name="rad/s"><BaseUnit rad="1" s="-1"/></Unit>
    <Unit name="V"><BaseUnit kg="1" m="2" s="-3" A="-1"/></Unit>
  </UnitDefinitions>

  <DefaultExperiment startTime="0.0" stopTime="5.0" stepSize="0.001"/>

  <ModelVariables>
    <!-- index 1 -->
    <ScalarVariable name="voltage" valueReference="0"
                    causality="input" variability="continuous">
      <Real unit="V" start="0.0"/>
    </ScalarVariable>
    <!-- index 2 -->
    <ScalarVariable name="speed" valueReference="1"
                    causality="output" variability="continuous" initial="calculated">
      <Real unit="rad/s"/>
    </ScalarVariable>
    <!-- index 3 -->
    <ScalarVariable name="J" valueReference="2"
                    causality="parameter" variability="fixed" initial="exact">
      <Real start="0.01"/>
    </ScalarVariable>
  </ModelVariables>

  <ModelStructure>
    <Outputs>
      <!-- output 'speed' (index 2) has no direct feedthrough from any input -->
      <Unknown index="2" dependencies=""/>
    </Outputs>
    <InitialUnknowns>
      <Unknown index="2" dependencies="3"/>
    </InitialUnknowns>
  </ModelStructure>
</fmiModelDescription>
```

**Key Points of this description:**

- `dependencies=""` on the output declares that `speed` does not depend directly on `voltage`, so a controller connected in feedback with this plant does not form an algebraic loop through it.
- The index in `Unknown` is the 1-based position of the variable in `ModelVariables`.
- `initial="calculated"` on the output means its initial value is computed by the FMU from other initial values (here, from the parameter `J` and internal states).

#### Example 2: FMI 3.0 Controller Description with a Clock (Excerpt)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<fmiModelDescription
    fmiVersion="3.0"
    modelName="SpeedController"
    instantiationToken="{5d1b7a3e-9a2c-4c3a-8f5e-0f1e6b2d7c11}"
    description="Discrete PI speed controller">

  <CoSimulation
      modelIdentifier="SpeedController"
      canHandleVariableCommunicationStepSize="true"
      hasEventMode="true"
      providesIntermediateUpdate="false"
      mightReturnEarlyFromDoStep="false"/>

  <ModelVariables>
    <Float64 name="time" valueReference="0" causality="independent" variability="continuous"/>
    <Float64 name="measurement" valueReference="1" causality="input" variability="discrete" start="0.0"/>
    <Float64 name="command" valueReference="2" causality="output" variability="discrete" initial="calculated"/>
    <Clock name="sampleClock" valueReference="3" causality="input" variability="discrete"
           intervalVariability="constant" intervalDecimal="0.001"/>
  </ModelVariables>

  <ModelStructure>
    <Output valueReference="2" dependencies="1" clocks="3"/>
  </ModelStructure>
</fmiModelDescription>
```

This is an abbreviated excerpt. Attribute names and required elements should be checked against the schema of the targeted FMI 3.0.x release, and tool support for clocks varies. The controller output `command` depends on `measurement` (direct feedthrough) and changes only when `sampleClock` ticks, which reflects a 1 kHz sampled controller.

#### Example 3: Inspecting an FMU and Detecting Direct Feedthrough (Python)

This script reads `modelDescription.xml` from an FMU and reports the interface and, for FMI 2.0, which outputs have direct feedthrough from inputs. Direct-feedthrough information is the basis of algebraic-loop detection.

```python
import sys
import zipfile
import xml.etree.ElementTree as ET

def read_description(fmu_path):
    with zipfile.ZipFile(fmu_path) as z:
        return ET.fromstring(z.read("modelDescription.xml"))

def list_interface_fmi2(root):
    rows = []
    for v in root.find("ModelVariables"):
        if v.get("causality") in ("input", "output", "parameter"):
            rows.append((v.get("name"), v.get("causality"),
                         v.get("variability"), v.get("valueReference")))
    return rows

def feedthrough_fmi2(root):
    """Map each output name to the input names it depends on directly (FMI 2.0)."""
    variables = list(root.find("ModelVariables"))
    by_index = {i + 1: v for i, v in enumerate(variables)}        # 1-based indices
    inputs = {i for i, v in by_index.items() if v.get("causality") == "input"}
    result = {}
    outputs = root.find("ModelStructure/Outputs")
    if outputs is None:
        return result
    for u in outputs.findall("Unknown"):
        idx = int(u.get("index"))
        dep = u.get("dependencies")
        if dep is None:                      # attribute absent: depends on all inputs
            deps = inputs
        else:
            deps = {int(s) for s in dep.split()} & inputs
        result[by_index[idx].get("name")] = sorted(by_index[j].get("name") for j in deps)
    return result

if __name__ == "__main__":
    root = read_description(sys.argv[1])
    print("FMI version:", root.get("fmiVersion"), "| model:", root.get("modelName"))
    if root.get("fmiVersion", "").startswith("2"):
        for row in list_interface_fmi2(root):
            print("  variable:", row)
        for out, deps in feedthrough_fmi2(root).items():
            kind = "direct feedthrough from " + ", ".join(deps) if deps else "no direct feedthrough"
            print(f"  output {out}: {kind}")
    else:
        print("This sketch parses FMI 2.0 only; FMI 3.0 uses typed variable elements and value references.")
```

**Output**

For the Example 1 FMU, the script is expected to print the FMI version and model name, list `voltage` (input), `speed` (output), and `J` (parameter), and report `output speed: no direct feedthrough`. The logic treats a missing `dependencies` attribute as dependence on all inputs, which matches the pessimistic interpretation of the FMI 2.0 specification. Exact formatting depends on the FMU contents.

#### Example 4: Simulating an FMU with FMPy

FMPy is a Python library for inspecting, validating, and simulating FMUs.

```python
import numpy as np
from fmpy import read_model_description, simulate_fmu

fmu = "MotorPlant.fmu"
md = read_model_description(fmu)
print(md.fmiVersion, md.modelName, [v.name for v in md.modelVariables])

# Input signal: 12 V step at t = 0.5 s, passed as a structured array with a 'time' column
t = np.linspace(0.0, 5.0, 5001)
u = np.where(t < 0.5, 0.0, 12.0)
signals = np.array(list(zip(t, u)), dtype=[("time", float), ("voltage", float)])

result = simulate_fmu(
    fmu,
    start_time=0.0,
    stop_time=5.0,
    step_size=1e-3,                     # communication step for CoSimulation
    start_values={"J": 0.02},           # override a fixed parameter before initialization
    input=signals,
    output=["speed"],
    fmi_type="CoSimulation",
)
print(f"speed at t = {result['time'][-1]:.2f} s : {result['speed'][-1]:.3f} rad/s")
```

**Output**

The script prints the model's variable names and the final speed after the voltage step. The numerical result depends on the FMU's internal model, so no specific value is claimed here. The FMPy function signatures shown reflect common usage, and details may differ across library versions.

#### Example 5: Skeleton of a Minimal FMI 2.0 Co-Simulation FMU in C

A first-order lag $\tau\dot y=Ku-y$, advanced over each communication step by the exact solution for a held input:

$$y(t+H)=y(t)\,e^{-H/\tau}+K\,u\,\big(1-e^{-H/\tau}\big)$$

```c
#include <math.h>
#include <string.h>
#include "fmi2Functions.h"        /* FMI 2.0 headers from the specification */

typedef struct { double u, y, tau, K; } Model;           /* vr: 0=u, 1=y, 2=tau, 3=K */

fmi2Component fmi2Instantiate(fmi2String name, fmi2Type type, fmi2String guid,
                              fmi2String resourceLocation,
                              const fmi2CallbackFunctions* cb,
                              fmi2Boolean visible, fmi2Boolean loggingOn) {
    Model* m = (Model*) cb->allocateMemory(1, sizeof(Model));
    if (!m) return NULL;
    m->u = 0.0; m->y = 0.0; m->tau = 0.5; m->K = 1.0;     /* defaults match modelDescription start values */
    return m;
}

fmi2Status fmi2SetReal(fmi2Component c, const fmi2ValueReference vr[], size_t n,
                       const fmi2Real v[]) {
    Model* m = (Model*) c;
    for (size_t i = 0; i < n; ++i) {
        switch (vr[i]) {
            case 0: m->u = v[i];   break;
            case 2: m->tau = v[i]; break;
            case 3: m->K = v[i];   break;
            default: return fmi2Error;
        }
    }
    return fmi2OK;
}

fmi2Status fmi2GetReal(fmi2Component c, const fmi2ValueReference vr[], size_t n,
                       fmi2Real v[]) {
    Model* m = (Model*) c;
    for (size_t i = 0; i < n; ++i) {
        switch (vr[i]) {
            case 0: v[i] = m->u;   break;
            case 1: v[i] = m->y;   break;
            case 2: v[i] = m->tau; break;
            case 3: v[i] = m->K;   break;
            default: return fmi2Error;
        }
    }
    return fmi2OK;
}

fmi2Status fmi2DoStep(fmi2Component c, fmi2Real t, fmi2Real H,
                      fmi2Boolean noSetFMUStatePriorToCurrentPoint) {
    Model* m = (Model*) c;
    double a = exp(-H / m->tau);
    m->y = m->y * a + m->K * m->u * (1.0 - a);            /* exact solution for held input */
    return fmi2OK;
}
/* A complete FMU must implement all functions of the interface (setup, initialization,
   terminate, free, status queries, state get/set if declared, ...). */
```

This skeleton illustrates the data flow only. Real FMUs are usually generated by modeling tools or by FMU-building frameworks, and the full function table of the specification must be present for the FMU to load in an importer. A published set of **Reference FMUs** from the Modelica Association is a good starting point for compliant examples.

### SSP Fundamentals

SSP describes a **system** as an assembly of **components** connected through **connectors**, with parameterization separated from structure. The main file types are:

| File | Extension | Content |
| --- | --- | --- |
| **System Structure Description** | `.ssd` | System hierarchy, components, connectors, connections, inline parameter bindings, simulation information, units, annotations |
| **System Structure Parameter Values** | `.ssv` | A named set of parameter values, reusable and replaceable independent of the structure |
| **System Structure Parameter Mapping** | `.ssm` | Mapping rules from parameter-set entries to component parameters, optionally with linear transformations |
| **System Structure Signal Dictionary** | `.ssb` | Dictionary of signals with type, unit, and description, used to define consistent interfaces across components |
| **SSP archive** | `.ssp` | ZIP container with `SystemStructure.ssd` at the root, referenced FMUs and parameter files under `resources/`, and optional documentation |

The XML schemas use several namespaces, commonly abbreviated as `ssd` (structure), `ssc` (common types), `ssv` (parameter values), `ssm` (mapping), and `ssb` (signal dictionary). Namespace URIs include the SSP major version (for example `.../SSP1/...`), so tools must match the version they support.

#### Typical Archive Layout

```plaintext
MotorLoop.ssp                      (ZIP archive)
├── SystemStructure.ssd            (mandatory: structure and connections)
├── resources/
│   ├── MotorPlant.fmu             (component implementations)
│   ├── SpeedController.fmu
│   ├── plant_params.ssv           (parameter sets)
│   ├── mapping.ssm                (parameter mappings)
│   └── signals.ssb                (signal dictionary)
└── documentation/                 (optional)
```

#### Elements of the System Structure Description

| Element | Role |
| --- | --- |
| `ssd:System` | Container for one system; may contain subsystems (hierarchy) |
| `ssd:Elements` | Child components and subsystems |
| `ssd:Component` | A model instance: `name`, `type` (for example `application/x-fmu-sharedlibrary`), `source` (path inside the archive or URI), optional `implementation` (for example CoSimulation) |
| `ssd:Connectors` | Interface of a component or system, each with `name`, `kind` (`input`, `output`, `parameter`, `calculatedParameter`, `inout`), and a type element (`ssc:Real`, `ssc:Integer`, `ssc:Boolean`, `ssc:String`, `ssc:Enumeration`, ...) |
| `ssd:Connections` | List of `ssd:Connection` entries linking a start connector to an end connector (optionally with a linear transformation) |
| `ssd:ParameterBindings` | Parameter values attached to an element, inline or referencing an `.ssv` file, optionally with a mapping |
| `ssd:SimulationInformation` | Hints for the simulation, such as the preferred master algorithm or step sizes in an annotation |
| `ssd:DefaultExperiment` | Start and stop time of the experiment |
| `ssd:Units`, `ssd:Enumerations` | Shared unit and enumeration definitions |
| `ssd:Annotations` | Vendor-specific extensions, so tool-specific data can travel with the standard content |

Hierarchical systems allow a subsystem to present only selected connectors to the outside, encapsulating internal connections. This corresponds to modular, reusable subassemblies such as "drive unit" or "gripper".

#### Parameter Handling

- **Parameter bindings** attach values to a component or subsystem. They can come from an inline `ssv:ParameterSet` or from an external `.ssv` file.
- **Parameter sets** can be exchanged without touching the structure, which supports variants (for example the same line with different motor sizes) and calibration updates from measured data.
- **Parameter mappings** (`.ssm`) connect names and apply transformations when the parameter names or units in the set differ from those in the component:

$$p_{target}=a\,p_{source}+b$$

The same linear form is used for **connections between connectors with different units**, for example converting rad/s to rpm with $a=60/(2\pi)$ and $b=0$.

- **Priority and override rules** determine which parameter binding wins when several apply (for example, a binding on a parent system versus on the component). The exact precedence rules are defined in the specification, and importers should follow them.

### SSP in the Co-Simulation Workflow

```mermaid
flowchart TD
    A["Models in different tools: mechanics, drive, controller, logistics"] --> B["Export as FMUs with capability flags and dependencies"]
    B --> C["Compose system in an SSP-capable tool: components, connectors, connections, hierarchy"]
    C --> D["Attach parameter sets (SSV) and mappings (SSM); define units and signals"]
    D --> E["Package as .ssp archive"]
    E --> F["Import into a simulation tool or co-simulation engine"]
    F --> G["Resolve FMUs, check versions, units, and algebraic loops"]
    G --> H["Choose master algorithm and step sizes; run"]
    H --> I{"Results acceptable?"}
    I -->|"No"| J["Change parameter set, structure, or master settings"]
    J --> C
    I -->|"Yes"| K["Archive SSP + results for traceability; deploy to virtual commissioning, HIL, or digital twin"]
```

An SSP-capable importer typically performs these steps:

1. **Unpack** the archive and read `SystemStructure.ssd`.
2. **Load FMUs** and validate each against its declared version and interface type.
3. **Check connections**: connector types, units (apply transformations where specified), and causality (outputs to inputs).
4. **Apply parameter sets** and mappings, in the order defined by the standard.
5. **Analyze dependencies** from the FMUs' model structure to find algebraic loops and derive an evaluation order.
6. **Initialize** all components, solving coupled initial conditions where needed.
7. **Execute** with a chosen master algorithm, using the experiment defaults from the SSD unless overridden.

#### Interplay of FMI and SSP

| Aspect | FMI | SSP |
| --- | --- | --- |
| Scope | One simulation unit | A system of units |
| Describes | Variables, capabilities, dependencies, runtime API | Components, connections, hierarchy, parameter sets |
| Includes execution API | Yes (C functions) | No (description only) |
| Parameter source | Start values in `modelDescription.xml`, set through the API | Parameter sets and mappings applied by the importer |
| Unit handling | Declares units per variable | Declares units on connectors and converts across connections |
| Execution order, master algorithm | Not defined | Not defined (may be hinted via annotations) |

### Worked Example: Building and Scheduling an SSP System (Python)

This example writes a small `.ssp` archive with two components and a feedback connection, parses it, and derives an evaluation order from direct-feedthrough information. A cycle in which every component has direct feedthrough is reported as an algebraic loop. The FMU placeholders are empty bytes because only the structure is analyzed.

```python
import zipfile
import xml.etree.ElementTree as ET
from graphlib import TopologicalSorter, CycleError

SSD = """<?xml version="1.0" encoding="UTF-8"?>
<ssd:SystemStructureDescription
    xmlns:ssc="http://ssp-standard.org/SSP1/SystemStructureCommon"
    xmlns:ssd="http://ssp-standard.org/SSP1/SystemStructureDescription"
    xmlns:ssv="http://ssp-standard.org/SSP1/SystemStructureParameterValues"
    name="MotorLoop" version="1.0">
  <ssd:System name="MotorLoop">
    <ssd:Elements>
      <ssd:Component name="plant" type="application/x-fmu-sharedlibrary"
                     source="resources/MotorPlant.fmu">
        <ssd:Connectors>
          <ssd:Connector name="voltage" kind="input"><ssc:Real/></ssd:Connector>
          <ssd:Connector name="speed" kind="output"><ssc:Real/></ssd:Connector>
        </ssd:Connectors>
        <ssd:ParameterBindings>
          <ssd:ParameterBinding>
            <ssd:ParameterValues>
              <ssv:ParameterSet version="1.0" name="plantParams">
                <ssv:Parameters>
                  <ssv:Parameter name="J"><ssv:Real value="0.02"/></ssv:Parameter>
                </ssv:Parameters>
              </ssv:ParameterSet>
            </ssd:ParameterValues>
          </ssd:ParameterBinding>
        </ssd:ParameterBindings>
      </ssd:Component>
      <ssd:Component name="controller" type="application/x-fmu-sharedlibrary"
                     source="resources/SpeedController.fmu">
        <ssd:Connectors>
          <ssd:Connector name="measurement" kind="input"><ssc:Real/></ssd:Connector>
          <ssd:Connector name="command" kind="output"><ssc:Real/></ssd:Connector>
        </ssd:Connectors>
      </ssd:Component>
    </ssd:Elements>
    <ssd:Connections>
      <ssd:Connection startElement="plant" startConnector="speed"
                      endElement="controller" endConnector="measurement"/>
      <ssd:Connection startElement="controller" startConnector="command"
                      endElement="plant" endConnector="voltage"/>
    </ssd:Connections>
  </ssd:System>
</ssd:SystemStructureDescription>
"""

NS = {"ssd": "http://ssp-standard.org/SSP1/SystemStructureDescription"}

def build_ssp(path):
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("SystemStructure.ssd", SSD)
        z.writestr("resources/MotorPlant.fmu", b"")          # placeholders
        z.writestr("resources/SpeedController.fmu", b"")

def evaluation_order(ssp_path, has_feedthrough):
    """Order components so that every component with direct feedthrough runs after
    its suppliers. Connections into components WITHOUT direct feedthrough do not
    create an ordering constraint (their outputs depend only on states)."""
    with zipfile.ZipFile(ssp_path) as z:
        root = ET.fromstring(z.read("SystemStructure.ssd"))
    comps = [c.get("name") for c in root.iterfind(".//ssd:Component", NS)]
    preds = {c: set() for c in comps}
    for conn in root.iterfind(".//ssd:Connection", NS):
        src, dst = conn.get("startElement"), conn.get("endElement")
        if has_feedthrough.get(dst, True):
            preds[dst].add(src)
    try:
        return list(TopologicalSorter(preds).static_order())
    except CycleError as err:
        raise RuntimeError(f"algebraic loop among components: {err.args[1]}") from err

build_ssp("MotorLoop.ssp")
print("order (plant has no feedthrough):",
      evaluation_order("MotorLoop.ssp", {"plant": False, "controller": True}))
try:
    evaluation_order("MotorLoop.ssp", {"plant": True, "controller": True})
except RuntimeError as e:
    print("with feedthrough on both:", e)
```

**Output**

With the plant declared free of direct feedthrough (as in the Example 1 description), the script is expected to print an order with `plant` before `controller`: the plant outputs are computed first, and the controller uses them. When both components are declared with direct feedthrough, the feedback connection forms an algebraic loop and the script raises an error listing the cycle. In a real importer the loop would be resolved by iteration on the interface, by inserting a documented delay, or by merging the two models. The exact order of the cycle nodes in the message may differ.

### Unit Handling and Type Compatibility

- Each FMU variable carries a unit (an SI base-unit decomposition with factor and offset). SSP connectors carry units too, so importers can detect mismatches such as K versus degC and apply **linear transformations** (factor and offset) on connections.
- Connection type compatibility rules apply: Real to Real, Integer to Integer, and so on. Cross-type connections (for example Integer to Real) are tool-dependent unless explicitly allowed by the specification version.
- Variability should be respected: a `discrete` output connected to a `continuous` input is permitted, but the master must treat the signal as piecewise constant and not extrapolate across jumps.

### Tools and Libraries

| Tool / Library | Role | Notes |
| --- | --- | --- |
| **FMPy** | Python library for reading, validating, and simulating FMUs; includes a GUI and a basic master | Good for scripting and testing |
| **FMI Library (FMIL)** | C library for importing FMUs | Used as a basis in several tools |
| **OMSimulator** | OpenModelica-based library and CLI for composing, simulating, and exporting FMU systems | Supports SSP; version coverage depends on release |
| **OpenModelica, Dymola, Wolfram SystemModeler, and other Modelica tools** | Export and import of FMUs | Support differs between FMI versions and interface types |
| **Simulink and other block-diagram environments** | FMU export and import | Capabilities depend on version and toolboxes |
| **Co-simulation orchestrators** (for example Maestro, libcosim) | FMI-based master engines | Differ in supported algorithms and FMI versions |
| **Reference FMUs** | Modelica Association examples for FMI 1.0/2.0/3.0 | Useful for conformance testing |
| **FMI/SSP validators and cross-check resources** | Check XML against schema, test import and export combinations | Tool support matrices are published by the community |

Tool capabilities, supported standard versions, and licenses change frequently, so consult each tool's current documentation.

### Verification and Quality Assurance

| Check | Method |
| --- | --- |
| **Schema validation** | Validate `modelDescription.xml` and `.ssd/.ssv/.ssm` files against the official XSDs |
| **Conformance and cross-check** | Import FMUs from multiple exporting tools and compare results against reference trajectories |
| **Capability audit** | Verify that declared flags (state get/set, variable step, derivatives) are actually honored by calling the corresponding functions |
| **Dependency review** | Check that declared output dependencies match the real equations. Over-declared dependencies create spurious loops, and under-declared ones hide real loops and cause wrong ordering. |
| **Unit and range checks** | Confirm consistent units across connections and that values remain within `min`/`max` |
| **Initialization consistency** | Compare initial outputs across tools, since inconsistent initialization causes startup transients |
| **Convergence and monolithic comparison** | Refine communication steps and compare with a single-solver reference where possible |
| **Reproducibility** | Record tool versions, FMU checksums, parameter sets, step sizes, and master settings with the results |

### FMI and SSP in CPS and Industry 4.0 Practice

| Scenario | How FMI and SSP are used |
| --- | --- |
| **Virtual commissioning** | Plant FMUs (conveyors, robots, drives) are connected to controller FMUs or PLC emulation through an SSP system definition. Variants such as different line layouts are separate parameter sets or separate SSD files. |
| **HIL / SIL** | A controller or ECU runs as source-code FMU on a real-time target (possibly through Scheduled Execution or a layered standard). Because real hardware cannot roll back, only non-iterative coupling is possible at those interfaces. |
| **Digital twin** | A twin's configuration is stored as an SSP archive. Updated parameters from measurements are applied as a new `.ssv` without editing the structure. [Inference] Linking such archives to asset-description frameworks (for example an Asset Administration Shell) is a plausible integration pattern, but it depends on the specific platform. |
| **Supplier integration** | Suppliers deliver binary FMUs plus documentation. The integrator wires them in an SSP and controls parameterization without access to model internals. |
| **Distributed or cloud execution** | FMUs are wrapped as services, with the SSP serving as the deployment descriptor. Network latency and synchronization must then be modeled explicitly. |
| **Traceability and certification** | A complete SSP with fixed FMU versions, parameter sets, and results supports repeatable simulation evidence. |

Cyber-physical considerations:

- **Sample times** of discrete controllers define natural communication points. FMI 3.0 clocks allow declaring them in the interface.
- **Real-time determinism** requires fixed-step execution and bounded runtime per step. FMUs with unbounded iterations or dynamic memory allocation may be unsuitable.
- **Security**: FMUs execute native code. Integrity checks (checksums, signatures through the surrounding toolchain), sandboxing, and trusted sources are advisable in industrial settings.
- **IP protection**: FMI does not standardize encryption of model content, so protection mechanisms are tool-specific and not interoperable by default.

### Common Pitfalls

- **Assuming a feature is supported because the standard defines it**: always inspect capability flags (state get/set, variable step size, directional derivatives) and the importing tool's own support matrix.
- **Missing or pessimistic dependency declarations**, which produce false algebraic-loop reports or hide real loops.
- **Iterative coupling with FMUs that cannot save and restore state**, causing states to be advanced multiple times.
- **Ignoring non-OK status codes** such as `fmi2Discard` or `fmi2Error`.
- **Setting parameters at the wrong time**: `fixed` parameters can only be set before initialization ends, `tunable` ones only at permitted points.
- **Platform mismatch**: the FMU lacks a binary for the target OS or CPU architecture (including new Arm platforms), or system libraries are missing.
- **Reusing FMU instances incorrectly** when `canBeInstantiatedOnlyOncePerProcess` is true.
- **Unit and scaling errors** across connections, especially degrees versus radians and rpm versus rad/s, when connector units are not checked.
- **Inconsistent initialization** across FMUs, resulting in startup spikes interpreted as dynamics.
- **Treating FMI 2.0 and FMI 3.0 FMUs as interchangeable**: function names, data types, and initialization sequences differ, and mixed-version systems need tool support.
- **Confusing step-size roles**: `DefaultExperiment/stepSize` is a hint, not a guarantee, and the master decides the actual communication step.
- **Storing absolute file paths** in SSD `source` attributes, which breaks portability. Use paths relative to the archive.
- **Encoding stochastic behavior without seeds**, which makes runs irreproducible.

**Conclusion**

FMI and SSP together provide the interoperability layer of modern co-simulation. FMI makes a model a portable, self-describing unit with a standardized runtime interface, capability declarations, and dependency information. SSP makes a *system* of such units a portable, tool-neutral artifact with explicit connections, hierarchy, units, and parameter sets. For CPS and Industry 4.0 work, this combination enables virtual commissioning, HIL testing, supplier model integration, and parameter-driven digital twins. Reliable use depends on:

- **Accurate FMU metadata**: causality, variability, units, dependencies, and honest capability flags.
- **Version awareness**: FMI 2.0 versus 3.0 differences, SSP version compatibility, and the actual feature coverage of each tool.
- **Careful master selection**: the standards define the interfaces, while accuracy and stability depend on the coupling algorithm and step-size strategy.
- **Verification**: schema validation, conformance tests, loop analysis, and convergence studies before simulation results support design or operational decisions.
- **Security and traceability**: trusted FMU sources, sandboxing, and archived SSP packages with fixed versions and parameter sets.

**Related Topics**

- Co-simulation master algorithms: Jacobi, Gauss-Seidel, iterative coupling, adaptive step control
- FMI 3.0 clocks, event mode, early return, and intermediate update in depth
- Scheduled Execution for real-time and multicore FMUs
- FMI Layered Standards for bus and network communication
- SSP 2.0 features and alignment with FMI 3.0 terminals and arrays
- SSP parameter sets, mappings, and variant management
- Writing FMUs: Modelica and Simulink export, C implementation, and Reference FMUs
- Source-code FMUs and embedded deployment (relation to eFMI)
- FMU security, sandboxing, and intellectual-property protection
- Model Exchange integration: event handling, state events, and importer solvers
- Algebraic loops and direct feedthrough analysis across FMU networks
- Virtual commissioning workflows with PLC emulation and OPC UA
- HIL and SIL testing with FMUs
- Digital twin parameter updating and configuration management with SSP
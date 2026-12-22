## Code Generation from Models


### Introduction

**Code generation from models** is the automated translation of a high-level, structured description of a system (the *model*) into executable or compilable source code, configuration, or documentation. The model is the primary engineering artifact, and the generated code is a derived artifact. This is the core activity of **Model-Driven Engineering (MDE)** and **Model-Based Design (MBD)**.

Robotics motivates generation for several reasons:

- **Boilerplate volume.** Middleware glue (message types, serializers, node skeletons, launch files, parameter handling) is repetitive and error-prone when hand-written.
- **Multi-target deployment.** One platform-independent model can be compiled for a PC running ROS 2, a real-time Linux controller, a microcontroller, or a PLC.
- **Safety and certification.** Generated code from a verified model can be traced, analyzed, and tested in a more uniform way than ad hoc code, which supports standards-driven processes.
- **Performance.** Symbolic and solver code generators can emit specialized, allocation-free code for rigid-body dynamics, Jacobians, and model predictive control that general-purpose libraries cannot match at small sizes.
- **Consistency.** Interfaces defined once in a schema stay synchronized across languages and processes.

**Key Points**

- A generator is a compiler: it has an input language (the model), a semantic analysis phase, and an output language. It deserves the same engineering discipline (tests, versioning, error messages) as any compiler.
- Generated code is only as trustworthy as the model, the generator, and the target build and runtime. Each of the three needs its own verification.
- Separating generated from hand-written code, and never editing generated files by hand, is the most important structural practice.
- Qualification, determinism, and traceability requirements depend on the applicable safety standard and the safety integrity level. [Unverified] Specific commercial generators and versions differ in which certification credit they provide, so check vendor documentation.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Model** | An abstraction of a system expressed in a language with defined structure and semantics |
| **Metamodel** | A model that defines the concepts, attributes, and relationships allowed in models of a language (the grammar of a modeling language) |
| **Domain-specific language (DSL)** | A language restricted to one problem domain; often the concrete syntax of a model |
| **Model-to-text (M2T)** | Transformation that emits text (source code, XML, documentation) from a model |
| **Model-to-model (M2M)** | Transformation from one model to another, such as platform-independent to platform-specific |
| **Platform-independent model (PIM)** | Describes functionality without target details |
| **Platform-specific model (PSM)** | A PIM refined with target details (middleware, OS, hardware) |
| **Template** | Text with placeholders and control logic, filled from model data |
| **Round-trip engineering** | Keeping model and code synchronized in both directions (rarely practical beyond limited cases) |
| **Software-in-the-loop (SIL)** | Executing generated code on a host machine against a simulated plant |
| **Processor-in-the-loop (PIL)** | Executing generated code on the target processor against a simulated plant |
| **Hardware-in-the-loop (HIL)** | Executing generated code on target hardware connected to real-time plant simulation or real I/O |

---

### Where Generation Appears in a Robotics Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" font-family="sans-serif" font-size="13">
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">Model-to-Code Pipeline (svg_diagram)</text>
<rect x="20" y="45" width="140" height="70" fill="#e8f0fe" stroke="#3c5a99" />
<text x="90" y="72" text-anchor="middle" font-weight="bold">Models</text>
<text x="90" y="92" text-anchor="middle">YAML, DSL, IDL,</text>
<text x="90" y="108" text-anchor="middle">block diagrams</text>
<rect x="200" y="45" width="140" height="70" fill="#e6f4ea" stroke="#2e7d32" />
<text x="270" y="72" text-anchor="middle" font-weight="bold">Parse and Validate</text>
<text x="270" y="92" text-anchor="middle">schema, types,</text>
<text x="270" y="108" text-anchor="middle">semantic rules</text>
<rect x="380" y="45" width="140" height="70" fill="#fff4e5" stroke="#b26a00" />
<text x="450" y="72" text-anchor="middle" font-weight="bold">Transform</text>
<text x="450" y="92" text-anchor="middle">M2M refinement,</text>
<text x="450" y="108" text-anchor="middle">optimization</text>
<rect x="560" y="45" width="120" height="70" fill="#fde7f3" stroke="#a02060" />
<text x="620" y="72" text-anchor="middle" font-weight="bold">Emit</text>
<text x="620" y="92" text-anchor="middle">templates or</text>
<text x="620" y="108" text-anchor="middle">code builders</text>
<line x1="160" y1="80" x2="200" y2="80" stroke="#333" stroke-width="2" />
<line x1="340" y1="80" x2="380" y2="80" stroke="#333" stroke-width="2" />
<line x1="520" y1="80" x2="560" y2="80" stroke="#333" stroke-width="2" />
<rect x="20" y="170" width="660" height="60" fill="#f1f1f1" stroke="#555" />
<text x="350" y="195" text-anchor="middle" font-weight="bold">Generated Artifacts</text>
<text x="350" y="215" text-anchor="middle">C/C++/Rust/Python sources, headers, launch files, configs, docs, test stubs</text>
<line x1="620" y1="115" x2="620" y2="170" stroke="#333" stroke-width="2" />
<rect x="20" y="270" width="660" height="60" fill="#e8f0fe" stroke="#3c5a99" />
<text x="350" y="295" text-anchor="middle" font-weight="bold">Verification (every stage)</text>
<text x="350" y="315" text-anchor="middle">model checks, golden files, back-to-back SIL/PIL/HIL, static analysis, coverage</text>
<line x1="350" y1="230" x2="350" y2="270" stroke="#333" stroke-width="2" />
</svg>

| Layer | Input model | Typical generated output |
| --- | --- | --- |
| **Message and interface definitions** | `.msg`, `.srv`, `.action`, DDS IDL, protobuf, FlatBuffers | Typed structs, serializers, language bindings, type support |
| **Robot description** | Xacro/URDF, SDF, kinematic parameter files | Expanded URDF, kinematics and dynamics code, collision models |
| **Component and architecture models** | SmartMDSD, RobotML, Papyrus for Robotics, custom YAML | Node skeletons, launch files, deployment descriptors, parameter code |
| **Behavior models** | State machines (SCXML, Stateflow, UML), behavior-tree descriptions | Switch-based or table-driven state machine code |
| **Control models** | Block diagrams (Simulink-style, SCADE, Modelica) | Fixed-step C code, FMUs, multi-rate schedulers |
| **Math and dynamics** | Symbolic expressions, computational graphs | Specialized C/C++ functions for Jacobians, dynamics, cost functions |
| **Optimization and MPC** | Problem formulations (CasADi, acados, CVXGEN-style) | Static-memory solver code |
| **PLC logic** | IEC 61131-3 or PLCopen XML models | Controller project files |
| **Formal models** | RoboChart/CSP, timed automata | Verified skeletons, monitors, test oracles |

---

### Taxonomy of Generation Techniques

| Technique | How it works | Strengths | Weaknesses | Typical tools |
| --- | --- | --- | --- | --- |
| **Template-based (M2T)** | Text templates with placeholders and loops filled from a model | Easy to learn, output looks like the target code | Weak static guarantees that output is syntactically valid | Jinja2, Mustache, StringTemplate, Acceleo, Xtend, T4 |
| **Visitor-based or programmatic** | Code walks the model and appends strings or builds an output AST | Full language power in the generator | Output structure hidden inside generator code | Hand-written generators in Python/Java/C++ |
| **Code-model (AST) builder** | Generator builds a typed syntax tree and pretty-prints it | Guarantees well-formed output, supports transformations | More effort per output construct | libclang-based emitters, JavaPoet-style APIs, Rust `syn`/`quote` |
| **Symbolic expression generation** | Computer algebra produces expressions, then a printer emits code | Simplification, common subexpression elimination, derivatives | Large expressions can bloat code or hurt numerics | SymPy, SymForce, CasADi, CppAD CodeGen |
| **Block-diagram compilation** | Graph of blocks is sorted into an execution order and scheduled | Matches how control engineers think | Proprietary semantics, tool lock-in | Simulink Coder/Embedded Coder, SCADE, Scilab/Xcos |
| **Solver code generation** | A problem structure is fixed and a specialized solver is emitted | No dynamic memory, tight loops, predictable timing | Problem dimensions fixed at generation time | acados, CVXGEN, FORCESPRO, OSQP code generation |
| **Interface compilers (IDL)** | Compiler reads schemas and generates bindings for many languages | Cross-language consistency | Schema evolution rules must be managed | `rosidl`, `protoc`, `flatc`, DDS IDL compilers |
| **Metaprogramming in the host language** | Macros, templates, `constexpr`, procedural macros generate code at compile time | No separate toolchain step | Hard-to-read errors, limited to host language | C++ templates, Rust macros |

---

### Generator Architecture

```mermaid
flowchart TD
    SRC[Model source files] --> PARSE[Parse to abstract syntax]
    PARSE --> RESOLVE[Resolve references and types]
    RESOLVE --> VALIDATE{Validate constraints}
    VALIDATE -->|errors| DIAG[Diagnostics with file and line]
    VALIDATE -->|ok| M2M[Model-to-model transformations]
    M2M --> OPT[Optimization: CSE, constant folding, scheduling]
    OPT --> EMIT[Emit code via templates or AST printer]
    EMIT --> FMT[Format and add provenance header]
    FMT --> OUT[Generated sources]
    OUT --> BUILD[Compiler and linker]
    BUILD --> TEST[Golden-file, SIL, PIL, HIL tests]
```

**Stage responsibilities**

1. **Parsing** converts the textual or graphical model into an in-memory structure, typically a tree or graph.
2. **Reference resolution** links names to objects (a port name to a component, a type name to a definition).
3. **Validation** enforces rules the syntax cannot, such as unique names, acyclic dependencies, unit consistency, bounded sizes, and legal state-machine structure. Errors reference the model location, not the generated code.
4. **Transformation** refines the model toward the target (adding middleware details, computing execution order, flattening hierarchy).
5. **Optimization** applies model-level or expression-level improvements (common subexpression elimination, constant propagation, dead-signal removal).
6. **Emission** produces text. Provenance information (model path, model hash, generator version) is embedded.
7. **Formatting** applies a code formatter so diffs are stable and reviewable.

Make generators **deterministic**: the same model and generator version must produce byte-identical output. Sort collections that come from unordered containers, avoid embedding timestamps, and avoid absolute paths.

---

### Worked Example: Template-Based Component Generator

This example generates a C++ base class and parameter struct from a YAML component model.

#### Model

```yaml
# models/joint_limiter.yaml
component: JointLimiter
period_ms: 10
parameters:
  - {name: max_velocity, type: double, default: 1.5}
  - {name: max_accel,    type: double, default: 4.0}
inputs:
  - {name: cmd_velocity, type: double}
outputs:
  - {name: limited_velocity, type: double}
```

#### Generator

```python
#!/usr/bin/env python3
"""Generate a C++ component base class from a YAML model."""
import argparse
import hashlib
import sys
from pathlib import Path

import yaml
from jinja2 import Environment, FileSystemLoader, StrictUndefined

CPP_TYPES = {"double": "double", "float": "float", "int32": "std::int32_t", "bool": "bool"}

def validate(model: dict) -> list[str]:
    errors = []
    if not model.get("component", "").isidentifier():
        errors.append("component must be a valid identifier")
    if not isinstance(model.get("period_ms"), int) or model["period_ms"] <= 0:
        errors.append("period_ms must be a positive integer")
    seen = set()
    for section in ("parameters", "inputs", "outputs"):
        for f in model.get(section, []):
            if f["type"] not in CPP_TYPES:
                errors.append(f"{section}.{f['name']}: unsupported type {f['type']}")
            if f["name"] in seen:
                errors.append(f"duplicate field name: {f['name']}")
            seen.add(f["name"])
    return errors

def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--model", required=True, type=Path)
    ap.add_argument("--templates", required=True, type=Path)
    ap.add_argument("--out", required=True, type=Path)
    args = ap.parse_args()

    raw = args.model.read_bytes()
    model = yaml.safe_load(raw)

    errors = validate(model)
    if errors:
        for e in errors:
            print(f"{args.model}: error: {e}", file=sys.stderr)
        return 1

    env = Environment(
        loader=FileSystemLoader(args.templates),
        undefined=StrictUndefined,          # a missing variable is an error, not an empty string
        trim_blocks=True, lstrip_blocks=True,
        keep_trailing_newline=True,
    )
    text = env.get_template("component_base.hpp.j2").render(
        c=model,
        types=CPP_TYPES,
        source=args.model.name,
        model_sha256=hashlib.sha256(raw).hexdigest()[:12],
    )
    args.out.mkdir(parents=True, exist_ok=True)
    (args.out / f"{model['component'].lower()}_base.hpp").write_text(text)
    return 0

if __name__ == "__main__":
    sys.exit(main())
```

#### Template

```jinja
// GENERATED FILE. DO NOT EDIT.
// Source: {{ source }} (sha256 {{ model_sha256 }})
#pragma once
#include <cstdint>

namespace gen {

struct {{ c.component }}Params {
{% for p in c.parameters %}
  {{ types[p.type] }} {{ p.name }}{ {{ p.default }} };
{% endfor %}
};

struct {{ c.component }}Inputs {
{% for f in c.inputs %}
  {{ types[f.type] }} {{ f.name }}{};
{% endfor %}
};

struct {{ c.component }}Outputs {
{% for f in c.outputs %}
  {{ types[f.type] }} {{ f.name }}{};
{% endfor %}
};

class {{ c.component }}Base {
 public:
  using Params  = {{ c.component }}Params;
  using Inputs  = {{ c.component }}Inputs;
  using Outputs = {{ c.component }}Outputs;

  static constexpr int kPeriodMs = {{ c.period_ms }};

  virtual ~{{ c.component }}Base() = default;
  virtual void step(const Inputs& in, Outputs& out) = 0;

  Params params;
};

}  // namespace gen
```

#### Hand-Written Derived Class (the Generation Gap Pattern)

```cpp
#include <algorithm>
#include "joint_limiter_base.hpp"

class JointLimiter final : public gen::JointLimiterBase {
 public:
  void step(const Inputs& in, Outputs& out) override {
    out.limited_velocity =
        std::clamp(in.cmd_velocity, -params.max_velocity, params.max_velocity);
  }
};
```

**Design notes**

- `StrictUndefined` makes template mistakes fail loudly.
- Struct members use `{}` initialization, so no field is ever uninitialized.
- The **generation gap pattern** places generated code in a base class and hand-written logic in a derived class. Regeneration never overwrites custom code, and the interface contract is enforced by the compiler (a changed model breaks the derived class at compile time, which is the desired outcome).
- An alternative to inheritance is **protected regions**, comments that mark hand-edited sections that the generator preserves. This approach is fragile (merge conflicts, silently lost edits) and is generally less preferred.

#### Build Integration (CMake)

```cmake
find_package(Python3 REQUIRED COMPONENTS Interpreter)

set(GEN_DIR ${CMAKE_CURRENT_BINARY_DIR}/gen)
set(MODEL   ${CMAKE_CURRENT_SOURCE_DIR}/models/joint_limiter.yaml)

add_custom_command(
  OUTPUT  ${GEN_DIR}/jointlimiter_base.hpp
  COMMAND ${Python3_EXECUTABLE} ${CMAKE_SOURCE_DIR}/tools/gen.py
          --model ${MODEL}
          --templates ${CMAKE_SOURCE_DIR}/tools/templates
          --out ${GEN_DIR}
  DEPENDS ${MODEL}
          ${CMAKE_SOURCE_DIR}/tools/gen.py
          ${CMAKE_SOURCE_DIR}/tools/templates/component_base.hpp.j2
  COMMENT "Generating JointLimiter base class"
  VERBATIM)

add_library(joint_limiter INTERFACE ${GEN_DIR}/jointlimiter_base.hpp)
target_include_directories(joint_limiter INTERFACE ${GEN_DIR})
```

Declaring the model, the generator script, and the templates as `DEPENDS` makes the build regenerate exactly when any of them changes. Generated files belong in the build directory, not the source tree.

---

### Worked Example: Symbolic Code Generation

Kinematics, dynamics, and cost-function derivatives are often long, algebraic expressions. Writing them by hand is error-prone, and differentiating them by hand is worse. A symbolic generator derives and emits them from a single definition.

Consider the forward kinematics of a planar two-link arm:

$$x = l_1\cos q_1 + l_2\cos(q_1+q_2),\qquad y = l_1\sin q_1 + l_2\sin(q_1+q_2)$$

with Jacobian $J = \partial (x,y)/\partial (q_1,q_2)$.

```python
import sympy as sp

q1, q2, l1, l2 = sp.symbols("q1 q2 l1 l2", real=True)
fk = sp.Matrix([
    l1 * sp.cos(q1) + l2 * sp.cos(q1 + q2),
    l1 * sp.sin(q1) + l2 * sp.sin(q1 + q2),
])
J = fk.jacobian([q1, q2])

# Common subexpression elimination removes repeated trig evaluations
replacements, (J_reduced,) = sp.cse(J)

lines = ["void planar_jacobian(double q1, double q2, double l1, double l2, double J[4]) {"]
for sym, expr in replacements:
    lines.append(f"  const double {sym} = {sp.ccode(expr)};")
for i in range(2):
    for j in range(2):
        lines.append(f"  J[{2 * i + j}] = {sp.ccode(J_reduced[i, j])};   /* row-major */")
lines.append("}")
print("\n".join(lines))
```

**Output** (illustrative; temporary names and ordering vary with the SymPy version)

```c
void planar_jacobian(double q1, double q2, double l1, double l2, double J[4]) {
  const double x0 = sin(q1 + q2);
  const double x1 = l2*x0;
  const double x2 = cos(q1 + q2);
  const double x3 = l2*x2;
  J[0] = -l1*sin(q1) - x1;   /* row-major */
  J[1] = -x1;                /* row-major */
  J[2] = l1*cos(q1) + x3;    /* row-major */
  J[3] = x3;                 /* row-major */
}
```

**Properties of this approach**

| Property | Consequence |
| --- | --- |
| Single source of truth | The Jacobian is derived from the kinematics, so the two cannot drift apart |
| Common subexpression elimination | Reduces redundant evaluation of `sin(q1 + q2)` and similar terms |
| No dynamic allocation | The generated function uses only stack scalars and a caller-provided array |
| Output-by-pointer convention | Avoids heap-allocated return values in real-time code |
| Testable against finite differences | A numerical check catches symbolic mistakes and printing bugs |

**Caveats**

- Symbolic expressions can **grow exponentially** for deep kinematic chains or full-body dynamics. Practical tools use algorithms that avoid expression swell (recursive rigid-body algorithms, expression graphs with sharing, or automatic differentiation on a computational graph) instead of expanding closed-form formulas.
- Simplification is not always numerically beneficial. An algebraically equivalent form can be less stable (for example, dividing by a quantity that approaches zero near a singularity). Test generated code near singular configurations.
- Libraries such as SymForce, CasADi (`Function.generate`), and CppAD CodeGen target this workflow with different trade-offs. Their APIs and generated-code conventions are version-dependent, so consult the installed version's documentation.

---

### Block-Diagram and Control Code Generation

Block-diagram tools (Simulink Coder and Embedded Coder, SCADE, and open-source alternatives) compile a signal-flow model into code with a conventional structure:

| Generated element | Role |
| --- | --- |
| **State structure** | Holds all discrete states (integrators, delays, filters) |
| **Input and output structures** | Typed ports of the model |
| **`initialize` function** | Sets initial states and constants |
| **`step` function** | Computes outputs and updates states for one sample period |
| **Parameters structure** | Tunable constants |
| **Scheduler or rate groups** | Calls `step` functions at base and sub-rates |

#### Generated Code Shape (Hand-Written Equivalent of a Discrete PID)

```c
#include <stdbool.h>

typedef struct { double integ; double prev_meas; bool first; } Pid_State;
typedef struct { double setpoint; double measurement; } Pid_In;
typedef struct { double command; } Pid_Out;

enum { Kp_idx = 0 };
static const double Kp = 2.0, Ki = 0.8, Kd = 0.05;
static const double Ts = 0.001;                       /* sample time, seconds */
static const double U_MIN = -10.0, U_MAX = 10.0;

void Pid_initialize(Pid_State *s) {
    s->integ = 0.0; s->prev_meas = 0.0; s->first = true;
}

void Pid_step(Pid_State *s, const Pid_In *u, Pid_Out *y) {
    const double e = u->setpoint - u->measurement;
    const double d_meas = s->first ? 0.0 : (u->measurement - s->prev_meas) / Ts;

    double v = Kp * e + s->integ - Kd * d_meas;       /* derivative on measurement */
    double out = v < U_MIN ? U_MIN : (v > U_MAX ? U_MAX : v);

    /* conditional integration: freeze the integrator while saturated and driving further in */
    if (!((out != v) && ((v > U_MAX && e > 0.0) || (v < U_MIN && e < 0.0)))) {
        s->integ += Ki * Ts * e;
    }
    s->prev_meas = u->measurement;
    s->first = false;
    y->command = out;
}
```

The discrete form uses backward-difference approximations:

$$u_k = K_p e_k + K_i T_s \sum_{j\le k} e_j - K_d \frac{y_k - y_{k-1}}{T_s}$$

where $T_s$ is the sample time and the derivative acts on the measurement $y$ to avoid derivative kick on setpoint steps.

**Semantics decisions a generator must fix and document**

| Decision | Examples |
| --- | --- |
| **Execution order** | Topological sort of blocks, with algebraic loops detected and rejected or broken with delays |
| **Sample times** | Base rate and sub-rates; the sub-rate ratio $N = T_{\text{slow}} / T_{\text{base}}$ should be an integer |
| **Solver** | Fixed-step only for embedded targets; continuous states are discretized with a chosen method (forward Euler, Runge-Kutta) |
| **Numeric types** | `float`, `double`, or fixed-point with scaling, with rules for overflow and saturation |
| **Initialization** | Which states persist and which reset |
| **Reentrancy** | State passed through a pointer (reentrant) versus static globals (non-reentrant) |
| **Interface style** | Structs passed by pointer, or global variables |

#### Multi-Rate Scheduling

When subsystems run at different rates, a cooperative scheduler can be generated from a counter:

```c
static unsigned tick = 0;

void base_rate_task(void) {            /* called every T_base by a timer or RTOS task */
    fast_step();                       /* runs every tick */
    if ((tick % 10U) == 0U) slow_step();   /* sub-rate with N = 10 */
    tick++;
}
```

Whether sub-rate work runs inside the base-rate interrupt or in separate preemptible tasks is a design choice. Running long sub-rate computations inside the base-rate context can cause **overruns**, in which a step has not finished before the next tick, so worst-case execution time analysis should accompany generation.

#### State Machine Generation

A state-machine model reduces to a transition table. The generator decides the run-to-completion semantics, event priority, and defensive handling:

| From | Event or guard | To | Action |
| --- | --- | --- | --- |
| `Open` | `close_cmd` | `Closing` | `valve_close := 1` |
| `Closing` | `force > grip_force` | `Closed` | `valve_close := 0` |
| `Closing` | `timeout` | `Fault` | `raise_fault` |
| `Closed` | `open_cmd` | `Open` | `valve_open := 1` |
| `Fault` | `reset` | `Open` | `clear_fault` |

```c
typedef enum { ST_OPEN, ST_CLOSING, ST_CLOSED, ST_FAULT } GripperState;

void Gripper_step(Gripper *g, const GripperIn *in) {
    switch (g->state) {
    case ST_OPEN:
        if (in->close_cmd) { g->out.valve_close = true; g->t = 0; g->state = ST_CLOSING; }
        break;
    case ST_CLOSING:
        g->t += GRIPPER_TS;
        if (in->force > g->p.grip_force) { g->out.valve_close = false; g->state = ST_CLOSED; }
        else if (g->t > g->p.close_timeout) { g->out.fault = true; g->state = ST_FAULT; }
        break;
    case ST_CLOSED:
        if (in->open_cmd) { g->out.valve_open = true; g->state = ST_OPEN; }
        break;
    case ST_FAULT:
        if (in->reset) { g->out.fault = false; g->state = ST_OPEN; }
        break;
    default:                                /* defensive: undefined state value */
        g->out.fault = true; g->state = ST_FAULT;
        break;
    }
}
```

Generators typically add the `default` branch, detect unreachable states and nondeterministic overlapping guards at generation time, and may emit a state-coverage report.

---

### Solver Code Generation for MPC and Optimization

A model predictive controller solves, at every sample, an optimal control problem of the form

$$\min_{x,u}\; \sum_{k=0}^{N-1}\left(\lVert x_k - x_k^{\text{ref}}\rVert_Q^2 + \lVert u_k\rVert_R^2\right) + \lVert x_N - x_N^{\text{ref}}\rVert_P^2$$



$$\text{subject to}\quad x_{k+1} = f(x_k, u_k),\quad x_0 = \hat{x},\quad u_{\min} \le u_k \le u_{\max}$$

Because the horizon length $N$, state dimension $n_x$, and input dimension $n_u$ are fixed for a given controller, the number of decision variables is fixed at $N(n_x + n_u) + n_x$, and a generator can emit a solver specialized to that structure:

| Benefit | Mechanism |
| --- | --- |
| No dynamic allocation | All workspace sizes are compile-time constants |
| Tight loops | Dimensions known at compile time allow unrolling and vectorization |
| Predictable timing | Bounded iteration counts (for example a fixed number of real-time-iteration SQP steps) |
| Exploits structure | Banded or block-banded matrices from the time-stage structure are factored with specialized linear algebra |
| Embedded deployment | Output is plain C with few dependencies |

Typical workflow:

1. Define dynamics symbolically (for example with CasADi) and cost weights.
2. Choose solver options (integrator type, QP solver, horizon, number of shooting nodes).
3. Run the generator to produce C code and a build file.
4. Wrap the solver in a thin interface (`set_initial_state`, `set_reference`, `solve`, `get_control`).
5. Test in simulation, then profile worst-case solve time on the target.

[Unverified] The exact guarantees on worst-case solve time depend on the algorithm, the problem, and the hardware, so measure them on the deployment platform and design a fallback (such as reusing the previous solution, shifted) for iterations that fail to converge.

---

### Interface Definition Languages and Message Generation

An **IDL compiler** reads a schema and emits type definitions and serialization code for several languages.

**Example** (a ROS 2 interface definition)

```text
# JointCommand.msg
std_msgs/Header header
string[] joint_names
float64[] positions
float64[] velocities
```

In ROS 2, the `rosidl` pipeline generates from each interface:

| Generated artifact | Purpose |
| --- | --- |
| C struct and functions | Base representation for the C client library and type support |
| C++ class | Typed message used by `rclcpp` |
| Python class | Typed message used by `rclpy` |
| Type support code | Middleware-specific introspection and serialization hooks |

The exact set of generated packages and their names depend on the ROS 2 distribution.

**Schema evolution** is the primary maintenance risk:

| Change | Compatibility effect (varies by serialization format and middleware) |
| --- | --- |
| Add a field | Often incompatible in fixed-layout formats, compatible in formats with optional fields or field tags |
| Remove or reorder a field | Usually breaking |
| Change a field type | Breaking |
| Rename a field | Compatible on the wire in tag-based formats, but breaking for source code |

Mitigations include versioned message packages, explicit compatibility tests between releases, and, where available, a format with tagged fields (protobuf, FlatBuffers) for external interfaces.

---

### Model-Driven Frameworks in Robotics Research and Industry

| Framework or language | Focus |
| --- | --- |
| **SmartSoft / SmartMDSD** | Component-based robotics with explicit coordination and generated middleware bindings |
| **RobotML** | Modeling of robotic systems and generation toward simulators and middleware |
| **Papyrus for Robotics** | UML/SysML-based tooling for robotic components |
| **RoboChart / RoboSim (RoboStar)** | State-machine-based notation with formal semantics (CSP) supporting verification and generated test or code artifacts |
| **Lingua Franca** | Reactor-based coordination language with deterministic semantics, generating code for several target languages |
| **GenoM** | Generation of real-time functional components from specifications, with formal-verification links |
| **Modelica with FMI** | Physical-system models exported as Functional Mock-up Units (FMUs) or C code |
| **IEC 61131-3 / PLCopen XML** | Exchange and generation of PLC projects |

A broad survey of this area is *A Survey on Domain-Specific Modeling and Languages in Robotics* (Nordmann, Hochgeschwender, Wrede, 2016). Tool maturity, maintenance status, and platform support differ widely, so verify current state before adopting one.

---

### Verification of Generated Code

Three things can be wrong: the **model**, the **generator**, and the **build and runtime environment**. Verification strategies address them in different ways.

```mermaid
flowchart LR
    MODEL[Model] --> MSIM[Model simulation<br/>reference behavior]
    MODEL --> GEN[Generator]
    GEN --> CODE[Generated code]
    CODE --> SIL[SIL execution on host]
    CODE --> PIL[PIL on target CPU]
    CODE --> HIL[HIL with plant simulator]
    MSIM --> CMP{Back-to-back comparison<br/>within tolerance}
    SIL --> CMP
    PIL --> CMP
    HIL --> CMP
    CMP -->|pass| OK[Accept]
    CMP -->|fail| INV[Investigate model, generator, compiler, numerics]
```

| Technique | What it detects |
| --- | --- |
| **Model validation** (static checks, model checking, simulation against requirements) | Requirement and design errors before any code exists |
| **Golden-file tests** | Unintended generator output changes (compare against reviewed reference output) |
| **Back-to-back testing** | Divergence between model simulation and generated code |
| **Equivalence checking and property-based tests** | Behavioral differences across random or exhaustive inputs |
| **Static analysis and coding-standard checks** on generated code | Violations of MISRA, CERT, or project rules, memory-safety issues |
| **Coverage analysis** | Model coverage (states, transitions, decisions) alongside code coverage; gaps hint at untested logic or dead generated code |
| **Compiler and target variation** | Behavior dependent on optimization level, floating-point mode, or word size |
| **Timing measurement** | Worst-case execution time and jitter on the target |
| **Generator unit tests** | Parser, validator, and emitter correctness for each language construct |

#### Back-to-Back Comparison Criterion

Outputs from the reference model $y_{\text{model}}$ and the generated code $y_{\text{code}}$ are compared with a mixed absolute and relative tolerance:

$$\lvert y_{\text{code}}[k] - y_{\text{model}}[k] \rvert \le \epsilon_{\text{abs}} + \epsilon_{\text{rel}}\,\lvert y_{\text{model}}[k] \rvert\quad \forall k$$

Choose $\epsilon_{\text{abs}}$ and $\epsilon_{\text{rel}}$ from the numeric type and the algorithm. For bit-exact fixed-point code the tolerance can be zero, while `double` code compared across compilers, solver steps, or fused-multiply-add settings typically needs a small nonzero tolerance.

```python
import numpy as np

def test_pid_back_to_back(reference_outputs, run_generated):
    inputs = np.load("vectors/pid_inputs.npy")           # recorded stimulus
    y_ref  = reference_outputs("pid", inputs)            # from model simulation
    y_gen  = run_generated("pid", inputs)                # from compiled generated code
    np.testing.assert_allclose(y_gen, y_ref, rtol=1e-9, atol=1e-12)
```

Stimuli should include nominal, boundary, saturation, fault, and reset scenarios, and for state machines they should achieve transition coverage.

#### Qualification of Generators

Safety standards treat a code generator as a tool whose faults could introduce errors into the product. Relevant frameworks include ISO 26262 (tool confidence levels, in the road-vehicle domain), IEC 61508 (software tool classes), and DO-330 (tool qualification levels, in aviation). Approaches to gain confidence include:

- **Tool qualification**, which demonstrates that the generator behaves as specified for its intended use.
- **Validation of the output**, which verifies every generated artifact with independent means (analysis, review, testing) so that generator errors are detected downstream.
- **Using a pre-qualified generator** supplied with a vendor qualification kit.

[Unverified] Which route is accepted, and what evidence is required, depends on the standard edition, the integrity level, and the certification authority, so confirm with the applicable assessor.

---

### Managing Generated Code in a Repository

| Question | Common practice | Rationale |
| --- | --- | --- |
| Commit generated files? | Usually no for build-time generation. Sometimes yes for target-constrained or audited deliverables | Avoids stale or conflicting copies. Committed output supports review and long-term reproducibility when the toolchain may disappear |
| Where do generated files live? | Build directory, or a clearly named `generated/` directory marked as such | Prevents accidental hand edits |
| How to mark them? | Header comment stating "generated, do not edit", source model, generator version, model hash | Provenance and traceability |
| Prevent edits? | Read-only file permissions, CI check that regenerates and diffs | Catches manual drift |
| Pin versions? | Pin the generator and template versions together with the model | Reproducible builds |
| Review? | Review models and templates, and review generated-output diffs for generator changes | Reviewing generated code line by line for every model edit is rarely practical |
| Formatting? | Run a formatter in the generator | Stable diffs |

A CI job that regenerates all artifacts from a clean checkout and fails if committed outputs differ guards against drift.

---

### Numerical and Real-Time Considerations in Generated Code

| Concern | Guidance |
| --- | --- |
| **Floating-point precision** | State the type explicitly (`float` or `double`), and keep literals typed consistently to avoid silent promotion |
| **Fixed-point arithmetic** | Specify word length, fractional bits, rounding mode, and overflow behavior (saturate or wrap) in the model. Verify with range analysis |
| **Division and singularities** | Generated code does not add guards for denominators that can approach zero unless the model includes them |
| **Determinism across compilers** | Compiler optimization flags, fused multiply-add contraction, and vector math libraries can change results in the last bits |
| **Dynamic memory** | Real-time targets typically forbid it. Configure the generator to use static allocation only |
| **Recursion and unbounded loops** | Avoid in generated real-time code, or bound them explicitly |
| **Stack usage** | Large local arrays in generated functions can overflow small task stacks. Check stack depth analysis |
| **Reentrancy** | Static state makes generated functions non-reentrant, so instantiate state per component instance when multiple instances are needed |
| **Execution time** | Verify that the worst-case execution time of one step is less than the sample period, with margin |

A simple utilization check for periodic generated tasks with worst-case execution times $C_i$ and periods $T_i$ is

$$U = \sum_i \frac{C_i}{T_i} < 1$$

which is a necessary condition on one processor. The Liu and Layland bound or exact response-time analysis is needed for a sufficient schedulability argument under fixed priorities.

---

### Design Guidelines for Writing a Generator

| Guideline | Rationale |
| --- | --- |
| Start from the smallest useful model language | Fewer constructs make validation, documentation, and learning easier |
| Validate before generating | Errors in terms of the model are easier to fix than compile errors in generated code |
| Report errors with model file and line | Directly affects adoption |
| Generate readable code | Engineers must debug it on the target, and readable output eases code review and certification |
| Prefer small, composable templates | Large monolithic templates are hard to maintain |
| Use an AST builder where syntax correctness matters | Prevents unbalanced braces and invalid declarations |
| Keep logic out of templates | Move computation into the generator code, and let templates only format |
| Escape and sanitize identifiers | Model names may collide with keywords or contain illegal characters |
| Make output deterministic | Reproducible builds and meaningful diffs |
| Include provenance in output | Traceability from code to model |
| Version the model language | Models outlive generator releases, so provide migration tools |
| Provide an escape hatch, deliberately limited | Real projects need custom logic, but unrestricted code injection erodes the guarantees |
| Add a debugging path | Source-location comments or `#line` directives let debuggers map generated code back to the model |

**Common pitfalls**

- **Hand-editing generated files**, which the next regeneration silently overwrites.
- **Template sprawl**, where conditionals multiply until the template is unreadable.
- **Leaky abstractions**, where users must understand generated internals to debug.
- **Semantics drift** between simulation and generated code, for example different integration schemes, rounding, or initialization.
- **Hidden global state** in generated code that breaks multi-instance use.
- **Nondeterministic output** (timestamps, hash-ordering) that creates noisy diffs.
- **Unversioned generators**, so a toolchain upgrade silently changes behavior.
- **Over-generation**, using a generator for something a small function or library would handle more simply. [Inference] For small teams and one-off components, a plain library or a schema-driven configuration is often a better cost-benefit choice than a custom generator.
- **Untested negative paths**, where only valid models are exercised and invalid models crash the generator or produce incorrect code.

---

### Selection Guide

| Situation | Suggested approach |
| --- | --- |
| Defining node interfaces and messages | IDL compiler (`rosidl`, protobuf, FlatBuffers) |
| Repetitive component skeletons from a small schema | Template-based generator (Jinja2) with a generation-gap pattern |
| Long analytical expressions and derivatives | Symbolic or automatic-differentiation code generation with common subexpression elimination |
| Controller logic designed in block diagrams | Block-diagram code generator with SIL/PIL back-to-back testing |
| MPC on an embedded target | Solver code generator producing allocation-free code |
| Safety-related software with a certification path | Qualified generator, or independent verification of all generated output |
| Behavior logic with formal properties | Formally grounded modeling language (RoboChart, Lingua Franca) with verified or tested generation |
| Quick prototyping | Internal DSL or runtime-configured library, deferring generation until the model stabilizes |

---

**Conclusion**

Code generation from models moves repetitive, error-prone, and performance-critical code out of manual authorship and into a compiler-like pipeline that parses a model, validates it, transforms it, and emits target code. In robotics it appears in many forms: IDL compilers for interfaces, template-based generators for component glue, symbolic generators for kinematics and dynamics, block-diagram compilers for controllers, and solver generators for real-time optimization. The benefits (consistency, speed of change, traceability, performance) depend on treating the generator as a first-class, tested, versioned tool, keeping generated and hand-written code separate, making output deterministic, and verifying the result through back-to-back testing, static analysis, and timing measurement on the target. Where safety standards apply, tool qualification or independent verification of the output closes the remaining gap between a correct model and trustworthy code.

**Related Topics**

- Domain-specific language design and language workbenches (Xtext, JetBrains MPS, Langium)
- Model-to-model transformation languages (ATL, QVT) and metamodeling (Ecore, SysML v2)
- Functional Mock-up Interface (FMI) and co-simulation
- Automatic differentiation and symbolic dynamics libraries for robotics
- Embedded MPC solver generators and real-time optimization
- Tool qualification under ISO 26262, IEC 61508, and DO-330
- Software-, processor-, and hardware-in-the-loop test architectures
- Schema evolution and interface compatibility in ROS 2 and DDS systems
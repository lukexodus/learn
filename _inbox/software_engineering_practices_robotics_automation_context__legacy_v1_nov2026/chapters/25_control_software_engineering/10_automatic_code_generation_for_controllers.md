## Automatic Code Generation for Controllers


### Overview

**Automatic code generation** (autocoding) is the process of transforming a high-level controller description (a block diagram, state machine, transfer function, state-space model, optimization problem, or domain-specific language) into source code, typically C or C++, that executes on a target such as a microcontroller, real-time Linux machine, PLC, or FPGA. The generated code implements the same behavior as the source model, subject to numerical and timing differences that must be verified.

Why use code generation in robotics and automation:

- **Single source of truth:** the model is the specification, the simulation artifact, and the origin of the deployed code, which removes manual translation errors.
- **Fast iteration:** a gain or structure change regenerates and redeploys the controller in minutes.
- **Target specialization:** generators can emit allocation-free, fixed-size, branch-predictable code suited to hard real-time loops.
- **Traceability:** generated code can link back to model elements for review and certification evidence.
- **Optimization:** solver generators exploit problem structure (sparsity, fixed dimensions) to beat generic solvers on embedded hardware.

```mermaid
flowchart LR
    A[Model / Spec: blocks, state-space, MPC problem, DSL] --> B[Model checks: units, rates, algebraic loops]
    B --> C[Intermediate representation: graph, AST, symbolic expressions]
    C --> D[Transformations: sorting, scheduling, inlining, CSE, fixed-point]
    D --> E[Code emission: C / C++ / HDL / IEC 61131]
    E --> F[Integration: wrapper, drivers, RTOS task, fieldbus I/O]
    F --> G[Build: compiler, linker, flags]
    G --> H[Target binary]
    H --> I[Verification: SIL, PIL, HIL, tests]
    I -->|Mismatch| A
```

**Key Points**

- Generated code is only as correct as the model, the generator, the integration layer, and the build configuration combined. Each needs verification.
- Separate the **algorithm code** (generated, pure computation with explicit state) from the **platform code** (hand-written I/O, scheduling, drivers, safety supervision).
- Prefer generating code that is allocation-free, uses fixed-size data, and exposes an explicit step function with explicit state, because these properties make timing and testing tractable.
- Equivalence between simulation and generated code should be demonstrated by back-to-back testing, not assumed.
- Version the model, the generator version, the compiler, and the flags together; changing any of them can change numerical results.

---

### Code Generation Approaches

| Approach | Input | Typical output | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Model-based design (block diagram) | Simulink/Stateflow-style graphical model, Scicos/Xcos, LabVIEW-style diagrams | C/C++, HDL, PLC code | Simulation and code share one model; mature tool chains and certified options | Large tools, vendor lock-in, generated code can be hard to read |
| Symbolic generation | Symbolic expressions (SymPy, CasADi, SymPy-derived kinematics) | Optimized C functions | Exact derivatives, common-subexpression elimination, compact fast kernels | Needs symbolic-friendly formulations; expression swell for large systems |
| Algorithmic differentiation (AD) code generation | Function graph | Value + Jacobian/Hessian C code | Exact derivatives for NMPC, estimators, IK | Memory use for large graphs |
| Optimization solver generation | Problem structure (cost, constraints, horizon) | Specialized embedded QP/NLP solver | Fast, deterministic, small footprint | Problem structure must be fixed at generation time |
| Control design tool export | Designed controller (LQR, filters, PID, observer) | Coefficients or C functions | Direct path from design to deployment | Often limited to specific controller families |
| Domain-specific languages (DSL) and templates | Declarative description (YAML, custom DSL) | Code from templates (Jinja2 or similar) | Lightweight, auditable, fully controllable | Template maintenance burden; you own the generator |
| Reactive/synchronous languages | Lustre/SCADE-style, Esterel-style dataflow | C, Ada | Deterministic semantics, formal verification support | Learning curve; smaller ecosystem |
| Behavior trees and state machine generators | Tree or statechart description | C++ classes or interpreters | Readable task logic | Dynamic interpretation may cost determinism |
| ML policy export | Trained network | C code or runtime-library call | Reuses learned policies on embedded targets | Verification of learned behavior is a separate problem |

[Inference] Tool names, supported targets, licenses, and certification qualifications differ between vendors and versions. Check the documentation of the installed release before relying on a specific feature.

---

### From Model to Code: Generator Internals

Understanding the pipeline helps in diagnosing surprising output.

1. **Parsing/elaboration:** the model is read into a graph or abstract syntax tree; parameters, data types, and sample times are resolved (propagation of types, dimensions, and rates).
2. **Validation:** checks for algebraic loops, unconnected ports, inconsistent rates, unsupported blocks, and out-of-range constants.
3. **Sorting and scheduling:** blocks are topologically ordered by data dependency; blocks with different sample times are assigned to tasks or sub-rate counters. Algebraic loops must be broken by a unit delay or solved explicitly.
4. **Optimization:** constant folding, dead-code removal, common-subexpression elimination (CSE), expression folding, loop unrolling, signal buffer reuse, and in-place operations.
5. **Data typing and scaling:** floating-point to fixed-point conversion, if requested, with per-signal scaling and saturation behavior.
6. **Emission:** source files, headers, and an interface describing inputs, outputs, parameters, and state.
7. **Reporting:** traceability reports mapping model elements to code lines, and code metrics.

#### Canonical Generated Interface

Most generators produce a "step" interface equivalent to:

```c
/* Generated-style interface (illustrative; names differ per tool) */
typedef struct {            /* Inputs */
    double r;               /* reference */
    double y;               /* measurement */
} Ctrl_In;

typedef struct {            /* Outputs */
    double u;               /* command */
} Ctrl_Out;

typedef struct {            /* Discrete states (persist across steps) */
    double integrator;
    double d_filter_state;
} Ctrl_State;

typedef struct {            /* Tunable parameters */
    double kp, ki, kd, tf, u_min, u_max, ts;
} Ctrl_Params;

void Ctrl_initialize(Ctrl_State *s);
void Ctrl_step(const Ctrl_In *in, Ctrl_Out *out, Ctrl_State *s, const Ctrl_Params *p);
void Ctrl_terminate(Ctrl_State *s);
```

Design properties worth enforcing in any generator or template:

- **No hidden global state.** State lives in a struct passed by pointer, so multiple instances (one per axis) can coexist and tests can reset them.
- **Reentrancy.** Different instances can run in different threads without sharing mutable data.
- **Separate parameters from state.** Tunable parameters can be updated without resetting the state.
- **Deterministic cost.** No dynamic memory, no unbounded loops, no recursion, and no data-dependent iteration counts in the cyclic path.

---

### Worked Example: Generating a PID Controller from a Template

A lightweight DSL-plus-template pipeline is often enough for families of similar controllers (one PID per joint). The generator reads a declarative spec, validates it, and renders C.

**Example**

Specification (`controllers.yaml`):

```yaml
controllers:
  - name: joint1_vel
    ts: 0.001            # sample time [s]
    kp: 2.5
    ki: 40.0
    kd: 0.0
    tf: 0.002            # derivative filter time constant [s]
    u_min: -10.0
    u_max: 10.0
    type: double
  - name: joint2_vel
    ts: 0.001
    kp: 1.8
    ki: 25.0
    kd: 0.0
    tf: 0.002
    u_min: -6.0
    u_max: 6.0
    type: double
```

Generator (`gen_pid.py`):

```python
import math
import sys
import yaml
from jinja2 import Environment, StrictUndefined

TEMPLATE = r'''/* AUTO-GENERATED by gen_pid.py from controllers.yaml. DO NOT EDIT. */
#ifndef {{ guard }}
#define {{ guard }}
#include <math.h>

typedef struct { {{ t }} integ; {{ t }} d_state; {{ t }} y_prev; int init; } {{ name }}_state_t;

static inline void {{ name }}_reset({{ name }}_state_t *s) {
    s->integ = 0; s->d_state = 0; s->y_prev = 0; s->init = 0;
}

/* Fixed sample time {{ ts }} s. Returns the saturated command. */
static inline {{ t }} {{ name }}_step({{ name }}_state_t *s, {{ t }} r, {{ t }} y) {
    const {{ t }} KP = {{ kp }}, KI = {{ ki }}, KD = {{ kd }};
    const {{ t }} ALPHA = {{ alpha }};        /* tf / (tf + ts) */
    const {{ t }} DT = {{ ts }};
    const {{ t }} UMIN = {{ u_min }}, UMAX = {{ u_max }};

    if (!isfinite(r) || !isfinite(y)) { return s->integ; }   /* hold on bad input */
    if (!s->init) { s->y_prev = y; s->init = 1; }

    const {{ t }} e = r - y;
    const {{ t }} d_raw = -KD * (y - s->y_prev) / DT;        /* derivative on measurement */
    s->d_state = ALPHA * s->d_state + (1 - ALPHA) * d_raw;
    s->y_prev = y;

    const {{ t }} u_unsat = KP * e + s->integ + s->d_state;
    {{ t }} u = u_unsat;
    if (u > UMAX) u = UMAX;
    if (u < UMIN) u = UMIN;

    /* clamping anti-windup: integrate only when not pushing further into saturation */
    if (u == u_unsat || (u_unsat > UMAX && e < 0) || (u_unsat < UMIN && e > 0))
        s->integ += KI * DT * e;
    return u;
}
#endif
'''

def validate(c):
    for k in ("name", "ts", "kp", "ki", "kd", "tf", "u_min", "u_max", "type"):
        if k not in c:
            raise ValueError(f"{c.get('name', '?')}: missing field '{k}'")
    if not c["ts"] > 0:
        raise ValueError(f"{c['name']}: ts must be > 0")
    if not c["u_min"] < c["u_max"]:
        raise ValueError(f"{c['name']}: u_min must be < u_max")
    if c["type"] not in ("float", "double"):
        raise ValueError(f"{c['name']}: unsupported type {c['type']}")
    for k in ("kp", "ki", "kd", "tf"):
        if not math.isfinite(c[k]) or c[k] < 0:
            raise ValueError(f"{c['name']}: {k} must be finite and >= 0")

def render(c):
    validate(c)
    alpha = c["tf"] / (c["tf"] + c["ts"])
    env = Environment(undefined=StrictUndefined, keep_trailing_newline=True)
    # repr() on floats gives full round-trip precision in the emitted constants
    ctx = dict(c, t=c["type"], alpha=repr(alpha), ts=repr(c["ts"]),
               kp=repr(float(c["kp"])), ki=repr(float(c["ki"])), kd=repr(float(c["kd"])),
               u_min=repr(float(c["u_min"])), u_max=repr(float(c["u_max"])),
               guard=f"{c['name'].upper()}_H")
    return env.from_string(TEMPLATE).render(**ctx)

if __name__ == "__main__":
    spec = yaml.safe_load(open(sys.argv[1]))
    for c in spec["controllers"]:
        open(f"{c['name']}.h", "w").write(render(c))
```

**Output**

```text
$ python gen_pid.py controllers.yaml
$ ls
controllers.yaml  gen_pid.py  joint1_vel.h  joint2_vel.h
```

Notes on this design:

- `StrictUndefined` makes a missing template variable a hard error instead of silent empty output.
- `repr()` of Python floats emits the shortest string that round-trips exactly, so constants in the generated code equal the intended doubles.
- Validation occurs in the generator, so bad parameters never reach the compiler or the machine.
- For `float` targets, emitting literals with an `f` suffix avoids implicit promotion to `double`; a production template should handle that.

---

### Symbolic Code Generation for Kinematics and Dynamics

Hand-derived kinematic and dynamic expressions are error-prone. Symbolic tools derive them and emit optimized code with shared subexpressions.

**Example**

```python
import sympy as sp
from sympy.printing.c import C99CodePrinter

q1, q2 = sp.symbols("q1 q2")
l1, l2 = sp.symbols("l1 l2")

# Planar 2-link forward kinematics and Jacobian
x = l1 * sp.cos(q1) + l2 * sp.cos(q1 + q2)
y = l1 * sp.sin(q1) + l2 * sp.sin(q1 + q2)
J = sp.Matrix([x, y]).jacobian([q1, q2])

# Common-subexpression elimination emits shared sin/cos once
replacements, reduced = sp.cse(list(J), symbols=sp.numbered_symbols("t"))
printer = C99CodePrinter()

lines = ["void jacobian_2r(double q1, double q2, double l1, double l2, double J[4]) {"]
for sym, expr in replacements:
    lines.append(f"    const double {sym} = {printer.doprint(expr)};")
for i, expr in enumerate(reduced):
    lines.append(f"    J[{i}] = {printer.doprint(expr)};")
lines.append("}")
print("\n".join(lines))
```

**Output**

```text
void jacobian_2r(double q1, double q2, double l1, double l2, double J[4]) {
    const double t0 = q1 + q2;
    const double t1 = l2*sin(t0);
    const double t2 = l2*cos(t0);
    J[0] = -l1*sin(q1) - t1;
    J[1] = -t1;
    J[2] = l1*cos(q1) + t2;
    J[3] = t2;
}
```

[Inference] The exact temporary names and ordering that CSE produces can differ between SymPy versions.

Benefits and cautions:

- Output is a flat, branch-free function with no allocation, which suits hard real-time use.
- Symbolic expressions for high-DOF dynamics grow rapidly. For robots with many joints, recursive algorithms (RNEA, ABA) implemented in a spatial-algebra library, or algorithmic-differentiation-based generators, scale better than fully expanded symbolic equations.
- Generate a **test harness** from the same symbolic source (reference values from the symbolic engine at random inputs) to check the compiled code.
- Watch for numerical issues such as cancellation and singularities (division by $\sin q$) that symbolic simplification does not remove; guard them in the wrapper.

---

### Code Generation for Optimization-Based Controllers (MPC)

Model predictive control (MPC) solves an optimization problem each cycle:

$$\min_{x_{0:N},\,u_{0:N-1}} \sum_{k=0}^{N-1}\Big(\|x_k-x_k^{ref}\|_Q^2 + \|u_k\|_R^2\Big) + \|x_N-x_N^{ref}\|_P^2$$



$$\text{s.t.}\quad x_{k+1}=Ax_k+Bu_k,\quad x_0=\hat{x},\quad u_{min}\le u_k\le u_{max},\quad Hx_k\le h$$

Generic solvers allocate memory and iterate until convergence, which is a poor fit for a 1 ms loop. **Solver code generation** emits a solver specialized to a fixed problem structure (dimensions, sparsity pattern, horizon length), with only numerical data (initial state, references, bounds) changing at runtime.

| Technique | Idea |
| --- | --- |
| Static memory | All arrays sized at generation time; no heap |
| Exploited sparsity | The KKT system's block structure is factored with structure-aware routines (for example, Riccati-based recursions) |
| Fixed iteration cap | Solver stops after a bounded number of iterations or time; returns best feasible-or-warm-started result |
| Warm starting | The previous solution (shifted by one step) initializes the next solve |
| Real-time iteration (RTI) | A single Newton-type iteration per cycle for nonlinear MPC |
| Condensing vs. sparse | Eliminate states (dense small QP) or keep the structure (sparse, better for long horizons) |

Examples of tools in this family include OSQP's code generation, acados, CVXGEN-style solvers, and ForcesPRO-style generators. [Unverified] Licensing, supported languages, and solver capabilities vary across tools and versions, so check each project's current documentation.

Integration practices specific to generated solvers:

- **Bound the worst-case execution time (WCET)** by measuring across extreme inputs, not only typical operation, since iteration counts depend on data.
- **Define fallback behavior** for non-convergence, infeasibility, or timeouts (for example, apply the previous shifted solution, a safe stopping law, or a simple backup controller).
- **Check the solver's status flag every cycle** and surface it to a supervisor.
- **Scale the problem** (normalize states and inputs) to keep the conditioning of the generated linear algebra reasonable.
- **Test constraint handling** at the boundaries: saturated inputs, active state constraints, and infeasible initial states.

---

### Fixed-Point Code Generation

When the target lacks an FPU or the current loop is on an FPGA, generators convert floating-point models to fixed-point.

A value in **Qm.n** format is stored as an integer $X = \text{round}(x\cdot 2^{n})$. Workflow:

1. **Collect ranges** from simulation (min/max of every signal) plus margin.
2. **Assign word lengths and scalings** per signal (word length, fraction length, signedness).
3. **Choose rounding and overflow modes:** round-to-nearest and saturation for control signals; wrap-around only where mathematically intended (angle accumulators).
4. **Re-simulate in fixed-point** and compare against the floating-point reference, checking both steady-state error and stability.
5. **Check recursive filters and integrators** for limit cycles and dead bands caused by quantization.

Considerations:

- Multiplication doubles the word length; accumulate in a wider type and rescale once.
- Gains that are near-zero or very large relative to the dynamic range can be unrepresentable at the chosen scaling.
- Fixed-point conversion tools propose scalings from observed ranges, but those ranges depend on the test stimuli. A range that was never exercised in simulation can overflow in the field, so use worst-case analysis or add margin.
- Document the scaling of every interface signal; mismatched formats between generated and hand-written code are a frequent defect.

---

### Multi-Rate Systems and Scheduling

Controllers commonly contain loops at different rates (current at 20 kHz, velocity at 5 kHz, position at 1 kHz, supervisory logic at 100 Hz). Generators handle this by producing one step function per rate and tracking sub-rate counters.

```mermaid
sequenceDiagram
    participant T as Timer ISR / RTOS tick
    participant F as Fast task (20 kHz)
    participant M as Medium task (5 kHz)
    participant S as Slow task (1 kHz)
    T->>F: every 50 us: current loop step
    T->>M: every 4th tick: velocity step
    T->>S: every 20th tick: position step
    F-->>M: shared signal (buffered)
    M-->>S: shared signal (buffered)
```

Rules for correct multi-rate generated code:

- **Rate transition handling:** when data crosses from a fast to a slow rate (or vice versa), the generator inserts hold or sample logic. Data crossing between tasks of different priority must use a protected mechanism (double buffering, atomic updates) to prevent torn reads.
- **Execution order within a tick:** a deterministic order avoids one-sample jitter in data dependencies.
- **Overrun detection:** the platform wrapper should measure each task's execution time and flag deadline misses; the generated code should never assume it is called late.
- **Fixed sample time is part of the design:** parameters such as filter coefficients computed for $T_s = 1$ ms are wrong if the task actually runs at a different rate. Embed $T_s$ in the generator inputs and verify against the scheduler configuration.

---

### Integration with the Platform

Generated algorithm code does not read sensors or write actuators. A hand-written wrapper connects it to the environment.

```mermaid
flowchart TD
    subgraph Hand-written platform layer
        A[Drivers: ADC, encoder, fieldbus PDOs]
        B[Scheduler / RTOS task]
        C[Input conditioning: units, validity, timestamps]
        D[Output sanitization: finite check, clamp, rate limit]
        E[Supervisor: faults, modes, watchdog]
    end
    subgraph Generated code
        F[Ctrl_step: pure algorithm]
    end
    A --> C --> F --> D --> A
    B --> F
    E --> F
    E --> D
```

Wrapper responsibilities:

- Convert raw counts and ADC readings to the units the model expects.
- Validate inputs (finite, in range, fresh) before calling the generated step.
- Call `initialize` on startup and on mode transitions that require a reset.
- Apply output limits and rate limits independent of the generated limits, as a defense-in-depth measure.
- Apply parameter updates atomically at a cycle boundary.
- Keep the safety-critical path (STO, brake, emergency stop) in separate, independently verified logic.

#### Example: C++ Wrapper for Generated Code

```cpp
#include <atomic>
#include <cmath>
#include <cstdint>

extern "C" {
#include "joint1_vel.h"       // generated header from the earlier example
}

class VelocityLoop {
public:
    void reset() { joint1_vel_reset(&state_); }

    // Called from the fixed-rate real-time task.
    double cycle(double ref_rad_s, double meas_rad_s, double max_step) {
        if (!std::isfinite(ref_rad_s) || !std::isfinite(meas_rad_s)) {
            fault_.store(true, std::memory_order_relaxed);
            return last_;                                   // hold last command; supervisor reacts
        }
        double u = joint1_vel_step(&state_, ref_rad_s, meas_rad_s);
        // independent rate limit, outside generated code
        if (u > last_ + max_step) u = last_ + max_step;
        if (u < last_ - max_step) u = last_ - max_step;
        last_ = u;
        return u;
    }

    bool faulted() const { return fault_.load(std::memory_order_relaxed); }

private:
    joint1_vel_state_t state_{};
    double last_ = 0.0;
    std::atomic<bool> fault_{false};
};
```

#### ROS 2 and ros2_control Integration

Generated controllers are commonly packaged as a plain C/C++ library and called from a `ros2_control` controller plugin or a hardware interface. Typical pattern:

1. Build the generated sources into a static library with a CMake target.
2. In the controller's `update()` method (called at the control rate), read command/state interfaces, call the generated `step`, and write the result to the command interface.
3. Expose gains as ROS 2 parameters that the controller copies into the generated parameter struct at a cycle boundary.
4. Keep the generated files out of hand edits, and rebuild them from the model in the CMake or CI step.

```cmake
add_custom_command(
  OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/gen/joint1_vel.h
  COMMAND python3 ${CMAKE_CURRENT_SOURCE_DIR}/tools/gen_pid.py
          ${CMAKE_CURRENT_SOURCE_DIR}/config/controllers.yaml
  DEPENDS tools/gen_pid.py config/controllers.yaml
  WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/gen
  COMMENT "Generating controller code")
add_custom_target(generate_controllers DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/gen/joint1_vel.h)
```

[Inference] The exact class and lifecycle names in `ros2_control` differ between distributions, so verify the interface in the installed version.

---

### Verification of Generated Code

The generator is a translator; every translation step is a place for divergence. Verification layers:

| Level | Setup | Detects |
| --- | --- | --- |
| Model-in-the-loop (MIL) | Model simulated in the design tool | Design errors, requirement violations |
| Software-in-the-loop (SIL) | Generated code compiled on the host and run in the simulation | Generator or semantic errors, numerical differences |
| Processor-in-the-loop (PIL) | Generated code compiled with the target compiler and run on target hardware or an instruction-set simulator, with a simulated plant | Compiler, word-size, endianness, and optimization effects; execution time |
| Hardware-in-the-loop (HIL) | Real controller hardware, simulated plant, real I/O timing | Timing, I/O scaling, interrupt interactions |
| On-machine, staged | Real plant with reduced limits | Unmodeled dynamics, wiring, polarity |

#### Back-to-Back Testing

Feed identical input vectors to the reference (model or floating-point oracle) and to the generated code, then compare outputs within tolerance.

**Example**

```python
import ctypes
import numpy as np

lib = ctypes.CDLL("./libctrl_test.so")         # generated code compiled with a thin test shim
lib.run_sequence.argtypes = [ctypes.POINTER(ctypes.c_double)] * 3 + [ctypes.c_int]

def run_generated(r, y):
    n = len(r)
    out = np.empty(n)
    lib.run_sequence(r.ctypes.data_as(ctypes.POINTER(ctypes.c_double)),
                     y.ctypes.data_as(ctypes.POINTER(ctypes.c_double)),
                     out.ctypes.data_as(ctypes.POINTER(ctypes.c_double)), n)
    return out

def reference_pi(r, y, kp, ki, ts, umin, umax):
    integ, out = 0.0, np.empty(len(r))
    for k in range(len(r)):
        e = r[k] - y[k]
        u_un = kp * e + integ
        u = min(max(u_un, umin), umax)
        if u == u_un or (u_un > umax and e < 0) or (u_un < umin and e > 0):
            integ += ki * ts * e
        out[k] = u
    return out

def test_back_to_back():
    rng = np.random.default_rng(1)
    n = 5000
    r = np.sin(np.linspace(0, 20, n)) * 8.0
    y = r + rng.normal(0, 0.05, n)              # includes saturating excursions
    ref = reference_pi(r, y, kp=2.5, ki=40.0, ts=0.001, umin=-10.0, umax=10.0)
    gen = run_generated(r, y)
    np.testing.assert_allclose(gen, ref, rtol=1e-9, atol=1e-9)
```

For this test to pass, the test shim must use a PI-only configuration (`kd = 0`) matching the reference. A mismatch in configuration is itself a common cause of apparent generator failures.

Tolerance guidance:

- Floating-point on the same precision: expect agreement near rounding level, but differences of a few ulps are normal because of operation ordering and fused multiply-add.
- `float` generated code versus a `double` reference: define an application-based tolerance and examine worst-case, not just average, deviation.
- Fixed-point versus floating-point: compare closed-loop behavior (tracking error, stability margin), not only per-sample equality.
- Include test vectors that exercise saturation, reset, initialization, mode switches, NaN/Inf rejection, and extreme parameter values.

#### Coverage and Static Analysis

- **Structural coverage** (statement, branch, and MC/DC for safety-critical contexts) should be measured on the generated code, and uncovered branches inspected: they may indicate unreachable code, missing tests, or a modeling gap.
- **Static analysis** of generated code (MISRA C or C++ rule checkers, abstract-interpretation tools for run-time error proofs, compiler warnings as errors) catches overflow, uninitialized reads, and undefined behavior.
- **Formal methods:** for synchronous-language flows, property checking on the model (invariants, bounds on integrators, absence of overflow) can complement testing. [Inference] The scope of what can be proved depends on the tool and model class.

---

### Reproducible Builds and Configuration Management

| Item | Practice |
| --- | --- |
| Generator version | Pin it; record it in the generated file header and in build logs |
| Compiler and flags | Pin them; changes in optimization level, FMA contraction, or `-ffast-math` can alter numerics |
| Model and parameters | Store in version control; tag the exact commit used for each release |
| Generated sources | Either regenerate in CI (preferred, single source of truth) or commit them with a check that regenerating produces no diff |
| Header stamp | Include model version, generator version, generation date or commit, and a hash of the inputs |
| Do-not-edit rule | Generated files carry a banner; hand modifications go in wrappers, never in generated output |
| Traceability | Keep the mapping from requirements to model elements to code |
| Artifact retention | Store binaries, maps, and test reports with the release |

A CI check that regenerates code and fails on a diff prevents the common failure where someone edits generated output by hand and the next regeneration silently discards the change.

```bash
python tools/gen_pid.py config/controllers.yaml
git diff --exit-code -- generated/ || { echo "Generated code is out of date"; exit 1; }
```

---

### Performance and Footprint Considerations

| Concern | Guidance |
| --- | --- |
| Execution time | Measure WCET on the target with representative and worst-case data, using hardware cycle counters, and include cache and interrupt effects |
| Stack and static memory | Review the generated memory map; large local arrays can overflow small stacks |
| Code size | Inlining and unrolling trade speed for flash; tune generator and compiler options |
| Math library calls | `sin`, `cos`, `sqrt`, `exp` can dominate cycle count on small cores; consider lookup tables or approximations with documented error bounds |
| Floating-point type | `double` on a single-precision-only FPU runs in software; prefer `float` there and validate numerics |
| Vectorization | Fixed-size loops allow SIMD, but may reorder floating-point reductions |
| Denormals | Decaying filter states can enter subnormal ranges that are slow on some CPUs; consider flush-to-zero settings |
| Branch predictability | Constant control flow gives stable timing, important for jitter-sensitive loops |
| Determinism | Avoid data-dependent loops in the cyclic path; cap solver iterations |

[Inference] Actual timing figures depend on the processor, compiler version, optimization flags, and memory configuration, so benchmark on the target.

---

### Safety, Certification, and Quality Considerations

For safety-related controllers, standards commonly applied include IEC 61508 (functional safety, general), ISO 13849 and IEC 62061 (machinery), ISO 26262 (automotive), DO-178C (airborne software), and IEC 61131-3 as the PLC language standard. Code generation affects compliance in these ways:

- **Tool qualification:** a code generator can introduce errors that testing of the output may not reveal, so standards may require qualifying the tool or verifying every output. The level of required confidence depends on the standard and the criticality level.
- **Restricted subsets:** coding standards such as MISRA C/C++ limit language features. Generators may offer compliant output modes, but compliance of the full integrated system still needs checking.
- **Traceability:** requirement-to-model-to-code links support audits.
- **Separation:** keep safety functions (STO, safe stop, limit monitoring) independent of generated performance controllers, so a defect in one cannot disable the other.
- **Run-time monitors:** independent plausibility checks (output within limits, following-error trip, watchdog) bound the consequences of generated-code defects.

Compliance outcomes depend on the complete process and the certification body's judgment, and not on the use of a particular tool.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Editing generated code by hand | Changes lost on regeneration; model and code diverge | Banner plus CI diff check; extend via wrappers or templates |
| Sample time mismatch between model and scheduler | Wrong filter and integrator behavior | Single source for $T_s$; runtime assertion on measured period |
| Assuming simulation equals target | Missed numerical and timing differences | SIL/PIL/HIL back-to-back tests |
| Different compiler flags between test and release | Results change (FMA, fast-math) | Pin flags; test the released binary configuration |
| Algebraic loops left in the model | Generator error or hidden delay | Insert explicit unit delays and re-tune |
| Fixed-point ranges taken from limited stimuli | Overflow in the field | Worst-case range analysis, margins, saturation |
| Global state in generated code | Not reentrant; multiple axes interfere | Instance structs passed by pointer |
| Missing initialization or reset on mode change | Integrator jumps, bumpy transitions | Explicit reset and bumpless-transfer logic |
| Parameters baked in as constants but tuned live | Cannot adjust without regeneration | Expose a parameter struct for tunables |
| Unbounded solver time | Missed deadlines | Iteration cap, WCET measurement, fallback law |
| No NaN/Inf handling at interfaces | Corrupt state persists | Validation in the wrapper; hold or fault |
| Torn data across rate or priority boundaries | Inconsistent signals | Double buffering or atomic exchange |
| Template silently emits empty values | Compilable but wrong code | Strict template mode; validate inputs; compile with warnings as errors |
| Unpinned generator version | Irreproducible output | Pin and record versions |
| Huge symbolic expressions | Long compile times, large code | Recursive algorithms, AD, or partial symbolic generation |
| Treating generated code as certified automatically | Compliance gap | Follow the standard's tool-qualification and verification process |

---

### Workflow Summary

```mermaid
flowchart TD
    A[Requirements] --> B[Model / spec in version control]
    B --> C[Simulate and tune: MIL]
    C --> D[Generate code in CI with pinned toolchain]
    D --> E[Static analysis + unit tests on host: SIL]
    E --> F[Cross-compile with release flags]
    F --> G[Target tests: PIL / HIL, WCET, jitter]
    G --> H{Pass?}
    H -- No --> B
    H -- Yes --> I[Staged on-machine commissioning]
    I --> J[Release with stamped versions and reports]
    J --> K[Monitor in operation; regenerate on change]
```

**Conclusion**

Automatic code generation turns a controller model or specification into deployable, repeatable code, removing manual translation errors and enabling fast iteration. The reliable pattern is to generate pure, allocation-free algorithm code with explicit state and parameter structs, and to surround it with a hand-written platform layer that handles I/O, validation, scheduling, supervision, and safety. Different generators suit different problems: block-diagram tools for general control, symbolic and algorithmic-differentiation generators for kinematics and dynamics, solver generators for MPC, fixed-point converters for resource-limited targets, and simple templates for families of similar controllers. Confidence comes from layered verification (MIL, SIL, PIL, HIL), back-to-back tests with tolerances, coverage and static analysis, WCET measurement, and reproducible builds that pin the model, generator, compiler, and flags together. Safety-related use adds tool qualification, traceability, and independent monitoring.

---

**Related Topics**

- Model-based design workflows and Simulink/Stateflow-style code generation settings
- Embedded MPC solver generation (OSQP, acados, CVXGEN-style tools) and real-time iteration schemes
- Algorithmic differentiation (CasADi-style) for kinematics, dynamics, and estimation
- Fixed-point conversion, scaling analysis, and limit-cycle verification
- IEC 61131-3 structured text generation for PLCs
- Synchronous languages (Lustre/SCADE, Esterel) and formal verification of controllers
- HDL generation for FPGA current loops and HIL targets
- Worst-case execution time analysis and timing verification
- MISRA C/C++ compliance and static analysis of generated code
- Tool qualification and certification evidence (IEC 61508, ISO 26262, DO-178C)
- ros2_control controller plugin development with generated libraries
- Continuous integration pipelines for model-based projects
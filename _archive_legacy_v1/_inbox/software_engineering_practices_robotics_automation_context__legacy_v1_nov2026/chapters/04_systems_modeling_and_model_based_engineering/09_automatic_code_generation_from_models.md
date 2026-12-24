## Automatic Code Generation from Models


### Overview

**Automatic code generation** is the transformation of a formal, machine-readable model into source code, configuration, build files, or other executable artifacts without manual authoring of the output. The model is the primary engineering artifact, and the generated code is a derived artifact that can be regenerated whenever the model changes. In robotics and automation, models of controllers, state machines, component architectures, kinematics, and missions are turned into C/C++, Python, IEC 61131-3 Structured Text, ROS 2 packages, launch files, and firmware.

A code generator is a specialization of a **model-to-text (M2T)** transformation, optionally preceded by **model-to-model (M2M)** steps that refine the model toward a code-oriented representation. A model whose meaning is fixed by a generator (or interpreter) is said to have **executable semantics**.

**Key Points**

- The generator encodes design decisions (patterns, platform bindings, coding rules) once and applies them consistently to every model.
- Generation approaches include template-based, AST/visitor-based, and metaprogramming-based techniques, often combined with M2M refinement.
- Generated code must be separated from hand-written code (generation gap pattern), and the generator must be versioned with the models for reproducibility.
- In safety-critical robotics, the generator itself may require qualification or its output must be verified (for example, through testing and static analysis).
- Common toolchains include MATLAB/Simulink with Embedded Coder, Simulink PLC Coder, SCADE, Xtext/Xtend, Acceleo, Jinja2, and ROS 2 interface and launch generators.
- Generation quality is judged by correctness, readability, traceability, performance, memory footprint, and portability.

---

### Motivation and Trade-offs

| Benefit | Explanation |
| --- | --- |
| Consistency | Every component follows identical patterns and conventions. |
| Productivity | Boilerplate (message glue, skeletons, serialization) is produced automatically. |
| Early validation | Models are checked before code exists, so many errors never reach code. |
| Portability | One model can target several platforms through different back-ends. |
| Traceability | Links from requirements to model elements to code support certification evidence. |
| Maintainability | Fixes to the generator propagate to all generated code on regeneration. |

| Cost or Risk | Explanation |
| --- | --- |
| Generator development | Building and maintaining a generator is a software project of its own. |
| Debugging indirection | Faults may originate in the model, the generator, or the target platform. |
| Generated-code quality | Poorly designed generators produce unreadable or inefficient code. |
| Lock-in | Proprietary modeling tools may bind projects to a vendor. |
| False confidence | A correct model does not guarantee correct behavior on hardware; timing, sensors, and environment must be validated separately. |

---

### Generation Pipeline

A typical pipeline validates the model, refines it, generates text, and then compiles and verifies the result.

```mermaid
flowchart LR
    A[Source model] --> B[Validation: constraints and static checks]
    B --> C[M2M refinement to code-oriented model]
    C --> D[M2T generation: templates or AST]
    D --> E[Formatting and post-processing]
    E --> F[Compile and static analysis]
    F --> G[Unit tests and simulation-in-the-loop]
    G --> H[Deploy to target: SIL / HIL / hardware]
    B -->|errors| A
    F -->|warnings or errors| A
    D -.trace links.-> A
```

**Explanation:** Validation runs first so that generation only receives well-formed input. Trace links connect generated fragments back to model elements. Compilation, static analysis, and tests then validate the output.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 240" width="720" height="240" font-family="sans-serif" font-size="13">
<title>Code Generator Architecture (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">Code Generator Architecture (svg_diagram)</text>
<rect x="20" y="90" width="120" height="50" fill="#efe" stroke="#333" stroke-width="2" />
<text x="80" y="120" text-anchor="middle">Model</text>
<rect x="190" y="90" width="130" height="50" fill="#eef" stroke="#333" stroke-width="2" />
<text x="255" y="112" text-anchor="middle">Front end</text>
<text x="255" y="128" text-anchor="middle">(load, validate)</text>
<rect x="370" y="90" width="130" height="50" fill="#ffe" stroke="#333" stroke-width="2" />
<text x="435" y="112" text-anchor="middle">Middle</text>
<text x="435" y="128" text-anchor="middle">(IR, M2M)</text>
<rect x="550" y="40" width="150" height="44" fill="#fee" stroke="#333" stroke-width="2" />
<text x="625" y="67" text-anchor="middle">Back end: C++ / ROS 2</text>
<rect x="550" y="98" width="150" height="44" fill="#fee" stroke="#333" stroke-width="2" />
<text x="625" y="125" text-anchor="middle">Back end: Structured Text</text>
<rect x="550" y="156" width="150" height="44" fill="#fee" stroke="#333" stroke-width="2" />
<text x="625" y="183" text-anchor="middle">Back end: Docs / configs</text>
<line x1="140" y1="115" x2="188" y2="115" stroke="#333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="320" y1="115" x2="368" y2="115" stroke="#333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="500" y1="105" x2="548" y2="65" stroke="#333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="500" y1="115" x2="548" y2="120" stroke="#333" stroke-width="2" marker-end="url(#arrG)" />
<line x1="500" y1="125" x2="548" y2="175" stroke="#333" stroke-width="2" marker-end="url(#arrG)" />
</svg>

**Explanation:** The structure mirrors a compiler: a front end loads and validates, a middle layer holds an intermediate representation (IR) and refinement steps, and multiple back ends emit target-specific artifacts.

---

### Generation Techniques

| Technique | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Template-based (M2T)** | Static text with embedded model queries (Jinja2, Xtend, Acceleo, EGL, Velocity) | Readable templates, fast to write | Logic inside templates is hard to test; syntax errors in output are found late |
| **Visitor / API-based** | Code walks the model and emits text through print statements or builders | Full control, easy to test | Verbose, structure of output is hidden in code |
| **AST-based** | Build an abstract syntax tree of the target language, then pretty-print | Output is syntactically valid by construction | Requires an AST library per target language |
| **Metaprogramming** | Language-level macros or templates (C++ templates, Rust macros, Lisp macros) | Compile-time checking, no separate tool | Restricted to the host language; error messages can be poor |
| **Interpretation** | A runtime engine loads the model directly | No generation step, live changes | Runtime overhead, harder to certify |
| **Two-step (M2M then M2T)** | Refine to a code-oriented model, then apply thin templates | Simple templates, reusable refinement | More metamodels to maintain |

**Choosing between generation and interpretation:** Generated code typically executes faster and can be statically analyzed and certified, while interpretation allows model changes without a build step. Behavior trees are often interpreted, while control-loop code is often generated. Actual trade-offs depend on the platform and workload and should be measured.

---

### Worked Example: Generating a State Machine in C++

This example defines a small state machine model in Python, validates it, and generates a C++ implementation using Jinja2.

#### Step 1: Model and Validation

```python
from dataclasses import dataclass
from typing import List

@dataclass
class Transition:
    src: str
    event: str
    dst: str
    action: str = ""

@dataclass
class StateMachine:
    name: str
    initial: str
    states: List[str]
    events: List[str]
    transitions: List[Transition]

def validate(sm: StateMachine) -> None:
    if sm.initial not in sm.states:
        raise ValueError(f"Unknown initial state: {sm.initial}")
    seen = set()
    for t in sm.transitions:
        if t.src not in sm.states or t.dst not in sm.states:
            raise ValueError(f"Unknown state in transition {t}")
        if t.event not in sm.events:
            raise ValueError(f"Unknown event in transition {t}")
        key = (t.src, t.event)
        if key in seen:
            raise ValueError(f"Nondeterministic transition on {key}")
        seen.add(key)

patrol = StateMachine(
    name="Patrol",
    initial="Moving",
    states=["Moving", "Avoiding", "Stopped"],
    events=["obstacle", "clear", "estop"],
    transitions=[
        Transition("Moving", "obstacle", "Avoiding", "slowDown"),
        Transition("Avoiding", "clear", "Moving", "resume"),
        Transition("Moving", "estop", "Stopped", "brake"),
        Transition("Avoiding", "estop", "Stopped", "brake"),
    ],
)
validate(patrol)
```

**Explanation:** Validation enforces that all references resolve and that the machine is deterministic. Running it before generation prevents invalid C++ from being produced.

#### Step 2: Templates

```python
from jinja2 import Template

HEADER_TEMPLATE = Template('''\
// GENERATED FILE - DO NOT EDIT. Source model: {{ sm.name }}
#pragma once

namespace gen {

enum class {{ sm.name }}State { {{ sm.states | join(", ") }} };
enum class {{ sm.name }}Event { {{ sm.events | join(", ") }} };

class {{ sm.name }}Base {
public:
    virtual ~{{ sm.name }}Base() = default;
    void dispatch({{ sm.name }}Event e);
    {{ sm.name }}State state() const { return state_; }

protected:
{%- for a in actions %}
    virtual void {{ a }}() = 0;
{%- endfor %}

private:
    {{ sm.name }}State state_ = {{ sm.name }}State::{{ sm.initial }};
};

}  // namespace gen
''')

SOURCE_TEMPLATE = Template('''\
// GENERATED FILE - DO NOT EDIT. Source model: {{ sm.name }}
#include "{{ sm.name | lower }}_base.hpp"

namespace gen {

void {{ sm.name }}Base::dispatch({{ sm.name }}Event e) {
    switch (state_) {
{%- for s in sm.states %}
    case {{ sm.name }}State::{{ s }}:
        switch (e) {
{%- for t in sm.transitions if t.src == s %}
        case {{ sm.name }}Event::{{ t.event }}:
{%- if t.action %}
            {{ t.action }}();
{%- endif %}
            state_ = {{ sm.name }}State::{{ t.dst }};
            break;
{%- endfor %}
        default:
            break;  // event ignored in this state
        }
        break;
{%- endfor %}
    }
}

}  // namespace gen
''')

actions = sorted({t.action for t in patrol.transitions if t.action})
print(HEADER_TEMPLATE.render(sm=patrol, actions=actions))
print(SOURCE_TEMPLATE.render(sm=patrol))
```

**Output (approximate; whitespace depends on Jinja2 settings)**

```cpp
// GENERATED FILE - DO NOT EDIT. Source model: Patrol
#pragma once

namespace gen {

enum class PatrolState { Moving, Avoiding, Stopped };
enum class PatrolEvent { obstacle, clear, estop };

class PatrolBase {
public:
    virtual ~PatrolBase() = default;
    void dispatch(PatrolEvent e);
    PatrolState state() const { return state_; }

protected:
    virtual void brake() = 0;
    virtual void resume() = 0;
    virtual void slowDown() = 0;

private:
    PatrolState state_ = PatrolState::Moving;
};

}  // namespace gen
```

The generated `dispatch` function contains a nested `switch` over state and event, with one `case` per modeled transition.

**Explanation:** This applies the **generation gap pattern**: the generated `PatrolBase` declares pure virtual action hooks, and a hand-written subclass implements the robot-specific behavior. Regeneration never overwrites the hand-written class.

#### Step 3: Hand-Written Subclass

```cpp
#include "patrol_base.hpp"

class PatrolController : public gen::PatrolBase {
protected:
    void slowDown() override { /* reduce velocity command */ }
    void resume()   override { /* restore nominal velocity */ }
    void brake()    override { /* command zero velocity, engage brake */ }
};
```

**Explanation:** The subclass compiles only if it implements every action the model declares. When the model gains a new action, the build fails until the hook is implemented, which keeps model and code in sync.

---

### Generation Gap and Code Separation Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Generation gap** | Generated base class, hand-written subclass | Preferred; no merge conflicts |
| **Protected regions** | Marked areas in generated files that survive regeneration | Fragile if markers are edited or moved |
| **Delegation** | Generated code calls hand-written functions through interfaces or callbacks | Good for C and non-OO targets |
| **Separate directories** | Generated output in a distinct folder that is git-ignored or marked read-only | Makes provenance clear |
| **Header banners** | "GENERATED - DO NOT EDIT" plus generator version and model hash | Supports audit and reproducibility |

**Best practice:** Record the generator version and a hash of the input model in a banner comment so that any generated file can be reproduced.

---

### Domain Examples in Robotics and Automation

#### Simulink and Embedded Coder

MATLAB/Simulink models of controllers can be converted to C/C++ by Embedded Coder, with options for fixed-step solvers, data typing, and memory layout. Typical workflow stages are **model-in-the-loop (MIL)**, **software-in-the-loop (SIL)**, **processor-in-the-loop (PIL)**, and **hardware-in-the-loop (HIL)**, where equivalence testing compares outputs across stages. Available options and code structure depend on tool version and configuration.

#### PLC Code Generation

Models such as state charts or block diagrams can be mapped to IEC 61131-3 languages, especially **Structured Text (ST)**. A minimal illustration of generated ST from the earlier state machine:

```plaintext
TYPE PatrolState : (Moving, Avoiding, Stopped); END_TYPE

FUNCTION_BLOCK Patrol
VAR_INPUT  ev_obstacle, ev_clear, ev_estop : BOOL; END_VAR
VAR_OUTPUT cmd_slow, cmd_brake : BOOL; END_VAR
VAR        state : PatrolState := PatrolState#Moving; END_VAR

cmd_slow  := FALSE;
cmd_brake := FALSE;
CASE state OF
    PatrolState#Moving:
        IF ev_estop THEN cmd_brake := TRUE; state := PatrolState#Stopped;
        ELSIF ev_obstacle THEN cmd_slow := TRUE; state := PatrolState#Avoiding;
        END_IF;
    PatrolState#Avoiding:
        IF ev_estop THEN cmd_brake := TRUE; state := PatrolState#Stopped;
        ELSIF ev_clear THEN state := PatrolState#Moving;
        END_IF;
    PatrolState#Stopped:
        ;
END_CASE;
END_FUNCTION_BLOCK
```

**Explanation:** PLC code executes cyclically, so events are modeled as input flags sampled each scan. The generator must order guards deterministically (here, emergency stop is checked first). The syntax above is illustrative, and dialect details vary between PLC vendors.

#### ROS 2 Package Generation

Component or architecture models can generate:

- Node skeletons (C++ or Python) with publishers, subscribers, services, and parameters.
- `package.xml` and `CMakeLists.txt` (or `setup.py`) files.
- Launch files and parameter YAML files.
- Interface definitions (`.msg`, `.srv`, `.action`), from which the ROS 2 build system itself generates language bindings.

**Example: generating a parameter YAML file with Jinja2**

```python
from jinja2 import Template

YAML_TEMPLATE = Template('''\
{{ node }}:
  ros__parameters:
{%- for k, v in params.items() %}
    {{ k }}: {{ v }}
{%- endfor %}
''')

print(YAML_TEMPLATE.render(
    node="laser_monitor",
    params={"stop_distance_m": 0.5, "scan_topic": "/scan", "period_ms": 20},
))
```

**Output**

```plaintext
laser_monitor:
  ros__parameters:
    stop_distance_m: 0.5
    scan_topic: /scan
    period_ms: 20
```

**Explanation:** The YAML structure (`node: ros__parameters: ...`) follows the ROS 2 parameter file convention. String values that could be misparsed by YAML may need quoting in a real generator.

#### Kinematics and Dynamics Code

Robot description models (URDF, SDF) can be processed by tools that generate specialized kinematics or dynamics routines, using symbolic computation to derive equations and then emitting optimized C code. For a serial chain the forward kinematics take the form:

$${}^{0}T_{n}(q) = \prod_{i=1}^{n} {}^{i-1}T_{i}(q_i)$$

A symbolic engine can expand this product and apply common subexpression elimination before emission, which avoids repeated trigonometric evaluations. Performance gains vary by robot and compiler and should be benchmarked.

---

### Target-Specific Concerns

#### Embedded and Real-Time Targets

- **Determinism:** avoid dynamic memory allocation, unbounded loops, and recursion in generated code for hard real-time targets.
- **Fixed-point and data types:** a generator may map model data types to fixed-width integer or fixed-point types; overflow and quantization behavior must be specified.
- **Scheduling:** models with multiple rates are mapped to tasks or timers. A periodic task $\tau_i$ with period $T_i$ and worst-case execution time $C_i$ contributes utilization:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

A generator or accompanying analysis can check schedulability conditions, for example the Liu and Layland bound for rate-monotonic scheduling:

$$U \le n\left(2^{1/n} - 1\right)$$

This bound is sufficient but not necessary. Worst-case execution times must come from measurement or static timing analysis of the compiled target code.

- **Coding standards:** generated C or C++ is often required to comply with rules such as MISRA C/C++ or AUTOSAR C++ guidelines. Compliance is verified with static analysis tools.

#### Middleware and Concurrency

Generated code for distributed systems must handle serialization, quality-of-service settings, callback threading, and lifecycle transitions. Concurrency structure (executors, callback groups, mutexes) should be derived from the model rather than added ad hoc.

---

### Traceability and Certification

Generators that emit **trace links** from requirements to model elements to code support evidence for safety standards. Common practices include:

- Emitting trace comments or identifiers in generated code (for example, `// TRACE: REQ-042, model element Patrol.Moving`).
- Storing trace models in a machine-readable format.
- Producing reports mapping requirements to generated functions and tests.

Relevant standards families include IEC 61508 (functional safety), ISO 13849 and IEC 62061 (machinery safety), ISO 26262 (automotive), DO-178C (avionics), and IEC 61131-3 (PLC languages). Under such standards, **tool qualification** may be required: either the generator is qualified for its intended use, or its output is verified independently (through testing, reviews, and static analysis). Requirements depend on the standard, the safety integrity level, and the certifying body.

---

### Verification of Generated Code

| Approach | Description |
| --- | --- |
| **Static analysis** | Compile with strict warnings; run linters and analyzers on generated code |
| **Unit tests** | Test generated modules against expected behavior derived from the model |
| **Back-to-back testing** | Run model simulation and generated code with identical inputs; compare outputs within tolerance |
| **Golden-file tests** | Compare generator output with approved reference text |
| **Property-based tests** | Generate random valid models; check invariants of the output (compiles, deterministic, no unreachable states) |
| **Formal verification** | Model-check the model, and where feasible verify code against it |
| **Coverage measurement** | Measure model coverage and code coverage; investigate unexplained gaps |
| **Fault injection** | Test generated fault-handling paths with injected sensor or actuator faults |

**Back-to-back test sketch:**

```python
import math

def back_to_back(model_step, generated_step, inputs, tol=1e-6):
    """Compare two step functions on identical input sequences."""
    for k, u in enumerate(inputs):
        y_model = model_step(u)
        y_code = generated_step(u)
        if not math.isclose(y_model, y_code, rel_tol=tol, abs_tol=tol):
            raise AssertionError(
                f"Mismatch at step {k}: model={y_model}, code={y_code}")
```

**Explanation:** Tolerances are needed because floating-point and fixed-point implementations can differ slightly from the reference model. The tolerance must be justified by the application's accuracy requirements.

---

### Generator Engineering Practices

1. **Validate first.** Never generate from an invalid model; fail with clear diagnostics that point to model elements.
2. **Keep templates thin.** Compute values in a model query or M2M step, and use templates only for layout.
3. **Use an intermediate representation** when supporting several targets, so each back end is small.
4. **Make output deterministic.** Sort collections, avoid timestamps in output, and fix random seeds so identical models yield identical files.
5. **Format output** with the project formatter (for example, clang-format) as a post-processing step.
6. **Version everything together.** Store models, generator, and templates in version control, and pin generator versions in CI.
7. **Test the generator.** Use golden files, compilation tests, and property-based tests.
8. **Provide readable output.** Developers will read and debug generated code; choose meaningful names and preserve comments from model documentation.
9. **Support incremental generation** for large models by regenerating only affected files, using trace links or content hashes.
10. **Fail the build on drift.** In CI, regenerate and check that the committed generated files match, or exclude generated files from version control and generate during the build.

```mermaid
flowchart TD
    A[Developer edits model] --> B[Commit to version control]
    B --> C[CI: validate model]
    C -->|invalid| X[Fail build with diagnostics]
    C -->|valid| D[CI: run generator, pinned version]
    D --> E[CI: format and compile]
    E --> F[CI: static analysis and unit tests]
    F --> G[CI: back-to-back or simulation tests]
    G -->|fail| X
    G -->|pass| H[Publish artifacts and trace report]
```

**Explanation:** The generator runs inside continuous integration, so every model change is validated, regenerated, compiled, and tested, and results are reproducible.

---

### Common Pitfalls

- **Editing generated files by hand**, which loses changes at the next regeneration. Use the generation gap pattern.
- **Non-deterministic generation** (unordered maps, timestamps), producing noisy diffs and irreproducible builds.
- **Business logic in templates**, which is hard to test and reuse.
- **Generating from unvalidated models**, which shifts errors into compilation or run time.
- **Ignoring numerical semantics**, such as differences between floating-point and fixed-point behavior or integer overflow rules between model and target.
- **Unmodeled timing**: generated code that is functionally correct but misses deadlines on the target hardware.
- **Round-trip assumptions**: expecting that edited code can regenerate the model.
- **Unreadable output** that hinders debugging and code review.
- **Unpinned generator versions**, so results change silently when tools update.
- **Skipping tool qualification** in regulated domains without an alternative verification argument.
- **Over-generation**: generating trivially small artifacts through a heavyweight tool chain, which adds cost without benefit.

---

### Conclusion

Automatic code generation converts validated models into implementation artifacts consistently and repeatably, and is a central mechanism of model-based engineering for robotics and automation. Effective practice combines strong model validation, a code-oriented intermediate representation, thin templates or AST builders, strict separation between generated and hand-written code, deterministic and versioned generation, and layered verification through static analysis, back-to-back testing, and traceability. Verified generation covers the fidelity of code to the model, not the fidelity of the model to the physical system, so timing, hardware, and environment assumptions still require separate validation. Tool options, syntax, and standard requirements vary by version and jurisdiction and should be confirmed against current documentation.

**Next Steps**

**Related Topics**

- Template engines in depth: Jinja2, Xtend, Acceleo, EGL
- Intermediate representations and multi-target back ends
- Simulink, Embedded Coder, and model-in-the-loop to hardware-in-the-loop workflows
- IEC 61131-3 code generation and PLCopen XML
- ROS 2 node, launch, and interface generation
- Tool qualification and certification evidence (IEC 61508, ISO 26262, DO-178C)
- MISRA C/C++ compliance for generated code
- Symbolic code generation for kinematics and dynamics
- Back-to-back testing and equivalence checking
- Incremental and round-trip code generation
- Model-driven continuous integration pipelines
- Reproducible builds and generator versioning
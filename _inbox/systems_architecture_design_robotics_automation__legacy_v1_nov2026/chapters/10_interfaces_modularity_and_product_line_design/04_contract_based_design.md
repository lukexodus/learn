## Contract Based Design


### Overview

**Contract-Based Design (CBD)** is a compositional design methodology in which each component of a system is specified by a **contract**: a formal statement of what the component *assumes* about its environment and what it *guarantees* in return, provided those assumptions hold. Contracts allow architects to reason about a system by combining component specifications rather than by inspecting implementations, enabling independent development, substitution, and verification of modules.

In Systems Architecture & Design for Robotics & Automation, contracts apply at many levels: a perception module that guarantees pose accuracy if lighting and frame-rate assumptions hold; a motion controller that guarantees tracking error bounds if the plant's payload stays within limits; a fleet manager that guarantees deadlock freedom if robots report state at a minimum rate. Contracts give a rigorous basis for interface agreements, modularity, and product line variant composition.

**Key Points**

- A contract is an **assume-guarantee** pair: the component promises the guarantee only when the environment satisfies the assumption.
- Contracts support **compositional reasoning**: system-level properties are derived from component contracts without re-examining internals.
- Contracts support **refinement**: a design can be decomposed top-down, with each refinement step provably preserving higher-level guarantees.
- Contracts support **substitutability**: any implementation satisfying the contract can replace another, which is the formal basis of modular product lines.
- Contracts span multiple **viewpoints** (functional, timing, safety, power, thermal, mechanical) and can be checked by testing, simulation, runtime monitoring, or formal verification.

### Historical and Conceptual Foundations

| Concept | Origin | Contribution |
| --- | --- | --- |
| **Hoare logic** | C.A.R. Hoare (1969) | Pre/postcondition triples for program correctness |
| **Design by Contract** | Bertrand Meyer (Eiffel) | Preconditions, postconditions, class invariants as executable specifications |
| **Interface automata / interface theories** | de Alfaro and Henzinger | Assumption-guarantee reasoning for reactive components |
| **Assume-guarantee reasoning** | Pnueli, Misra and Chandy, Abadi and Lamport | Compositional verification of concurrent systems |
| **Meta-theory of contracts** | Benveniste et al. (SPEEDS, CESAR projects) | Algebra of contracts: composition, quotient, refinement |
| **Contract-based design in CPS** | Sangiovanni-Vincentelli et al. | Platform-Based Design and contract algebra for cyber-physical systems |

Terminology and notation differ across these traditions; the definitions below follow the widely used assume-guarantee contract algebra.

### Formal Definition

#### Assume-Guarantee Contracts

Let a **component** $M$ be characterized by a set of behaviors (traces, signals, or executions) $\mathcal{B}(M)$. A **contract** is a pair:

$$C = (A, G)$$

where $A$ is the **assumption** (a set of environment behaviors or a predicate over them) and $G$ is the **guarantee** (a set of behaviors or a predicate over them).

A component $M$ **implements** (satisfies) contract $C$ if, for every behavior in which the environment satisfies $A$, the component's behavior satisfies $G$:

$$M \models C \iff \mathcal{B}(M) \cap A \subseteq G$$

An **environment** $E$ satisfies (is an environment for) $C$ if $\mathcal{B}(E) \subseteq A$.

#### Saturated (Normal) Form

A contract is often normalized so that the guarantee is weakened outside the assumption, making the guarantee "conditional" explicitly:

$$G_{\text{sat}} = G \cup \neg A$$

Two contracts are **equivalent** if their saturated forms coincide. Saturation makes refinement and composition operations well-defined. In this form, the contract $(A, G)$ is read as the implication $A \Rightarrow G$.

#### Consistency and Compatibility

- A contract is **consistent** if at least one implementation exists, meaning $G_{\text{sat}} \neq \emptyset$.
- A contract is **compatible** if at least one legal environment exists, meaning $A \neq \emptyset$.
- Inconsistent or incompatible contracts signal specification errors, which is why these checks are early design-validation steps.

### Contract Refinement

**Refinement** captures the notion that one contract can safely replace another. Contract $C' = (A', G')$ **refines** $C = (A, G)$, written $C' \preceq C$, if:

$$A \subseteq A' \quad \text{and} \quad G'_{\text{sat}} \subseteq G_{\text{sat}}$$

Interpretation:

- The refined contract **accepts at least as many environments** (weaker or equal assumptions).
- The refined contract **promises at least as much** (stronger or equal guarantees, under the saturated view).

This mirrors the Liskov Substitution Principle: a substitute may weaken preconditions and strengthen postconditions. Refinement guarantees that any environment valid for $C$ remains valid for $C'$, and any property guaranteed by $C$ still holds under $C'$.

**Example: Gripper Driver Refinement**

|  | Assumption | Guarantee |
| --- | --- | --- |
| $C$ (abstract) | Commanded force in $[5, 50]$ N | Achieved force within $\pm 10\%$ of command |
| $C'$ (vendor A) | Commanded force in $[2, 80]$ N | Achieved force within $\pm 5\%$ of command |
| $C''$ (vendor B) | Commanded force in $[10, 40]$ N | Achieved force within $\pm 5\%$ of command |

$C'$ refines $C$ (accepts a larger range, guarantees tighter accuracy). $C''$ does **not** refine $C$ because it tightens the assumption; a consumer commanding 6 N is within the abstract contract but outside vendor B's.

### Contract Composition

#### Parallel Composition

When components $M_1 \models C_1$ and $M_2 \models C_2$ are connected, the composite $M_1 \| M_2$ satisfies the **composed contract** $C_1 \otimes C_2$. In saturated form, the guarantee is the intersection of guarantees, and the assumption is what remains that neither component's guarantee already discharges:

$$G_{12} = G_1 \cap G_2$$



$$A_{12} = (A_1 \cap A_2) \cup \neg G_{12}$$

Intuition: the composite's assumption on the outside world is reduced by the amount of the assumptions that the components satisfy *for each other*. If component 1's guarantee provides what component 2 assumes, that assumption need not be imposed on the external environment.

#### Conjunction (Multiple Viewpoints)

Different teams may specify contracts for the same component from different viewpoints (timing, safety, energy). The **conjunction** $C_1 \wedge C_2$ is the contract that satisfies both simultaneously:

$$G_{\wedge} = G_1 \cap G_2, \qquad A_{\wedge} = A_1 \cup A_2$$

(in saturated form, the conjunction weakens assumptions by union while strengthening guarantees by intersection). Conjunction supports multi-viewpoint design, where each discipline maintains its own contract on a shared component.

#### Quotient (Contract Synthesis)

Given a system-level contract $C$ and an already-chosen component contract $C_1$, the **quotient** $C / C_1$ is the weakest contract $C_2$ such that $C_1 \otimes C_2 \preceq C$. It answers: *what must the remaining part of the system provide so that the whole meets the top-level requirement?* Quotients enable top-down decomposition and reuse of legacy components.

#### Operation Summary

| Operation | Purpose | Typical Use |
| --- | --- | --- |
| **Refinement** $\preceq$ | Check that an implementation contract can replace a specification | Component substitution, vendor selection |
| **Composition** $\otimes$ | Derive system contract from component contracts | Bottom-up integration analysis |
| **Conjunction** $\wedge$ | Merge viewpoints on the same component | Timing plus safety plus power |
| **Quotient** $/$ | Derive the missing part's contract | Top-down requirements allocation, legacy reuse |
| **Consistency/compatibility check** | Detect unsatisfiable specifications | Early design validation |

### Compositional Reasoning Workflow

```mermaid
flowchart TD
    A[System-level requirement as contract C] --> B[Decompose architecture into components]
    B --> C[Assign component contracts C1..Cn]
    C --> D{Composition refines C?}
    D -->|No| E[Adjust contracts or architecture]
    E --> C
    D -->|Yes| F[Implement each component independently]
    F --> G[Verify each component against its contract]
    G --> H{All satisfy?}
    H -->|No| I[Fix implementation or renegotiate contract]
    I --> F
    H -->|Yes| J[System guarantee holds by composition]
    J --> K[Integration testing and runtime monitoring]
```

The central benefit is that the check "does the composition refine the system contract?" is performed on **contracts** (small, abstract) rather than on the full implementations, which reduces verification complexity and permits parallel development.

### Contract Specification Languages and Formalisms

| Formalism | Expressiveness | Typical Tools/Ecosystems |
| --- | --- | --- |
| **Predicates on inputs/outputs** | Static, functional | Code assertions, DbC libraries, JML, ACSL |
| **Linear Temporal Logic (LTL)** | Ordering and liveness over time | Model checkers (NuSMV, SPIN) |
| **Signal Temporal Logic (STL)** | Real-valued signals with timing bounds | Falsification and monitoring tools |
| **Metric Temporal Logic (MTL)** | Bounded-time properties | Runtime verification |
| **Timed automata / interface automata** | State-based timed behavior | UPPAAL |
| **Contract-based SysML/AADL annexes** | Architecture-level contracts | AADL AGREE, SysML-based MBSE tools |
| **OCL / structured natural language** | Constraints on models | Model-based engineering tools |
| **Type systems and refinement types** | Statically checked properties | Typed languages, unit-of-measure libraries |
| **Behavior contracts in components** | Protocols and sequences | Session types, protocol state machines |

Tool availability and features change over time; consult current documentation before selecting a toolchain.

#### Example: Temporal Contract in STL

A motion controller contract for a mobile robot:

- **Assumption**: obstacle detections arrive at least every 50 ms, and robot speed is at most 1.5 m/s.
- **Guarantee**: whenever an obstacle is detected within 1.0 m, the commanded speed falls below 0.2 m/s within 100 ms.

In STL-style notation:

$$A:\; \Box\,\big(\text{age}(\text{detection}) \le 0.05\big) \;\wedge\; \Box\,(v \le 1.5)$$



$$G:\; \Box\,\Big(d_{\text{obs}} < 1.0 \;\Rightarrow\; \Diamond_{[0,\,0.1]}\,(v_{\text{cmd}} < 0.2)\Big)$$

where $\Box$ means "always," $\Diamond_{[0,0.1]}$ means "eventually within 0.1 s," $d_{\text{obs}}$ is distance to the nearest obstacle, and $v_{\text{cmd}}$ is the commanded speed.

### Contract Viewpoints in Robotics and Automation

| Viewpoint | Example Assumption | Example Guarantee |
| --- | --- | --- |
| **Functional** | Input image within calibrated resolution | Detected object list with class labels |
| **Timing** | Trigger period 10 ms $\pm$ 0.5 ms | Response within 3 ms (WCET) |
| **Accuracy/quality** | Illumination above 200 lux, object within 2 m | Position error below 5 mm at 95% confidence |
| **Safety** | Safety-rated stop signal available within 20 ms | Robot reaches safe state within 200 ms |
| **Power/energy** | Supply between 22 and 26 V | Consumption below 60 W average |
| **Thermal** | Ambient below 40 °C | Housing temperature below 70 °C |
| **Mechanical** | Payload below 5 kg, CG within 50 mm | Repeatability of 0.05 mm |
| **Security** | Authenticated commands only | Rejects unauthenticated actuation requests |
| **Data** | Time-synchronized within 1 ms | Timestamped outputs in a declared frame |

Different viewpoints frequently interact: for example, a timing guarantee may depend on a thermal assumption because processors throttle when hot. Making these dependencies explicit as assumptions is one of the principal advantages of contract-based design.

### Worked Example: Pick-and-Place Cell Decomposition

**System-level contract $C_{\text{sys}}$**

- **Assume**: parts arrive on the conveyor at most 2 per second, within a $300 \times 200$ mm field of view, at speeds below 0.3 m/s.
- **Guarantee**: each part is placed in its bin within $\pm 2$ mm within 1.5 s of entering the field of view, with a placement success rate of at least 99%.

**Component contracts**

| Component | Assumption | Guarantee |
| --- | --- | --- |
| **Vision** ($C_V$) | Part within field of view; lighting above 300 lux; part speed at most 0.3 m/s | Pose estimate with error at most 0.8 mm and 1° within 150 ms of image capture |
| **Planner** ($C_P$) | Pose error at most 1 mm and 1°; pose age at most 200 ms | Collision-free trajectory delivered within 100 ms |
| **Arm controller** ($C_A$) | Trajectory delivered at least 300 ms before required start; payload at most 1 kg | Tracks trajectory within 0.5 mm; completes motion within 800 ms |
| **Gripper** ($C_G$) | Commanded force in $[5, 20]$ N; part mass at most 0.5 kg | Holds without slip; actuation within 120 ms |

**Budget check (timing)**

$$T_{\text{total}} = T_V + T_P + T_A + T_G = 150 + 100 + 800 + 120 = 1170 \text{ ms} \le 1500 \text{ ms}$$

The 330 ms remaining is timing margin. The conveyor travel during the pipeline delay, at 0.3 m/s over up to 250 ms of vision-to-plan latency, is $0.3 \times 0.25 = 75$ mm, which must be compensated by conveyor tracking; this is an *assumption* that the planner must be given conveyor velocity, and it should be added to $C_P$.

**Accuracy budget (worst-case and RSS)**

$$\epsilon_{\text{worst}} = 0.8 + 0.5 + \epsilon_G = 1.3 + \epsilon_G \text{ mm}$$



$$\epsilon_{\text{RSS}} = \sqrt{0.8^2 + 0.5^2 + \epsilon_G^2}$$

With gripper slip allowance $\epsilon_G = 0.5$ mm: $\epsilon_{\text{worst}} = 1.8$ mm and $\epsilon_{\text{RSS}} = \sqrt{0.64 + 0.25 + 0.25} = \sqrt{1.14} \approx 1.07$ mm. Both fit within the $\pm 2$ mm system guarantee, although the worst-case margin is only 0.2 mm; the RSS estimate assumes independent, roughly normal errors, which should be validated.

**Assumption discharge**

- Planner assumes pose age at most 200 ms: discharged by Vision (150 ms) plus transport latency, which requires a transport contract (at most 50 ms).
- Arm assumes trajectory arrives 300 ms early: discharged by the planner only if total upstream latency stays within the timing budget.
- Assumptions on lighting, conveyor speed, and part mass remain as **residual assumptions** on the external environment and appear in $C_{\text{sys}}$.

```mermaid
flowchart LR
    Env[Environment: parts, lighting, conveyor] -->|assumptions A_sys| V[Vision C_V]
    V -->|pose, age at most 200 ms| P[Planner C_P]
    P -->|trajectory 300 ms early| A[Arm Controller C_A]
    A -->|motion complete| G[Gripper C_G]
    G -->|placed part| Out[Guarantee G_sys]
    Env -.->|conveyor velocity| P
    Env -.->|part mass at most 0.5 kg| G
```

### Implementing Contracts in Code

#### Runtime Assertions (Design by Contract)

```python
import functools
import time

class ContractViolation(Exception):
    pass

def contract(pre=None, post=None):
    """Attach precondition and postcondition checks to a function."""
    def decorator(fn):
        @functools.wraps(fn)
        def wrapper(*args, **kwargs):
            if pre is not None and not pre(*args, **kwargs):
                raise ContractViolation(f"{fn.__name__}: precondition violated")
            result = fn(*args, **kwargs)
            if post is not None and not post(result, *args, **kwargs):
                raise ContractViolation(f"{fn.__name__}: postcondition violated")
            return result
        return wrapper
    return decorator

@contract(
    pre=lambda force_n, **_: 5.0 <= force_n <= 50.0,           # assumption
    post=lambda achieved, force_n, **_: abs(achieved - force_n) <= 0.1 * force_n  # guarantee
)
def apply_grip(force_n):
    # hardware call would go here
    return force_n * 1.03
```

In production real-time code, assertions are often compiled out or replaced by lightweight monitors, so the enforcement strategy should be a deliberate design decision.

#### Runtime Monitor for a Timing Contract

```python
class TimingMonitor:
    """Checks: assumption = inputs arrive every <= 50 ms; guarantee = output within 100 ms."""
    def __init__(self, max_period_s=0.05, max_response_s=0.1):
        self.max_period = max_period_s
        self.max_response = max_response_s
        self.last_input = None
        self.pending = None

    def on_input(self, t):
        if self.last_input is not None and t - self.last_input > self.max_period:
            return "ASSUMPTION_VIOLATED"     # environment broke the contract
        self.last_input = t
        self.pending = t
        return "OK"

    def on_output(self, t):
        if self.pending is not None and t - self.pending > self.max_response:
            return "GUARANTEE_VIOLATED"      # component broke the contract
        self.pending = None
        return "OK"
```

The monitor distinguishes an **assumption violation** (blame the environment or upstream component) from a **guarantee violation** (blame the component). This blame attribution is a major diagnostic benefit of contracts; when an assumption is violated, the component's guarantee is no longer required, and the system should transition to a degraded or safe mode.

#### Type-Level Contracts (Units and Frames)

```cpp
// Strongly typed quantities encode part of the contract in the type system.
struct Meters { double v; };
struct Radians { double v; };

template <typename Frame>
struct Pose {
    Meters x, y;
    Radians yaw;
};

struct MapFrame {};
struct BaseFrame {};

// Signature guarantees: input is in the map frame, output is in the base frame.
Pose<BaseFrame> to_base(const Pose<MapFrame>& p, const Pose<MapFrame>& robot);
```

Static typing converts entire classes of unit and frame errors into compile-time failures, which is the cheapest form of contract enforcement.

### Verification Approaches

| Approach | Description | Strengths | Limits |
| --- | --- | --- | --- |
| **Formal verification** | Prove that a model satisfies the contract (model checking, theorem proving) | Exhaustive within the model | State explosion; model fidelity |
| **Contract-based simulation** | Simulate components with assumptions as generators and guarantees as checkers | Scalable, exercises realistic scenarios | Not exhaustive |
| **Falsification (search-based)** | Optimize inputs to try to violate a guarantee (e.g., STL robustness minimization) | Finds counterexamples efficiently | Cannot prove absence of violations |
| **Contract-based testing** | Generate tests from assumptions; assert guarantees | Directly traceable to specification | Coverage depends on generation strategy |
| **Runtime monitoring** | Observe execution and flag violations | Catches real-world deviations | Detection, not prevention; overhead |
| **Static analysis** | Prove absence of certain violations (ranges, null, overflow) in code | Early, automated | Conservative; false positives |
| **Hardware-in-the-loop** | Validate contracts against real devices | Realism | Cost, limited scenarios |

#### STL Robustness

For a signal $x(t)$ and an STL formula $\varphi$, the **robustness** $\rho(\varphi, x, t)$ is a real number whose sign indicates satisfaction (positive) or violation (negative) and whose magnitude indicates how strongly. For a simple predicate $x(t) < c$:

$$\rho(x < c, x, t) = c - x(t)$$

Falsification tools minimize $\rho$ over input signals; a negative value is a concrete counterexample to the guarantee. Robustness also serves as a quantitative margin measure, consistent with the margin concept used in interface budgets.

### Handling Uncertainty and Learning-Enabled Components

Machine-learning components (e.g., neural network perception) do not naturally admit crisp guarantees. Approaches to contract formulation include:

- **Statistical contracts**: guarantees hold with probability at least $1 - \delta$ under an assumed input distribution, e.g., $P(\text{error} \le 5\text{ mm}) \ge 0.95$.
- **Distribution/operational-domain assumptions**: assumptions describe the Operational Design Domain (ODD) in which performance was validated; leaving the ODD is an assumption violation.
- **Runtime assurance (simplex architecture)**: a verified safety controller monitors an unverified high-performance component and takes over when a safety contract is about to be violated.
- **Confidence and uncertainty outputs**: the guarantee includes a calibrated uncertainty estimate that downstream contracts assume.
- **Out-of-distribution detection**: a monitor that raises an assumption-violation flag when inputs look unlike training data.

```mermaid
flowchart LR
    S[Sensors] --> ML[Learned perception: high performance, unverified]
    S --> SafeP[Baseline perception: verified, conservative]
    ML --> Mon[Contract monitor and decision logic]
    SafeP --> Mon
    Mon -->|contract holds| Act[Use learned output]
    Mon -->|contract violated or OOD| Fallback[Use baseline or safe stop]
    Act --> Plant[Actuators]
    Fallback --> Plant
```

Statistical contracts compose less cleanly than logical ones: probabilities of independent guarantees multiply only under independence assumptions, which must be justified rather than assumed. Guarantees derived from finite test data carry sampling uncertainty [Inference].

### Contracts and Safety Assurance

- **Safety contracts** allocate safety goals to components as guarantees, with the assumptions describing required behavior from other elements. This aligns with the **Safety Element out of Context (SEooC)** concept in ISO 26262, where a component is developed against assumed conditions that the integrator must later confirm.
- **Assume-guarantee structures map to safety cases**: each guarantee is a claim; each assumption is either discharged by evidence elsewhere or becomes a residual condition of use. Argument notations such as Goal Structuring Notation (GSN) can link contract discharge to evidence.
- **Applicable standards** may include ISO 13849-1, IEC 62061, IEC 61508, ISO 10218, and ISO 26262, depending on the domain. Applicability and the acceptability of contract-based arguments vary by standard, regulator, and application.
- **Conditions of use** in supplier datasheets are effectively assumptions; integrators must verify them rather than trusting them implicitly.
- **Independence and freedom from interference**: contracts must state that a component's failure does not violate another's assumptions, or the composition argument is invalid.

### Contract-Based Design in Modularity and Product Lines

- **Module boundaries as contracts**: each module exposes a contract that hides internal variation. Any implementation refining the contract is a valid drop-in.
- **Platform contract and variant refinements**: the platform defines the abstract contract $C_{\text{plat}}$; each variant provides a refinement $C_v \preceq C_{\text{plat}}$. Applications written against $C_{\text{plat}}$ work with every variant.
- **Optional features as contract extensions**: optional capabilities are separate contracts (e.g., force-control contract) that a variant may additionally satisfy; capability discovery lets applications adapt.
- **Variant validity checking**: when a product is configured by selecting modules, composition of the selected contracts can be checked automatically against the product's system contract.
- **Supplier interchangeability**: procurement specifications can be written as contracts, and vendor datasheets checked for refinement, replacing subjective comparison.

**Example: Variant Compatibility Check**

| Module | Platform Contract | Variant X Contract | Refines? |
| --- | --- | --- | --- |
| Camera | Frame rate 30 Hz, latency at most 40 ms | 60 Hz, 25 ms | Yes |
| Camera | Frame rate 30 Hz, latency at most 40 ms | 15 Hz, 20 ms | No (rate guarantee weaker) |
| Compute | Executes planner within 20 ms given 4 cores | Requires 8 cores | No (stronger assumption) |
| Battery | Supplies 24 V, up to 10 A | Supplies 24 V, up to 15 A | Yes |

```python
def refines(a_new, g_new, a_old, g_old):
    """Interval-style refinement check.
    a_*: assumption intervals (lo, hi) on an input; g_*: guarantee intervals on an output.
    New contract refines old if it accepts a superset of inputs (a_old inside a_new)
    and guarantees a subset of outputs (g_new inside g_old)."""
    assumption_ok = a_new[0] <= a_old[0] and a_new[1] >= a_old[1]
    guarantee_ok  = g_new[0] >= g_old[0] and g_new[1] <= g_old[1]
    return assumption_ok and guarantee_ok

# Vendor A vs abstract gripper contract (force command in N, force error in %)
print(refines(a_new=(2, 80), g_new=(-5, 5), a_old=(5, 50), g_old=(-10, 10)))  # True
print(refines(a_new=(10, 40), g_new=(-5, 5), a_old=(5, 50), g_old=(-10, 10))) # False
```

### Contracts and Interface Documentation

Contract-based design and Interface Control Documents (ICDs) are complementary. An ICD records the interface agreement; the assume-guarantee form makes its *obligations* explicit and machine-checkable.

| ICD Element | Contract Interpretation |
| --- | --- |
| Provider "shall" statements | Guarantees $G$ |
| Consumer "shall" statements and operating limits | Assumptions $A$ |
| Timing budgets | Timing viewpoint contract |
| Fault behavior tables | Guarantees under specified assumption violations (degraded-mode contracts) |
| Verification matrix | Evidence for discharge of each contract clause |
| Interface change process | Refinement check before baseline update |

### Degraded Modes and Layered Contracts

Real systems must specify what happens when assumptions fail. A common pattern is a **contract hierarchy** with graded assumptions and guarantees:

| Mode | Assumption | Guarantee |
| --- | --- | --- |
| **Nominal** | All sensors healthy; lighting normal | Full speed, full accuracy |
| **Degraded** | One camera failed or lighting reduced | Reduced speed (0.5 m/s), reduced accuracy |
| **Safe state** | Any critical assumption violated | Controlled stop within 500 ms |

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: assumption A1 violated (sensor loss)
    Degraded --> Nominal: A1 restored and stable
    Degraded --> SafeState: assumption A2 violated (critical)
    Nominal --> SafeState: assumption A2 violated (critical)
    SafeState --> Nominal: reset after diagnostics
```

Each mode carries its own contract, and the mode-transition logic is itself specified so that some contract is always in force. This ensures the system never enters a state where no guarantee is defined.

### Contract Negotiation and Evolution

- **Contract negotiation** between teams treats assumptions and guarantees as tradeable: a provider may relax a guarantee if the consumer relaxes an assumption elsewhere, and budgets are rebalanced (timing, accuracy, power).
- **Assumption tracking**: maintain a register of assumptions with owners, sources of evidence, and status (open, discharged, invalidated). Unowned assumptions are a common cause of integration failures.
- **Change control**: any change to a contract requires a refinement check against consumers (the new contract should refine the old one to be a safe drop-in). Non-refining changes are breaking changes and require coordinated updates and versioning.
- **Traceability**: link each contract clause to system requirements, verification evidence, and monitors.

### Toolchain Patterns

```mermaid
flowchart TD
    Req[System requirements] --> Model[Architecture model: SysML, AADL]
    Model --> Cont[Contract definitions: assume-guarantee]
    Cont --> Check[Consistency, compatibility, refinement checks]
    Cont --> Gen[Generate monitors, tests, stubs]
    Gen --> Sim[Simulation and falsification]
    Gen --> HIL[Hardware-in-the-loop tests]
    Gen --> RT[Runtime monitors in deployed system]
    Sim --> Evidence[Verification evidence and traceability]
    HIL --> Evidence
    RT --> Evidence
    Check --> Evidence
    Evidence --> Case[Assurance case]
```

Representative technique families (specific tools and versions vary; verify current capabilities before adopting):

- **Architecture-level contract checking**: contract annexes and compositional verifiers in AADL and SysML-based environments.
- **Model checking and SMT-based verification**: temporal-logic and constraint solvers for component and composition proofs.
- **STL monitoring and falsification**: signal-based runtime monitors and search-based counterexample generation for cyber-physical systems.
- **Deductive program verification**: annotation languages (e.g., JML, ACSL) for code-level pre/postconditions.
- **Runtime verification frameworks**: lightweight monitors synthesized from temporal properties.
- **Middleware-level checks**: QoS deadlines, lifespan, and liveliness policies in DDS/ROS 2 act as enforceable timing contracts.

### Practical Guidelines for Writing Good Contracts

- Write **assumptions as weak as possible** and **guarantees as strong as achievable**, subject to feasibility; overly strong assumptions make components fragile, and weak guarantees make composition impossible.
- State assumptions **on the environment only**, in terms observable at the interface, never in terms of internal state.
- Make every clause **testable and monitorable**, with units, frames, tolerances, and time bases.
- Separate **viewpoints** and combine them by conjunction rather than mixing all concerns in one clause.
- Specify **behavior on assumption violation** (degraded or safe mode), not just nominal behavior.
- Include **quantified margins** so integration surprises are absorbed by budget rather than redesign.
- Keep contracts **versioned** and subject to refinement checks at every change.
- Avoid **circular assumption-guarantee reasoning** without a well-founded argument (for example, component 1 assumes component 2's guarantee while 2 assumes 1's); such circularity is sound only under conditions such as causality and induction over time steps.

#### Circular Reasoning Caveat

Assume-guarantee reasoning with cyclic dependencies can be unsound if each component's guarantee is justified only by the other's. Sound rules typically require that guarantees hold *up to time $t$* whenever assumptions hold *up to time $t$*, and that the guarantee at time $t+1$ depends only on assumptions up to $t$ (a causality or "strictly-later" condition), which permits induction over time:

$$\forall t:\; \big(A \text{ holds on } [0,t]\big) \Rightarrow \big(G \text{ holds on } [0,t+1]\big)$$

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Implicit assumptions | Integration failures when hidden conditions are violated | Assumption register; require every datasheet condition to become an explicit clause |
| Vacuous contracts | Contract satisfied trivially (empty assumption set or unsatisfiable guarantee) | Consistency and compatibility checks |
| Over-strong assumptions | Component unusable outside narrow conditions | Weaken assumptions; add degraded-mode contracts |
| Over-weak guarantees | Composition cannot prove system properties | Strengthen guarantees; refine through negotiation |
| Ignoring timing viewpoint | Functional correctness without deadline satisfaction | Include latency, rate, jitter clauses; monitor them |
| Unmonitored assumptions | Silent violations in the field | Runtime monitors distinguishing assumption from guarantee violations |
| Contract drift | Implementation diverges from specification | Automated conformance tests, generated monitors, CI checks |
| Treating statistical guarantees as absolute | False confidence in ML components | State probability, distribution, and ODD explicitly; use runtime assurance |
| Circular dependencies | Unsound compositional argument | Use causality-based rules and explicit inductive arguments |
| Contract explosion | Unmanageable number of clauses | Group by viewpoint; prioritize interface-critical clauses; tool support |
| Skipping refinement checks on change | Silent breakage of consumers | Make refinement analysis a gate in change control |

### Contract Design Checklist

1. Is every component's contract stated as assumptions on the environment and guarantees on its behavior?
2. Are contracts consistent (implementable) and compatible (environment exists)?
3. Do the component contracts, composed, refine the system-level contract?
4. Are all viewpoints (functional, timing, accuracy, safety, power, thermal, mechanical, security) covered where relevant?
5. Are units, frames, tolerances, and time bases explicit in every clause?
6. Are residual assumptions on the external environment collected and documented?
7. Is behavior under assumption violation defined (degraded and safe modes)?
8. Does each clause have a verification method and a runtime monitor where feasible?
9. Are timing and accuracy budgets closed with margin?
10. Are learning-enabled components wrapped with statistical contracts, ODD definitions, and runtime assurance?
11. Are contract changes checked for refinement and versioned accordingly?
12. Are safety-relevant contracts linked to the assurance case and placed under stricter change control?
13. Do variants refine the platform contract, and is this checked automatically?

### Conclusion

Contract-based design turns interface agreements into precise, composable, and verifiable obligations. By expressing each component as an assume-guarantee pair, architects can reason about system-level behavior from component contracts, allocate requirements top-down through quotient and refinement, integrate supplier components on the basis of refinement checks, and monitor deployed systems by distinguishing environment failures from component failures. In robotics and automation, where timing, physical safety, sensor uncertainty, and learning-enabled components complicate integration, contracts provide the discipline that keeps modular and product line architectures analyzable and evolvable. Effective practice combines multi-viewpoint contracts, quantified margins, degraded-mode specifications, automated refinement checking, and runtime monitoring within a traceable assurance argument.

**Next Steps**

- Assume-guarantee reasoning and contract algebra (composition, conjunction, quotient)
- Signal Temporal Logic, robustness semantics, and falsification of cyber-physical systems
- Runtime verification and monitor synthesis
- Runtime assurance and the simplex architecture for learning-enabled components
- AADL and SysML contract annexes in Model-Based Systems Engineering
- Safety cases, GSN, and SEooC integration
- Timing analysis, WCET, and end-to-end latency contracts
- Interface Control Documents and machine-readable interface definitions
- API design, versioning, and compatibility checking
- Feature modeling and variability management in product lines
- Operational Design Domain specification and out-of-distribution detection
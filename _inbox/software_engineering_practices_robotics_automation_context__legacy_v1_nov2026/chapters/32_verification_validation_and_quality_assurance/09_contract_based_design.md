## Contract Based Design


### Overview

Contract-based design (CBD) is a compositional methodology in which each component of a system is specified by an explicit **contract**: a pair consisting of an **assumption** about the environment in which the component will operate and a **guarantee** that the component promises to provide whenever the assumption holds. Components are developed, verified, and replaced independently against their contracts, and system-level properties are derived by reasoning over contracts, without re-analyzing component internals.

The idea has several lineages:

- **Design by Contract** (Meyer, Eiffel): preconditions, postconditions, and class invariants on software routines.
- **Assume-guarantee reasoning** (Misra and Chandy, Jones, Pnueli): rely-guarantee conditions for concurrent and reactive programs.
- **Interface theories** (de Alfaro and Henzinger): interface automata and modal specifications for component compatibility.
- **Assume-guarantee contract algebras** (Benveniste et al., Sangiovanni-Vincentelli et al.): a formal algebra with refinement, composition, conjunction, and quotient operators, used in cyber-physical systems and platform-based design.

In robotics and automation, CBD is used to divide a safety argument across perception, planning, control, and actuation components, and across teams and suppliers, so that each party can verify its piece against a documented interface.

**Key Points**

- A contract is a pair $C=(A,G)$: the component must satisfy $G$ **whenever** the environment satisfies $A$. If $A$ is violated, the contract imposes no obligation on the component.
- A contract's meaning is a set of behaviors. Contracts are compared, composed, and combined by set operations and algebraic rules, which is what makes compositional reasoning rigorous.
- Contracts should be written in **saturated** (normal) form, $G\equiv A\to G$, so that equivalent contracts compare as equal and refinement checks are sound and simple.
- **Refinement** replaces a contract with a more specific one (weaker assumptions, stronger guarantees). It is the basis of substitutability and of top-down decomposition.
- **Composition** of contracts yields the contract of the combined system. **Quotient** solves the inverse problem: finding the contract that a missing component must satisfy.
- Contracts are only as good as their assumptions. Assumptions about the environment must themselves be validated, monitored at runtime, or discharged by another component's guarantee.
- Circular assume-guarantee reasoning is sound only under additional conditions, such as a well-founded ordering, a safety restriction, or an inductive argument over time.

### Foundations

#### Behavior sets and contracts

Fix a universe $\Sigma$ of **behaviors** (traces, executions, input/output signal histories). A **component** is modeled by a set of behaviors $M\subseteq\Sigma$ it can exhibit, or, in an input/output setting, by a relation between input and output behaviors.

An **assume-guarantee contract** is a pair $C=(A,G)$ of behavior sets:

- $A\subseteq\Sigma$: the **assumption**, constraining the environment.
- $G\subseteq\Sigma$: the **guarantee**, constraining the component.

A component $M$ **implements** (satisfies) $C$, written $M\models C$, iff:

$$M\cap A\ \subseteq\ G$$

Equivalently, with $\neg A$ the complement of $A$:

$$M\ \subseteq\ G\cup\neg A$$

A component that is placed in an environment $E$ **fits** the contract if $E\subseteq A$. Then $M\cap E\subseteq G$: the composed behavior satisfies the guarantee.

#### Saturation

The pair $(A,G)$ and the pair $(A,\ G\cup\neg A)$ admit exactly the same implementations. The **saturated form** replaces $G$ with $G'=G\cup\neg A$ (informally "$A\to G$"). In saturated form:

$$C\ \text{is saturated}\iff G=G\cup\neg A$$

Saturation is a canonical representative: two contracts have the same set of implementations iff their saturated forms are equal. Use it before comparing, composing, or refining contracts. Unless stated otherwise, the operators below assume saturated contracts.

#### Environments and implementations

A contract defines two sets of valid artifacts:

$$\mathcal{I}(C)=\{M\mid M\cap A\subseteq G\}\qquad\mathcal{E}(C)=\{E\mid E\subseteq A\}$$

$\mathcal{I}(C)$ is the set of **implementations** and $\mathcal{E}(C)$ is the set of **environments**. A contract is **consistent** if $\mathcal{I}(C)\neq\emptyset$ and **compatible** if $\mathcal{E}(C)\neq\emptyset$.

| Property | Condition (saturated form) | Meaning |
| --- | --- | --- |
| Consistent | $G\neq\emptyset$ | Some behavior satisfies the guarantee, so an implementation exists |
| Compatible | $A\neq\emptyset$ | Some environment satisfies the assumption, so the contract can be used |
| Vacuous | $A=\emptyset$ | No environment is permitted, so the guarantee is trivially true and says nothing useful |
| Trivial guarantee | $G=\Sigma$ | Any behavior is accepted. Often a sign of an under-specified guarantee |

A contract that is inconsistent or incompatible is a defect in the specification, and tools should flag it before any implementation work starts.

#### Hoare triples as a special case

A Hoare triple $\{P\}\ S\ \{Q\}$ is a contract in which the assumption is a precondition on the initial state and the guarantee is a postcondition on the final state. Assume-guarantee contracts generalize this to reactive systems and to behaviors over time, where assumptions and guarantees constrain entire input and output traces.

### Contract Algebra

#### Refinement

Contract $C'=(A',G')$ **refines** $C=(A,G)$, written $C'\preceq C$, iff:

$$A\subseteq A'\qquad\text{and}\qquad G'\subseteq G\quad(\text{in saturated form})$$

In words, a refined contract **accepts at least as many environments** (weaker assumption) and **promises at least as much** (stronger guarantee). Refinement implies $\mathcal{I}(C')\subseteq\mathcal{I}(C)$ and $\mathcal{E}(C)\subseteq\mathcal{E}(C')$, so any implementation of $C'$ is an implementation of $C$, and any environment of $C$ is an environment of $C'$. This is **substitutability**: a component certified against $C'$ can be used wherever $C$ is required.

A common error is reversing the direction for assumptions. Strengthening an assumption makes the contract **easier** for the component, but it is not a refinement because it narrows the set of environments.

#### Composition

Given two contracts $C_1=(A_1,G_1)$ and $C_2=(A_2,G_2)$ in saturated form, their **composition** $C_1\otimes C_2=(A,G)$ is:

$$G=G_1\cap G_2$$



$$A=(A_1\cap A_2)\ \cup\ \neg(G_1\cap G_2)$$

with $A$ understood relative to the combined behavior space. The guarantee of the composite is the conjunction of the two guarantees, and the composite's assumption is what remains **not already discharged by the components themselves**: an environment is acceptable if it meets both assumptions, or if the two components together already fail their guarantees (in which case the saturated form places no restriction).

In the common **interface-style** case, where each component's guarantee supplies part of the other's assumption, this simplifies. The composite assumption is the part of $A_1\cap A_2$ that is **not** guaranteed by $G_1$ and $G_2$ to each other.

**Worked example (two components in series).** A planner provides a trajectory to a tracking controller:

| Component | Assumption $A$ | Guarantee $G$ |
| --- | --- | --- |
| Planner $P$ | Obstacle map age $\le 100$ ms, obstacle speed $\le 2$ m/s | Planned trajectory clears every obstacle by $\ge 0.8$ m and has speed $\le 1.5$ m/s and acceleration $\le 2$ m/s² |
| Controller $K$ | Reference speed $\le 1.5$ m/s, acceleration $\le 2$ m/s² | Tracking error $\le 0.2$ m, applied torque within actuator limits |

$K$'s assumption is **discharged** by $P$'s guarantee, so it does not appear in the composite assumption. The composite contract becomes:

| Composite $P\otimes K$ |  |
| --- | --- |
| Assumption | Obstacle map age $\le 100$ ms, obstacle speed $\le 2$ m/s |
| Guarantee | Clearance of the planned trajectory $\ge 0.8$ m, tracking error $\le 0.2$ m, so the executed path clears every obstacle by $\ge 0.6$ m (the planner clearance minus the tracking error) |

This last step is **contract-level reasoning**: the composite guarantee is derived from component contracts alone, by interval arithmetic on the stated bounds, with no reference to planner or controller internals.

#### Conjunction

The **conjunction** $C_1\wedge C_2$ combines two contracts on the **same** component, representing the simultaneous satisfaction of multiple viewpoints or requirements (for example, safety and performance, or requirements from two stakeholders):

$$G=G_1\cup G_2\ \ (\text{saturated form})\qquad A=A_1\cup A_2$$

Under the stated convention, the conjunction is the **greatest lower bound** under refinement: an implementation satisfies $C_1\wedge C_2$ iff it satisfies both $C_1$ and $C_2$. The conjunction can be inconsistent even when each part is consistent, which is how conflicting requirements are detected.

#### Quotient

The **quotient** $C/C_1$ answers: given a system-level contract $C$ and an already-chosen component with contract $C_1$, what must the **remaining** component satisfy? It is the weakest contract $C_2$ such that $C_1\otimes C_2\preceq C$.

Quotient supports **top-down design** and **supplier specification**: after reserving part of a requirement for known parts, the remainder is the contract handed to the next team.

#### Summary of operators

| Operator | Symbol | Purpose | Result |
| --- | --- | --- | --- |
| Refinement | $C'\preceq C$ | Substitutability, decomposition check | Boolean |
| Composition | $C_1\otimes C_2$ | Combine components working together | Contract of the combined system |
| Conjunction | $C_1\wedge C_2$ | Combine requirements on one component | Contract satisfying both |
| Quotient | $C/C_1$ | Specify a missing component | Weakest contract that completes the system |
| Saturation | $\mathrm{sat}(C)$ | Normalize | Canonical form |

### Hierarchical Decomposition

CBD supports a top-down and bottom-up methodology organized as a tree of contracts.

```mermaid
flowchart TD
    SYS["System contract C: assume operating conditions, guarantee safe navigation"] --> PERC["Perception contract C_p"]
    SYS --> PLAN["Planning contract C_pl"]
    SYS --> CTRL["Control contract C_c"]
    SYS --> MON["Safety monitor contract C_m"]
    PERC --> PERC1["Detector contract"]
    PERC --> PERC2["Tracker contract"]
    PLAN --> PLAN1["Global planner contract"]
    PLAN --> PLAN2["Local planner contract"]
    CTRL --> CTRL1["Velocity loop contract"]
    CTRL --> CTRL2["Joint torque loop contract"]
    PERC -. "G_p discharges A_pl" .-> PLAN
    PLAN -. "G_pl discharges A_c" .-> CTRL
```

The workflow alternates between two checks:

1. **Decomposition check (vertical):** the composition of the child contracts **refines** the parent contract. $C_1\otimes C_2\otimes\cdots\otimes C_n\preceq C$.
2. **Implementation check (horizontal at the leaf):** each component implementation satisfies its contract, $M_i\models C_i$, by testing, model checking, theorem proving, or runtime monitoring.

If both checks pass, then the composition of the implementations satisfies the system contract:

$$\Big(\forall i:\ M_i\models C_i\Big)\ \wedge\ \Big(\bigotimes_i C_i\preceq C\Big)\ \Longrightarrow\ \Big(\prod_i M_i\Big)\models C$$

where $\prod$ denotes parallel composition of the components. This is the central soundness principle of the methodology.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Assume-Guarantee Contract Composition (svg_diagram)</title>
<rect width="720" height="340" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Assume-Guarantee Contract Composition (svg_diagram)</text>
<rect x="40" y="70" width="200" height="110" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="140" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Component 1</text>
<text x="140" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Assume A1</text>
<text x="140" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Guarantee G1</text>
<rect x="320" y="70" width="200" height="110" rx="8" fill="#e8f1fb" stroke="#1f77b4" stroke-width="1.5" />
<text x="420" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Component 2</text>
<text x="420" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Assume A2</text>
<text x="420" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Guarantee G2</text>
<line x1="240" y1="125" x2="318" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#cb1)" />
<text x="280" y="116" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">G1 helps</text>
<text x="280" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">discharge A2</text>
<line x1="60" y1="260" x2="60" y2="184" stroke="#333333" stroke-width="1.5" marker-end="url(#cb1)" />
<text x="68" y="236" font-family="sans-serif" font-size="11" fill="#333333">environment</text>
<text x="68" y="250" font-family="sans-serif" font-size="11" fill="#333333">meets A1</text>
<rect x="580" y="70" width="120" height="110" rx="8" fill="#e6f6e6" stroke="#2ca02c" stroke-width="1.5" />
<text x="640" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Composite</text>
<text x="640" y="125" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">A = leftover</text>
<text x="640" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">assumptions</text>
<text x="640" y="165" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">G = G1 and G2</text>
<line x1="520" y1="125" x2="578" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#cb1)" />
<text x="360" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Assumptions discharged by a neighbor's guarantee do not appear in the composite assumption.</text>
</svg>

### Contracts in Different Formalisms

A contract is an abstract concept. Its concrete form depends on what is being specified.

| Domain | Assumption | Guarantee | Typical tools |
| --- | --- | --- | --- |
| **Software functions** | Precondition on arguments and state | Postcondition on results, frame conditions | Eiffel, Ada/SPARK, ACSL with Frama-C, JML, Dafny, Python `icontract` and `deal` |
| **Reactive components** | LTL or STL formula on inputs | LTL or STL formula on outputs | OCRA, CoCoSpec/Kind 2, AGREE, Pacti |
| **Timed components** | Timing constraints on inputs (period, jitter, minimum separation) | Deadlines, latency bounds, rate limits | Timed automata, UPPAAL contract extensions, AADL timing |
| **Physical and continuous** | Bounds on disturbances and measurement noise | Bounds on tracking error, stability margins, safe sets | Hybrid contracts, reachability-based tools, STL robustness |
| **Interfaces** | Environment-supplied protocol | Component-provided protocol | Interface automata, session types, TLA+ interface refinement |
| **Probabilistic and learned components** | Distribution or input-domain constraints | Probabilistic bound on error or failure | Probabilistic contracts, statistical model checking |

#### Software-level contracts with runtime checking

```python
import functools

class ContractViolation(Exception):
    pass

def contract(pre=None, post=None, name=None):
    """Attach an assumption (pre) and guarantee (post) to a function."""
    def deco(fn):
        label = name or fn.__name__
        @functools.wraps(fn)
        def wrapper(*args, **kwargs):
            if pre is not None and not pre(*args, **kwargs):
                raise ContractViolation(f"{label}: ASSUMPTION violated by caller")
            result = fn(*args, **kwargs)
            if post is not None and not post(result, *args, **kwargs):
                raise ContractViolation(f"{label}: GUARANTEE violated by component")
            return result
        return wrapper
    return deco

V_MAX = 1.5

@contract(
    pre=lambda v_ref, v_meas, dt: 0.0 <= abs(v_ref) <= V_MAX and dt > 0.0,
    post=lambda u, v_ref, v_meas, dt: abs(u) <= 10.0,   # actuator limit
    name="velocity_controller",
)
def velocity_controller(v_ref, v_meas, dt, kp=4.0):
    u = kp * (v_ref - v_meas)
    return max(-10.0, min(10.0, u))   # saturate to honor the guarantee

print(velocity_controller(1.0, 0.2, 0.01))   # 3.2

try:
    velocity_controller(2.5, 0.0, 0.01)      # caller breaks the assumption
except ContractViolation as e:
    print(e)

# Remove the saturation in the implementation and call with kp = 100:
#   the guarantee check raises and blames the component, not the caller.
```

**Output**



```
3.2
velocity_controller: ASSUMPTION violated by caller
```

The key design feature is **blame assignment**: a violated assumption blames the caller or environment, and a violated guarantee blames the component. Without that distinction, runtime failures are difficult to attribute across team or supplier boundaries.

#### Contracts in C and Ada/SPARK

Deductive verifiers check software contracts statically:

```c
/*@ requires \valid(out) && 0.0 <= v_ref <= 1.5;
    assigns *out;
    ensures -10.0 <= *out <= 10.0;
*/
void controller(double v_ref, double v_meas, double *out);
```

```ada
function Clamp (U : Float) return Float
  with Post => Clamp'Result in -10.0 .. 10.0;
```

ACSL (Frama-C) and SPARK discharge such contracts with SMT solvers and, where needed, interactive provers. [Inference] Floating-point reasoning usually needs additional care, since rounding behavior must be modeled to prove numeric bounds, so verify how your tool treats floating point.

#### Temporal contracts

Reactive and cyber-physical contracts are written in temporal logic. A pick-and-place gripper might have:

- **Assumption:** $G\,(\text{cmd\_close}\to X\,\neg\text{cmd\_open})$ and $G\,(\text{payload}\le 2\,\text{kg})$ (commands do not conflict, and payloads stay within rating).
- **Guarantee:** $G\,(\text{cmd\_close}\to F_{[0,0.3]}\,\text{grasped})$ (the part is grasped within 300 ms).

Contract-based tools such as **OCRA** and **AGREE** check temporal-logic contracts for refinement and for consistency, and **Pacti** provides an algebraic Python library for contract manipulation. Capabilities and syntax vary by version, so consult each tool's documentation [Unverified].

### Example: A Contract Algebra on Intervals

A minimal executable illustration, using interval constraints on one signal. Each contract states a range assumption on an input and a range guarantee on an output, which makes the refinement relation concrete and checkable.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Interval:
    lo: float
    hi: float
    def contains(self, other):          # self ⊇ other
        return self.lo <= other.lo and other.hi <= self.hi
    def intersect(self, other):
        lo, hi = max(self.lo, other.lo), min(self.hi, other.hi)
        return Interval(lo, hi) if lo <= hi else None

@dataclass(frozen=True)
class IntervalContract:
    """Component maps an input in A to an output in G (G is a bound on the output)."""
    name: str
    A: Interval     # assumed input range
    G: Interval     # guaranteed output range

def refines(c_new, c_old):
    """c_new ⪯ c_old: weaker assumption (accepts all old inputs), stronger guarantee."""
    return c_new.A.contains(c_old.A) and c_old.G.contains(c_new.G)

def can_chain(c1, c2):
    """c1's guaranteed output range discharges c2's assumed input range."""
    return c2.A.contains(c1.G)

# Planner: accepts any goal distance in [0, 50], outputs speed reference in [0, 1.5]
planner    = IntervalContract("planner",    Interval(0, 50),  Interval(0, 1.5))
# Controller: accepts speed ref in [0, 2.0], outputs torque in [-10, 10]
controller = IntervalContract("controller", Interval(0, 2.0), Interval(-10, 10))
# A stricter controller that only accepts [0, 1.0]
picky      = IntervalContract("picky",      Interval(0, 1.0), Interval(-10, 10))

print("planner -> controller composes:", can_chain(planner, controller))
print("planner -> picky composes:     ", can_chain(planner, picky))

# A refined controller: accepts a wider input range, guarantees a tighter torque bound
better = IntervalContract("better", Interval(0, 3.0), Interval(-8, 8))
print("better refines controller:     ", refines(better, controller))
print("controller refines better:     ", refines(controller, better))
```

**Output**



```
planner -> controller composes: True
planner -> picky composes:      False
better refines controller:      True
controller refines better:      False
```

The `picky` controller fails to chain because the planner may output up to 1.5 but `picky` assumes at most 1.0. The contract check identifies the incompatibility before any code is run. The `better` contract refines `controller` because it accepts at least as many inputs and promises a tighter output, so it is a safe drop-in replacement. This interval model is deliberately minimal. Real contracts range over traces, and checking refinement requires logical reasoning (SAT/SMT, model checking, or algebraic tools).

### Techniques for Establishing Contract Satisfaction

Once a component has a contract, evidence that $M\models C$ can come from several sources, chosen according to the criticality and the form of the contract.

| Technique | Evidence strength | Contract form it handles well |
| --- | --- | --- |
| **Deductive verification** (Frama-C, SPARK, Dafny, Coq, Isabelle, Lean) | Proof for all inputs of the model or code | Functional pre/postconditions, invariants |
| **Model checking** (SPIN, NuSMV, UPPAAL, TLA+) | Exhaustive over a finite model | Temporal and protocol contracts on discrete or timed models |
| **Contract-based testing** | Sampled evidence | Any executable contract. Assumptions generate inputs, guarantees act as test oracles |
| **Simulation-based falsification** | Search for violations | STL contracts on cyber-physical components |
| **Runtime monitoring** | Evidence on actual executions | Assumption monitors and guarantee monitors in operation |
| **Statistical validation** | Probabilistic bounds | Contracts for learned or stochastic components |
| **Analysis** (WCET, schedulability, control-theoretic bounds) | Analytic bounds | Timing and stability contracts |

The strength of the system-level argument is that of the **weakest** link. A system claim built on proofs for most components but sampled testing for one learned component is a statistical claim, and it should be reported as such.

#### Contract-based testing

Assumptions delimit the test input domain, and guarantees become oracles:

```python
import random

def run_contract_tests(fn, pre, post, gen_inputs, n=10_000, seed=0):
    rng = random.Random(seed)
    tested = failures = 0
    for _ in range(n):
        args = gen_inputs(rng)
        if not pre(*args):
            continue                     # outside the assumption: no obligation
        tested += 1
        out = fn(*args)
        if not post(out, *args):
            failures += 1
    return tested, failures

gen = lambda r: (r.uniform(-3, 3), r.uniform(-3, 3), 0.01)
tested, failures = run_contract_tests(
    velocity_controller.__wrapped__,                  # call the undecorated function
    pre=lambda v_ref, v_meas, dt: 0.0 <= abs(v_ref) <= V_MAX and dt > 0.0,
    post=lambda u, v_ref, v_meas, dt: abs(u) <= 10.0,
    gen_inputs=gen,
)
print(tested, failures)   # exact `tested` count depends on the seed; failures is 0
```

Report the count of inputs that **satisfied the assumption** (`tested`), not only the total generated. A generator that rarely satisfies the assumption provides little evidence.

### Compositional Reasoning and Circularity

Components in feedback loops create **circular dependencies**: $A_1$ is guaranteed by $G_2$, and $A_2$ is guaranteed by $G_1$. The naive rule

$$\frac{M_1\models(A_1,G_1)\quad M_2\models(A_2,G_2)\quad G_2\Rightarrow A_1\quad G_1\Rightarrow A_2}{M_1\parallel M_2\models(\top,\ G_1\wedge G_2)}$$

is **unsound in general**. A pair of components that each promise "I will behave correctly provided the other does" can both satisfy their contracts while jointly misbehaving. The usual repairs are:

| Condition | Idea |
| --- | --- |
| **Safety-only guarantees** | For safety properties, the circular rule is sound when each guarantee holds at step $t$ whenever the assumptions held on the strict prefix before $t$ (an inductive, "one step later" argument) |
| **Well-founded ordering** | Assumptions and guarantees are stratified so that each guarantee depends only on strictly earlier assumptions in a well-founded order |
| **Delay or strict causality** | At least one component has a strictly positive delay (a unit delay, a sampling period), which breaks zero-delay algebraic loops |
| **Explicit induction over time** | Prove the contracts by induction on the length of the trace, with each assumption cleared at time $t$ by guarantees at times before $t$ |

These conditions are why contract frameworks for synchronous and sampled systems often require that feedback loops contain a delay. [Inference] When a contract tool accepts a circular specification without any such condition being checked, treat that as a warning sign and review the justification manually.

### Contracts for Cyber-Physical and Robotic Systems

#### Typical contract content

| Layer | Example assumption | Example guarantee |
| --- | --- | --- |
| **Sensor** | Mounting, operating temperature range, lighting | Position error $\le\epsilon$ at rate $f$, latency $\le d$ |
| **Perception** | Object speed $\le v_{obs}$, minimum object size, sensor coverage | Detect all objects within range $r$ with miss probability $\le p$, report within $d$ ms |
| **Localization** | Map is current, sufficient features, initial pose error bounded | Pose error $\le\delta$ with covariance reported honestly |
| **Planning** | Obstacle list fresh within $d$ ms, localization error $\le\delta$ | Trajectory keeps clearance $\ge c$ and respects velocity and acceleration limits |
| **Control** | Reference within limits, plant parameters within bounds | Tracking error $\le e$, torque within limits, stable closed loop |
| **Actuation** | Supply voltage within range, commands at rate $\ge f$ | Applied torque within $\pm\tau$ of the command within $d$ ms |
| **Safety monitor** | Independent sensing, bounded detection latency | If a safety predicate is violated, safe stop is commanded within $d$ ms |
| **Human interaction** | Operator inside designated zone, speed below a threshold | Robot speed drops below a safe limit when a person enters the shared zone |

#### Margin budgets

A safety argument often reduces to a **budget** across component contracts. For a stopping-distance requirement, for example:

$$d_{stop}\ \ge\ v\,(T_{sense}+T_{compute}+T_{actuate})\ +\ \frac{v^2}{2\,a_{brake}}$$

where each time term and $a_{brake}$ is the guarantee of a different component's contract. The system contract's assumption (maximum speed $v$) and each component's guarantee must jointly satisfy the inequality. If any component's guarantee is later weakened (a slower actuator, higher latency), the budget breaks and the refinement check of the decomposition fails, which flags the change early.

#### Contracts for machine-learning components

Learned components (perception networks, learned policies) resist classical contracts because they have no simple specification of correctness. Common strategies:

- **Input-domain assumptions:** a contract valid only when inputs lie in a defined **operational design domain** (ODD), with a runtime monitor for ODD membership.
- **Probabilistic guarantees:** error rates or miss probabilities with confidence bounds from validation data. These are statistical, and they hold only if deployment data matches validation data.
- **Wrapper contracts:** the learned component is wrapped by a monitor or shield that enforces a deterministic safety contract on its **outputs**, so the system guarantee does not depend on the learned component's internal correctness (the Simplex pattern).
- **Assumption monitoring for distribution shift:** an out-of-distribution detector acting as an assumption monitor.

[Inference] A system whose safety case rests on an unmonitored assumption about a learned component's input distribution is weaker than the contract notation suggests.

### Process Integration

#### Workflow

```mermaid
flowchart TD
    A["System requirements"] --> B["Derive system contract: assumptions and guarantees"]
    B --> C["Decompose architecture into components"]
    C --> D["Allocate contracts to components"]
    D --> E{"Refinement check: composition of components refines the system contract?"}
    E -->|"No"| F["Adjust decomposition, strengthen guarantees, or weaken scope"]
    F --> D
    E -->|"Yes"| G["Implement each component against its contract"]
    G --> H["Verify each component: proof, model checking, test, analysis"]
    H --> I{"Component satisfies its contract?"}
    I -->|"No"| J["Fix implementation or renegotiate contract"]
    J --> D
    I -->|"Yes"| K["Integrate and run assumption and guarantee monitors"]
    K --> L["Field data: assumption violations and blame reports"]
    L --> B
```

#### Contract lifecycle practices

1. **Write contracts before implementations.** Contracts are specifications and interface agreements, so negotiate them at architecture time.
2. **Make every assumption traceable.** Each assumption should be either discharged by another component's guarantee, validated against the environment, or monitored at runtime. An undischarged, unmonitored assumption is a hidden risk.
3. **Version contracts with the component.** A change to a guarantee or assumption is an interface change, so re-run the refinement checks of every parent contract that depends on it.
4. **Use contracts as supplier interfaces.** A contract plus its evidence package (proofs, test results, analysis reports) can be handed to a supplier or integrator as a verifiable deliverable.
5. **Check consistency and compatibility early.** Reject contracts with empty assumptions, unsatisfiable guarantees, or conflicting conjunctions before implementation starts.
6. **Run contract monitors in test and operation.** The same assumptions and guarantees become runtime monitors, so violations are attributed to the responsible party.
7. **Keep contracts small and readable.** A contract with dozens of conjuncts is hard to review and audit. Split by viewpoint (functional, timing, safety) and combine with conjunction.

#### Viewpoints and multiple contracts per component

A component typically has several contracts for different concerns (functional behavior, timing, power, safety, security). Treat these as separate **viewpoints**:

| Viewpoint | Example guarantee |
| --- | --- |
| Functional | Output equals the specified function of input within tolerance |
| Timing | Worst-case response time $\le d$ |
| Safety | Never commands motion with the guard open |
| Resource | Peak memory $\le m$ MB, CPU load $\le u$ |
| Security | Rejects unauthenticated commands |

Viewpoints can be combined by **conjunction**, and cross-viewpoint conflicts (for example, a timing guarantee that violates a power budget) are found as inconsistencies of the conjunction.

### Tools and Frameworks

The tooling landscape changes frequently. Verify current maintenance status, supported languages, and versions before adopting any of these [Unverified].

| Tool | Contract style | Typical use |
| --- | --- | --- |
| **OCRA** (Othello Contracts Refinement Analysis) | Temporal-logic assume-guarantee contracts over component architectures | Contract refinement checking, consistency analysis |
| **AGREE** (with AADL) | Assume-guarantee contracts attached to AADL components, checked with model checkers | Architecture-level compositional verification for embedded systems |
| **Pacti** | Python library implementing contract algebra (composition, quotient, merging) | Specification and design-space exploration for CPS |
| **CoCoSim / Kind 2 (CoCoSpec)** | Contracts for Lustre and Simulink models | Compositional verification of synchronous dataflow models |
| **Frama-C / ACSL, SPARK, Dafny, JML, VeriFast** | Function-level pre and postconditions | Deductive verification of software components |
| **Interface automata and modal transition system tools** | Interface-level compatibility | Protocol compatibility |
| **icontract, deal, PyContracts** (Python), **Contracts for C++ (language feature in recent standards)** | Runtime-checked contracts | Development and testing support. [Unverified] C++ contract support has varied across standard revisions and compilers |
| **ROS 2 interface definitions and QoS profiles** | Message types and QoS settings | Weak, structural contracts only. Behavioral contracts need additional tools |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating assumptions as free | Guarantees hold only in an environment that never occurs | Require a discharge, validation, or runtime monitor for every assumption |
| Reversing the refinement direction | Replacing a component with a version that narrows the allowed environment | Check both: weaker assumption and stronger guarantee |
| Vacuous contracts | Empty assumption or trivially true guarantee gives false confidence | Check consistency and compatibility, and seed sanity tests |
| Unsound circular reasoning | Mutually dependent contracts accepted with no inductive justification | Use delay, ordering, or inductive proof for feedback loops |
| Contracts silent about time | Functional correctness without latency bounds fails in real time | Include timing, rate, and jitter assumptions and guarantees |
| Implicit shared state or side effects | Components interact outside the contracts | Make all interaction channels explicit, including shared memory and timing interference |
| Over-detailed guarantees | Contracts mirror the implementation and block change | State what clients rely on, not how it is achieved |
| Unmonitored learned components | Safety rests on a statistical claim without runtime checks | Add an ODD monitor and a deterministic safety wrapper |
| Contracts drift from code | Specification no longer describes the implementation | Version together, check in CI, and monitor at runtime |
| Blame ambiguity | Violations cannot be attributed to a party | Distinguish assumption and guarantee monitors, and record violating traces |
| Ignoring numeric and floating-point semantics | Proven bounds fail under rounding or overflow | Model numeric behavior in the proof or add margin |
| Contract inflation | Large contracts nobody can review | Split by viewpoint and refine hierarchically |

**Conclusion**

Contract-based design organizes assurance around explicit, checkable agreements between components. A contract pairs an assumption on the environment with a guarantee from the component, and an algebra of refinement, composition, conjunction, and quotient lets system-level properties be derived from component-level evidence. The method scales verification by letting each component be checked with the technique best suited to it (proof, model checking, testing, analysis, monitoring) while a vertical refinement check ties the pieces to the system requirement. Its effectiveness depends on disciplined practice: assumptions that are discharged or monitored, saturated and consistent contracts, sound treatment of feedback loops, timing and numeric concerns included in the specification, and runtime monitors that attribute violations to the responsible party.

**Related Topics**

- Interface theories and interface automata
- Assume-guarantee reasoning for concurrent programs (rely-guarantee, Owicki-Gries)
- Contract-based design in AADL and SysML v2
- Platform-based design and design-space exploration
- Runtime assurance and Simplex architectures
- Operational design domain (ODD) specification and monitoring
- Probabilistic and statistical contracts for learned components
- Hybrid-system contracts and reachability-based verification
- Safety cases and assurance argument structures (GSN)
- Compositional synthesis and reactive synthesis from contracts
- Component-based software engineering and API specification
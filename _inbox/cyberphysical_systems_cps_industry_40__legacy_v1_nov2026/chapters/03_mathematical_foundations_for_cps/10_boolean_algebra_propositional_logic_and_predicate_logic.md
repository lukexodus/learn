## Boolean Algebra, Propositional Logic, and Predicate Logic


### Overview

Boolean algebra, propositional logic, and predicate logic form the formal backbone for specifying, analyzing, and verifying Cyber-Physical Systems (CPS) and Industry 4.0 control software. They underpin PLC ladder logic, safety interlocks, digital circuit design, runtime monitors, model checking, and requirements formalization.

**Key Points**

- **Boolean algebra** is an algebraic structure over $\{0, 1\}$ with operations AND, OR, NOT. It models combinational hardware and control logic.
- **Propositional logic** reasons about declarative statements that are true or false, composed with connectives. It is the basis of SAT solving and safety-rule checking.
- **Predicate (first-order) logic** adds variables, quantifiers ($\forall$, $\exists$), functions, and relations, enabling statements over sets of machines, sensors, or states.
- All three connect to CPS through PLC programming (IEC 61131-3), interlock design, requirements formalization, model checking, and temporal-logic extensions.

---

### Boolean Algebra

#### Definition

A Boolean algebra is a tuple $(B, \land, \lor, \lnot, 0, 1)$ where $B$ is a set containing at least two distinguished elements $0$ and $1$. The two-element algebra $B = \{0, 1\}$ (switching algebra) is the one used in digital control.

#### Basic Operations

| Operation | Symbol (math) | Symbol (engineering) | Description |
| --- | --- | --- | --- |
| AND | $x \land y$ | $x \cdot y$ | 1 iff both inputs are 1 |
| OR | $x \lor y$ | $x + y$ | 1 iff at least one input is 1 |
| NOT | $\lnot x$ | $\bar{x}$ or $x'$ | Inverts the input |
| XOR | $x \oplus y$ | $x \oplus y$ | 1 iff inputs differ |
| NAND | $\lnot(x \land y)$ | $\overline{x \cdot y}$ | Universal gate |
| NOR | $\lnot(x \lor y)$ | $\overline{x + y}$ | Universal gate |
| XNOR | $\lnot(x \oplus y)$ | $\overline{x \oplus y}$ | 1 iff inputs are equal |

**Truth Table**

| $x$ | $y$ | AND | OR | XOR | NAND | NOR |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 |

#### Laws and Identities

| Law | AND form | OR form |
| --- | --- | --- |
| Identity | $x \land 1 = x$ | $x \lor 0 = x$ |
| Null (domination) | $x \land 0 = 0$ | $x \lor 1 = 1$ |
| Idempotent | $x \land x = x$ | $x \lor x = x$ |
| Complement | $x \land \lnot x = 0$ | $x \lor \lnot x = 1$ |
| Involution | $\lnot\lnot x = x$ |  |
| Commutative | $x \land y = y \land x$ | $x \lor y = y \lor x$ |
| Associative | $(x \land y) \land z = x \land (y \land z)$ | $(x \lor y) \lor z = x \lor (y \lor z)$ |
| Distributive | $x \land (y \lor z) = (x \land y) \lor (x \land z)$ | $x \lor (y \land z) = (x \lor y) \land (x \lor z)$ |
| Absorption | $x \land (x \lor y) = x$ | $x \lor (x \land y) = x$ |
| De Morgan | $\lnot(x \land y) = \lnot x \lor \lnot y$ | $\lnot(x \lor y) = \lnot x \land \lnot y$ |
| Consensus | $xy + \bar{x}z + yz = xy + \bar{x}z$ |  |

**Duality principle:** Swapping $\land \leftrightarrow \lor$ and $0 \leftrightarrow 1$ in any valid identity yields another valid identity.

#### Canonical Forms

- **Sum of Products (SOP) / Disjunctive Normal Form (DNF):** an OR of AND terms. A *minterm* is a product containing every variable once (true or complemented).
- **Product of Sums (POS) / Conjunctive Normal Form (CNF):** an AND of OR terms. A *maxterm* is a sum containing every variable once.

For a function $f$ with minterm indices $m_i$ where $f = 1$:

$$f(x_1, \ldots, x_n) = \sum_{i} m_i = \prod_{j} M_j$$

where the product ranges over maxterms at indices where $f = 0$.

**Shannon Expansion**

$$f(x, \mathbf{y}) = x \cdot f(1, \mathbf{y}) + \bar{x} \cdot f(0, \mathbf{y})$$

This underlies multiplexer-based synthesis and Binary Decision Diagrams (BDDs).

#### Functional Completeness

A set of operators is functionally complete if every Boolean function can be expressed with it. Examples: $\{\land, \lnot\}$, $\{\lor, \lnot\}$, $\{\text{NAND}\}$, $\{\text{NOR}\}$. $\{\land, \lor\}$ alone is not complete because it cannot express negation.

#### Minimization

**Karnaugh Map (K-map)** — graphical grouping of adjacent 1-cells (powers of two) using Gray-code ordering.

Example 4-variable function $f(A,B,C,D) = \sum m(0,1,2,5,8,9,10)$:

```plaintext
        CD
AB     00  01  11  10
 00  |  1 | 1 | 0 | 1 |
 01  |  0 | 1 | 0 | 0 |
 11  |  0 | 0 | 0 | 0 |
 10  |  1 | 1 | 0 | 1 |
```

Groups:

- Four corners and edge: $\bar{B}\bar{D}$ (cells 0, 2, 8, 10)
- Cells 0, 1, 8, 9: $\bar{B}\bar{C}$
- Cells 1, 5: $\bar{A}\bar{C}D$

$$f = \bar{B}\bar{D} + \bar{B}\bar{C} + \bar{A}\bar{C}D$$

**Quine–McCluskey (tabular method)** — algorithmic and suitable for automation, though exponential in the worst case. **Espresso** is the standard heuristic logic minimizer for large functions.

#### Boolean Algebra in CPS Hardware and PLC Context

**Example: Motor start/stop seal-in circuit**

Ladder logic equivalent Boolean equation:

$$\text{Motor} = (\text{Start} \lor \text{Motor}) \land \lnot\text{Stop} \land \lnot\text{Overload}$$

Structured Text (IEC 61131-3):

```pascal
Motor := (Start OR Motor) AND NOT Stop AND NOT Overload;
```

Because `Motor` appears on both sides, this is *sequential* logic (state is retained across scan cycles), unlike a purely combinational function.

**Example: Safety interlock for a robotic cell**

Conditions: guard door closed ($G$), emergency stop released ($E$), light curtain clear ($L$), operator enable ($O$).

$$\text{RunPermit} = G \land E \land L \land O$$

Fault-oriented (fail-safe) form using De Morgan:

$$\lnot\text{RunPermit} = \lnot G \lor \lnot E \lor \lnot L \lor \lnot O$$

Safety circuits are commonly wired so a wire break or lost signal reads as 0, producing a safe-state trip (normally-closed contact convention).

#### Binary Decision Diagrams (BDDs)

A Reduced Ordered BDD (ROBDD) is a canonical, compressed DAG representation of a Boolean function for a fixed variable ordering. Equivalence checking of two functions reduces to comparing root pointers. BDD size is sensitive to variable ordering (behavior may vary between functions; ordering optimization is NP-hard in general).

```mermaid
flowchart TD
    A["A"] -->|0| B["B"]
    A -->|1| C["0"]
    B -->|0| D["0"]
    B -->|1| E["1"]
```

The diagram above encodes $f = \bar{A} \land B$.

---

### Propositional Logic

#### Syntax

Propositional logic (sentential logic) has:

- **Atomic propositions:** $p, q, r, \ldots$ (e.g., $p$ = "pressure exceeds threshold")
- **Connectives:** $\lnot$ (negation), $\land$ (conjunction), $\lor$ (disjunction), $\rightarrow$ (implication), $\leftrightarrow$ (biconditional)
- **Well-formed formulas (WFFs):** defined inductively: every atom is a WFF; if $\varphi, \psi$ are WFFs, then $\lnot\varphi$, $(\varphi \land \psi)$, $(\varphi \lor \psi)$, $(\varphi \rightarrow \psi)$, $(\varphi \leftrightarrow \psi)$ are WFFs.

**Operator precedence (highest to lowest):** $\lnot$, $\land$, $\lor$, $\rightarrow$, $\leftrightarrow$. Implication is conventionally right-associative.

#### Semantics

A **valuation** (interpretation) $v$ assigns each atom a truth value in $\{T, F\}$ and extends to formulas by the truth tables.

| $p$ | $q$ | $p \rightarrow q$ | $p \leftrightarrow q$ |
| --- | --- | --- | --- |
| T | T | T | T |
| T | F | F | F |
| F | T | T | F |
| F | F | T | T |

**Important:** $p \rightarrow q$ (material implication) is equivalent to $\lnot p \lor q$. It is true whenever the antecedent is false (vacuous truth), which can surprise engineers writing requirements.

#### Semantic Concepts

| Term | Definition |
| --- | --- |
| Tautology (valid) | True under every valuation, e.g., $p \lor \lnot p$ |
| Contradiction (unsatisfiable) | False under every valuation, e.g., $p \land \lnot p$ |
| Satisfiable | True under at least one valuation |
| Logical equivalence $\varphi \equiv \psi$ | Same truth value under every valuation |
| Entailment $\Gamma \models \varphi$ | Every valuation satisfying all of $\Gamma$ satisfies $\varphi$ |

Key relationship: $\Gamma \models \varphi$ iff $\Gamma \cup \{\lnot\varphi\}$ is unsatisfiable. This is the basis of refutation-based verification.

#### Common Equivalences

$$p \rightarrow q \equiv \lnot p \lor q$$



$$p \rightarrow q \equiv \lnot q \rightarrow \lnot p \quad \text{(contrapositive)}$$



$$p \leftrightarrow q \equiv (p \rightarrow q) \land (q \rightarrow p)$$



$$\lnot(p \rightarrow q) \equiv p \land \lnot q$$



$$p \oplus q \equiv (p \lor q) \land \lnot(p \land q)$$

Note that the converse $q \rightarrow p$ and inverse $\lnot p \rightarrow \lnot q$ are **not** equivalent to $p \rightarrow q$.

#### Normal Forms

- **NNF (Negation Normal Form):** negations only on atoms.
- **CNF:** conjunction of clauses (disjunctions of literals). Required input format for SAT solvers (DIMACS).
- **DNF:** disjunction of conjunctions of literals.

**CNF conversion procedure**

1. Eliminate $\leftrightarrow$ and $\rightarrow$.
2. Push negations inward with De Morgan (reach NNF).
3. Distribute $\lor$ over $\land$.

Naive distribution can cause exponential blowup. The **Tseitin transformation** introduces fresh variables to produce an equisatisfiable CNF of size linear in the original formula.

**Example (Tseitin):** for gate $g \leftrightarrow (a \land b)$:

$$(\lnot g \lor a) \land (\lnot g \lor b) \land (g \lor \lnot a \lor \lnot b)$$

#### Proof Systems

**Natural deduction inference rules**

| Rule | Form |
| --- | --- |
| Modus ponens | $p,\; p \rightarrow q \;\vdash\; q$ |
| Modus tollens | $\lnot q,\; p \rightarrow q \;\vdash\; \lnot p$ |
| Hypothetical syllogism | $p \rightarrow q,\; q \rightarrow r \;\vdash\; p \rightarrow r$ |
| Disjunctive syllogism | $p \lor q,\; \lnot p \;\vdash\; q$ |
| Conjunction intro | $p,\; q \;\vdash\; p \land q$ |
| Simplification | $p \land q \;\vdash\; p$ |
| Addition | $p \;\vdash\; p \lor q$ |
| Resolution | $p \lor q,\; \lnot p \lor r \;\vdash\; q \lor r$ |

**Soundness and completeness:** Propositional logic is sound (every provable formula is valid) and complete (every valid formula is provable) for standard proof systems such as natural deduction and resolution.

#### SAT and Decision Procedures

- **SAT problem:** decide whether a propositional formula is satisfiable. It is NP-complete (Cook–Levin theorem).
- **Truth-table method:** $O(2^n)$.
- **DPLL algorithm:** backtracking search with unit propagation and pure literal elimination.
- **CDCL (Conflict-Driven Clause Learning):** modern industrial approach (e.g., MiniSat, CaDiCaL, Kissat) adding clause learning, non-chronological backjumping, restarts, and VSIDS-style heuristics.

```mermaid
flowchart TD
    A[Start: CNF formula] --> B{Unit clause?}
    B -->|Yes| C[Unit propagation]
    C --> D{Conflict?}
    B -->|No| E[Pick decision variable]
    E --> C
    D -->|No| F{All variables assigned?}
    F -->|Yes| G[SAT]
    F -->|No| B
    D -->|Yes| H[Analyze conflict, learn clause]
    H --> I{Decision level 0?}
    I -->|Yes| J[UNSAT]
    I -->|No| K[Backjump]
    K --> B
```

**Example: SAT with `python-sat` (PySAT)**

```python
from pysat.solvers import Glucose3

# Variables: 1 = G (guard closed), 2 = E (e-stop released), 3 = Run
# Constraints: Run -> G, Run -> E  (Run must imply both safeguards)
# CNF: (¬Run ∨ G) ∧ (¬Run ∨ E)
solver = Glucose3()
solver.add_clause([-3, 1])
solver.add_clause([-3, 2])

# Query: can Run be true while the guard is open (G = False)?
print(solver.solve(assumptions=[3, -1]))  # False -> unsatisfiable: property holds
solver.delete()
```

**Output**

```plaintext
False
```

The solver returns `False` (unsatisfiable), so the safety property "running implies guard closed" cannot be violated under these constraints.

#### Applications in CPS

1. **Interlock and permissive logic verification:** encode PLC logic as propositional formulas and check safety properties with SAT.
2. **Bounded Model Checking (BMC):** unroll a transition system $k$ steps into a propositional formula and check for property violations with a SAT solver.
3. **Fault Tree Analysis (FTA):** fault trees are AND/OR structures, i.e., monotone Boolean functions. The top-event probability and minimal cut sets derive from the Boolean structure function.
4. **Product configuration and feature models:** Industry 4.0 variant management (mass customization) is often encoded as propositional constraints.
5. **Requirements consistency checking:** verify that a set of formalized requirements is satisfiable (no contradictions).

**Example: Fault tree minimal cut sets**

Top event $T = (A \land B) \lor (C \land (A \lor D))$.

Expand: $T = AB + CA + CD$. Minimal cut sets: $\{A,B\}$, $\{A,C\}$, $\{C,D\}$.

---

### Predicate Logic (First-Order Logic)

#### Motivation

Propositional logic cannot express "all conveyor motors in zone 3 are stopped when the zone e-stop is active" without enumerating every motor. Predicate logic generalizes over objects.

#### Syntax

| Component | Description | Example |
| --- | --- | --- |
| Constants | Named objects | $m_1$, $\text{ZoneA}$ |
| Variables | Range over a domain | $x, y, z$ |
| Functions | Map objects to objects | $\text{zone}(x)$, $\text{temp}(s)$ |
| Predicates | Map objects to truth values | $\text{Running}(x)$, $\text{Above}(s, t)$ |
| Connectives | Same as propositional | $\land, \lor, \lnot, \rightarrow, \leftrightarrow$ |
| Quantifiers | Universal, existential | $\forall x$, $\exists x$ |
| Equality (optional) | Identity of terms | $x = y$ |

A **term** is a constant, variable, or function applied to terms. An **atomic formula** is a predicate applied to terms. Formulas are built with connectives and quantifiers.

#### Quantifiers

- **Universal:** $\forall x\, \varphi(x)$ is true iff $\varphi$ holds for every element of the domain.
- **Existential:** $\exists x\, \varphi(x)$ is true iff $\varphi$ holds for at least one element.

**Negation of quantifiers (generalized De Morgan)**

$$\lnot \forall x\, \varphi(x) \equiv \exists x\, \lnot\varphi(x)$$



$$\lnot \exists x\, \varphi(x) \equiv \forall x\, \lnot\varphi(x)$$

**Quantifier ordering matters:**

- $\forall x\, \exists y\, \text{Monitors}(y, x)$: every machine is monitored by some sensor (possibly different per machine).
- $\exists y\, \forall x\, \text{Monitors}(y, x)$: a single sensor monitors every machine.

The second implies the first, but not conversely.

**Typical modeling patterns**

| Intent | Correct form | Common mistake |
| --- | --- | --- |
| All motors are safe | $\forall x\,(\text{Motor}(x) \rightarrow \text{Safe}(x))$ | $\forall x\,(\text{Motor}(x) \land \text{Safe}(x))$ (asserts everything is a motor) |
| Some motor is faulty | $\exists x\,(\text{Motor}(x) \land \text{Faulty}(x))$ | $\exists x\,(\text{Motor}(x) \rightarrow \text{Faulty}(x))$ (trivially true if any non-motor exists) |

Rule of thumb: pair $\forall$ with $\rightarrow$, and $\exists$ with $\land$.

#### Free and Bound Variables

A variable occurrence is **bound** if within the scope of a quantifier on that variable; otherwise **free**. A formula with no free variables is a **sentence** (closed formula) and has a definite truth value under an interpretation.

Example: in $\forall x\,(P(x) \rightarrow Q(x, y))$, $x$ is bound and $y$ is free.

**Substitution** must avoid variable capture: rename bound variables (alpha-conversion) before substituting.

#### Semantics

An **interpretation** (structure) $\mathcal{M} = (D, I)$ consists of:

- A nonempty **domain** $D$
- An interpretation $I$ assigning each constant an element of $D$, each $n$-ary function a function $D^n \to D$, and each $n$-ary predicate a relation over $D^n$

Together with a variable assignment, this defines truth of formulas. $\mathcal{M} \models \varphi$ means $\varphi$ holds in $\mathcal{M}$.

**Example: small factory model**

- $D = \{m_1, m_2, m_3\}$
- $I(\text{Running}) = \{m_1, m_2\}$
- $I(\text{Faulty}) = \{m_3\}$

Then $\forall x\,(\text{Faulty}(x) \rightarrow \lnot\text{Running}(x))$ is true in this model, and $\exists x\, \text{Running}(x)$ is true.

#### Metatheory

| Property | Status for first-order logic |
| --- | --- |
| Soundness | Yes |
| Completeness | Yes (Gödel's completeness theorem) |
| Compactness | Yes |
| Löwenheim–Skolem | Yes (countable models exist for countable theories) |
| Decidability | **Undecidable** in general (Church–Turing); semi-decidable (validity is recursively enumerable) |
| Decidable fragments | Monadic predicate logic, Bernays–Schönfinkel–Ramsey class, two-variable fragment (FO²), guarded fragment |

Because full FOL validity is undecidable, practical CPS verification uses decidable fragments, theories in SMT, or bounded domains.

#### Normal Forms and Automated Reasoning

**Prenex Normal Form (PNF):** all quantifiers moved to the front: $Q_1 x_1 \ldots Q_n x_n\, \varphi_{\text{matrix}}$.

**Skolemization:** eliminate $\exists$ by introducing Skolem functions/constants. $\forall x\, \exists y\, P(x,y)$ becomes $\forall x\, P(x, f(x))$. The result is equisatisfiable, not equivalent.

**Unification:** finding a substitution $\sigma$ making two terms identical; central to resolution.

**First-order resolution:** resolve clauses on complementary literals after unifying them with a most general unifier (MGU).

**Example**

Clauses: $\lnot\text{Motor}(x) \lor \text{Safe}(x)$ and $\text{Motor}(m_1)$.

Unify $x \mapsto m_1$; resolve to get $\text{Safe}(m_1)$.

```mermaid
flowchart LR
    A[FOL sentence] --> B[Prenex normal form]
    B --> C[Skolemize]
    C --> D[Drop universal quantifiers]
    D --> E[Convert matrix to CNF]
    E --> F[Resolution with unification]
    F --> G{Empty clause derived?}
    G -->|Yes| H[Unsatisfiable]
    G -->|No, saturated| I[Satisfiable]
```

For first-order logic, the resolution procedure may not terminate on satisfiable inputs.

#### Satisfiability Modulo Theories (SMT)

SMT extends SAT with background theories: linear arithmetic (LRA/LIA), bit-vectors, arrays, uninterpreted functions, etc. It handles quantifier-free first-order fragments efficiently and is the workhorse for CPS verification.

**Example: Z3 encoding of a temperature interlock**

```python
from z3 import Real, Bool, Solver, Implies, And, Not, sat

temp = Real('temp')
heater_on = Bool('heater_on')
alarm = Bool('alarm')

s = Solver()

# Controller logic: heater on only if temp < 80; alarm when temp >= 100
s.add(Implies(heater_on, temp < 80))
s.add(Implies(temp >= 100, alarm))

# Safety property negation: heater is on AND temp >= 90
s.add(And(heater_on, temp >= 90))

print(s.check())  # unsat -> property "heater_on implies temp < 90" holds
```

**Output**

```plaintext
unsat
```

**Example: quantified constraint over a bounded array of sensors**

```python
from z3 import Int, Array, IntSort, RealSort, ForAll, Solver, Select

i = Int('i')
readings = Array('readings', IntSort(), RealSort())

s = Solver()
# Every sensor reading in index range [0, 9] is within limits
s.add(ForAll([i], (i >= 0) & (i < 10) == True if False else
             ((i < 0) | (i >= 10) | ((Select(readings, i) >= 0) & (Select(readings, i) <= 150)))))
print(s.check())
```

Quantified formulas can cause SMT solvers to return `unknown`; behavior varies by solver version, theory combination, and quantifier instantiation heuristics.

#### Specification in CPS: From Requirements to Formal Logic

**Natural-language requirement:** "Whenever any press in a cell is active, its guard door must be closed."

$$\forall p\,\big(\text{Press}(p) \land \text{Active}(p) \rightarrow \text{GuardClosed}(\text{guard}(p))\big)$$

**Requirement:** "Every conveyor must have at least one functioning sensor."

$$\forall c\,\big(\text{Conveyor}(c) \rightarrow \exists s\,(\text{Sensor}(s) \land \text{Attached}(s, c) \land \text{Functional}(s))\big)$$

**Requirement:** "No two robots may occupy the same workspace zone simultaneously."

$$\forall r_1\, \forall r_2\, \forall z\,\big(r_1 \neq r_2 \land \text{In}(r_1, z) \rightarrow \lnot\text{In}(r_2, z)\big)$$

#### Relationship to Temporal Logic and Hybrid Systems

Propositional and predicate logic describe static snapshots. CPS need reasoning over time and continuous dynamics:

- **Linear Temporal Logic (LTL):** propositional logic plus $\mathbf{G}$ (globally), $\mathbf{F}$ (eventually), $\mathbf{X}$ (next), $\mathbf{U}$ (until). Example: $\mathbf{G}(\text{request} \rightarrow \mathbf{F}\,\text{grant})$.
- **Computation Tree Logic (CTL):** adds path quantifiers $\mathbf{A}$ and $\mathbf{E}$.
- **Signal Temporal Logic (STL):** predicates over real-valued signals with time bounds, e.g., $\mathbf{G}_{[0,10]}(\text{temp} < 100)$.
- **Differential dynamic logic ($d\mathcal{L}$):** first-order dynamic logic for hybrid programs, used in the KeYmaera X prover.

---

### Comparison Summary

| Aspect | Boolean Algebra | Propositional Logic | Predicate Logic |
| --- | --- | --- | --- |
| Objects | Variables over $\{0,1\}$ | Atomic propositions | Individuals in a domain |
| Quantifiers | None | None | $\forall, \exists$ |
| Primary use | Circuit and PLC logic | Rule checking, SAT, BMC | Requirement specification, theorem proving |
| Decidability | Decidable | Decidable (NP-complete SAT) | Undecidable (full FOL) |
| Tooling | Espresso, ABC, BDD libraries | MiniSat, CaDiCaL, PySAT | Z3, CVC5, Vampire, KeYmaera X |
| CPS context | Combinational/sequential logic design | Interlock and configuration verification | Parametric, system-wide specifications |

---

### Worked End-to-End Example: Verifying a Conveyor Interlock

**Scenario:** A conveyor motor $M$ may run only when the guard is closed ($G$), the e-stop is released ($E$), and downstream is not blocked ($B$ false).

**Step 1 — Boolean specification (implementation):**

$$M = \text{Cmd} \land G \land E \land \lnot B$$

**Step 2 — Safety property (propositional):**

$$\text{Prop}: M \rightarrow (G \land E)$$

**Step 3 — Verification by refutation:** check satisfiability of $\lnot\text{Prop} \land \text{Impl}$.

$$\lnot\text{Prop} = M \land \lnot(G \land E) = M \land (\lnot G \lor \lnot E)$$

Substituting the implementation, $M$ requires $G \land E$, contradicting $\lnot G \lor \lnot E$. The formula is unsatisfiable, so the property holds.

**Step 4 — Generalization (predicate):**

$$\forall m\,\big(\text{Motor}(m) \land \text{Runs}(m) \rightarrow \text{GuardClosed}(\text{zone}(m)) \land \text{EStopReleased}(\text{zone}(m))\big)$$

**Step 5 — Implementation in Structured Text:**

```pascal
FUNCTION_BLOCK FB_ConveyorInterlock
VAR_INPUT
    Cmd     : BOOL;
    Guard   : BOOL;  // TRUE = closed
    EStop   : BOOL;  // TRUE = released (NC wiring)
    Blocked : BOOL;
END_VAR
VAR_OUTPUT
    Motor   : BOOL;
END_VAR

Motor := Cmd AND Guard AND EStop AND NOT Blocked;
END_FUNCTION_BLOCK
```

**Conclusion**

Boolean algebra supplies the executable logic, propositional logic supplies automated property checking via SAT, and predicate logic supplies expressive, system-wide requirements. Combined with temporal and hybrid extensions, they form the formal basis for verified CPS design.

---

### Common Pitfalls

1. **Vacuous truth:** $\forall x\,(P(x) \rightarrow Q(x))$ is true when no $x$ satisfies $P$. Requirements may pass trivially. Add a non-vacuity check (e.g., $\exists x\, P(x)$).
2. **Confusing implication direction** when translating natural language ("only if" gives $p \rightarrow q$; "if" gives $q \rightarrow p$ in "$p$ if $q$").
3. **Misusing $\land$ with $\forall$ and $\rightarrow$ with $\exists$** (see modeling patterns above).
4. **Scan-cycle semantics:** PLC Boolean equations are evaluated once per scan, and self-referencing outputs introduce state. Pure algebraic simplification can change behavior if such feedback or timing (e.g., race conditions, hazards in hardware) is ignored.
5. **Static vs. dynamic hazards in hardware:** Boolean-equivalent circuits may glitch differently due to gate delays; K-map covers for consensus terms can remove static-1 hazards.
6. **Assuming decidability** for full first-order specifications; restrict to decidable fragments or bounded domains.
7. **Fail-safe wiring:** logically equivalent expressions may differ in fault behavior; the choice of normally-open versus normally-closed contacts affects safe-state behavior on wire break.

---

### Related Topics

- Karnaugh maps, Quine–McCluskey, and Espresso logic minimization
- Binary Decision Diagrams (ROBDD) and symbolic model checking
- SAT/SMT solving (CDCL, DPLL(T)) and bounded model checking
- Linear Temporal Logic, CTL, and Signal Temporal Logic for CPS specification
- Hybrid automata and differential dynamic logic ($d\mathcal{L}$)
- IEC 61131-3 languages (Ladder, Structured Text, Function Block Diagram) and PLCopen safety
- Fault Tree Analysis and Safety Integrity Levels (IEC 61508)
- Formal requirements languages (e.g., FRET, Structured Natural Language)
- Theorem provers and proof assistants (Coq, Isabelle/HOL, KeYmaera X)
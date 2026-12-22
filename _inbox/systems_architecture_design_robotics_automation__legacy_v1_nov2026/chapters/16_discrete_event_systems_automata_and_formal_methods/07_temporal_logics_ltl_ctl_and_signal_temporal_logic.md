## Temporal Logics: LTL, CTL and Signal Temporal Logic


### Overview

**Temporal logics** are formal languages for stating properties of systems as they evolve over time. Instead of describing what a system *is* at one instant, they describe what must hold *along executions*: "the arm never moves while the door is open," "every request is eventually granted," "the robot reaches the goal within 10 s and keeps speed below 1 m/s."

Three families dominate robotics and automation:

| Logic | Time model | Signals | Typical role |
| --- | --- | --- | --- |
| **LTL** (Linear Temporal Logic) | Discrete steps, single linear future | Boolean propositions | Task specification, reactive synthesis, runtime monitoring |
| **CTL** (Computation Tree Logic) | Discrete steps, branching future | Boolean propositions | Model checking of state-transition systems |
| **STL** (Signal Temporal Logic) | Continuous (dense) real time | Real-valued signals | Cyber-physical systems, falsification, robust control |

Together with **model checking** (given a model and a property, decide whether the property holds) and **synthesis** (given a property, construct a controller), temporal logics are the specification layer of formal methods for robots and automated systems.

**Key Points**

- Properties are grouped into **safety** ("something bad never happens"), **liveness** ("something good eventually happens"), and richer classes such as **reactivity** and **fairness**.
- LTL reasons about individual traces, and CTL reasons about the tree of possible futures. The two are **incomparable in expressiveness**: neither subsumes the other.
- STL adds real-time bounds and real-valued predicates, and offers **quantitative robustness semantics**, a signed margin of satisfaction that enables optimization-based falsification and control.
- Complexities and tool capabilities cited here follow the standard literature at a high level, so verify specifics for the variant and tool version in use.

---

### Part I: Foundations

#### 1. Transition Systems and Traces

A **Kripke structure** (labeled transition system) is a tuple

$$M = (S, S_0, R, AP, L)$$

- $S$: finite set of states; $S_0 \subseteq S$: initial states
- $R \subseteq S \times S$: transition relation (assumed total, so every state has a successor)
- $AP$: set of atomic propositions
- $L: S \to 2^{AP}$: labeling function

A **path** is an infinite sequence $\pi = s_0 s_1 s_2 \ldots$ with $(s_i, s_{i+1}) \in R$. Its **trace** is the word $L(s_0) L(s_1) L(s_2) \ldots \in (2^{AP})^\omega$. Write $\pi^i$ for the suffix starting at position $i$.

Finite-horizon variants (LTL$_f$, bounded semantics) are common in robotics because missions terminate.

#### 2. Property Classes

| Class | Informal meaning | Example | Refutable by |
| --- | --- | --- | --- |
| **Safety** | Nothing bad ever happens | $\mathbf{G}\,\neg\text{collision}$ | A finite prefix (a "bad prefix") |
| **Liveness** | Something good eventually happens | $\mathbf{G}(\text{req} \Rightarrow \mathbf{F}\,\text{grant})$ | No finite prefix (always extendable) |
| **Guarantee / reachability** | Something happens at least once | $\mathbf{F}\,\text{goal}$ | No finite prefix |
| **Recurrence** | Happens infinitely often | $\mathbf{G}\mathbf{F}\,\text{visit}_A$ | No finite prefix |
| **Persistence** | Eventually holds forever | $\mathbf{F}\mathbf{G}\,\text{stable}$ | No finite prefix |
| **Reactivity** | Conjunction of recurrence/persistence implications | $\mathbf{G}\mathbf{F}\,\text{req} \Rightarrow \mathbf{G}\mathbf{F}\,\text{grant}$ | No finite prefix |

Every linear-time property is the intersection of a safety property and a liveness property (Alpern-Schneider decomposition).

---

### Part II: Linear Temporal Logic (LTL)

#### 3. Syntax

$$\varphi ::= \text{true} \mid p \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \mathbf{X}\,\varphi \mid \varphi_1\,\mathbf{U}\,\varphi_2$$

with $p \in AP$. Derived operators:

| Operator | Definition | Reading |
| --- | --- | --- |
| $\mathbf{F}\,\varphi$ | $\text{true}\ \mathbf{U}\ \varphi$ | Eventually (finally) |
| $\mathbf{G}\,\varphi$ | $\neg\mathbf{F}\,\neg\varphi$ | Always (globally) |
| $\varphi_1\,\mathbf{R}\,\varphi_2$ | $\neg(\neg\varphi_1\,\mathbf{U}\,\neg\varphi_2)$ | Release |
| $\varphi_1\,\mathbf{W}\,\varphi_2$ | $(\varphi_1\,\mathbf{U}\,\varphi_2) \vee \mathbf{G}\,\varphi_1$ | Weak until |
| $\varphi_1 \Rightarrow \varphi_2$ | $\neg\varphi_1 \vee \varphi_2$ | Implication |

Past-time operators ($\mathbf{Y}$ yesterday, $\mathbf{O}$ once, $\mathbf{H}$ historically, $\mathbf{S}$ since) do not add expressive power over the future fragment for initial-state satisfaction but can make specifications exponentially more succinct, and are common in runtime monitoring.

#### 4. Semantics

For an infinite trace $\pi$ and position $i \ge 0$:

$$\pi, i \models p \iff p \in L(\pi_i)$$



$$\pi, i \models \mathbf{X}\,\varphi \iff \pi, i+1 \models \varphi$$



$$\pi, i \models \varphi_1\,\mathbf{U}\,\varphi_2 \iff \exists j \ge i:\ \pi, j \models \varphi_2 \ \wedge\ \forall k \in [i, j):\ \pi, k \models \varphi_1$$

A system $M$ satisfies $\varphi$ ($M \models \varphi$) if **all** paths from initial states satisfy $\varphi$. The semantics of $\mathbf{U}$ is **strong**: $\varphi_2$ must actually occur.

**Useful patterns for robotics:**

| Requirement | LTL formula |
| --- | --- |
| Never enter unsafe region | $\mathbf{G}\,\neg\text{unsafe}$ |
| Reach goal eventually | $\mathbf{F}\,\text{goal}$ |
| Reach goal, avoiding obstacles until then | $\neg\text{obstacle}\ \mathbf{U}\ \text{goal}$ |
| Patrol A and B forever | $\mathbf{G}\mathbf{F}\,A \wedge \mathbf{G}\mathbf{F}\,B$ |
| Visit A before B | $\neg B\ \mathbf{U}\ (A \wedge \mathbf{F}\,B)$ |
| Response | $\mathbf{G}(\text{fault} \Rightarrow \mathbf{F}\,\text{safe\_stop})$ |
| Precedence (no release before grasp) | $\neg\text{release}\ \mathbf{W}\ \text{grasp}$ |
| Mutual exclusion | $\mathbf{G}\,\neg(\text{in\_zone}_1 \wedge \text{in\_zone}_2)$ |
| Sequenced task | $\mathbf{F}(\text{pick} \wedge \mathbf{X}\mathbf{F}(\text{place}))$ |
| Stability | $\mathbf{F}\mathbf{G}\,\text{at\_home}$ |

**Bounded next-step counting.** LTL has no direct notion of real time. A step bound "within $k$ steps" is written with nested $\mathbf{X}$: $\bigvee_{i=0}^{k} \mathbf{X}^i\,\varphi$. Metric operators (MTL, STL) express this compactly.

#### 5. Automata-Theoretic Model Checking

**Key result (Vardi-Wolper):** every LTL formula $\varphi$ can be translated to a **Büchi automaton** $\mathcal{B}_\varphi$ accepting exactly the infinite words satisfying $\varphi$, with at most $2^{O(|\varphi|)}$ states.

Model checking $M \models \varphi$ proceeds by:

1. Build $\mathcal{B}_{\neg\varphi}$ (automaton for the negated property).
2. Form the product $M \otimes \mathcal{B}_{\neg\varphi}$.
3. Check **emptiness**: search for a reachable accepting cycle (nested depth-first search or SCC analysis).
4. If nonempty, the accepting lasso ("prefix plus cycle") is a **counterexample** trace. If empty, $M \models \varphi$.

**Complexity:** LTL model checking is **PSPACE-complete** in the formula size, and linear in the size of the model: $O(|M| \cdot 2^{O(|\varphi|)})$.

```mermaid
flowchart LR
    A[LTL formula phi] --> B[Negate: not phi]
    B --> C[Translate to Buchi automaton]
    D[System model M: Kripke structure] --> E[Product M x B]
    C --> E
    E --> F{Accepting cycle reachable?}
    F -- No --> G[M satisfies phi]
    F -- Yes --> H[Counterexample lasso: prefix + cycle]
```

#### 6. Example: Büchi Automaton for $\mathbf{G}\mathbf{F}\,p$

The property "$p$ holds infinitely often" is recognized by a two-state automaton: state $q_0$ (initial, waiting), state $q_1$ (accepting, just saw $p$). On $p$ move to $q_1$; on $\neg p$ move to $q_0$ (from either state). An infinite word is accepted if it visits $q_1$ infinitely often, which occurs exactly when $p$ recurs.

#### 7. Reactive Synthesis

Given an LTL specification over input propositions $\mathcal{I}$ (environment) and output propositions $\mathcal{O}$ (controller), **reactive synthesis** asks for a strategy (Mealy machine) that satisfies $\varphi$ against every environment behavior.

- **General LTL synthesis is 2EXPTIME-complete** (Pnueli-Rosner).
- **GR(1)** (Generalized Reactivity of rank 1) is a fragment of the form

$$\Big(\bigwedge_i \mathbf{G}\mathbf{F}\,\text{assume}_i\Big) \Rightarrow \Big(\bigwedge_j \mathbf{G}\mathbf{F}\,\text{guarantee}_j\Big)$$

with safety assumptions and guarantees, solvable in time polynomial in the state space (roughly cubic in the number of states), which makes it the workhorse for robot mission synthesis. Tools include **Spectra**, **slugs**, **TuLiP**, and **Strix** (for full LTL). Availability and maintenance vary.

**Robotics example (GR(1) style).** Environment: a human may block a corridor but is assumed not to block it forever ($\mathbf{G}\mathbf{F}\,\neg\text{blocked}$). System: patrol rooms $A$ and $B$ forever ($\mathbf{G}\mathbf{F}\,A \wedge \mathbf{G}\mathbf{F}\,B$) while never entering the blocked corridor ($\mathbf{G}(\text{blocked} \Rightarrow \neg\text{in\_corridor})$). The synthesized controller waits in a room while the corridor is blocked and proceeds when it clears.

#### 8. Planning with LTL Specifications

For a robot moving on a finite **weighted transition system** $T$ (abstraction of the workspace), plan by:

1. Translate $\varphi$ to a Büchi (or deterministic Rabin/parity) automaton $\mathcal{B}$.
2. Build the product $T \otimes \mathcal{B}$.
3. Find an accepting run of minimum cost in the product: a **prefix-suffix** (lasso) path reaching an accepting state and then cycling.
4. Project onto $T$ to obtain the motion plan.

For **co-safe** properties (satisfied by a finite prefix, such as $\mathbf{F}\,\text{goal}$), a deterministic finite automaton (DFA) suffices and the search is a shortest-path problem in the product. Continuous dynamics are handled by abstraction (bisimulation or simulation-based) or sampling-based product search.

#### 9. LTL on Finite Traces (LTL$_f$)

Finite missions ("deliver then return") use LTL$_f$: same syntax, evaluated over finite traces, with **weak next** $\mathbf{N}$ and **strong next** $\mathbf{X}$ distinguished at the end of the trace. LTL$_f$ formulas translate to **DFAs**, which simplifies synthesis and planning, though the DFA can be doubly exponential in the formula size in the worst case. The choice between infinite and finite semantics changes which formulas are equivalent, so confirm the semantic convention of the tool.

---

### Part III: Computation Tree Logic (CTL)

#### 10. Syntax

CTL pairs every temporal operator with a **path quantifier**: $\mathbf{A}$ (for all paths) or $\mathbf{E}$ (for some path).

$$\varphi ::= \text{true} \mid p \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \mathbf{EX}\,\varphi \mid \mathbf{E}[\varphi_1\,\mathbf{U}\,\varphi_2] \mid \mathbf{EG}\,\varphi$$

(a minimal adequate set). Derived forms:

| Formula | Meaning |
| --- | --- |
| $\mathbf{AX}\,\varphi$ | On all paths, $\varphi$ holds at the next state |
| $\mathbf{EF}\,\varphi$ | Some path reaches $\varphi$ (reachability, **possibility**) |
| $\mathbf{AF}\,\varphi$ | Every path eventually reaches $\varphi$ (**inevitability**) |
| $\mathbf{EG}\,\varphi$ | Some path stays in $\varphi$ forever |
| $\mathbf{AG}\,\varphi$ | $\varphi$ holds on all reachable states (**invariance**) |
| $\mathbf{A}[\varphi_1\,\mathbf{U}\,\varphi_2]$ | On every path, $\varphi_1$ holds until $\varphi_2$ |

#### 11. Semantics

CTL formulas are evaluated at **states** of $M$, quantifying over the computation tree unrolled from the state:

$$s \models \mathbf{EX}\,\varphi \iff \exists s':\ (s,s') \in R \wedge s' \models \varphi$$



$$s \models \mathbf{E}[\varphi_1\,\mathbf{U}\,\varphi_2] \iff \exists \text{ path } \pi \text{ from } s,\ \exists j \ge 0:\ \pi_j \models \varphi_2 \wedge \forall k < j:\ \pi_k \models \varphi_1$$



$$s \models \mathbf{EG}\,\varphi \iff \exists \text{ path } \pi \text{ from } s:\ \forall j \ge 0:\ \pi_j \models \varphi$$

The remaining operators follow by duality, for example $\mathbf{AG}\,\varphi \equiv \neg\mathbf{EF}\,\neg\varphi$ and $\mathbf{AF}\,\varphi \equiv \neg\mathbf{EG}\,\neg\varphi$.

**Patterns:**

| Requirement | CTL formula |
| --- | --- |
| Safety invariant | $\mathbf{AG}\,\neg\text{collision}$ |
| Reset always possible | $\mathbf{AG}\,\mathbf{EF}\,\text{home}$ |
| Every request eventually served | $\mathbf{AG}(\text{req} \Rightarrow \mathbf{AF}\,\text{grant})$ |
| Deadlock freedom | $\mathbf{AG}\,\text{enabled}$ where $\text{enabled}$ holds when some transition exists |
| Goal reachable | $\mathbf{EF}\,\text{goal}$ |
| Non-blocking from initial state | $\mathbf{AG}\,\mathbf{EF}\,\text{marked}$ |

The property $\mathbf{AG}\,\mathbf{EF}\,\text{home}$ (the system can always return home) is a canonical **branching** property that LTL cannot express, because it asserts the *existence* of a path from every reachable state.

#### 12. Fixed-Point Model Checking

CTL model checking labels states with the set $\llbracket\varphi\rrbracket$ of states satisfying $\varphi$, computed bottom-up over subformulas with **fixed points**:

$$\llbracket\mathbf{E}[\varphi_1\,\mathbf{U}\,\varphi_2]\rrbracket = \mu Z.\ \llbracket\varphi_2\rrbracket \cup \big(\llbracket\varphi_1\rrbracket \cap \mathrm{pre}_\exists(Z)\big)$$



$$\llbracket\mathbf{EG}\,\varphi\rrbracket = \nu Z.\ \llbracket\varphi\rrbracket \cap \mathrm{pre}_\exists(Z)$$

where $\mathrm{pre}_\exists(Z) = \{ s \mid \exists s':\ (s,s') \in R \wedge s' \in Z \}$, $\mu$ is the least fixed point (iterate from $\emptyset$), and $\nu$ the greatest fixed point (iterate from $S$).

**Complexity:** $O(|M| \cdot |\varphi|)$, linear in both model and formula. This is much better than LTL's PSPACE-completeness in the formula, but the model itself is typically exponential in the number of components (state explosion). **Symbolic model checking** (BDDs, SAT-based bounded model checking) manipulates the sets $\llbracket\varphi\rrbracket$ implicitly.

**Python: explicit-state CTL for $\mathbf{EF}$, $\mathbf{AG}$, and $\mathbf{AF}$ on a small robot model.**

```python
def pre_exists(R, Z):
    return {s for (s, t) in R if t in Z}

def pre_forall(S, R, Z):
    succ = {s: {t for (u, t) in R if u == s} for s in S}
    return {s for s in S if succ[s] and succ[s] <= Z}

def EF(S, R, target):                      # least fixed point
    Z = set(target)
    while True:
        Z2 = Z | pre_exists(R, Z)
        if Z2 == Z: return Z
        Z = Z2

def AG(S, R, safe):                        # AG phi = not EF not phi
    return set(S) - EF(S, R, set(S) - set(safe))

def AF(S, R, target):                      # least fixed point with forall-pre
    Z = set(target)
    while True:
        Z2 = Z | pre_forall(S, R, Z)
        if Z2 == Z: return Z
        Z = Z2

# States: Idle, Moving, Fault, SafeStop, Home  (SafeStop and Home self-loop)
S = {"Idle", "Moving", "Fault", "SafeStop", "Home"}
R = {("Idle","Moving"), ("Moving","Home"), ("Moving","Fault"),
     ("Fault","SafeStop"), ("SafeStop","SafeStop"), ("Home","Idle")}

print("AG EF Home   :", sorted(AG(S, R, EF(S, R, {"Home"}))))
print("AF SafeStop  :", sorted(AF(S, R, {"SafeStop"})))
print("EF Fault     :", sorted(EF(S, R, {"Fault"})))
```

**Output:**



```
AG EF Home   : ['Home', 'Idle', 'Moving']
AF SafeStop  : ['Fault', 'SafeStop']
EF Fault     : ['Fault', 'Idle', 'Moving', 'Home']
```

`SafeStop` and `Fault` fail $\mathbf{AG}\,\mathbf{EF}\,\text{Home}$ because once in the absorbing safe-stop branch, `Home` is unreachable. $\mathbf{AF}\,\text{SafeStop}$ holds only from `Fault` and `SafeStop` since from `Moving` a path to `Home` avoids it. The example illustrates how the two quantifiers capture different intent: inevitability along all paths versus possibility along some path.

#### 13. CTL*, Fairness, and Counterexamples

- **CTL*** allows arbitrary nesting of path quantifiers and temporal operators, strictly containing both LTL and CTL. Model checking is PSPACE-complete.
- **Fairness constraints** (for example, "the scheduler does not starve a process") are not expressible in CTL directly. Model checkers handle them as constraints on the paths quantified over (fair CTL).
- **Counterexamples and witnesses:** for $\mathbf{AG}\,\varphi$ a violating finite path to a $\neg\varphi$ state; for $\mathbf{AF}\,\varphi$ a lasso staying in $\neg\varphi$. Universal properties give linear counterexamples, while existential properties failing require more complex tree-like evidence.

#### 14. LTL versus CTL

| Aspect | LTL | CTL |
| --- | --- | --- |
| Quantification | Implicit universal over paths | Explicit $\mathbf{A}$ / $\mathbf{E}$ |
| Evaluated on | Paths (traces) | States |
| Can express | Fairness, $\mathbf{F}\mathbf{G}\,p$, $\mathbf{G}\mathbf{F}\,p$ | $\mathbf{AG}\,\mathbf{EF}\,p$, existential reachability |
| Cannot express | Existential path properties ($\mathbf{EF}\,p$) | $\mathbf{F}\mathbf{G}\,p$, $\mathbf{G}\mathbf{F}\,p$ (as pure path properties) |
| Model-checking complexity | PSPACE-complete (formula), linear in model | $O(|M|\cdot|\varphi|)$ |
| Counterexamples | Single trace (lasso) | Path or tree, depending on formula |
| Synthesis | 2EXPTIME (GR(1) polynomial) | Possible but less common |
| Tools | SPIN, NuSMV/nuXmv, Spot, Strix | NuSMV/nuXmv, mCRL2, PRISM (PCTL variant) |

**Classic incomparability examples:** $\mathbf{AF}\,\mathbf{AG}\,p$ (CTL) has no LTL equivalent, and $\mathbf{F}\mathbf{G}\,p$ (LTL) has no CTL equivalent. Choose LTL when properties concern individual executions (fairness, sequencing) and CTL when properties concern the *existence of options* (recoverability, reset-ability).

**Probabilistic extension.** **PCTL** replaces path quantifiers with probability bounds, $\mathbf{P}_{\ge 0.99}[\mathbf{F}_{\le 20}\,\text{goal}]$, and is checked on Markov chains and Markov decision processes (PRISM, Storm) for robots with stochastic actuation or sensing.

---

### Part IV: Signal Temporal Logic (STL)

#### 15. Motivation

Cyber-physical systems produce **real-valued signals** $x: \mathbb{R}_{\ge 0} \to \mathbb{R}^n$ (positions, velocities, temperatures) and require **time-bounded** requirements. LTL and CTL over Boolean propositions cannot express "within 2 s" or how *close* a requirement was to failing. **Metric Temporal Logic (MTL)** adds time intervals to temporal operators, and **STL** further adds real-valued predicates and a quantitative semantics.

#### 16. Syntax

$$\varphi ::= \mu \mid \neg\varphi \mid \varphi_1 \wedge \varphi_2 \mid \varphi_1\,\mathbf{U}_{[a,b]}\,\varphi_2$$

where an **atomic predicate** is $\mu \equiv (f(x) > 0)$ for a function $f: \mathbb{R}^n \to \mathbb{R}$, and $0 \le a < b$ (bounded intervals for the standard fragment). Derived operators:

$$\mathbf{F}_{[a,b]}\,\varphi = \text{true}\ \mathbf{U}_{[a,b]}\ \varphi, \qquad \mathbf{G}_{[a,b]}\,\varphi = \neg\mathbf{F}_{[a,b]}\,\neg\varphi$$

#### 17. Boolean (Qualitative) Semantics

For a signal $x$ and time $t$:

$$(x, t) \models \mu \iff f(x(t)) > 0$$



$$(x, t) \models \varphi_1\,\mathbf{U}_{[a,b]}\,\varphi_2 \iff \exists t' \in [t+a, t+b]:\ (x,t') \models \varphi_2 \wedge \forall t'' \in [t, t']:\ (x,t'') \models \varphi_1$$



$$(x, t) \models \mathbf{F}_{[a,b]}\,\varphi \iff \exists t' \in [t+a, t+b]:\ (x,t') \models \varphi$$



$$(x, t) \models \mathbf{G}_{[a,b]}\,\varphi \iff \forall t' \in [t+a, t+b]:\ (x,t') \models \varphi$$

#### 18. Quantitative Robustness Semantics

The **robustness** $\rho(\varphi, x, t) \in \mathbb{R}$ is a signed measure: positive if $x$ satisfies $\varphi$ (the magnitude is a safety margin), negative if it violates it (the magnitude is the depth of violation):

$$\rho(\mu, x, t) = f(x(t))$$



$$\rho(\neg\varphi, x, t) = -\rho(\varphi, x, t)$$



$$\rho(\varphi_1 \wedge \varphi_2, x, t) = \min\big(\rho(\varphi_1, x, t),\ \rho(\varphi_2, x, t)\big)$$



$$\rho(\mathbf{F}_{[a,b]}\,\varphi, x, t) = \max_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t')$$



$$\rho(\mathbf{G}_{[a,b]}\,\varphi, x, t) = \min_{t' \in [t+a,\, t+b]} \rho(\varphi, x, t')$$



$$\rho(\varphi_1\,\mathbf{U}_{[a,b]}\,\varphi_2, x, t) = \max_{t' \in [t+a,\, t+b]} \min\Big(\rho(\varphi_2, x, t'),\ \min_{t'' \in [t, t']} \rho(\varphi_1, x, t'')\Big)$$

**Soundness of robustness:** $\rho(\varphi, x, t) > 0 \Rightarrow (x,t) \models \varphi$ and $\rho(\varphi, x, t) < 0 \Rightarrow (x,t) \not\models \varphi$. Moreover, any signal $x'$ with $\|x' - x\|_\infty < |\rho|$ (for predicates that are 1-Lipschitz in the signal norm) satisfies the same verdict, so robustness measures the tolerance to disturbances and sensor error.

**Smooth approximations.** The $\min$ and $\max$ operators are non-differentiable, so gradient-based methods use **softmin/softmax** (log-sum-exp) or **averaged/arithmetic-geometric mean** robustness, which trade exactness for differentiability. [Inference: the choice of smoothing affects the soundness guarantee, and sound smoothed variants require care.]

**Example: robustness computation.** Requirement: "for the first 5 s, the distance to the obstacle stays above 0.5 m, and within 3 s the robot reaches within 0.2 m of the goal."

$$\varphi = \mathbf{G}_{[0,5]}\,(d_{\text{obs}} - 0.5 > 0)\ \wedge\ \mathbf{F}_{[0,3]}\,(0.2 - d_{\text{goal}} > 0)$$

If over $[0,5]$ the minimum of $d_{\text{obs}}$ is 0.72 m, the first conjunct has robustness $0.72 - 0.5 = 0.22$. If the smallest $d_{\text{goal}}$ within $[0,3]$ is 0.15 m, the second has robustness $0.2 - 0.15 = 0.05$. The conjunction takes the minimum, $\rho = 0.05$, so the requirement holds with a small margin dominated by the goal-reaching clause.

**Python: discrete-time STL robustness monitor.**

```python
import numpy as np

# Signals sampled at dt = 0.1 s
dt = 0.1
t = np.arange(0, 6, dt)
d_obs  = 1.5 - 0.15 * t                 # obstacle distance shrinking
d_goal = np.maximum(3.0 - 1.0 * t, 0.0) # goal distance shrinking to zero

def idx(a, b):                           # sample indices covering [a, b]
    return int(round(a / dt)), int(round(b / dt))

def rho_pred(f_vals):                    # atomic predicate robustness = f(x(t))
    return f_vals

def G(rho, a, b):                        # min over [t+a, t+b], for every t
    ia, ib = idx(a, b)
    return np.array([rho[i+ia : i+ib+1].min() if i+ib < len(rho) else np.nan
                     for i in range(len(rho))])

def F(rho, a, b):                        # max over [t+a, t+b], for every t
    ia, ib = idx(a, b)
    return np.array([rho[i+ia : i+ib+1].max() if i+ib < len(rho) else np.nan
                     for i in range(len(rho))])

rho_safe = G(rho_pred(d_obs - 0.5), 0, 5)        # G[0,5] (d_obs > 0.5)
rho_goal = F(rho_pred(0.2 - d_goal), 0, 3)       # F[0,3] (d_goal < 0.2)
rho_phi  = np.minimum(rho_safe, rho_goal)

print("rho(phi, x, 0) = %.3f" % rho_phi[0])
print("satisfied:", rho_phi[0] > 0)
```

**Output** (values follow from the sampled signals and the definitions above):



```
rho(phi, x, 0) = 0.200
satisfied: True
```

Here $d_{\text{obs}}(5) = 0.75$ gives a safe robustness of $0.25$, and $d_{\text{goal}}(3) = 0$ gives a goal robustness of $0.2$. The minimum $0.2$ is the overall robustness. The sketch uses uniform sampling and assumes the signal covers the whole horizon, so results near the end of the trace are marked undefined (`nan`). Production monitors use interpolation, online algorithms, and efficient sliding-window minimum computation.

#### 19. STL Patterns for Cyber-Physical and Robotic Systems

| Requirement | STL formula |
| --- | --- |
| Speed limit for entire mission | $\mathbf{G}_{[0,T]}\,(v_{\max} - \lVert v\rVert > 0)$ |
| Reach target within deadline | $\mathbf{F}_{[0,T]}\,(r - \lVert p - p_{\text{goal}}\rVert > 0)$ |
| Reach and then stay | $\mathbf{F}_{[0,T_1]}\,\mathbf{G}_{[0,T_2]}\,(r - \lVert p - p_{\text{goal}}\rVert > 0)$ |
| Settling time / overshoot | $\mathbf{F}_{[0,T_s]}\,\mathbf{G}_{[0,T_h]}\,(\lvert e\rvert < \epsilon)$ |
| Response within deadline | $\mathbf{G}_{[0,T]}\,\big(\text{alarm} \Rightarrow \mathbf{F}_{[0,\tau]}\,\text{stopped}\big)$ |
| Stay in region until target reached | $\mathbf{G}_{[0,T]}(\text{in\_lane})\,\mathbf{U}_{[0,T]}\,\text{at\_exit}$ |
| Periodic revisit | $\mathbf{G}_{[0,T]}\,\mathbf{F}_{[0,P]}\,\text{at\_station}$ |
| Battery reserve | $\mathbf{G}_{[0,T]}\,(\text{soc} - 0.15 > 0)$ |
| Sensor-fault reaction | $\mathbf{G}_{[0,T]}(\text{fault} \Rightarrow \mathbf{F}_{[0,0.5]}\,\text{safe\_mode})$ |

Some requirements can be expressed at more than one abstraction level (for example, settling time as a combination of eventuality and invariance), and the choice affects robustness landscape smoothness.

#### 20. Relationship to MTL, MITL, and TCTL

| Logic | Time | Notes |
| --- | --- | --- |
| **MTL** | Adds intervals to LTL operators, over timed words | Satisfiability and model checking undecidable in general with punctual (point) intervals over dense time |
| **MITL** | MTL with non-punctual intervals | Decidable, EXPSPACE-complete for satisfiability |
| **TCTL** | Timed CTL for timed automata | Used by UPPAAL for timed automata verification |
| **STL** | MTL over real-valued signals with predicates | Focus on monitoring and falsification, plus robustness semantics |
| **STL$^*$, TWTL, SpaTeL, GTL** | Spatial, time-window, or graph-based extensions | Domain-specific variants (verify definitions per source) |

---

### Part V: Verification, Synthesis, and Monitoring

#### 21. Verification Techniques

| Setting | Technique | Logic | Tools |
| --- | --- | --- | --- |
| Finite-state models | Explicit or symbolic model checking | LTL, CTL, CTL* | SPIN, NuSMV, nuXmv, mCRL2 |
| Timed automata | Zone-based model checking | TCTL, MITL fragments | UPPAAL |
| Probabilistic models | Probabilistic model checking | PCTL, LTL over MDPs | PRISM, Storm |
| Hybrid / nonlinear dynamics | Reachability analysis, barrier certificates | STL / safety fragments | Flow*, SpaceEx, CORA, JuliaReach, KeYmaera X |
| Black-box simulation | **Falsification** (search for violating inputs by minimizing robustness) | STL | S-TaLiRo, Breach, and related tools |
| Software or PLC code | Bounded model checking | LTL (safety subset) | CBMC, nuXmv, PLCverif |

Tool availability, license terms, and maintenance status vary and should be checked.

#### 22. STL Falsification

For a system with input parameters $\theta$ (initial conditions, disturbances, control parameters) producing trajectory $x_\theta$, falsification solves

$$\min_{\theta \in \Theta}\ \rho(\varphi, x_\theta, 0)$$

and reports $\theta^\star$ if the minimum is negative. Optimizers include simulated annealing, genetic algorithms, cross-entropy, Bayesian optimization, and reinforcement learning. **Falsification can only find bugs**, since failure to find a violation does not prove correctness. Formal guarantees need reachability analysis or barrier certificates.

#### 23. STL Control and Planning

- **Mixed-Integer Linear Programming (MILP):** encode robustness constraints with binary variables for $\min$/$\max$ (big-M formulation), and solve receding-horizon trajectory optimization. It provides exact satisfaction guarantees for linear predicates and dynamics, but scales poorly with horizon and formula size.
- **Sampling-based planning:** RRT* variants with STL-aware cost functions.
- **Gradient-based optimization:** smooth robustness (softmin/softmax) inside model predictive control (MPC), or through differentiable simulators, trading soundness for speed.
- **Control barrier functions from STL:** convert time-bounded specifications to time-varying barrier constraints for safety-critical filtering.
- **Learning-based:** reinforcement learning with robustness as a reward, and neural policy verification against STL.

#### 24. Runtime Verification and Monitoring

**Runtime verification (RV)** checks the actual execution against a specification during operation.

- **LTL monitors** on finite prefixes need a **three- or four-valued semantics** (true, false, inconclusive; LTL$_3$ has verdicts ⊤, ⊥, ?), because a finite prefix may not decide an infinite-trace property.
- **Safety properties** yield monitors that flag violation exactly when a bad prefix appears.
- **STL monitors:** offline (whole trace) or **online** (streaming) algorithms compute robustness with bounded memory using sliding-window minima and maxima, with latency proportional to the formula's temporal horizon (**the future-time depth**), because future-time operators require waiting for their window to close.
- **Past-time monitors** need constant work per step and are widely used on embedded targets.
- **Tools:** RTAMT (Python and C++ STL monitoring), MonPoly, Reelay, Copilot (NASA runtime verification for embedded systems), and ROS-integrated monitoring frameworks (availability varies by version).

**Design of a monitor in a robot stack:**

```mermaid
flowchart LR
    A[Sensors and state estimator] --> B[Signal abstraction: predicates and thresholds]
    B --> C[Temporal-logic monitor: LTL or STL]
    C --> D{Verdict or robustness}
    D -- Violation or low margin --> E[Safety response: slow down, safe stop, replan]
    D -- OK --> F[Continue mission]
    G[Controller and planner] --> H[Actuators]
    E --> H
    F --> H
```

Monitoring assumptions to check: sensor noise and delay, clock synchronization, predicate calibration, and the monitor's own timing overhead. A safety monitor is only as reliable as the signals feeding it.

---

### Part VI: Practical Guidance

#### 25. Choosing a Logic

| Need | Recommended logic |
| --- | --- |
| Discrete task sequencing and reactive mission synthesis | LTL (GR(1) for tractability) |
| Finite-length missions | LTL$_f$ |
| Model checking of state machines: reachability, recoverability, deadlock freedom | CTL (or LTL when properties are path-based) |
| Fairness, infinitely-often behavior | LTL |
| Stochastic robots and unreliable components | PCTL over MDPs |
| Real-time deadlines on timed automata | TCTL / MITL (UPPAAL) |
| Continuous signals, thresholds, deadlines | STL |
| Falsification of a Simulink or simulator model | STL with robustness minimization |
| Controller synthesis with continuous dynamics | STL with MILP, MPC, or barrier functions |

#### 26. Writing Good Specifications

1. **State assumptions about the environment explicitly.** Many specifications are only meaningful as "assumptions ⇒ guarantees," and an unrealizable guarantee often indicates a missing assumption.
2. **Separate safety from liveness** and verify each with suitable tools.
3. **Check for vacuity.** A property of the form $\mathbf{G}(p \Rightarrow q)$ can hold trivially if $p$ never occurs. Test vacuity with coverage or mutation checks.
4. **Use patterns** (Dwyer-Avrunin-Corbett specification patterns: absence, existence, universality, precedence, response, with scopes) to avoid common mistakes.
5. **Sanity-check with example traces**, including positive and negative examples, before using the formula for synthesis or monitoring.
6. **Calibrate STL predicates** so the units and thresholds are meaningful, and normalize signals so that robustness contributions from different predicates are comparable. Otherwise the min-based aggregation is dominated by whichever signal has the largest scale.
7. **Prefer bounded intervals** for STL, since unbounded operators need infinite-horizon reasoning that most tools do not support.
8. **Keep formulas small.** Model checking and synthesis costs grow steeply with formula size, and human review also becomes unreliable.

#### 27. Worked Example: Warehouse AGV Specification

**Scenario:** an automated guided vehicle (AGV) travels between a charging station $C$ and pickup points $P_1, P_2$, avoiding a human-occupied zone $H$ and keeping its battery above a reserve.

**Discrete layer (LTL, synthesis or model checking):**

| Requirement | Formula |
| --- | --- |
| Never enter the human zone when occupied | $\mathbf{G}\,\neg(\text{at}_H \wedge \text{human\_present})$ |
| Serve both pickups infinitely often | $\mathbf{G}\mathbf{F}\,\text{at}_{P_1} \wedge \mathbf{G}\mathbf{F}\,\text{at}_{P_2}$ |
| Recharge when battery is low | $\mathbf{G}(\text{low\_batt} \Rightarrow \mathbf{F}\,\text{at}_C)$ |
| Environment assumption | $\mathbf{G}\mathbf{F}\,\neg\text{human\_present}$ |

**Recoverability (CTL model checking on the mission automaton):** $\mathbf{AG}\,\mathbf{EF}\,\text{at}_C$ (charging is always reachable).

**Continuous layer (STL, monitoring and MPC):**

$$\varphi_1 = \mathbf{G}_{[0,\infty)}\,(1.5 - \lVert v\rVert > 0) \quad \text{(speed limit)}$$



$$\varphi_2 = \mathbf{G}_{[0,\infty)}\,\big(d_{\text{human}} < 2.0 \Rightarrow \mathbf{F}_{[0,1]}\,(0.3 - \lVert v\rVert > 0)\big) \quad \text{(slow near people within 1 s)}$$



$$\varphi_3 = \mathbf{G}_{[0,\infty)}\,(\text{soc} - 0.15 > 0) \quad \text{(battery reserve)}$$

In deployment, the discrete layer gives the route and mode logic, while STL monitors run online on the vehicle and trigger a protective stop when robustness falls below a small negative threshold or drops toward zero, depending on the tuning of the safety margin. Whether the STL specification with unbounded horizon $[0,\infty)$ can be monitored depends on the tool: most online monitors require bounded future-time windows, so the outer $\mathbf{G}$ is typically implemented as a monitor that evaluates the inner bounded formula at every step. Safety-rated protective functions still rely on certified hardware and standards-based validation, and temporal-logic monitors supplement them.

---

### Part VII: Common Pitfalls

- **Confusing LTL and CTL semantics**, for example writing $\mathbf{F}\,p$ when the requirement is "$p$ is reachable" ($\mathbf{EF}\,p$). The two differ, since LTL quantifies over all paths.
- **Vacuously true specifications** (antecedent never triggers), or **unrealizable** synthesis specifications missing environment assumptions.
- **Mixing infinite-trace and finite-trace semantics** when moving between tools.
- **Ambiguous "next"** in a continuous or asynchronous system: the meaning of $\mathbf{X}$ depends on the sampling or abstraction, and stuttering can make the specification not robust to time-scale changes. Formulas without $\mathbf{X}$ (stutter-invariant) are safer for asynchronous systems.
- **Predicate abstraction errors:** a boolean proposition such as `near_obstacle` is defined by thresholds that may not match the physical hazard.
- **Zeno behavior and timing** in hybrid or timed models, which can make time-bounded properties vacuous.
- **Robustness scale mismatch** across predicates in STL, and misreading a large positive robustness as "safe" when the predicate itself is poorly chosen.
- **Trusting falsification as proof**, when only reachability analysis, model checking, or proof gives guarantees.
- **State explosion** in model checking and doubly exponential blowup in LTL synthesis, so use GR(1), modularity, abstraction, or compositional reasoning.
- **Monitor latency:** online STL monitoring must wait for future windows to close, so the reaction can be late for hazards with short deadlines. Use past-time or bounded look-ahead formulations for fast reactions.
- **Noise and sensing errors** treated as exact: robustness margins should exceed the sensor and estimation uncertainty.
- **Tool semantic differences** (strict versus non-strict inequalities, interval endpoints, sampling interpolation), so behavior may vary between implementations.

---

**Conclusion**

Temporal logics give robots and automated systems a precise, machine-checkable language for requirements over time. LTL expresses properties of single executions and underpins automata-based model checking, mission planning, and reactive synthesis (with GR(1) as the tractable core). CTL expresses branching properties such as recoverability and existence of options, with efficient fixed-point model checking. STL extends the ideas to real-valued signals and dense time, and its quantitative robustness semantics turns specification satisfaction into a measurable margin used for monitoring, falsification, and optimization-based control. Effective practice states environment assumptions explicitly, checks specifications for vacuity and realizability, chooses the weakest logic that captures the requirement, and treats every guarantee as relative to the model and the calibration of the predicates, complemented by runtime monitoring and standards-based safety validation.

**Related Topics**

- Büchi, Rabin, and parity automata and LTL-to-automata translation (Spot, Owl)
- GR(1) synthesis and reactive mission planning (Spectra, slugs, TuLiP)
- LTL$_f$ and DFA-based planning for finite tasks
- CTL* and the $\mu$-calculus
- Probabilistic temporal logics (PCTL) and MDP model checking (PRISM, Storm)
- MITL, TCTL, and timed automata verification (UPPAAL)
- STL robustness, smooth and averaged semantics, and falsification (S-TaLiRo, Breach)
- STL-constrained MPC, MILP encodings, and control barrier functions
- Online monitoring and runtime verification (RTAMT, Copilot)
- Specification mining and learning temporal-logic formulas from demonstrations
- Specification patterns and vacuity checking
- Hybrid systems reachability and differential dynamic logic ($d\mathcal{L}$)
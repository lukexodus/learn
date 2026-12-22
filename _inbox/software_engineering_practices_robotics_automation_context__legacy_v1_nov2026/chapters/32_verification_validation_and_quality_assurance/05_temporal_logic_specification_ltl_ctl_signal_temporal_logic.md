## Temporal Logic Specification (LTL, CTL, Signal Temporal Logic)


### Overview

Temporal logics are formal languages for stating how a system's behavior must evolve over time. Natural-language requirements such as "the robot must eventually reach the dock" or "the arm must stop within 200 ms of an emergency stop" are ambiguous. A temporal logic formula has exactly one meaning, so it can be model-checked, monitored at runtime, used to generate tests, or used to synthesize controllers.

This topic covers three families:

- **Linear Temporal Logic (LTL)** reasons about a single execution (a sequence of states).
- **Computation Tree Logic (CTL)** reasons about the branching tree of all possible executions.
- **Signal Temporal Logic (STL)** reasons about real-valued, continuous-time signals and provides a quantitative degree of satisfaction (robustness).

**Key Points**

- LTL and CTL are qualitative (true or false) and are defined over discrete state transitions. STL is defined over real-valued signals and has both a qualitative and a quantitative (robustness) semantics.
- LTL and CTL are incomparable in expressiveness. $FG\,p$ is LTL-only, and $AG\,EF\,p$ is CTL-only.
- Model checking CTL is polynomial in the model size and formula length. LTL model checking is PSPACE-complete, with cost exponential in the formula length but linear in the model size.
- STL is the usual choice for cyber-physical and robotic systems with sensor signals, such as distances, velocities, and joint torques, where the question is "how much margin do we have?" and not only "did it hold?".
- A specification is only as good as its review. Check for vacuity, satisfiability, and natural-language back-translation before verifying anything against it.

### Foundations

#### Models of behavior

A **Kripke structure** is a tuple $M=(S,S_0,R,L)$, where:

- $S$ is a finite set of states.
- $S_0\subseteq S$ are the initial states.
- $R\subseteq S\times S$ is the transition relation, assumed total (every state has a successor).
- $L:S\to 2^{AP}$ labels each state with the atomic propositions $AP$ that hold there.

A **path** is an infinite sequence $\pi=s_0s_1s_2\ldots$ with $(s_i,s_{i+1})\in R$. Its **trace** is the word $L(s_0)L(s_1)L(s_2)\ldots$ over the alphabet $2^{AP}$.

An STL **signal** is a function $x:\mathbb{T}\to\mathbb{R}^n$, where $\mathbb{T}$ is a time domain (discrete $\mathbb{N}$ or dense $\mathbb{R}_{\ge 0}$). It typically comes from sampled sensor or simulation data.

#### Axes of classification

| Axis | LTL | CTL | STL |
| --- | --- | --- | --- |
| Time structure | Linear | Branching | Linear |
| Time domain | Discrete steps | Discrete steps | Discrete or dense (metric, bounded intervals) |
| Values | Boolean propositions | Boolean propositions | Real-valued signals with predicates $\mu(x)\ge 0$ |
| Semantics | Boolean | Boolean | Boolean and quantitative (robustness) |
| Typical engine | Automata (Büchi), runtime monitors | Fixpoint labeling, BDDs | Robustness monitors, falsification, MILP/MPC |

```mermaid
flowchart TD
    TL["Temporal Logics"] --> LIN["Linear time"]
    TL --> BR["Branching time"]
    TL --> RT["Real-time and signals"]
    LIN --> LTL["LTL: infinite traces"]
    LIN --> LTLF["LTLf: finite traces"]
    LIN --> PLTL["Past-time LTL: runtime monitoring"]
    BR --> CTL["CTL: path quantifiers A and E"]
    BR --> CTLS["CTL star: superset of LTL and CTL"]
    BR --> PCTL["PCTL: probabilistic"]
    RT --> MTL["MTL: metric intervals on traces"]
    RT --> STL["STL: real-valued signal predicates"]
    MTL --> STL
```

### Linear Temporal Logic (LTL)

LTL (Pnueli, 1977) describes properties of one infinite execution. A system satisfies an LTL formula if **every** execution does.

#### Syntax

$$\varphi ::= \top \mid p \mid \neg\varphi \mid \varphi_1\wedge\varphi_2 \mid X\varphi \mid \varphi_1\,U\,\varphi_2$$

where $p\in AP$. Derived operators:

- $\varphi_1\vee\varphi_2\equiv\neg(\neg\varphi_1\wedge\neg\varphi_2)$
- $\varphi_1\to\varphi_2\equiv\neg\varphi_1\vee\varphi_2$
- $F\varphi\equiv\top\,U\,\varphi$ (eventually)
- $G\varphi\equiv\neg F\neg\varphi$ (always)
- $\varphi_1\,R\,\varphi_2\equiv\neg(\neg\varphi_1\,U\,\neg\varphi_2)$ (release)
- $\varphi_1\,W\,\varphi_2\equiv(\varphi_1\,U\,\varphi_2)\vee G\varphi_1$ (weak until)

#### Semantics

For an infinite word $\sigma=\sigma_0\sigma_1\ldots$ and a position $i\ge 0$:

$$\sigma,i\models p \iff p\in\sigma_i$$



$$\sigma,i\models X\varphi \iff \sigma,i+1\models\varphi$$



$$\sigma,i\models\varphi_1\,U\,\varphi_2 \iff \exists k\ge i:\ \sigma,k\models\varphi_2\ \wedge\ \forall j\in[i,k):\ \sigma,j\models\varphi_1$$

A system $M$ satisfies $\varphi$ ($M\models\varphi$) iff every path from every initial state satisfies $\varphi$ at position 0.

#### Specification patterns

| Pattern | Formula | Reading |
| --- | --- | --- |
| Absence / invariance | $G\,\neg\text{collision}$ | A bad thing never happens |
| Universality | $G\,\text{sensors\_ok}$ | A condition always holds |
| Response | $G(\text{request}\to F\,\text{delivered})$ | Every request is eventually served |
| Precedence | $\neg\text{pick}\;W\;\text{gripper\_ready}$ | No pick before the gripper is ready |
| Recurrence | $GF\,\text{at\_dock}$ | Visits the dock infinitely often |
| Persistence | $FG\,\text{stable}$ | Eventually stable forever |
| Reactive safety | $G(\text{estop}\to X\,\neg\text{moving})$ | Stops on the step after an e-stop |
| Persistent patrol | $\bigwedge_{i}GF\,\text{visit}_i$ | Every waypoint visited infinitely often |

#### Safety and liveness

The Alpern–Schneider classification splits properties into two kinds:

- A **safety** property says "something bad never happens". Any violation has a finite witness prefix (for example $G\,\neg\text{collision}$). Safety properties are checked by reachability and are monitorable on finite traces.
- A **liveness** property says "something good eventually happens" (for example $F\,\text{delivered}$). It cannot be violated by any finite prefix. Violations are infinite lasso-shaped paths, and on finite traces liveness can only be checked against a deadline or a finite-trace semantics.

Every LTL property is an intersection of a safety property and a liveness property.

#### Algorithmic view

1. Translate $\neg\varphi$ into a Büchi automaton $\mathcal{B}_{\neg\varphi}$. Its size is up to $2^{O(|\varphi|)}$.
2. Build the product $M\otimes\mathcal{B}_{\neg\varphi}$.
3. Search for a reachable accepting cycle (nested DFS or SCC analysis). If one exists, the lasso path is the counterexample. Otherwise $M\models\varphi$.

Complexity is $O(|M|\cdot 2^{|\varphi|})$ time, and the problem is PSPACE-complete in $|\varphi|$. Spot and NuSMV/nuXmv are standard tools. Spot exposes both a CLI and a Python binding.

```bash
# Translate an LTL formula to an automaton (flags may vary across Spot versions)
ltl2tgba -f 'G(request -> F delivered)'
```

```python
import spot

aut = spot.translate('G(request -> F delivered)', 'BA')  # Büchi automaton
print(aut.num_states())
```

#### Variants relevant to engineering

- **LTLf** interprets formulas over finite traces, which fits terminating tasks and recorded logs. It distinguishes strong next ($X$, requires a successor) from weak next.
- **Past-time LTL** adds $Y$ (yesterday), $O$ (once), $H$ (historically), and $S$ (since). It is ideal for online monitoring because verdicts depend only on history.
- **Stutter invariance:** formulas without $X$ cannot count steps, so they are insensitive to repeating a state. This matters when abstraction or multi-rate sampling changes how many steps a behavior takes.
- **Metric Temporal Logic (MTL)** adds time bounds, such as $F_{[0,5]}$. Plain LTL cannot state "within 5 seconds" except by unrolling $X$ chains for a fixed step count.

#### Example: finite-trace LTL evaluator

This is a minimal recursive evaluator for illustration. Production monitors use progression or automata for efficiency.

```python
def ltlf(phi, trace, i=0):
    """phi: nested tuples; trace: list of sets of atomic propositions."""
    n, op = len(trace), phi[0]
    if op == 'ap':   return phi[1] in trace[i]
    if op == 'not':  return not ltlf(phi[1], trace, i)
    if op == 'and':  return ltlf(phi[1], trace, i) and ltlf(phi[2], trace, i)
    if op == 'or':   return ltlf(phi[1], trace, i) or ltlf(phi[2], trace, i)
    if op == 'X':    return i + 1 < n and ltlf(phi[1], trace, i + 1)  # strong next
    if op == 'F':    return any(ltlf(phi[1], trace, j) for j in range(i, n))
    if op == 'G':    return all(ltlf(phi[1], trace, j) for j in range(i, n))
    if op == 'U':
        return any(
            ltlf(phi[2], trace, j) and all(ltlf(phi[1], trace, k) for k in range(i, j))
            for j in range(i, n)
        )
    raise ValueError(op)

def implies(a, b): return ('or', ('not', a), b)

# G(request -> F delivered)
spec = ('G', implies(('ap', 'request'), ('F', ('ap', 'delivered'))))

ok  = [{'request'}, {'moving'}, {'moving'}, {'delivered'}]
bad = [{'request'}, {'moving'}, {'moving'}, {'moving'}]
print(ltlf(spec, ok), ltlf(spec, bad))   # True False
```

**Output**



```
True False
```

### Computation Tree Logic (CTL)

CTL (Clarke and Emerson, 1981) reasons about the tree of all executions unfolded from a state. Every temporal operator must be immediately preceded by a path quantifier:

- $A$: for **all** paths from the state.
- $E$: there **exists** a path from the state.

#### Syntax

$$\varphi ::= \top \mid p \mid \neg\varphi \mid \varphi_1\wedge\varphi_2 \mid EX\varphi \mid E[\varphi_1\,U\,\varphi_2] \mid EG\varphi$$

This is an adequate basis. The other operators are derived:

- $EF\varphi\equiv E[\top\,U\,\varphi]$
- $AX\varphi\equiv\neg EX\neg\varphi$
- $AG\varphi\equiv\neg EF\neg\varphi$
- $AF\varphi\equiv\neg EG\neg\varphi$
- $A[\varphi_1\,U\,\varphi_2]\equiv\neg E[\neg\varphi_2\,U\,(\neg\varphi_1\wedge\neg\varphi_2)]\wedge\neg EG\neg\varphi_2$

#### Semantics

CTL formulas are evaluated at **states**. For example:

$$s\models EG\varphi \iff \exists\,\text{path }\pi\text{ from }s:\ \forall i\ge 0:\ \pi_i\models\varphi$$



$$s\models AF\varphi \iff \forall\,\text{paths }\pi\text{ from }s:\ \exists i\ge 0:\ \pi_i\models\varphi$$

#### Fixpoint characterization

Let $\llbracket\varphi\rrbracket$ be the set of states satisfying $\varphi$. Then:

$$\llbracket EX\varphi\rrbracket=\{s\mid\exists s':(s,s')\in R\wedge s'\in\llbracket\varphi\rrbracket\}$$



$$\llbracket E[\varphi_1\,U\,\varphi_2]\rrbracket=\mu Z.\ \llbracket\varphi_2\rrbracket\cup(\llbracket\varphi_1\rrbracket\cap\llbracket EX\,Z\rrbracket)$$



$$\llbracket EG\varphi\rrbracket=\nu Z.\ \llbracket\varphi\rrbracket\cap\llbracket EX\,Z\rrbracket$$

Here $\mu$ is the least fixpoint, computed by iterating up from $\emptyset$, and $\nu$ is the greatest fixpoint, computed by iterating down from $S$. On a finite structure both iterations terminate. The resulting labeling algorithm runs in $O(|\varphi|\cdot(|S|+|R|))$, so CTL model checking is polynomial. The cost is the state-space explosion in $|S|$, which symbolic checkers (BDDs, SAT-based bounded model checking, IC3) mitigate in practice.

#### Example: explicit-state CTL checking

```python
def ex(S, R, X):
    return {s for s in S if R[s] & X}

def eu(S, R, A, B):                      # E[A U B], least fixpoint
    Z = set(B)
    while True:
        new = Z | (A & ex(S, R, Z))
        if new == Z: return Z
        Z = new

def eg(S, R, A):                         # EG A, greatest fixpoint
    Z = set(A)
    while True:
        new = A & ex(S, R, Z)
        if new == Z: return Z
        Z = new

def ef(S, R, A): return eu(S, R, S, A)
def ag(S, R, A): return S - ef(S, R, S - A)
def af(S, R, A): return S - eg(S, R, S - A)

# s0 -> s1 -> {s2, s3};  s2 -> s0;  s3 -> s3  (s3 is a trap state)
S = {0, 1, 2, 3}
R = {0: {1}, 1: {2, 3}, 2: {0}, 3: {3}}
reset = {0}

print(ef(S, R, reset))                    # EF reset
print(ag(S, R, ef(S, R, reset)))          # AG EF reset  ("reset always reachable")
```

**Output**



```
{0, 1, 2}
set()
```

$AG\,EF\,\text{reset}$ is violated everywhere because the trap state $s_3$ can never return to $s_0$. This is the kind of recoverability bug that CTL expresses directly.

#### Example: NuSMV model with LTL and CTL specs

```smv
MODULE main
VAR
  state       : {idle, moving, charging, fault};
  battery_low : boolean;   -- unconstrained environment input
  estop       : boolean;   -- unconstrained environment input
ASSIGN
  init(state) := idle;
  next(state) := case
      estop                          : fault;
      state = idle & battery_low     : charging;
      state = idle                   : {idle, moving};
      state = moving & battery_low   : charging;
      state = moving                 : {moving, idle};
      state = charging & !battery_low: idle;
      state = charging               : charging;
      state = fault                  : idle;   -- reached only when !estop
      TRUE                           : state;
  esac;

-- Reactive safety: an e-stop forces fault on the next step
LTLSPEC G (estop -> X (state = fault))

-- Recoverability: from a fault, some path returns to idle
CTLSPEC AG (state = fault -> EF state = idle)

-- Liveness: fails unless the e-stop input is constrained to be released
LTLSPEC G (state = fault -> F state = idle)
-- Uncommenting the next line makes the property above hold on fair paths
-- FAIRNESS !estop
```

Without fairness, the third property has a counterexample in which `estop` is held true forever, so the model stays in `fault`. This illustrates a general rule: liveness properties often require **fairness assumptions** about the environment, and these must be stated explicitly and reviewed.

#### CTL versus LTL expressiveness

| Property | LTL | CTL |
| --- | --- | --- |
| $FG\,p$ (eventually always $p$) | Yes | No equivalent |
| $AG\,EF\,p$ (always possible to reach $p$) | No equivalent | Yes |
| $AG\,AF\,p$ vs $GF\,p$ | Equivalent | Equivalent |
| $A(FG\,p)$ | Yes | Requires CTL* |

**CTL*** allows arbitrary nesting of path quantifiers and temporal operators and strictly contains both LTL and CTL. Its model checking is PSPACE-complete. **PCTL** adds probability bounds such as $P_{\ge 0.99}[F\,\text{goal}]$ and is used with Markov models in tools like PRISM and Storm.

CTL is the natural fit when the requirement is about **possibility** ("the robot can always return home"). LTL is natural for **universal** executions ("every request is eventually served").

### Signal Temporal Logic (STL)

STL (Maler and Nickovic, 2004) extends MTL to real-valued signals. It targets cyber-physical systems where properties constrain continuous quantities over bounded time windows.

#### Syntax

$$\varphi ::= \mu(x)\ge 0 \mid \neg\varphi \mid \varphi_1\wedge\varphi_2 \mid \varphi_1\,U_{[a,b]}\,\varphi_2$$

where $\mu:\mathbb{R}^n\to\mathbb{R}$ is a function over the signal values (for example $\mu(x)=x_1-0.5$). Derived operators:

- $F_{[a,b]}\varphi\equiv\top\,U_{[a,b]}\,\varphi$
- $G_{[a,b]}\varphi\equiv\neg F_{[a,b]}\neg\varphi$

#### Qualitative semantics

$$(x,t)\models\mu\ge 0\iff\mu(x(t))\ge 0$$



$$(x,t)\models\varphi_1\,U_{[a,b]}\,\varphi_2\iff\exists t'\in[t+a,t+b]:\ (x,t')\models\varphi_2\wedge\forall t''\in[t,t'):\ (x,t'')\models\varphi_1$$

The interval for $t''$ (half-open versus closed) differs between papers and tools, so check the convention of any library you adopt.

#### Quantitative semantics (robustness)

The robustness $\rho(\varphi,x,t)\in\mathbb{R}$ is a signed margin. A positive value means satisfied, a negative value means violated, and the magnitude indicates how far the signal is from flipping the verdict.

$$\rho(\mu\ge 0,x,t)=\mu(x(t))$$



$$\rho(\neg\varphi,x,t)=-\rho(\varphi,x,t)$$



$$\rho(\varphi_1\wedge\varphi_2,x,t)=\min\big(\rho(\varphi_1,x,t),\rho(\varphi_2,x,t)\big)$$



$$\rho(\varphi_1\,U_{[a,b]}\,\varphi_2,x,t)=\sup_{t'\in[t+a,t+b]}\min\Big(\rho(\varphi_2,x,t'),\ \inf_{t''\in[t,t')}\rho(\varphi_1,x,t'')\Big)$$

Hence $\rho(G_{[a,b]}\varphi,x,t)=\inf_{t'\in[t+a,t+b]}\rho(\varphi,x,t')$ and $\rho(F_{[a,b]}\varphi,x,t)=\sup_{t'\in[t+a,t+b]}\rho(\varphi,x,t')$. The soundness property is: $\rho>0\Rightarrow(x,t)\models\varphi$, and $\rho<0\Rightarrow(x,t)\not\models\varphi$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>STL Robustness of G[a,b](x ≥ c) (svg_diagram)</title>
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">STL Robustness of G[a,b](x ≥ c) (svg_diagram)</text>
<rect x="180" y="40" width="240" height="220" fill="#cfe8ff" opacity="0.6" />
<line x1="60" y1="260" x2="610" y2="260" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="260" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="150" x2="610" y2="150" stroke="#d62728" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="44" y="154" font-family="sans-serif" font-size="13" fill="#d62728">c</text>
<polyline points="60,80 120,60 180,90 240,115 300,130 360,118 420,95 480,70 540,85 600,60" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<circle cx="300" cy="130" r="4.5" fill="#1f77b4" />
<line x1="300" y1="133" x2="300" y2="148" stroke="#111111" stroke-width="1.5" />
<text x="308" y="172" font-family="sans-serif" font-size="12" fill="#111111">ρ = min margin over window (&gt; 0: satisfied)</text>
<text x="68" y="52" font-family="sans-serif" font-size="12" fill="#1f77b4">x(t)</text>
<text x="60" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">t</text>
<text x="180" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">t+a</text>
<text x="420" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">t+b</text>
<text x="610" y="278" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333333">time</text>
<text x="60" y="300" font-family="sans-serif" font-size="11" fill="#333333">Shaded: evaluation window [t+a, t+b]. Dashed: threshold c.</text>
<text x="60" y="316" font-family="sans-serif" font-size="11" fill="#333333">ρ(G[a,b](x ≥ c), x, t) = inf over the window of (x(t') − c)</text>
</svg>

#### Spatial versus temporal robustness

- **Space robustness** (above) measures the largest perturbation of signal values that preserves the verdict.
- **Time robustness** measures how far the signal can be shifted in time without changing the verdict.
- Space robustness is the more common choice in tools. Robustness values over predicates with different physical units (meters versus radians) are not directly comparable, so normalize or scale predicates before combining them with $\min$ and $\max$. [Inference] Unnormalized combinations tend to let one signal's scale dominate the verdict.

#### Offline monitoring example (NumPy)

The code implements discrete-time robustness for bounded operators. Windows are truncated at the end of the trace, and positions whose window starts beyond the trace are `NaN`. Truncation conventions differ between tools, so treat this as an illustrative reference implementation.

```python
import numpy as np

DT = 0.1  # sampling period (s)

def n_samples(seconds):
    return int(round(seconds / DT))

def rho_gt(x, c):  return np.asarray(x) - c      # x > c
def rho_lt(x, c):  return c - np.asarray(x)      # x < c
def rho_not(r):    return -r
def rho_and(*rs):  return np.minimum.reduce(rs)
def rho_or(*rs):   return np.maximum.reduce(rs)
def rho_implies(r1, r2): return rho_or(rho_not(r1), r2)

def _window(r, a, b, fn):
    n = len(r)
    out = np.full(n, np.nan)
    for t in range(n):
        lo = t + a
        if lo > n - 1:
            continue                       # window starts after trace end
        hi = min(t + b, n - 1)             # truncate at trace end
        out[t] = fn(r[lo:hi + 1])
    return out

def rho_always(r, a, b):     return _window(r, a, b, np.min)
def rho_eventually(r, a, b): return _window(r, a, b, np.max)

def rho_until(r1, r2, a, b):
    n = len(r1)
    out = np.full(n, np.nan)
    for t in range(n):
        if t + a > n - 1:
            continue
        best = -np.inf
        for tp in range(t + a, min(t + b, n - 1) + 1):
            hold = np.min(r1[t:tp]) if tp > t else np.inf
            best = max(best, min(r2[tp], hold))
        out[t] = best
    return out

def delay(sig, seconds):
    k = n_samples(seconds)
    return np.concatenate([np.full(k, sig[0]), sig[:len(sig) - k]])

# Spec: G( dist < 1.0  ->  F[0,2s] speed < 0.3 )
t = np.arange(0, 20, DT)
dist = 2.0 + 1.5 * np.sin(0.5 * t)               # distance to nearest obstacle (m)
speed_nominal = np.where(dist < 1.2, 0.15, 0.7)  # slows down near obstacles
speed_delayed = delay(speed_nominal, 3.0)        # sluggish controller

def check(speed):
    r_close = rho_lt(dist, 1.0)
    r_slow  = rho_lt(speed, 0.3)
    inner   = rho_eventually(r_slow, 0, n_samples(2.0))
    body    = rho_implies(r_close, inner)
    return rho_always(body, 0, len(t))[0]        # robustness at t = 0

print('nominal:', check(speed_nominal))
print('delayed:', check(speed_delayed))
```

**Output**

The nominal controller yields a positive robustness. The 3 s delayed controller yields a negative robustness, because it begins slowing after the 2 s response window has expired. Exact values depend on the chosen signals and sampling.

#### Using the rtamt library

RTAMT is a widely used Python/C++ library for STL monitoring, with both offline and online modes. Class names and argument conventions have changed across releases, so verify against the installed version.

```python
import rtamt

spec = rtamt.StlDiscreteTimeSpecification()   # [Unverified] class name varies by release
spec.name = 'obstacle-response'
spec.declare_var('dist', 'float')
spec.declare_var('speed', 'float')
spec.declare_var('out', 'float')
spec.spec = 'out = always((dist >= 0.5) and (speed <= 1.0))'
spec.set_sampling_period(100, 'ms', 0.1)       # [Unverified] argument semantics vary
spec.parse()

rob = spec.evaluate(['dist', list(zip(t, dist))],
                    ['speed', list(zip(t, speed_nominal))])
```

#### Online monitoring in ROS 2

Online monitors cannot see the future. There are two common strategies:

- Use **past-time** operators ($H_{[0,w]}$, $O_{[0,w]}$), whose verdicts depend only on already-received samples.
- Use bounded **future** operators with a fixed delay, so a verdict for time $t$ is emitted once data up to $t+b$ has arrived.

The node below monitors the past-time dual of $G_{[0,w]}(\text{dist}\ge d_{min})$.

```python
import rclpy
from collections import deque
from rclpy.node import Node
from std_msgs.msg import Float32

class HistoricallyMonitor(Node):
    """Online robustness of H[0,w](dist >= d_min) over a sliding window."""
    def __init__(self):
        super().__init__('stl_monitor')
        self.declare_parameter('d_min', 0.5)
        self.declare_parameter('window_s', 2.0)
        self.buf = deque()                       # (stamp_s, margin)
        self.create_subscription(Float32, 'distance_to_obstacle', self.on_dist, 10)
        self.pub = self.create_publisher(Float32, 'monitor/robustness', 10)

    def on_dist(self, msg):
        now = self.get_clock().now().nanoseconds * 1e-9
        d_min = self.get_parameter('d_min').value
        w = self.get_parameter('window_s').value
        self.buf.append((now, msg.data - d_min))
        while self.buf and self.buf[0][0] < now - w:
            self.buf.popleft()
        rho = min(m for _, m in self.buf)        # O(w); use a monotonic deque for O(1) amortized
        self.pub.publish(Float32(data=float(rho)))
        if rho < 0.0:
            self.get_logger().warn(f'Spec violated, robustness={rho:.3f}')

def main():
    rclpy.init()
    rclpy.spin(HistoricallyMonitor())
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

#### Typical STL applications

- **Falsification and testing:** search for inputs or scenarios that minimize robustness, so that negative values reveal counterexamples. Tools include S-TaLiRo and Breach.
- **Runtime verification:** a monitor node publishes verdicts and robustness. A supervisor can trigger a safe fallback when robustness drops below a threshold.
- **Controller synthesis:** encode STL constraints into MPC through mixed-integer programs or smooth approximations of $\min$ and $\max$.
- **Reinforcement learning:** use robustness as a reward signal or constraint. [Inference] Sparse or non-smooth robustness can slow learning, which motivates smooth approximations.

### Comparison and Selection

| Criterion | LTL | CTL | STL |
| --- | --- | --- | --- |
| Best for | Mission and protocol requirements on all runs | Reachability and recoverability ("can always...") | Signal-level requirements with deadlines and margins |
| Handles continuous values | Only via abstraction into propositions | Only via abstraction | Natively |
| Metric time bounds | No (use MTL) | No (use TCTL) | Yes |
| Counterexample form | Lasso path | Path or subtree | Signal trace with negative robustness |
| Main verification | Model checking, runtime monitors | Model checking | Monitoring, falsification, synthesis |
| Cost | PSPACE-complete in formula size | Polynomial in model and formula | Linear-time offline monitoring for bounded formulas (implementation-dependent) |

**Selection heuristics**

1. If the requirement quantifies over what the system **could** do (existence of a recovery path), choose CTL.
2. If the requirement is about every observed execution, especially fairness and recurrence, choose LTL.
3. If the requirement references physical thresholds, units, or deadlines on sensor signals, choose STL.
4. In layered systems, combine them. Use LTL or GR(1) for discrete mission logic and planning, and STL for the continuous control layer below it.

### Specification Workflow

```mermaid
flowchart LR
    REQ["Natural-language requirement"] --> FORM["Formalize in LTL, CTL, or STL"]
    FORM --> REV["Review: back-translate to English"]
    REV --> SANITY["Sanity checks: satisfiable, not valid, non-vacuous"]
    SANITY --> MC["Model checking of design models"]
    SANITY --> SIM["Simulation and falsification"]
    SANITY --> RV["Runtime monitors in deployment"]
    MC --> CI["CI gate and traceability"]
    SIM --> CI
    RV --> CI
    CI --> REQ
```

#### Practical guidelines

1. **Define atomic propositions and predicates precisely.** Specify the signal source, units, thresholds, sampling rate, and hysteresis. `near_obstacle` is not a specification until it maps to `dist < 1.0` on a named topic.
2. **Back-translate every formula.** Have a reviewer read the formula and restate it in English without seeing the original requirement.
3. **Check satisfiability.** An unsatisfiable specification admits no system. A specification that is a tautology constrains nothing.
4. **Check for vacuity.** $G(\text{request}\to F\,\text{delivered})$ passes vacuously if `request` never occurs. Verify that the antecedent is reachable, for example with $EF\,\text{request}$ in CTL.
5. **Make environment assumptions explicit.** Use the assume-guarantee form $\text{Assumptions}\to\text{Guarantees}$ so that unrealistic environment behaviors are documented, not hidden in the model.
6. **Prefer bounded-time requirements where a real deadline exists.** Unbounded $F$ is satisfied by a robot that responds after an hour.
7. **Version formulas with the code** and link each to a requirement ID for traceability.
8. **Treat sampling carefully.** Verdicts on sampled data may differ from verdicts on the underlying continuous signal, especially for narrow violations between samples. Interpolation assumptions should be documented. [Inference] Finer sampling reduces but does not eliminate this gap.
9. **Keep monitor latency bounded.** A monitor that is slower than the control loop may report violations too late to act on them. Behavior varies by implementation and platform, so measure it.

#### Common pitfalls

| Pitfall | Example | Remedy |
| --- | --- | --- |
| Confusing $U$ and $W$ | $\neg\text{pick}\;U\;\text{ready}$ forces `ready` to happen | Use $W$ if `ready` may never occur |
| Misplaced quantifier in CTL | $AF\,EG\,p$ and $EF\,AG\,p$ are not interchangeable | Write the English reading of each quantifier |
| Overusing $X$ | $G(a\to X\,b)$ ties correctness to the step rate | Use bounded-time operators (MTL/STL) when real time matters |
| Missing fairness | Liveness fails because the environment never cooperates | Add explicit fairness assumptions |
| Unnormalized robustness | A meters-scale predicate dominates a radians-scale predicate under $\min$ | Normalize predicates by tolerance |
| Safety encoded as liveness | $F\,\text{stopped}$ instead of $F_{[0,0.2]}\,\text{stopped}$ | Add deadlines to every response requirement |

**Conclusion**

LTL, CTL, and STL answer different questions. LTL specifies what must hold on every execution, CTL specifies what must remain possible across all executions, and STL specifies how much margin continuous signals have within time bounds. A robotics verification stack commonly combines them: LTL or CTL for discrete mission and recovery logic checked by model checkers, and STL for sensor-level requirements checked by simulation falsification and runtime monitors. Across all three, careful predicate definitions, explicit assumptions, and vacuity checks matter more than the choice of logic.

**Related Topics**

- Büchi automata and LTL-to-automata translation (Spot, ltl2ba)
- GR(1) reactive synthesis and LTL mission planning for robots (TuLiP, Slugs)
- Metric Interval Temporal Logic (MITL) and Timed CTL (TCTL)
- Probabilistic model checking with PCTL (PRISM, Storm)
- Bounded model checking and IC3/PDR (nuXmv)
- Falsification-based testing of cyber-physical systems (S-TaLiRo, Breach)
- Runtime verification frameworks for ROS 2 and monitor synthesis
- Assume-guarantee contracts and compositional verification
- STL-based MPC and control barrier function integration
- Hybrid automata and reachability analysis
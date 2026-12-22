## Hybrid and Probabilistic Systems Verification


### Overview

Robots and automated machines are neither purely discrete nor purely deterministic. Their software makes discrete decisions (mode switches, planner choices, protocol steps) while the physical world evolves continuously (position, velocity, temperature, battery charge). Sensors are noisy, actuators are imperfect, networks drop packets, humans behave unpredictably, and learned components produce uncertain outputs. Two modeling families capture this:

- **Hybrid systems** combine continuous dynamics, typically differential equations, with discrete transitions. Verification asks whether the system can ever reach an unsafe region of its continuous state space.
- **Probabilistic systems** attach probabilities to transitions or events. Verification asks quantitative questions such as "what is the probability of collision within one hour?" or "what is the expected time to complete the task?"

**Stochastic hybrid systems** combine both, and many real robotic systems belong in this class.

**Key Points**

- Reachability for general hybrid automata is **undecidable**. Decidable subclasses exist (timed automata, some rectangular and o-minimal systems), but practical tools rely on over-approximation, deductive proof, or simulation-based evidence.
- Three complementary approaches dominate: **reachability analysis** (compute sets of reachable states), **deductive verification** (prove safety with differential dynamic logic, invariants, and barrier certificates), and **statistical or simulation-based methods** (sample executions and bound the error).
- Probabilistic model checking (PRISM, Storm) gives **numerical** answers on finite Markov models. Statistical model checking (UPPAAL SMC and others) gives answers with **confidence bounds** on models too large for exhaustive analysis.
- A verification result is relative to the **model**. Plant dynamics, disturbance bounds, and probability values come from modeling and data, so they must be validated and monitored at runtime.
- Over-approximation is **sound but conservative**: it may report a spurious violation (false alarm) but should never miss a real one. Under-approximation and sampling can find real violations but cannot prove safety.
- Quantitative results should be reported with their assumptions, such as the model class, discretization, and confidence level.

### Foundations of Hybrid Systems

#### Hybrid automata

A **hybrid automaton** is a tuple $H=(Q,X,\mathit{Init},\mathit{Inv},f,E,\mathit{Guard},\mathit{Reset})$:

| Component | Meaning |
| --- | --- |
| $Q$ | Finite set of discrete modes (locations) |
| $X\subseteq\mathbb{R}^n$ | Continuous state space |
| $\mathit{Init}\subseteq Q\times X$ | Initial states |
| $\mathit{Inv}(q)\subseteq X$ | Invariant of mode $q$: the system may stay in $q$ only while $x\in\mathit{Inv}(q)$ |
| $f(q,x)$ | Vector field: in mode $q$, $\dot{x}=f(q,x)$ |
| $E\subseteq Q\times Q$ | Discrete transitions (edges) |
| $\mathit{Guard}(e)$ | Condition on $x$ enabling the transition $e$ |
| $\mathit{Reset}(e)$ | Map or relation updating $x$ when the transition fires |

An **execution** alternates **flows** (continuous evolution in a mode for some duration) and **jumps** (discrete transitions). Disturbances and inputs are modeled as either bounded nondeterminism (differential inclusions, $\dot{x}\in F(q,x)$) or stochastic processes.

#### Classes and decidability

| Class | Dynamics | Reachability |
| --- | --- | --- |
| Finite automata | None | Decidable |
| Timed automata | $\dot{x}=1$ (clocks) | Decidable (PSPACE-complete) |
| Rectangular / multirate | $\dot{x}\in[a,b]$ constant bounds | Decidable for initialized rectangular automata, undecidable in general |
| Linear hybrid automata | $\dot{x}=Ax$-type polyhedral constraints | Undecidable in general, with tools for bounded-time analysis |
| Nonlinear hybrid systems | General ODEs | Undecidable. Verification uses over-approximation or proof |

Practical verification therefore **bounds time or jumps**, **restricts the model class**, or **uses sound approximations**.

#### The safety problem

Given an unsafe set $\mathit{Unsafe}\subseteq Q\times X$, the system is **safe** iff:

$$\mathrm{Reach}(H)\ \cap\ \mathit{Unsafe}=\emptyset$$

Equivalent formulations:

- **Reachability:** compute or over-approximate $\mathrm{Reach}(H)$.
- **Invariant:** find a set $\mathit{Inv}^\star\supseteq\mathit{Init}$ that is closed under flows and jumps and excludes $\mathit{Unsafe}$.
- **Barrier certificate:** find a function $B(x)$ whose sign separates initial from unsafe states and which cannot cross zero along trajectories.

### Reachability Analysis

#### Principle

**Reachability analysis** propagates a set of states forward in time through the dynamics. Exact computation is rarely possible, so tools represent sets with finite data structures and over-approximate them.

| Set representation | Shape | Strengths and limits |
| --- | --- | --- |
| Boxes (intervals) | Axis-aligned hyperrectangles | Simple and fast, but suffer from the **wrapping effect** (conservatism growth) |
| Zonotopes | Centrally symmetric polytopes $c+\sum_i\alpha_i g_i,\ \alpha_i\in[-1,1]$ | Closed under linear maps and Minkowski sum, scale to high dimensions |
| Support functions | Polytopes and convex sets via $\rho_S(\ell)=\max_{x\in S}\ell^\top x$ | Efficient for linear systems, used by SpaceEx |
| Polytopes / polyhedra | Convex polytopes | Exact for linear operations, but complexity grows quickly with dimension |
| Taylor models | Polynomial plus interval remainder | Handle nonlinear dynamics, used by Flow* |
| Star sets | Affine image of a predicate | Used in neural-network and linear-system verification (NNV) |

#### Linear systems

For $\dot{x}=Ax+Bu$ with $x(0)\in X_0$ and $u(t)\in U$, the exact reachable set at time $t$ is:

$$\mathrm{Reach}(t)=e^{At}X_0\ \oplus\ \int_0^t e^{A(t-s)}B\,U\,ds$$

where $\oplus$ is the Minkowski sum. Algorithms discretize time into steps $\delta$ and compute a **flowpipe**: a sequence of sets, each over-approximating the reachable states during one step.

$$\Omega_{k+1}=e^{A\delta}\,\Omega_k\ \oplus\ V_\delta$$

with $V_\delta$ bounding the input effect plus an error term that accounts for continuous evolution between sample points. Smaller $\delta$ gives tighter sets at higher cost.

#### Nonlinear systems

Approaches include:

- **Taylor-model integration** (Flow*): represent the flow as a polynomial in the initial state with a rigorous remainder bound.
- **Linearization with error bounds:** approximate by a linear system plus a bounded perturbation (CORA, JuliaReach).
- **Hamilton–Jacobi reachability:** solve a PDE on a grid to compute backward reachable tubes with disturbances and control, giving a safe set and a safety-preserving controller. Cost grows exponentially with state dimension, so it fits low-dimensional subsystems.
- **Interval and validated numerics** (CAPD, dReal, dReach): ensure rigorous bounds under floating-point arithmetic.

#### Handling discrete jumps

At a jump the flowpipe set is intersected with the guard, mapped through the reset, and used as the initial set of the destination mode. Intersection with a guard is a major source of conservatism, and tools differ in how they handle it. Aggregation of many small pieces into one set keeps the number of branches bounded, but increases over-approximation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Flowpipe Reachability Over-Approximation (svg_diagram)</title>
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Flowpipe Reachability Over-Approximation (svg_diagram)</text>
<line x1="60" y1="290" x2="650" y2="290" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="290" stroke="#333333" stroke-width="1.5" />
<text x="650" y="310" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333333">x1 (position)</text>
<text x="48" y="60" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333333">x2</text>
<rect x="520" y="60" width="110" height="80" fill="#fde8e8" stroke="#d62728" stroke-width="1.5" />
<text x="575" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Unsafe set</text>
<rect x="80" y="210" width="50" height="40" fill="#cfe8ff" stroke="#1f77b4" stroke-width="1.5" />
<text x="105" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Initial set</text>
<polygon points="130,210 200,190 200,262 130,250" fill="#cfe8ff" fill-opacity="0.7" stroke="#1f77b4" />
<polygon points="200,190 280,165 280,255 200,262" fill="#cfe8ff" fill-opacity="0.7" stroke="#1f77b4" />
<polygon points="280,165 360,135 360,252 280,255" fill="#cfe8ff" fill-opacity="0.7" stroke="#1f77b4" />
<polygon points="360,135 440,100 440,245 360,252" fill="#cfe8ff" fill-opacity="0.7" stroke="#1f77b4" />
<polygon points="440,100 500,70 500,235 440,245" fill="#cfe8ff" fill-opacity="0.7" stroke="#1f77b4" />
<path d="M105,230 C200,225 300,205 400,170 S480,140 500,140" fill="none" stroke="#111111" stroke-width="2" />
<text x="330" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f77b4">Flowpipe: sets covering all trajectories per time step</text>
<text x="330" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">The set grows with time; if it touches the unsafe set, the check is inconclusive.</text>
<text x="350" y="326" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Solid line: one trajectory. Shaded sets: sound over-approximation of every trajectory.</text>
</svg>

#### Interpreting results

| Outcome | Meaning |
| --- | --- |
| Flowpipe does not intersect $\mathit{Unsafe}$ | The system is safe within the analyzed time horizon and model (sound over-approximation) |
| Flowpipe intersects $\mathit{Unsafe}$ | **Inconclusive**: either a real violation or conservatism. Refine the step size, set representation, or partitioning, or search for a concrete counterexample by simulation |
| Time horizon too short | Safety is established only up to the horizon, so state the horizon explicitly |

### Deductive Verification with Differential Dynamic Logic

**Differential dynamic logic ($d\mathcal{L}$)** (Platzer) lets one state and prove properties of hybrid programs, where the program combines assignments, tests, nondeterministic choice, loops, and **continuous evolution** $\{x'=f(x)\ \&\ Q\}$ restricted to an evolution domain $Q$.

#### Hybrid programs

| Construct | Meaning |
| --- | --- |
| $x:=e$ | Discrete assignment |
| $?\,\varphi$ | Test: proceeds only if $\varphi$ holds |
| $\alpha\cup\beta$ | Nondeterministic choice |
| $\alpha;\beta$ | Sequential composition |
| $\alpha^{*}$ | Nondeterministic repetition |
| $\{x'=f(x)\ \&\ Q\}$ | Continuous evolution for any duration while $Q$ holds |

The formula $[\alpha]\,\varphi$ states that **every** run of $\alpha$ ends in a state satisfying $\varphi$, and $\langle\alpha\rangle\varphi$ states that **some** run does.

#### Example: stop-before-obstacle controller

A vehicle moves at position $x$ with velocity $v$ toward an obstacle at position $d$. It can brake at deceleration $b>0$ and may accelerate at rate $A>0$ for at most time $\varepsilon$ before the controller reacts again. The safety claim is that the vehicle never passes the obstacle.

$$\begin{aligned}
&\underbrace{v\ge 0\ \wedge\ b>0\ \wedge\ A\ge 0\ \wedge\ \varepsilon>0\ \wedge\ d-x\ \ge\ \tfrac{v^2}{2b}}_{\text{initial condition}}\\
&\to\ \Big[\big(\,(\,a:=-b\ \cup\ ?\,(d-x\ge \mathrm{sb}(v,\varepsilon));\ a:=A\,)\ ;\ t:=0\ ;\ \{x'=v,\ v'=a,\ t'=1\ \&\ v\ge 0\wedge t\le\varepsilon\}\,\big)^{*}\Big]\ x\le d
\end{aligned}$$

with the **safe-braking distance** for one more control cycle:

$$\mathrm{sb}(v,\varepsilon)=\frac{v^2}{2b}+\Big(\frac{A}{b}+1\Big)\Big(\frac{A}{2}\varepsilon^2+\varepsilon v\Big)$$

The controller may accelerate only when enough distance remains to stop even if it accelerates for the full interval $\varepsilon$ before braking. The proof uses the **loop invariant**:

$$v\ge 0\ \wedge\ d-x\ \ge\ \frac{v^2}{2b}$$

It holds initially, is preserved by braking (the stopping distance shrinks as fast as the remaining distance), is preserved by acceleration under the guard `d - x ≥ sb(v, ε)` (this is where the formula for $\mathrm{sb}$ comes from), and implies the postcondition because $v^2/(2b)\ge 0$.

KeYmaera X proves such formulas through a combination of sequent calculus rules, **differential invariants** (properties whose Lie derivative shows they cannot become false along the flow), **differential cuts**, and arithmetic decision procedures (real arithmetic via quantifier elimination). The formal statement above is illustrative, and the exact constants in $\mathrm{sb}$ must be derived or checked in the prover for the specific model [Unverified].

#### Differential invariants

A predicate $P(x)$ is a **differential invariant** of $x'=f(x)$ if its derivative along the flow keeps it true:

$$P(x)\ \to\ \mathcal{L}_f P(x)\ \ge\ 0\qquad(\text{for example, for }P\equiv p(x)\ge 0)$$

where $\mathcal{L}_f p=\nabla p\cdot f$ is the Lie derivative. If $P$ holds initially and the derivative condition holds on the boundary, then $P$ holds at all times during the flow, with no need to solve the ODE explicitly. This is the continuous counterpart of the inductive invariant method.

#### Properties of the approach

- **Strengths:** proofs hold for **all** parameter values satisfying the stated assumptions, with unbounded time and unbounded number of control cycles. The proof is machine-checked.
- **Limits:** the user must supply loop invariants and differential invariants, and the proof relates only the **model** to the property. Connecting the verified model to deployed code uses **ModelPlex**-style runtime monitors synthesized from the proof, which check that the real system's observed state transitions conform to the verified model.

### Barrier Certificates and Lyapunov-Style Proofs

#### Barrier certificates

A **barrier certificate** is a function $B:\mathbb{R}^n\to\mathbb{R}$ certifying safety without computing reachable sets. For $\dot{x}=f(x)$, initial set $X_0$, and unsafe set $X_u$:

$$B(x)\le 0\ \ \forall x\in X_0\qquad B(x)>0\ \ \forall x\in X_u\qquad \nabla B(x)\cdot f(x)\le 0\ \ \text{on }\{B(x)=0\}$$

Then no trajectory starting in $X_0$ can reach $X_u$, because the level set $\{B=0\}$ cannot be crossed. For polynomial dynamics and polynomial $B$, these conditions can be encoded as **sum-of-squares (SOS)** programs, which are semidefinite programs, so a solver can search for $B$ automatically.

#### Control barrier functions (CBFs)

For control-affine systems $\dot{x}=f(x)+g(x)u$, a **control barrier function** $h(x)$ defines a safe set $\mathcal{C}=\{x:h(x)\ge 0\}$. The system can be kept in $\mathcal{C}$ if there exists a control $u$ satisfying:

$$\sup_{u}\ \big[\mathcal{L}_f h(x)+\mathcal{L}_g h(x)\,u\big]\ \ge\ -\alpha\big(h(x)\big)$$

for an extended class-$\mathcal{K}$ function $\alpha$. In practice, a **CBF safety filter** solves a small quadratic program at each control step: it picks the control closest to the nominal (possibly learned) controller's command that satisfies the barrier condition:

$$u^{\star}=\arg\min_{u}\ \tfrac12\lVert u-u_{\mathrm{nom}}\rVert^2\quad\text{s.t.}\quad \mathcal{L}_f h(x)+\mathcal{L}_g h(x)\,u\ \ge\ -\alpha\big(h(x)\big)$$

The filter is a runtime enforcement mechanism of the Simplex or shield type. Its guarantee depends on the model accuracy, actuator limits, and the feasibility of the QP, and with input constraints the QP can become infeasible near the boundary. [Inference] Robust or input-constrained CBF formulations and conservative margins are needed in practice to cover model error and bounded disturbance.

#### Lyapunov functions

For stability (convergence to an equilibrium), a **Lyapunov function** $V(x)$ satisfies $V(x)>0$ for $x\ne 0$ and $\dot{V}(x)=\nabla V\cdot f(x)<0$. Switched and hybrid systems need a **common** Lyapunov function, or multiple Lyapunov functions with a dwell-time or switching condition so that $V$ does not increase over mode switches.

### Simulation-Based and Statistical Methods for Hybrid Systems

When exhaustive reachability is too expensive, simulation-based techniques supply evidence or find bugs.

| Technique | Idea | Guarantee |
| --- | --- | --- |
| **Falsification** | Search over inputs and parameters to minimize the **robustness** of an STL specification. A negative value is a counterexample | Finds bugs, but a failure to find one proves nothing |
| **Simulation-based reachability** (sensitivity or discrepancy functions) | Simulate from sampled initial states and bloat each trace by a bound on how far neighboring trajectories can deviate | Sound under the validity of the discrepancy bound (C2E2, DryVR variants) |
| **Conformance testing** | Check that a model's traces approximate the real system's traces within a tolerance | Supports model validity |
| **Scenario-based testing** | Sample structured scenarios from a distribution and measure violations | Statistical evidence only |
| **Importance sampling / rare-event simulation** | Bias sampling toward unlikely but dangerous scenarios and re-weight the results | Efficient estimates of small failure probabilities |

The **robustness** of an STL formula (a signed margin: positive means satisfied, negative means violated) provides the objective for search-based falsification. Optimizers include CMA-ES, simulated annealing, Bayesian optimization, and reinforcement learning. Tools include **S-TaLiRo**, **Breach**, and **ARCH-COMP** benchmark participants [Unverified: tool lists change between competition years].

### Probabilistic Systems: Models and Logics

#### Models

| Model | Description | Typical use |
| --- | --- | --- |
| **Discrete-time Markov chain (DTMC)** | States with probabilistic transitions, $P(s,s')\in[0,1]$, $\sum_{s'}P(s,s')=1$ | Randomized protocols, fault models, sensor reliability |
| **Markov decision process (MDP)** | DTMC with **nondeterministic** action choice, each action giving a probability distribution over successors | Planning under uncertainty, robot navigation with uncertain outcomes, controllers vs adversarial environment |
| **Continuous-time Markov chain (CTMC)** | Exponentially distributed sojourn times with rates $R(s,s')$ | Reliability, queueing, performance, failure and repair models |
| **Probabilistic automata** | Like MDPs, with nondeterminism resolved by a scheduler | Distributed protocols |
| **Partially observable MDP (POMDP)** | MDP where the agent sees only observations | Robot navigation with noisy sensing |
| **Stochastic games** | Multiple players with probabilistic outcomes | Robot-human interaction, security |
| **Probabilistic timed automata (PTA)** | Timed automata with probabilistic edges | Timing-critical protocols with random behavior |
| **Stochastic hybrid systems** | Continuous dynamics with random jumps or stochastic differential equations | Vehicles with random failures, wind disturbance |

In an MDP, **nondeterminism** captures choices not resolved by probabilities (the controller's decisions, or an unmodeled adversarial environment), and a **policy** (scheduler) resolves them. Verification then computes **minimum and maximum** probabilities over all policies:

$$P_{\min}(\varphi)=\inf_{\pi}\ \Pr^{\pi}(\varphi)\qquad P_{\max}(\varphi)=\sup_{\pi}\ \Pr^{\pi}(\varphi)$$

For a safety property, the claim "failure probability is at most $p$ under **every** policy" corresponds to $P_{\max}(\text{fail})\le p$.

#### Probabilistic temporal logics

**PCTL** (Probabilistic CTL) extends CTL with a probability operator:

| Formula | Meaning |
| --- | --- |
| $P_{\ge 0.99}\,[\,F\ \text{goal}\,]$ | The goal is reached with probability at least 0.99 |
| $P_{\le 10^{-6}}\,[\,F_{\le 100}\ \text{collision}\,]$ | Collision within 100 steps has probability at most $10^{-6}$ |
| $P_{\ge 0.95}\,[\,\text{safe}\ U\ \text{goal}\,]$ | With probability at least 0.95, the system stays safe until reaching the goal |
| $P_{=?}\,[\,F\ \text{fail}\,]$ | Compute the probability numerically (a query, not a check) |

**CSL** (Continuous Stochastic Logic) adds time bounds for CTMCs, for example $P_{\ge 0.9}[F^{\le 10}\ \text{done}]$ for "done within 10 time units with probability 0.9". **Reward** (cost) operators express expected quantities: $R_{\le r}[F\ \text{goal}]$ says the expected accumulated reward (time, energy, distance) until the goal is at most $r$.

#### Algorithms

**Reachability probability in a DTMC.** Let $x_s=\Pr_s(F\ \text{target})$. States that cannot reach the target get 0, target states get 1, and the rest satisfy the linear equation system:

$$x_s=\sum_{s'}P(s,s')\,x_{s'}\qquad(s\in S_{?})$$

solved by Gaussian elimination, or iteratively for large models by **value iteration** or **Gauss–Seidel**.

**MDP.** The maximum probability is the least solution of the Bellman-style equations:

$$x_s=\max_{a\in A(s)}\ \sum_{s'}P(s,a,s')\,x_{s'}$$

solved by **value iteration**, **policy iteration**, or **linear programming**. Value iteration converges only in the limit, and its stopping criterion does not by itself bound the error, so modern tools use **interval iteration** or **sound value iteration** to give guaranteed bounds [Unverified for specific tool defaults]. Storm and PRISM provide different engines and defaults, so check the tool documentation.

**CTMC.** Transient probabilities use **uniformization**, which converts the CTMC to a DTMC with Poisson-distributed step counts:

$$\pi(t)=\sum_{k=0}^{\infty}e^{-\Lambda t}\frac{(\Lambda t)^k}{k!}\ \pi(0)\,P_{\Lambda}^{\,k}\qquad P_{\Lambda}=I+\tfrac1\Lambda Q$$

with $\Lambda\ge\max_s|Q_{ss}|$ and the infinite sum truncated at a computable error bound.

### Example: PRISM Model of a Fault-Tolerant Robot Mission

A robot must complete a delivery. Each leg of the trip can fail with some probability. After a failure, the robot may retry or call a recovery routine. The model is an MDP because the **choice** of retry versus recovery is a decision to be optimized or verified.

```prism
mdp

const double p_fail  = 0.05;   // probability a leg attempt fails
const double p_rec   = 0.90;   // probability recovery succeeds
const int    MAX_RETRY = 2;

module robot
  s     : [0..4] init 0;   // 0=start, 1=moving, 2=failed, 3=delivered, 4=lost
  retry : [0..MAX_RETRY] init 0;

  [go]       s=0 -> 1 : true;
  [advance]  s=1 -> (1-p_fail) : (s'=3) + p_fail : (s'=2);

  // after a failure the controller chooses between retrying and recovery
  [retry_leg] s=2 & retry<MAX_RETRY -> 1 : (s'=1) & (retry'=retry+1);
  [recover]   s=2                   -> p_rec : (s'=3) + (1-p_rec) : (s'=4);
endmodule

rewards "time"
  [go]        true : 1;
  [advance]   true : 5;
  [retry_leg] true : 2;
  [recover]   true : 10;
endrewards

label "delivered" = s=3;
label "lost"      = s=4;
```

**Properties**

```prism
Pmax=? [ F "lost" ]            // worst-case probability of losing the robot
Pmin=? [ F "delivered" ]       // worst-case probability of completing delivery
P>=0.99 [ F "delivered" ]      // does every policy deliver with probability >= 0.99?
Rmin=? [ F s=3 ] {"time"}      // expected time under the best policy (a "delivered" label is a state set)
```

**Running**

```bash
prism robot.pm robot.pctl
# or with Storm:
storm --prism robot.pm --prop 'Pmax=? [ F "lost" ];'
```

**Analytical check.** The `recover` choice leaves the system in `s=2` with probability zero for staying there, so the worst-case loss probability is obtained by choosing `recover` at the first failure. Under that policy:

$$P_{\max}(F\ \text{lost})=p_{fail}\cdot(1-p_{rec})=0.05\times0.10=0.005$$

and $P_{\min}(F\ \text{delivered})=(1-p_{fail})+p_{fail}\,p_{rec}=0.95+0.045=0.995$. A retry gives the leg another chance of success, but the worst-case policy retries until the retry budget is exhausted and then recovers. Under such a policy the loss probability is lower than $0.005$, since each retry that fails still ends in a recovery attempt, and `recover` is always available as an option. The adversarial maximum for loss is therefore $0.005$, so the property `P>=0.99 [ F "delivered" ]` holds with $0.995\ge0.99$. Use the tool to confirm these values, because small modeling choices (such as whether recovery is mandatory) change them.

**Output**

Illustrative, abbreviated:



```
Pmax=? [ F "lost" ]       Result: 0.005
Pmin=? [ F "delivered" ]  Result: 0.995
P>=0.99 [ F "delivered" ] Result: true
```

Exact values and output format depend on the tool version and numerical engine.

**What this shows.** Probabilistic model checking gives a **number** with a precisely defined meaning ("maximum over all policies of the probability of losing the robot"), supports **parameter studies** (vary `p_fail` and see where the property breaks), and **synthesizes policies** (the optimal strategy is extracted from the solution).

### Statistical Model Checking

For models too large for exhaustive numerical analysis, **statistical model checking (SMC)** samples random executions, checks each against the property, and estimates the probability of satisfaction with statistical guarantees.

#### Estimation

Let each simulated run be a Bernoulli trial with success probability $p$. The **Chernoff–Hoeffding bound** gives the number of runs $N$ needed so that the estimate $\hat{p}$ satisfies $\Pr(|\hat{p}-p|\le\epsilon)\ge 1-\delta$:

$$N\ \ge\ \frac{\ln(2/\delta)}{2\epsilon^{2}}$$

For $\epsilon=0.01$ and $\delta=0.01$ this gives $N\approx 26{,}500$ runs. Rare events need far more runs, since estimating a probability near $10^{-6}$ with a meaningful relative error needs importance sampling or splitting.

#### Hypothesis testing

The **sequential probability ratio test (SPRT)** decides between $H_0: p\ge\theta+\gamma$ and $H_1: p\le\theta-\gamma$ with bounded error probabilities $\alpha$ and $\beta$, usually with far fewer runs than fixed-sample estimation, since sampling stops as soon as the evidence is sufficient.

#### Example: SMC estimation in Python

```python
import math, random

def simulate_mission(rng, p_fail=0.05, p_rec=0.90, max_retry=2, policy="retry"):
    """One Monte Carlo run of the delivery mission. Returns True if delivered."""
    retries = 0
    while True:
        if rng.random() >= p_fail:
            return True                      # leg succeeded
        if policy == "retry" and retries < max_retry:
            retries += 1
            continue                         # try the leg again
        return rng.random() < p_rec          # recovery attempt

def required_runs(eps, delta):
    return math.ceil(math.log(2 / delta) / (2 * eps ** 2))

def estimate(policy, eps=0.005, delta=0.01, seed=1):
    rng = random.Random(seed)
    n = required_runs(eps, delta)
    wins = sum(simulate_mission(rng, policy=policy) for _ in range(n))
    return wins / n, n

for pol in ("recover", "retry"):
    p_hat, n = estimate(pol)
    print(f"policy={pol:8s} runs={n}  P(deliver) ~ {p_hat:.4f}  (+/- 0.005 with 99% confidence)")
```

**Output**

Representative values (the exact digits depend on the random seed):



```
policy=recover  runs=106004  P(deliver) ~ 0.995   (+/- 0.005 with 99% confidence)
policy=retry    runs=106004  P(deliver) ~ 0.999   (+/- 0.005 with 99% confidence)
```

The theoretical values are $0.995$ for always-recover and, for retry-then-recover, $1-p_{fail}^{3}(1-p_{rec})=1-0.05^3\times0.1\approx0.9999875$. Both estimates are consistent with the theory within the stated tolerance. The tolerance $\pm0.005$ is too coarse to distinguish them reliably, which illustrates how the required number of runs scales with $1/\epsilon^2$.

#### Limits of SMC

- The result is a **statistical** statement, valid only for the sampling distribution and stopping rule used.
- **Nondeterminism** must be resolved before sampling, for example by a uniform or learned scheduler. SMC then reports results for that scheduler only, not for all of them, unless special techniques (lightweight scheduler sampling) are used.
- Rare failures need variance reduction. Naive Monte Carlo at a failure probability of $10^{-9}$ is infeasible.
- Properties with unbounded time horizons need a finite cutoff or termination guarantees.

#### Tools

| Tool | Models | Method |
| --- | --- | --- |
| **PRISM** | DTMC, MDP, CTMC, PTA, with SMC mode | Numerical model checking and simulation |
| **Storm** | DTMC, MDP, CTMC, Markov automata, POMDPs | High-performance numerical analysis with sparse and symbolic engines |
| **UPPAAL SMC** | Stochastic timed automata | Statistical estimation and hypothesis testing |
| **Modest Toolset (modes, mcsta)** | Stochastic hybrid, timed, and Markov models | Both exact and statistical analysis, plus rare-event simulation |
| **PRISM-games** | Stochastic games | Strategy synthesis with game-theoretic objectives |
| **SBIP, Plasma Lab** | General stochastic models | Statistical model checking |

Tool capabilities and licensing change, so confirm against current documentation [Unverified].

### Stochastic Hybrid Systems

Stochastic hybrid systems (SHS) mix continuous dynamics, discrete modes, and randomness. Typical models:

- **Stochastic differential equations:** $dx=f(x)\,dt+\sigma(x)\,dW_t$ with Brownian motion $W_t$, modeling process noise.
- **Piecewise-deterministic Markov processes:** deterministic flows with random mode switches, such as a robot whose actuator fails at an exponentially distributed time.
- **Markov jump linear systems:** $\dot{x}=A_{\theta(t)}x$ with the mode $\theta(t)$ following a Markov chain.

#### Verification approaches

| Approach | Idea | Limits |
| --- | --- | --- |
| **Abstraction to a finite MDP** | Partition the continuous state space into cells, derive transition probabilities between cells (and bound the abstraction error), then run PCTL model checking | State count grows exponentially in dimension. Tools such as **FAUST²** and **StocHy** use this approach |
| **Stochastic barrier certificates** | Find a function that is a supermartingale in the unsafe region, which gives a bound on the probability of reaching it: $\Pr(\text{reach unsafe})\le B_0/\lambda$ | Requires a polynomial or SOS formulation, and bounds may be conservative |
| **Statistical model checking** of the simulated SHS | Sample trajectories of the stochastic system | Statistical guarantees only, and rare events are costly |
| **Chance-constrained verification** | Check that constraints hold with probability at least $1-\varepsilon$ using probabilistic reachable sets | Requires a distributional assumption on the noise |
| **Conformal prediction and scenario optimization** | Obtain distribution-free probabilistic guarantees from sampled data | Guarantees hold if the data are exchangeable with deployment conditions |

For discrete-time systems with bounded Gaussian-like noise, a **probabilistic reachable set** $\mathcal{R}_\varepsilon$ satisfies $\Pr(x_k\in\mathcal{R}_\varepsilon)\ge1-\varepsilon$. Safety holds with probability at least $1-\varepsilon$ per step if $\mathcal{R}_\varepsilon\cap\mathit{Unsafe}=\emptyset$. Across a horizon of $N$ steps, a union bound gives at least $1-N\varepsilon$, which can be loose.

### Choosing an Approach

```mermaid
flowchart TD
    START["Verification question"] --> Q1{"Is the model purely discrete with probabilities?"}
    Q1 -->|"Yes"| PMC["Probabilistic model checking: PRISM, Storm (DTMC, MDP, CTMC)"]
    Q1 -->|"No"| Q2{"Continuous dynamics with bounded disturbance, no probabilities?"}
    Q2 -->|"Yes"| Q3{"Unbounded time or parameters, or low-dimensional with a short horizon?"}
    Q3 -->|"Unbounded or parametric"| DDL["Deductive proof: differential dynamic logic, barrier certificates"]
    Q3 -->|"Bounded horizon"| REACH["Reachability analysis: flowpipes, HJ reachability, validated integration"]
    Q2 -->|"No"| Q4{"Stochastic dynamics or random failures?"}
    Q4 -->|"Small state dimension"| ABS["Abstraction to finite MDP and PCTL checking"]
    Q4 -->|"Large or black-box simulator"| SMC["Statistical model checking and rare-event simulation"]
    DDL --> RT["Runtime monitoring of model assumptions and ModelPlex-style checks"]
    REACH --> RT
    PMC --> RT
    ABS --> RT
    SMC --> RT
    REACH --> FALS["Falsification in simulation to find concrete counterexamples"]
    SMC --> FALS
```

| Situation | Preferred technique | Result type |
| --- | --- | --- |
| Control logic with continuous plant, safety for all parameters | Deductive verification ($d\mathcal{L}$, KeYmaera X) | Proof |
| Linear or mildly nonlinear plant, bounded horizon | Flowpipe reachability (SpaceEx, CORA, JuliaReach, Flow*) | Sound over-approximation |
| Low-dimensional plant with disturbance and control | Hamilton–Jacobi reachability | Safe set and safe controller |
| Large simulator, black-box components | Falsification and statistical testing | Counterexamples or statistical evidence |
| Discrete mission logic with random failures | Probabilistic model checking (PRISM, Storm) | Numerical probability bounds |
| Large stochastic timed model | UPPAAL SMC or Modest | Statistical estimate with confidence |
| Learned controller or perception | Neural-network reachability (NNV, auto_LiRPA-style bound propagation), runtime shields | Bounds for restricted input sets, plus runtime enforcement |
| Safety-preserving filter on an unverified controller | Control barrier functions or runtime assurance | Runtime guarantee under model assumptions |

### Verification of Learning-Enabled Components

Neural-network controllers inside a closed loop make verification harder, because the network is a high-dimensional nonlinear function. Common approaches:

- **Input-output reachability for networks:** propagate sets through layers using interval bound propagation, zonotopes, star sets, or linear relaxations (such as CROWN-style bounds) to bound the network output for a set of inputs.
- **Closed-loop reachability:** combine the network's output bounds with the plant's flowpipe step by step (as in NNV, JuliaReach with neural-network extensions, and Verisig-style approaches).
- **Shielding and runtime assurance:** treat the learned policy as untrusted and use a verified safety filter that overrides unsafe actions.
- **Statistical evidence:** use conformal prediction or sampling-based bounds for properties that exact methods cannot handle.

Formal guarantees are limited to the **input domain** and **model class** for which they were derived. [Inference] A guarantee on a restricted input set provides little protection against inputs outside that set unless a runtime monitor detects departures from the verified domain.

### Engineering Workflow

1. **Define the safety and performance requirements** quantitatively: the unsafe set, the failure probability target (for example, per hour of operation), the time horizon, and the operating conditions.
2. **Choose the model class** and abstraction: hybrid automaton, MDP, SHS. Record every assumption (disturbance bounds, failure rates, sensor noise distributions).
3. **Identify parameters and their sources**: measured data, manufacturer specifications, expert judgment. Quantify uncertainty in the parameters, not only in the dynamics.
4. **Validate the model** against real or high-fidelity simulation data using conformance measures.
5. **Verify** with the chosen technique, starting with a simplified instance to debug the model and property before scaling up.
6. **Run sanity checks**: seed known violations, check that the unsafe set is reachable in a deliberately broken model, and compare with Monte Carlo simulation.
7. **Run sensitivity analysis**: vary uncertain parameters (the failure probability, delay, mass, friction) and report where the property fails.
8. **Translate results into runtime monitors** that check the model's assumptions in operation (STL monitors, ModelPlex-style conformance monitors, sensor-health detectors).
9. **Feed field data back**: update failure rates, noise models, and disturbance bounds from operation, and re-verify.

#### Reporting results

| Item | Why it matters |
| --- | --- |
| Model class and time horizon | Defines the scope of the guarantee |
| Approximation method and its soundness | Distinguishes proof from estimate |
| Assumptions and parameter values with sources | Allows independent review |
| Confidence level, tolerance, and number of samples (statistical methods) | Quantifies uncertainty of the result |
| Policy or scheduler assumptions (for MDPs) | Identifies what the bounds cover |
| Tool, version, and settings | Reproducibility |
| Runtime monitors protecting the assumptions | Connects the proof to operation |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Unbounded time claims from bounded analyses | Safety established only for a finite horizon | State the horizon, or use invariant or barrier methods for unbounded claims |
| Treating over-approximation failure as a bug | A conservative flowpipe touches the unsafe set | Refine the approximation, then confirm with simulation-based counterexample search |
| Treating a clean falsification run as a proof | Missed violations | Report it as testing evidence |
| Wrong disturbance or noise model | Guarantees hold for a distribution that does not match reality | Validate with field data and monitor the assumptions |
| Confusing probability and nondeterminism | Averaging over choices that an adversary or the operator controls | Model uncontrolled choices as MDP nondeterminism and report min and max |
| Independence assumptions between failures | Underestimated joint failure probability | Model common-cause failures explicitly |
| Rare events with naive Monte Carlo | Estimates of zero failures give no information | Use importance sampling, splitting, or numerical methods, and report confidence bounds |
| Zeno behavior | Infinitely many jumps in finite time make the model unphysical | Add minimum dwell times or check for Zeno executions |
| Ignoring discretization and sampled-data effects | Continuous-time proof does not cover a sampled implementation | Model sampling and computation delay explicitly (hybrid with timers) |
| Numerical error and floating-point effects | Computed bounds are not rigorous | Use validated numerics, or add margins |
| Parameter uncertainty ignored | Verified for a nominal value only | Treat parameters as intervals or distributions, and run sensitivity analysis |
| State explosion in abstractions | Abstraction intractable in more than a few dimensions | Decompose, use compositional methods, or switch to statistical methods |
| Model-reality gap | Verified model differs from the deployed system | Validate conformance and use runtime monitoring |

**Conclusion**

Hybrid and probabilistic verification extend formal assurance to the setting that robots actually inhabit: continuous physics under discrete control, with noise, faults, and uncertainty. No single technique covers the whole space. Reachability analysis offers sound over-approximation over bounded horizons, differential dynamic logic and barrier certificates give proofs for unbounded time and parametric systems, probabilistic model checking computes exact bounds on discrete stochastic models, and statistical methods and falsification scale to large simulators while giving weaker, statistical or testing-grade evidence. Whatever the technique, the result is only as reliable as the model, so rigorous model validation, explicit reporting of assumptions and confidence, and runtime monitoring of those assumptions are what turn a verified model into a credible assurance argument.

**Related Topics**

- Hybrid automata tools: SpaceEx, CORA, JuliaReach, Flow*, HyST, and ARCH-COMP benchmarks
- KeYmaera X and differential dynamic logic proof techniques
- Hamilton–Jacobi–Isaacs reachability and safe controller synthesis
- Control barrier functions, control Lyapunov functions, and safety filters
- Probabilistic model checking with PRISM and Storm, including parametric Markov models
- Statistical model checking, importance sampling, and rare-event simulation
- Stochastic barrier functions and abstraction-based verification of stochastic systems
- Neural-network verification and closed-loop reachability for learning-enabled systems
- Conformal prediction and scenario optimization for probabilistic guarantees
- Signal Temporal Logic falsification and robustness-guided testing
- POMDP planning and verification under partial observability
- Runtime assurance, Simplex architectures, and ModelPlex-style monitor synthesis
## Distributed Model Predictive Control


### Overview

**Model Predictive Control (MPC)** computes control actions by repeatedly solving a finite-horizon optimal control problem: at each sampling instant the controller measures the state, optimizes a predicted input sequence subject to a model and constraints, applies the first input, and repeats with the horizon shifted forward (**receding horizon**). Its ability to handle constraints and multivariable interactions explicitly makes it a standard in process industries and increasingly in robotics, energy, and automation.

**Distributed Model Predictive Control (DMPC)** applies this idea to large-scale or geographically spread systems that are partitioned into subsystems. Each subsystem has its own local MPC controller, and the controllers **exchange information over a network** (predicted trajectories, coupling variables, prices, or constraint multipliers) to achieve overall performance that approaches that of a single centralized controller, without requiring one machine to know the entire plant model or to solve the entire optimization problem.

**Key Points**

- DMPC is positioned between **decentralized** control (no communication, coupling treated as disturbance) and **centralized** control (one global optimization).
- Schemes differ in whether controllers cooperate on a common objective or pursue local objectives, whether they iterate within a sampling interval, and which information they share.
- Guaranteeing **recursive feasibility** and **closed-loop stability** under distributed computation is the central theoretical challenge; it is addressed with warm starts, convex combinations, compatibility constraints, tube-based robustness, and distributed terminal ingredients.
- The network is part of the algorithm: the number of communication rounds per sampling period, message delays, losses, and asynchrony directly limit the achievable suboptimality and must be budgeted.

---

### Model Predictive Control Refresher

For a discrete-time linear model $x_{k+1}=Ax_k+Bu_k$ with state $x$ and input $u$, the finite-horizon problem solved at each step from the measured state $x$ is:

$$\min_{u_0,\dots,u_{N-1}}\ V_N(x,\mathbf u)=\sum_{k=0}^{N-1}\ell(x_k,u_k)+V_f(x_N),\qquad \ell(x,u)=x^TQx+u^TRu$$

subject to $x_0=x$, $x_{k+1}=Ax_k+Bu_k$, $u_k\in\mathcal U$, $x_k\in\mathcal X$, and a terminal constraint $x_N\in\mathcal X_f$. Only $u_0^\ast$ is applied; the problem is solved again at the next sample.

**Terminal ingredients for stability.** Choose a terminal controller $u=Kx$, a terminal cost $V_f(x)=x^TPx$, and a control-invariant terminal set $\mathcal X_f$ (constraints satisfied under $Kx$) such that

$$V_f\big((A+BK)x\big)-V_f(x)\le-\ell(x,Kx)\quad\forall x\in\mathcal X_f$$

Then the optimal cost $V_N^\ast(x)$ is a Lyapunov function: $V_N^\ast(x^+)-V_N^\ast(x)\le-\ell(x,u_0^\ast)$, and feasibility at one step implies feasibility at the next (**recursive feasibility**), using the shifted previous solution as a feasible candidate. DMPC must preserve these two properties while the optimization is split across controllers.

---

### Why Distribute

| Aspect | Centralized MPC | Decentralized MPC | Distributed MPC |
| --- | --- | --- | --- |
| Information used | Full plant model and state | Local model and state only | Local model plus information from neighbors |
| Communication | All data to one node | None | Neighbor-to-neighbor or via coordinator |
| Performance | Best (reference) | Can be poor or unstable with strong coupling | Close to centralized, depending on scheme and iterations |
| Computation | One large problem (grows with plant size) | Small local problems | Small local problems, possibly iterated |
| Fault tolerance | Single point of failure | High | Moderate to high |
| Modularity, plug-and-play | Low | High | Medium to high |
| Privacy of models/objectives | None | Full | Partial (only shared variables) |

Practical drivers for distribution: problem size and solver time growing superlinearly with the number of subsystems, plants spanning organizations or sites (ownership, confidentiality), bandwidth and wiring limits, resilience requirements, and incremental plant extension.

---

### Problem Setting: Partitioned Systems and Coupling

Partition the plant into $M$ subsystems with states $x_i$ and inputs $u_i$ (so $x=(x_1,\dots,x_M)$, $u=(u_1,\dots,u_M)$). Coupling can arise in four ways:

1. **Dynamic coupling** through states or inputs of neighbors:



   $$x_i^+=A_{ii}x_i+B_{ii}u_i+\sum_{j\in\mathcal N_i}\big(A_{ij}x_j+B_{ij}u_j\big)$$

   where $\mathcal N_i$ are the neighbors with nonzero coupling.
2. **Coupled constraints**, such as a shared power budget $\sum_iH_iu_i\le h$, a shared resource, or collision avoidance $\|p_i-p_j\|\ge d_{safe}$.
3. **Coupled objectives**, such as a global cost $\sum_iw_i\ell_i$ or a shared set-point tracking goal.
4. **Information coupling** through a shared network that delays or drops messages.

Subsystems with decoupled dynamics but coupled constraints (e.g., multi-vehicle collision avoidance) and subsystems with coupled dynamics but local constraints (e.g., interconnected process units, power areas) call for different DMPC schemes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 320" width="620" height="320" font-family="sans-serif" font-size="12">
<title>Distributed MPC Architecture (svg_diagram)</title>
<text x="310" y="22" text-anchor="middle" font-size="14" font-weight="bold">Distributed MPC Architecture (svg_diagram)</text>
<g fill="#d6f5d6" stroke="#252" stroke-width="2">
<rect x="40" y="60" width="140" height="56" rx="6" />
<rect x="240" y="60" width="140" height="56" rx="6" />
<rect x="440" y="60" width="140" height="56" rx="6" />
</g>
<g text-anchor="middle" font-weight="bold">
<text x="110" y="93">Local MPC 1</text>
<text x="310" y="93">Local MPC 2</text>
<text x="510" y="93">Local MPC 3</text>
</g>
<g stroke="#333" stroke-width="2" fill="none" marker-end="url(#ar)">
<line x1="182" y1="80" x2="238" y2="80" />
<line x1="238" y1="96" x2="182" y2="96" />
<line x1="382" y1="80" x2="438" y2="80" />
<line x1="438" y1="96" x2="382" y2="96" />
</g>
<text x="210" y="52" text-anchor="middle" fill="#a00">plans / coupling vars</text>
<text x="410" y="52" text-anchor="middle" fill="#a00">plans / coupling vars</text>
<g fill="#cfe8ff" stroke="#235" stroke-width="2">
<rect x="40" y="210" width="140" height="56" rx="6" />
<rect x="240" y="210" width="140" height="56" rx="6" />
<rect x="440" y="210" width="140" height="56" rx="6" />
</g>
<g text-anchor="middle" font-weight="bold">
<text x="110" y="243">Subsystem 1</text>
<text x="310" y="243">Subsystem 2</text>
<text x="510" y="243">Subsystem 3</text>
</g>
<g stroke="#333" stroke-width="2" fill="none" marker-end="url(#ar)">
<line x1="95" y1="118" x2="95" y2="208" />
<line x1="295" y1="118" x2="295" y2="208" />
<line x1="495" y1="118" x2="495" y2="208" />
</g>
<g stroke="#333" stroke-width="2" fill="none" marker-end="url(#ar)" stroke-dasharray="5,4">
<line x1="125" y1="208" x2="125" y2="118" />
<line x1="325" y1="208" x2="325" y2="118" />
<line x1="525" y1="208" x2="525" y2="118" />
</g>
<text x="108" y="170" text-anchor="end" fill="#235">u_i</text>
<text x="130" y="170" fill="#235">x_i</text>
<g stroke="#a00" stroke-width="2" fill="none" stroke-dasharray="2,4">
<line x1="182" y1="238" x2="238" y2="238" />
<line x1="382" y1="238" x2="438" y2="238" />
</g>
<text x="310" y="300" text-anchor="middle" fill="#a00">dotted: physical coupling between subsystems; arrows between MPCs: network messages</text>
</svg>

**One sampling interval of an iterative DMPC scheme:**

```mermaid
sequenceDiagram
    participant P as Plant
    participant A1 as Local MPC 1
    participant A2 as Local MPC 2
    P->>A1: measure x1(k)
    P->>A2: measure x2(k)
    A1->>A2: exchange states and previous plans (warm start)
    loop iterations p = 1 .. p_max (limited by sampling time)
        A1->>A1: solve local optimization
        A2->>A2: solve local optimization
        A1->>A2: send updated plan or multiplier
        A2->>A1: send updated plan or multiplier
    end
    A1->>P: apply u1(k)
    A2->>P: apply u2(k)
```

---

### Taxonomy of DMPC Schemes

```mermaid
flowchart TD
    D[DMPC schemes] --> N[Non-iterative: one exchange per sample]
    D --> I[Iterative: several exchanges per sample]
    D --> H[Hierarchical / coordinated]
    N --> N1[Assumed neighbor trajectories with compatibility constraints]
    N --> N2[Tube-based robust: coupling as bounded disturbance]
    N --> N3[Sequential: subsystems solve in a fixed order]
    I --> I1[Non-cooperative: local objectives, Nash-type]
    I --> I2[Cooperative: shared plantwide objective]
    I --> I3[Optimization decomposition: dual decomposition, ADMM]
    H --> H1[Price coordination by upper layer]
    H --> H2[Resource allocation by coordinator]
```

| Scheme | Communication per sample | Objective | Typical guarantees | Main limitation |
| --- | --- | --- | --- | --- |
| Decentralized | None | Local | Stability only under weak coupling | Ignores interactions |
| Non-iterative, assumed trajectories + compatibility constraints | One exchange of plans | Local (+ neighbor cost) | Stability for sufficiently small compatibility bound | Conservative; limited performance |
| Tube-based / robust non-iterative | One exchange of plans | Local | Robust constraint satisfaction and stability | Conservatism from tightening |
| Sequential | One pass in a fixed order | Local or global | Feasibility by construction | Serial delay grows with subsystem count |
| Iterative non-cooperative | Several rounds | Local | Converges (if at all) to a Nash equilibrium | Nash point can be far from optimal and may destabilize |
| Iterative cooperative | Several rounds | Plantwide | Cost decrease, feasibility and stability at every iteration; convergence toward the centralized optimum | Needs shared objective and neighbor information |
| Dual decomposition / ADMM | Several rounds | Plantwide with coupling constraints | Convergence to centralized optimum as iterations grow | Constraints satisfied only at convergence; slow tail |
| Hierarchical (coordinator) | Rounds with coordinator | Plantwide | Depends on coordination law | Coordinator is a central element |

---

### Cooperative DMPC

In **cooperative DMPC**, every local controller minimizes the **plantwide** cost with respect to its **own** inputs while holding the other controllers' inputs fixed at the previous iterate. With $\Phi(x,\mathbf u)=\sum_iw_iV_N^{(i)}(x,\mathbf u)$ the plantwide cost (convex for the linear-quadratic case) and decoupled input constraints $u_i\in\mathcal U_i$, the algorithm at each sampling instant is:

1. **Initialize** from the shifted, feasible solution of the previous sample: $\mathbf u^{0}$.
2. For iterations $p=1,\dots,p_{max}$:
   - Each controller $i$ solves, in parallel:



     $$\mathbf u_i^{\ast}=\arg\min_{\mathbf u_i\in\mathcal U_i^N}\ \Phi\big(x,(\mathbf u_i,\mathbf u_{-i}^{p-1})\big)$$
   - Update by a **convex combination**, with weights $w_i>0$ and $\sum_iw_i=1$:



     $$\mathbf u_i^{p}=w_i\,\mathbf u_i^{\ast}+(1-w_i)\,\mathbf u_i^{p-1}$$
3. Apply the first element of $\mathbf u_i^{p_{max}}$ and shift.

**Why it works (sketch).** By convexity of $\Phi$,

$$\Phi(\mathbf u^{p})\le\sum_iw_i\,\Phi\big(\mathbf u_i^\ast,\mathbf u_{-i}^{p-1}\big)\le\Phi(\mathbf u^{p-1})$$

so the plantwide cost never increases from one iteration to the next; and since $\mathcal U_i^N$ is convex and the constraints are decoupled, a convex combination of feasible points is feasible. Hence **feasibility and cost decrease hold after every iteration**, and the scheme can be stopped after any number of iterations (even one) when the time budget ends, while the closed loop remains stable provided the warm start and terminal ingredients are chosen as in centralized MPC. As $p\to\infty$ the iterates converge to a Pareto-optimal point, which coincides with the centralized optimum for convex problems with uncoupled input constraints.

**Practical information needs.** If dynamic coupling is local, controller $i$'s input affects only the states of itself and its neighbors, so it only needs to evaluate the costs of that neighborhood and therefore needs only neighbors' predicted trajectories (not the whole plant), assuming a separable plantwide cost.

---

### Non-Cooperative and Robust Schemes

**Non-cooperative (Nash-type) iteration.** Each controller minimizes only its own local cost $V_N^{(i)}$ given the others' latest plans. If the iteration converges, it reaches a **Nash equilibrium**, where no controller can improve its own cost alone. This can differ substantially from the Pareto optimum, and it can even yield worse closed-loop behavior than fully decentralized control for strongly coupled systems.

**Assumed trajectories and compatibility constraints.** Each subsystem broadcasts its planned trajectory $\hat x_i(\cdot)$; neighbors optimize assuming these plans will be followed. To make this assumption valid, each subsystem is constrained to stay close to its announced plan: $\|x_i(k)-\hat x_i(k)\|\le\varepsilon_i$. Stability can be shown for small enough $\varepsilon_i$, at the cost of reduced freedom (conservatism).

**Tube-based robust DMPC.** Each subsystem treats the effect of its neighbors' deviations from their announced plans as a **bounded disturbance** $w_i\in\mathcal W_i$, plans a nominal trajectory, and tightens its constraints with a robust positively invariant set (a "tube") so that all real trajectories remain feasible. Only plans need to be exchanged once per sample, and constraints are guaranteed under the stated disturbance bounds, at the cost of conservatism that grows with coupling strength.

**Sequential (hierarchical-order) DMPC.** Controllers solve one after another; later controllers receive earlier controllers' plans and respect them, so coupled constraints can be satisfied by construction. Serial solution time grows with the number of subsystems.

---

### Optimization-Based Decomposition

When the plantwide problem has **coupled constraints**, it can be written as

$$\min_{z_1,\dots,z_M}\ \sum_{i=1}^Mf_i(z_i)\quad\text{s.t.}\quad z_i\in\mathcal Z_i,\quad\sum_{i=1}^MH_iz_i=h$$

where $z_i$ collects subsystem $i$'s input (and state) trajectory over the horizon, $f_i$ its cost, $\mathcal Z_i$ its local constraints and dynamics, and the last equation is the coupling constraint (inequalities handled analogously).

#### Dual decomposition (price coordination)

Dualizing the coupling constraint with multiplier (price) $\lambda$ gives a Lagrangian that separates across subsystems:

$$z_i^{k+1}=\arg\min_{z_i\in\mathcal Z_i}\ f_i(z_i)+\lambda_k^TH_iz_i,\qquad \lambda_{k+1}=\lambda_k+\alpha\Big(\sum_iH_iz_i^{k+1}-h\Big)$$

Each subsystem reacts to the price; a coordinator (or a neighbor-to-neighbor averaging scheme) raises the price where the constraint is violated. With strongly convex local costs, the dual function is smooth and a fixed step size $\alpha$ below a bound set by the Lipschitz constant of the dual gradient converges; accelerated dual gradient methods improve the rate. Intermediate iterates may violate the coupling constraint.

#### ADMM (augmented Lagrangian)

For neighbor variables or a shared variable $z$ (consensus form $\min\sum_if_i(x_i)$ s.t. $x_i=z$), the ADMM iteration with penalty $\rho>0$ is:

$$x_i^{k+1}=\arg\min_{x_i\in\mathcal Z_i}f_i(x_i)+\lambda_i^{kT}(x_i-z^k)+\tfrac\rho2\|x_i-z^k\|^2$$



$$z^{k+1}=\frac1M\sum_i\Big(x_i^{k+1}+\frac{\lambda_i^k}{\rho}\Big),\qquad \lambda_i^{k+1}=\lambda_i^k+\rho\big(x_i^{k+1}-z^{k+1}\big)$$

ADMM is less sensitive to step-size choice than plain dual ascent, converges for convex problems, and tolerates inexact local solves, but its practical speed depends strongly on $\rho$, and the iteration typically reaches moderate accuracy in tens of iterations with a slower tail. For neighbor-only communication, each coupling variable is duplicated between the two neighbors that share it and agreement is enforced pairwise.

#### Choosing among them

- Many shared resources or global constraints: dual decomposition or ADMM.
- Only local dynamic coupling with local constraints: cooperative iteration is simple and keeps feasibility at every iterate.
- Hard real-time budget with an unreliable network: non-iterative or robust tube-based schemes (fixed, predictable communication).

---

### Stability and Feasibility

**Recursive feasibility** is preserved by (a) warm starting from the shifted previous plan, (b) convexity-based updates that keep every iterate feasible (cooperative scheme with decoupled constraints), or (c) constraint tightening and robust invariant sets (tube-based schemes). Schemes whose iterates are only feasible at convergence (dual decomposition, ADMM) need either enough iterations, constraint tightening to absorb the residual, or a final feasibility-restoring step.

**Closed-loop stability** approaches:

1. **Cost-decrease argument** (cooperative scheme): the plantwide cost with warm start and terminal ingredients decreases at every iteration, so the plantwide optimal-cost-like function acts as a Lyapunov function even when the optimization is truncated.
2. **Distributed terminal ingredients**: the terminal cost and terminal set are decomposed as $V_f(x)=\sum_ix_i^TP_ix_i$ and $\mathcal X_f=\prod_i\mathcal X_{f,i}$ (or a distributed set), with local terminal controllers $K_i$; the matrices $P_i$, $K_i$ can be synthesized in a distributed way via LMIs under structural conditions.
3. **Small-gain conditions**: each subsystem with local MPC is input-to-state stable with respect to its neighbors' states; stability of the interconnection follows if the loop gain of the coupling is below one.
4. **Compatibility-constraint bounds**: stability for sufficiently small deviation bounds.
5. **Robust (tube) arguments**: bounded disturbances from neighbors are absorbed in the invariant tube.

**Sufficient, not necessary.** Most of these conditions are sufficient and can be conservative; a scheme that fails a certificate may still work in practice, but without guarantees.

---

### Network and Real-Time Aspects

DMPC couples control, optimization, and communication; the network enters in several ways.

**Time budget.** Everything must complete within the sampling period $T_s$. With $p$ iterations, a local solve time $t_c$ per iteration, and a one-way message delay $d$ per exchange (assuming one exchange per iteration):

$$T_s\ \ge\ t_{meas}+t_{act}+p\,(t_c+d)\quad\Longrightarrow\quad p_{max}=\Big\lfloor\frac{T_s-t_{meas}-t_{act}}{t_c+d}\Big\rfloor$$

More iterations improve optimality; slower networks or larger local problems reduce the affordable number. With cooperative DMPC, even $p=1$ is guaranteed to decrease the cost, which makes the scheme robust to a shrinking budget.

**Computation delay.** Because the optimization takes time, the control computed from the state at time $k$ is applied slightly later. Standard remedy: optimize from the **predicted** state $\hat x(k+\delta)$ using the model and the previously applied inputs, where $\delta$ is the known computation-plus-communication delay.

**Message delay and asynchrony.** Controllers may use the most recent received plan of a neighbor, which is stale by some steps. Variants: asynchronous cooperative or ADMM iterations (converge under bounded delays with suitable step sizes), assumed-trajectory schemes with compatibility margins that account for age, and timestamps with prediction forward to the current time.

**Packet loss.** Plans span the whole horizon, so a lost message can be bridged by shifting the last received plan; the deviation bound used in robust schemes grows with the age of the plan, so constraint tightening must account for the maximum tolerated number of consecutive losses. On the actuator side, sending the full predicted input sequence in one packet lets the actuator keep applying the next element if the following packet is lost (packet-based predictive control).

**Communication volume.** Each iteration sends vectors proportional to the horizon length times the dimension of the shared variables, per neighbor. Strategies: shorter horizons or move-blocking, sending only changed or significant updates (event-triggered communication), quantized messages, and limiting information to coupling variables rather than full trajectories.

**Information structure and privacy.** Controllers exchange only trajectories or coupling variables; local models, costs, and local constraints can remain private (partially, since shared variables still leak some information).

---

### Extensions

- **Plug-and-play DMPC**: subsystems can join or leave; only neighbors retune, supported by local, decentralized synthesis of terminal ingredients. This suits modular production plants and reconfigurable manufacturing cells.
- **Economic DMPC**: stage cost reflects economic criteria (energy, throughput) rather than set-point tracking; stability analysis relies on dissipativity concepts.
- **Nonlinear DMPC**: nonconvex local problems; sequential quadratic programming or real-time-iteration methods; convergence of distributed iterations is weaker and typically local.
- **Distributed stochastic and chance-constrained MPC**: probabilistic constraints with scenario or moment-based decomposition.
- **Learning-based and data-driven DMPC**: identified or learned local models, learned disturbance bounds or terminal sets; guarantees depend on the quality of the learned components.
- **Event-triggered DMPC**: re-solve and communicate only when a deviation from the plan exceeds a threshold, reducing both computation and traffic.

---

### Applications in CPS and Industry 4.0

- **Process industries**: interconnected units in chemical and refining plants, heat-integrated networks, distillation trains.
- **Power systems**: load-frequency control across areas, microgrid energy management, distributed energy resources coordinating through shared limits.
- **Buildings and districts**: multi-zone HVAC and district heating with shared supply capacity.
- **Transportation**: vehicle platoons with spacing constraints, traffic signal networks, multi-robot or AGV fleets with collision-avoidance constraints.
- **Water and logistics networks**: irrigation canals, supply-chain inventory control.
- **Modular and reconfigurable manufacturing**: process modules with local controllers coordinating via standardized interfaces.

---

### Tools and Implementation

- **Local QP/NLP solvers**: OSQP, qpOASES, HPIPM, ECOS, Gurobi, and for nonlinear problems IPOPT or acados.
- **Modeling frameworks**: CasADi, CVXPY, do-mpc, YALMIP/MPT (MATLAB).
- **Code generation** for embedded targets (e.g., acados, OSQP code generation) with fixed iteration limits and warm starts.
- **Messaging**: DDS (ROS 2), OPC UA PubSub, MQTT for plan or multiplier exchange; deterministic transports (TSN, 5G URLLC) when iteration deadlines are tight.
- **Co-simulation** of network and control (ns-3, OMNeT++, Simulink-based tools) to evaluate delay and loss effects.
- **Practices**: warm-start every solve, bound solver iterations and time, log suboptimality gap and constraint residuals, and design a safe fallback (last feasible plan, local backup controller) for network or solver failure.

---

### Example

#### 1. Cooperative DMPC versus centralized MPC (two coupled subsystems)

An open-loop-unstable pair of coupled scalar subsystems with input bounds $|u_i|\le1$ is controlled by cooperative DMPC (Jacobi-type iterations with convex-combination updates, weights $0.5$) and compared with a centralized controller. The condensed prediction model gives the plantwide cost $\Phi(U)=\tfrac12U^THU+f^TU$. The terminal cost uses the unconstrained LQR cost-to-go (illustrative; formal stability would additionally require a terminal set).

```python
import numpy as np
from scipy.linalg import solve_discrete_are, block_diag
from scipy.optimize import minimize

A = np.array([[1.05, 0.2], [0.1, 0.95]])     # coupled, one unstable mode (1.15)
B = np.diag([0.5, 0.4])
Q, R = np.eye(2), 0.1 * np.eye(2)
N, n, m, umax = 10, 2, 2, 1.0
P = solve_discrete_are(A, B, Q, R)

Sx = np.vstack([np.linalg.matrix_power(A, k + 1) for k in range(N)])
Su = np.zeros((n * N, m * N))
for k in range(N):
    for j in range(k + 1):
        Su[n*k:n*(k+1), m*j:m*(j+1)] = np.linalg.matrix_power(A, k - j) @ B
Qbar = block_diag(*([Q] * (N - 1) + [P]))
Rbar = block_diag(*([R] * N))
H = 2 * (Su.T @ Qbar @ Su + Rbar)
blocks = [np.arange(i, m * N, m) for i in range(m)]     # inputs owned by subsystem i
bnds = lambda k: [(-umax, umax)] * k

def lin_term(x0):
    return 2 * Su.T @ Qbar @ Sx @ x0

def centralized(x0):
    f = lin_term(x0)
    res = minimize(lambda U: 0.5 * U @ H @ U + f @ U, np.zeros(m * N),
                   jac=lambda U: H @ U + f, bounds=bnds(m * N), method="L-BFGS-B",
                   options={"ftol": 1e-14, "gtol": 1e-10})
    return res.x

def cooperative(x0, U, iters, w=(0.5, 0.5)):
    f = lin_term(x0)
    for _ in range(iters):
        Unew = U.copy()
        for i, idx in enumerate(blocks):
            def fun(ui, idx=idx):
                Ut = U.copy(); Ut[idx] = ui
                return 0.5 * Ut @ H @ Ut + f @ Ut
            def jac(ui, idx=idx):
                Ut = U.copy(); Ut[idx] = ui
                return (H @ Ut + f)[idx]
            r = minimize(fun, U[idx], jac=jac, bounds=bnds(len(idx)), method="L-BFGS-B")
            Unew[idx] = w[i] * r.x + (1 - w[i]) * U[idx]   # convex combination
        U = Unew
    return U

def simulate(controller, x0, T=25):
    x, U, cost = x0.copy(), np.zeros(m * N), 0.0
    for _ in range(T):
        U = controller(x, U)
        u = U[:m]
        cost += x @ Q @ x + u @ R @ u
        x = A @ x + B @ u
        U = np.concatenate([U[m:], np.zeros(m)])        # shifted warm start
    return cost, x

x0 = np.array([2.0, -1.5])
print("centralized :", simulate(lambda x, U: centralized(x), x0))
for p in (1, 3, 10):
    print(f"DMPC p={p:>2}  :", simulate(lambda x, U, p=p: cooperative(x, U, p), x0))
```

**Output**

One line per controller with the accumulated closed-loop cost and the final state. Expected behavior: the plantwide cost accumulated by cooperative DMPC is at or above the centralized value and approaches it as the number of iterations per sample grows, while the final states approach the origin in all cases. Exact numbers depend on the solver tolerances, the horizon, and the weights; in this illustration the terminal set is omitted, so the run demonstrates the mechanism (warm start, convex combination, truncated iterations) rather than a stability proof.

#### 2. Dual decomposition for a shared resource constraint

Three subsystems share a total resource $U_{tot}$ (for example, available power in one time step). Each minimizes $\tfrac12a_iu_i^2-b_iu_i$ and a price $\lambda$ coordinates the coupling constraint $\sum_iu_i=U_{tot}$.

```python
import numpy as np

a = np.array([1.0, 2.0, 4.0])      # local cost curvature
b = np.array([3.0, 2.0, 1.0])      # local desired allocation signal
U_tot = 1.0
lam, alpha = 0.0, 0.5

for k in range(200):
    u = (b - lam) / a               # each subsystem solves its local problem at price lam
    lam += alpha * (u.sum() - U_tot)  # coordinator updates the price

print("price      :", lam)
print("allocation :", u, " sum =", u.sum())
```

**Output**

The price converges to $\lambda^\ast=13/7\approx1.857143$ and the allocations to approximately $[1.142857,\ 0.071429,\ -0.214286]$, which sum to $1.0$. The error contracts by a factor $|1-\alpha\sum_i1/a_i|=0.125$ per iteration here. With local bounds, replace the local update by a clipped version, $u_i=\mathrm{clip}((b_i-\lambda)/a_i,\,\underline u_i,\,\overline u_i)$, and the same price update applies.

---

### Design Workflow

1. **Partition the plant** into subsystems according to physical coupling, ownership, and communication topology; identify coupling types (dynamics, constraints, objective).
2. **Choose the DMPC family** using the table above: guarantees needed, communication budget, constraint structure, real-time limits.
3. **Design local MPCs**: horizon, weights, local models, terminal ingredients (distributed synthesis where possible).
4. **Define the exchange protocol**: what is sent (trajectories, coupling variables, multipliers), how often, with timestamps and sequence numbers.
5. **Budget time**: choose the sampling period and iteration cap from the time-budget inequality, including worst-case delays.
6. **Handle imperfections**: delay compensation by state prediction, packet-loss rules (shift last plan, tightened constraints), asynchrony policy, safe fallback.
7. **Verify**: closed-loop simulation against centralized MPC (suboptimality gap), co-simulation with the network model, hardware-in-the-loop with injected delay and loss.
8. **Deploy and monitor**: track solver time, iteration counts, constraint residuals, message latency; adapt iteration limits online.

**Common Pitfalls**

- Treating Nash-type (non-cooperative) iteration as if it approximated the centralized optimum.
- Assuming feasibility of intermediate iterates in ADMM or dual decomposition and applying them without a feasibility safeguard.
- Letting the iteration count exceed what the sampling period and network delay allow.
- Ignoring the computation delay, which makes the applied input correspond to an outdated state.
- Using stale neighbor plans without accounting for their age in the constraints.
- Choosing ADMM penalty $\rho$ or dual step size $\alpha$ without tuning, causing very slow convergence or oscillation.
- Treating sufficient stability conditions as necessary, or applying them outside the assumed structure.
- Omitting a fallback when messages stop arriving or the solver does not finish.

---

### Conclusion

Distributed MPC extends constrained predictive control to partitioned, networked systems by splitting the optimization among local controllers that coordinate through exchanged plans, coupling variables, or prices. Cooperative schemes retain feasibility and a decreasing plantwide cost at every iteration and approach the centralized solution as iterations increase; robust and compatibility-based schemes trade optimality for predictable, single-exchange communication; optimization-based decompositions (dual decomposition, ADMM) handle coupled constraints with convergence at the cost of intermediate infeasibility. Because the network supplies delay, loss, and a fixed time budget, the number of iterations, message content, and fallback behavior are design variables on the same footing as horizons and weights, which makes DMPC a natural instrument for control and communication co-design in industrial CPS.

**Related Topics**

- Cooperative and non-cooperative game-theoretic views of distributed control
- Alternating Direction Method of Multipliers and accelerated dual methods for control
- Tube-based and robust MPC, and constraint tightening
- Plug-and-play and reconfigurable control for modular plants
- Economic MPC and dissipativity
- Event-triggered and self-triggered MPC
- Real-time iteration and embedded MPC code generation
- Distributed state estimation and moving horizon estimation
- Packet-based predictive control over lossy networks
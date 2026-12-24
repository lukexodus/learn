## Resource Aware Control


### Overview

**Resource aware control** is the body of methods that design the feedback law **together with** the way the loop consumes scarce resources: processor time, network bandwidth, energy, memory, and actuator wear. Classical digital control assumes that sampling, computation, and actuation occur at a fixed rate regardless of need. Resource aware control instead treats the *timing and amount* of sensing, computation, and communication as **design variables** and trades them against control performance.

The field spans several families of techniques:

- **Event-triggered, self-triggered, and periodic event-triggered control:** update the control input only when the state or error warrants it.
- **Control and real-time scheduling co-design:** assign sampling periods, priorities, and execution budgets to control tasks so that the overall performance is best under a CPU utilization limit.
- **Anytime and embedded optimization-based control:** produce a usable (possibly suboptimal) input within a computation deadline.
- **Communication-aware control:** quantization, data-rate limits, bandwidth allocation, and transmission scheduling over shared networks.
- **Energy-aware control:** duty cycling, dynamic voltage and frequency scaling (DVFS), energy harvesting, and intermittent computing.
- **Actuation- and memory-aware control:** sparse or "hands-off" control to reduce actuator wear, and memory-efficient controller realizations.

In Cyber-Physical Systems (CPS) and Industry 4.0, these concerns appear wherever many loops share a network or CPU (wireless sensor networks, multi-axis machines, edge servers hosting virtual controllers) and wherever devices are battery or harvesting powered.

**Key Points**

- Resources are a *design constraint and a cost*, and the central object is the **performance versus resource-usage trade-off curve** (a Pareto frontier).
- **Event-based** strategies can achieve the same control performance with far fewer updates than periodic ones, but they require guarantees against **Zeno behavior** (infinitely many events in finite time) and a **minimum inter-event time (MIET)**.
- **Self-triggered** strategies compute the next update time from the current state and a model, allowing the sensor, radio, and processor to **sleep** between updates.
- **Feedback scheduling** adapts periods at run time to the actual load and available resources, with a closed-form allocation under common cost approximations.
- Performance guarantees (stability, decay rate, ultimate bound) must be **proved or validated** for the resource-saving policy, not only for the nominal periodic design.
- Safety and fallback behavior must remain intact when resources are scarce or exhausted.

---

### Resource Taxonomy

| Resource | Typical constraint | Typical resource-aware techniques |
| --- | --- | --- |
| Network bandwidth / channel access | Shared medium, limited slots, radio duty cycle, packet rate | Event-triggered and self-triggered communication, send-on-delta, quantization, scheduling protocols, compression |
| CPU time | Utilization bound, deadline misses, jitter | Feedback scheduling, elastic periods, control servers, anytime algorithms, real-time-iteration MPC |
| Energy | Battery lifetime, harvesting budget, thermal limit | Self-triggered sampling, duty cycling, DVFS, energy-neutral scheduling, intermittent computing |
| Memory / code size | Microcontroller RAM and flash | Explicit MPC with pruned regions, model reduction, fixed-point realizations, compact lookup tables |
| Actuator life and power | Wear, switching losses, saturation, valve cycling | Minimum-attention and maximum hands-off control, deadbands, rate penalties, event-based actuation |
| Cloud / edge compute cost | Billing, autoscaling latency, tail latency | Offloading decisions, rate adaptation, placement by loop class |
| Human / operator attention | Alarm load | Exception-based reporting and supervisory deadbands |

---

### Problem Formulation

#### Performance Versus Resource Trade-Off

Let a policy $\pi$ decide *when* to sample, compute, and transmit, and *what* input to apply. A generic formulation minimizes a weighted sum of control cost and average resource rate:

$$\min_{\pi}\ \lim_{T\to\infty}\frac{1}{T}\,E\left[\int_0^T \left(x^\top Q x + u^\top R u\right)dt\right] + \lambda\, \bar{r}(\pi)$$

where $\bar{r}(\pi)$ is the average resource usage (for example, updates per second, CPU utilization, or energy per second) and $\lambda \ge 0$ is a price on that resource. Sweeping $\lambda$ traces a **Pareto frontier**; the designer selects an operating point on it. A constrained variant fixes $\bar{r}$ at the available budget and minimizes the control cost.

#### Baseline: Choosing a Periodic Sampling Rate

A classical rule of thumb for periodic control chooses the sampling period $h$ relative to the closed-loop crossover frequency $\omega_c$:

$$0.15 \le \omega_c h \le 0.5$$

This is a well-established design guideline for sampled-data control; it provides a baseline against which event-based and co-designed schemes are compared. Sampling faster than needed wastes resources; sampling slower erodes phase margin and disturbance rejection.

#### Resource Aware Loop Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" role="img" aria-label="Resource aware control loop">
<rect width="780" height="350" fill="#ffffff" />
<text x="390" y="20" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Resource Aware Control Loop (svg_diagram)</text>
<rect x="250" y="36" width="300" height="50" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="400" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Resource Manager</text>
<text x="400" y="76" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">CPU, bandwidth, energy budgets and load monitoring</text>
<rect x="60" y="130" width="140" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="130" y="157" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Controller</text>
<text x="130" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">compute budget</text>
<rect x="250" y="130" width="110" height="60" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="305" y="157" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Actuator</text>
<text x="305" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">zero-order hold</text>
<rect x="410" y="130" width="120" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="470" y="166" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Plant</text>
<rect x="580" y="130" width="150" height="60" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="655" y="157" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Sensor</text>
<text x="655" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">with event trigger</text>
<rect x="330" y="235" width="150" height="50" rx="8" fill="#e5e7eb" stroke="#4b5563" stroke-width="2" />
<text x="405" y="256" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Network</text>
<text x="405" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">shared, limited rate</text>
<line x1="200" y1="160" x2="250" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#ra)" />
<line x1="360" y1="160" x2="410" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#ra)" />
<line x1="530" y1="160" x2="580" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#ra)" />
<polyline points="655,190 655,260 480,260" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#ra)" />
<polyline points="330,260 130,260 130,190" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#ra)" />
<text x="565" y="252" font-family="sans-serif" font-size="11" fill="#111827">x(tk) sent only at events</text>
<text x="140" y="250" font-family="sans-serif" font-size="11" fill="#111827">delayed or lost samples</text>
<line x1="300" y1="86" x2="150" y2="130" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#rb)" />
<line x1="500" y1="86" x2="640" y2="130" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#rb)" />
<text x="150" y="108" font-family="sans-serif" font-size="11" fill="#92400e">period, execution budget</text>
<text x="590" y="108" font-family="sans-serif" font-size="11" fill="#92400e">trigger threshold</text>
<text x="390" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Dashed arrows: resource-driven adaptation of controller rate and trigger thresholds</text>
</svg>

---

### Triggering Paradigms

#### Event-Triggered Control (ETC)

In event-triggered control, a sensor node (or the controller) monitors an **error signal** and issues a new transmission and control update only when a triggering condition is violated. Between events the actuator holds the last input (zero-order hold).

Consider the linear plant $\dot{x} = A x + B u$ with sample-and-hold state feedback $u(t) = K x(t_k)$ for $t \in [t_k, t_{k+1})$, where $t_k$ is the most recent event time. Define the **sampling error**:

$$e(t) = x(t_k) - x(t)$$

so that $u = K(x + e)$ and the closed loop is:

$$\dot{x} = (A + BK)\,x + BK\,e$$

Choose $K$ so that $A+BK$ is Hurwitz (all eigenvalues in the open left half plane) and solve the Lyapunov equation $(A+BK)^\top P + P(A+BK) = -Q$ with $P,Q \succ 0$. With $V = x^\top P x$:

$$\dot{V} = -x^\top Q x + 2 x^\top P B K\, e \le -\lambda_{\min}(Q)\|x\|^2 + 2\|PBK\|\,\|x\|\,\|e\|$$

Enforcing the **relative threshold** trigger rule

$$\|e(t)\| \le \sigma \|x(t)\|$$

(that is, issue an event when $\|e\| = \sigma\|x\|$) gives

$$\dot{V} \le -\left(\lambda_{\min}(Q) - 2\sigma\|PBK\|\right)\|x\|^2$$

which is negative definite, and the closed loop is asymptotically stable, if

$$\sigma < \frac{\lambda_{\min}(Q)}{2\|PBK\|}$$

#### Minimum Inter-Event Time (Excluding Zeno Behavior)

Let $\alpha = \|A+BK\|$ and $\beta = \|BK\|$. Since $\dot{e} = -\dot{x}$ between events and $\|\dot{x}\| \le \alpha\|x\| + \beta\|e\|$, the ratio $y = \|e\|/\|x\|$ satisfies

$$\dot{y} \le (\alpha + \beta y)(1 + y), \qquad y(t_k) = 0$$

The time for $y$ to reach $\sigma$ is therefore at least

$$\tau_{\min} \ge \int_0^{\sigma}\frac{dy}{(\alpha+\beta y)(1+y)} = \frac{1}{\alpha-\beta}\ln\!\left(\frac{\alpha(1+\sigma)}{\alpha+\beta\sigma}\right) \quad (\alpha \ne \beta)$$

which is strictly positive. A strictly positive lower bound on inter-event times excludes Zeno behavior and gives the designer a hard bound on the maximum update rate $1/\tau_{\min}$, which is the number a network or CPU budget must accommodate.

**Example (scalar plant)**

Take $\dot{x} = x + u$ (unstable, $A=1$, $B=1$) with $K=-3$, so $A+BK = -2$. Using $P=1$, the Lyapunov equation gives $Q=4$ and $\|PBK\| = 3$.

- Stability requires $\sigma < 4/(2\cdot 3) = 2/3$.
- Choose $\sigma = 0.5$. Then $\dot V \le -(4 - 3)x^2 = -x^2$ (for $V = x^2$).
- With $\alpha = 2$ and $\beta = 3$:

$$\tau_{\min} \ge \frac{1}{2-3}\ln\!\left(\frac{2(1.5)}{2+1.5}\right) = \ln\!\left(\frac{3.5}{3}\right) \approx 0.154\ \text{s}$$

So updates occur at most about 6.5 times per second, even in the worst case, and typically far less often because the bound is conservative.

#### Mixed (Practical) Trigger and the Behavior Near the Origin

For a linear plant under a purely relative trigger, the closed loop is homogeneous: the scaled trajectory repeats, so the inter-event times do not grow as $x \to 0$, and the **average event rate does not fall** as the state converges. To reduce updates near equilibrium, a **mixed trigger** is used:

$$\|e(t)\| > \sigma\|x(t)\| + \delta$$

with $\delta > 0$. This yields **practical stability** (convergence to a neighborhood whose size scales with $\delta$) and substantially fewer events near the setpoint, at the cost of a bounded steady-state error. Disturbances play a similar role, so real implementations always include an absolute floor.

#### Variants

- **Send-on-delta / level-crossing / Lebesgue sampling:** transmit when the measured signal deviates from the last transmitted value by more than a fixed $\delta$. Very simple to implement in sensors and the basis of "report by exception".
- **Dynamic triggering:** an internal variable $\eta \ge 0$ with its own dynamics (one common formulation uses $\dot\eta = -\lambda\eta + \sigma^2\|x\|^2 - \|e\|^2$, with a trigger when $\eta + \theta(\sigma^2\|x\|^2 - \|e\|^2) < 0$ for a design parameter $\theta > 0$) accumulates unused slack. Known results show that dynamic triggers can yield inter-event times at least as long as the corresponding static rule while preserving the same Lyapunov guarantees. [Inference: exact formulations and guarantees differ between papers; consult the specific scheme.]
- **Periodic event-triggered control (PETC):** the trigger condition is evaluated only at the instants $kh$ of a fast periodic clock (for example $\|e(kh)\| > \sigma\|x(kh)\|$). This guarantees $\tau_{\min} \ge h$ by construction, avoids continuous monitoring, and is directly implementable in digital hardware; stability and communication-rate analysis are done with linear matrix inequalities (LMIs).
- **Event-triggered state estimation:** the sensor sends a measurement only when the remote estimator's prediction error exceeds a threshold, with the estimator running open loop between events (a "deadband Kalman filter"). The estimator's covariance then depends on the event pattern.
- **Event-triggered actuation:** update the actuator only when the new command differs materially from the applied one, which reduces valve and relay switching.
- **Event-triggered MPC:** re-solve and transmit the optimization-based plan only when the measured state departs from the predicted trajectory, reducing both computation and communication.

#### Self-Triggered Control

A **self-triggered** controller computes the *next* update time at each update, using the current state and a plant model, so no continuous monitoring is needed and the sensor, radio, and processor can sleep between updates. For the held input $u = K x(t_k)$, the nominal prediction over a horizon $s$ is $x(t_k + s) = \Phi(s)\,x(t_k) + \Gamma(s)\,K\,x(t_k)$ with

$$\Phi(s) = e^{As}, \qquad \Gamma(s) = \int_0^s e^{Ar}\,dr\,B$$

and the next update time is the first $s$ at which the *predicted* error $\|x(t_k) - x(t_k+s)\|$ reaches $\sigma\|x(t_k+s)\|$ (clamped from below by $\tau_{\min}$ and from above by a maximum interval). Because the prediction ignores disturbances and model error, self-triggered schemes are more conservative than event-triggered ones, and a maximum interval (heartbeat) is added for robustness.

```mermaid
sequenceDiagram
    participant S as Sensor node
    participant C as Controller
    participant A as Actuator
    S->>C: Measurement x(tk) at scheduled time
    C->>C: Compute u = K x(tk)
    C->>C: Predict next interval tau from model and x(tk)
    C-->>A: Command u with validity interval tau
    C-->>S: Next sampling time = tk + tau
    Note over S: Radio and processor sleep until tk + tau
    Note over A: Hold u until the validity interval ends
    S->>C: Measurement x(tk+1) at tk + tau
```

#### Comparison of Triggering Strategies

| Strategy | Who monitors | Needs model | Sleep between updates | Robustness to disturbance | Typical use |
| --- | --- | --- | --- | --- | --- |
| Periodic | Clock | No | Yes (fixed schedule) | High | Default baseline |
| Event-triggered (continuous) | Sensor, continuously | Not for trigger | No (must monitor) | High | Wired or powered sensors |
| Periodic event-triggered | Sensor, every $h$ | Not for trigger | Partially | High | Digital implementations |
| Self-triggered | Controller (prediction) | Yes | Yes | Lower (model dependent) | Battery and wireless nodes |
| Send-on-delta | Sensor | No | No | High | Industrial telemetry |

---

### Event-Based Versus Periodic Sampling: A Worked Comparison

Consider the integrator $\dot{x} = u + w$ driven by white noise of intensity $\sigma_w^2$, with the control action resetting the state to zero at each update (an idealization of instantaneous, perfect regulation). Compare, at the **same mean update interval** $h$:

- **Periodic sampling** with period $h$: between resets, $E[x^2(t)] = \sigma_w^2 t$, so the time-average variance is $\sigma_w^2 h/2$.
- **Event-based (threshold) sampling** with threshold $\pm d$: the state is reset when $|x|$ reaches $d$. The mean time to exit $[-d,d]$ starting at 0 is $d^2/\sigma_w^2$, so set $h = d^2/\sigma_w^2$. Solving $\tfrac{1}{2}\sigma_w^2 u''(x) = -x^2$ with $u(\pm d)=0$ gives $E\!\left[\int_0^T x^2\,dt\right] = d^4/(6\sigma_w^2)$, so the time-average variance is $d^2/6$.

With $h = d^2/\sigma_w^2$, the periodic scheme gives $d^2/2$. The ratio is

$$\frac{\text{periodic variance}}{\text{event-based variance}} = \frac{d^2/2}{d^2/6} = 3$$

**Conclusion of the example:** Under these idealized assumptions, event-based sampling achieves one third of the variance of periodic sampling at the same average update rate; equivalently, it needs substantially fewer updates for the same variance. The benefit shrinks with delays, communication constraints that prevent immediate reset, and the need for the sensor to monitor continuously.

---

### Computation-Aware Control

#### Real-Time Scheduling Fundamentals

A control loop executed as a periodic real-time task $\tau_i$ with worst-case execution time $C_i$ and period $h_i$ has utilization $C_i/h_i$. Two classical schedulability results (for independent periodic tasks with deadlines equal to periods, on one processor):

- **Rate Monotonic (RM)** fixed-priority scheduling is guaranteed schedulable if

$$U = \sum_{i=1}^{n}\frac{C_i}{h_i} \le n\left(2^{1/n} - 1\right) \xrightarrow{n\to\infty} \ln 2 \approx 0.693$$

(this is sufficient, not necessary; exact response-time analysis is less pessimistic).

- **Earliest Deadline First (EDF)** is schedulable if and only if $U \le 1$.

Scheduling affects control through **delay** (response time) and **jitter** (variation of response time). Both degrade performance and, for loops with small delay margin, stability. Standard remedies are to place sampling and actuation on timer interrupts, to use fixed input-output offsets (a constant "logical execution time"), and to bound jitter through priority assignment.

#### Feedback Scheduling and Period Allocation

Feedback scheduling adapts the periods $h_i$ at run time so that the total utilization tracks a reference $U_{ref}$ while maximizing overall control quality. Approximate each loop's cost as increasing with its period, $J_i(h_i) \approx J_{i,0} + \alpha_i h_i$ (a common local approximation; the exact dependence is plant specific [Inference]). The allocation problem is

$$\min_{h_i}\ \sum_i \alpha_i h_i \quad \text{s.t.}\quad \sum_i \frac{C_i}{h_i} = U_{ref}$$

The Lagrange conditions give $\alpha_i = \mu\, C_i/h_i^2$, so

$$h_i = \sqrt{\frac{\mu\, C_i}{\alpha_i}}, \qquad \sqrt{\mu} = \frac{\sum_j \sqrt{C_j\alpha_j}}{U_{ref}}$$

Loops with costly execution (large $C_i$) or low sensitivity to slow sampling (small $\alpha_i$) receive longer periods.

**Example:** three loops with $C = (1, 2, 1)$ ms, sensitivities $\alpha = (1, 4, 0.25)$ (cost units per ms of period), and $U_{ref} = 0.5$:

- $\sqrt{C_i\alpha_i} = (1,\ 2.828,\ 0.5)$, sum $= 4.328$, so $\sqrt\mu = 8.657$.
- $\sqrt{C_i/\alpha_i} = (1,\ 0.707,\ 2)$, so $h = (8.66,\ 6.12,\ 17.31)$ ms.
- Check: $1/8.66 + 2/6.12 + 1/17.31 = 0.1155 + 0.3267 + 0.0578 = 0.500$. ✓.

In practice, results are clamped to $[h_{\min,i},\, h_{\max,i}]$ (stability and hardware limits), and the allocation is re-solved for the remaining unclamped loops. **Elastic scheduling** formalizes this idea with per-task "elasticity" coefficients that determine how much each task's utilization may be compressed under overload.

#### Handling Overruns and Deadline Misses

- Strategies for a missed deadline: **abort/skip** the late job (apply the previous input), **continue** and delay later jobs, or **queue** missed jobs. For control, skipping stale work is usually preferable to executing it late.
- **Weakly hard real-time** guarantees express tolerance as "at most $m$ misses in any $K$ consecutive jobs" and allow stability to be verified with switched-system analysis. Combined with a skip-and-hold strategy, this connects scheduling directly to control tolerance.
- **Temporal isolation** through reservation-based servers (for example a constant bandwidth server, or the Linux `SCHED_DEADLINE` policy) prevents one overrunning task from stealing time from others.
- **Mixed-criticality** scheduling keeps high-criticality loops (safety, stabilization) guaranteed when low-criticality tasks (optimization, logging) must be degraded.

#### Anytime and Embedded Optimization-Based Control

(Model predictive control, MPC, computes the input by solving a constrained optimization problem over a finite prediction horizon at every step.) Its computational cost is the main resource issue on embedded targets. Techniques include:

- **Explicit MPC:** precompute the piecewise-affine control law offline; online cost is a point-location search. Memory grows with the number of regions, so region pruning, approximation, and tree-structured lookup are used.
- **Real-Time Iteration (RTI):** perform a single (or a fixed small number of) Newton-type iterations per sampling instant, warm-started from the shifted previous solution, with the preparation phase separated from the feedback phase to shorten the input-computation delay.
- **Suboptimal MPC:** stability can be retained by requiring only feasibility and a sufficient decrease of the cost, rather than global optimality, which permits **early termination** of the solver when time runs out.
- **Move blocking and reduced horizons:** parameterize the input with fewer degrees of freedom.
- **Solver and code generation:** embedded quadratic programming solvers and code generators (for example OSQP, qpOASES, HPIPM/acados, CVXGEN) produce library-free, statically allocated code with deterministic memory use. Worst-case execution time must be measured or bounded for each build.

**Anytime control** generalizes this: an algorithm returns a valid input at any interruption time, improving as more time is available, and the scheduler decides how much time to allocate based on the current state (more computation when the system is near constraints or disturbed).

---

### Communication-Aware Control

#### Quantization and Data-Rate Limits

Stabilizing an unstable linear system over a channel of finite capacity requires a minimum average data rate (bits per sample):

$$R > \sum_{|\lambda_i|\ge 1}\log_2|\lambda_i|$$

where $\lambda_i$ are the open-loop (discrete-time) eigenvalues. For a single-input scalar unstable plant $x_{k+1} = a x_k + b u_k$ with $|a|>1$, the **coarsest** quantizer that still allows quadratic stabilization is **logarithmic**, with levels $u_i = \rho^{\,i} u_0$ and density

$$\rho = \frac{|a|-1}{|a|+1}$$

(equivalent to a relative quantization error bound $\delta = 1/|a|$). Practical designs use **dynamic (zooming) quantizers**: the quantizer range is expanded when the state is large and contracted as it converges, so finite-word-length links achieve asymptotic stability.

#### Scheduling on a Shared Network

When several loops share one channel, only a subset can transmit per slot. Stability results are expressed through the **Maximum Allowable Transfer Interval (MATI)**, the longest time between successive transmissions of a node for which stability is guaranteed, and the **Maximum Allowable Delay (MAD)**. Common protocols:

- **Round-robin / static time-division (TDMA):** simple, deterministic, but wastes slots for quiet loops.
- **Try-Once-Discard (TOD) / Maximum Error First:** the node with the largest weighted error gets the next slot; it uses the error as a priority and gives better performance than static schedules for the same bandwidth, with stability established for sufficiently small MATI.
- **Contention-based (CSMA):** low overhead but non-deterministic; used with priorities or backoff tuned to error.
- **Value-of-information scheduling:** allocate slots proportionally to estimation error or Lyapunov decrease per transmitted bit.

#### Reducing Traffic

- **Deadband and report-by-exception:** transmit only changed values.
- **Compression and packetization:** group multiple variables, delta-encode, or send model parameters instead of raw samples.
- **Packet-based control:** send a *sequence* of predicted inputs so that fewer transmissions are needed.
- **Multi-rate sensing:** high-rate local sensing with low-rate transmission of fused estimates.

#### Industrial Protocol Mechanisms

- **OPC UA monitored items** expose a sampling interval, queue size, and a **data change filter with deadband** (absolute or percent) so that a server publishes a value only when it has changed enough. A typical (illustrative) configuration:

```yaml
# Illustrative OPC UA MonitoredItem parameters (not a literal API call)
monitoredItem:
  nodeId: "ns=2;s=Line1.Tank3.Temperature"
  samplingInterval_ms: 200      # server samples the source every 200 ms
  queueSize: 10                 # buffer if the client is slow
  discardOldest: true           # keep freshest data under congestion
  filter:
    type: DataChangeFilter
    trigger: StatusValue
    deadbandType: Absolute
    deadbandValue: 0.25         # report only if the value moved by 0.25 units
publishing:
  publishingInterval_ms: 500
  keepAliveCount: 10            # heartbeat if nothing changed
```

- **Industrial Ethernet connection triggers:** cyclic, change-of-state, and application-triggered production are available in CIP-based connections; change-of-state with a heartbeat is the protocol-level realization of an event trigger plus a maximum inter-update interval.
- **MQTT Sparkplug** uses report by exception with birth/death certificates for liveness.
- **OPC UA PubSub** adds publishing intervals and keep-alive messages for similar behavior in broker-less or broker-based deployments.

In every case, the **heartbeat** (maximum interval) is the protocol-level guard against silent failure, equivalent to the maximum interval in a self-triggered design.

---

### Energy-Aware Control

#### Energy Model of an Update

The energy consumed per control update on a wireless node is approximately

$$E_{update} = E_{sense} + E_{comp} + E_{tx} + E_{rx}$$

and the average power with update rate $r$ (updates per second) and sleep power $P_{sleep}$ is $P_{avg} = r\,E_{update} + P_{sleep}$. Lifetime is $L = E_{battery}/P_{avg}$.

**Example (illustrative numbers):** a 2.5 Ah, 3 V battery stores $E_{battery} = 2.5 \times 3 \times 3600 = 27{,}000$ J. Let $E_{update} = 5$ mJ and $P_{sleep} = 20\ \mu$W.

| Policy | Average rate | Average power | Lifetime |
| --- | --- | --- | --- |
| Periodic at 10 Hz | 10 Hz | $\approx 50.02$ mW | $\approx 5.4\times10^{5}$ s $\approx 6.2$ days |
| Event-triggered at 0.5 Hz average | 0.5 Hz | $\approx 2.52$ mW | $\approx 1.07\times10^{7}$ s $\approx 124$ days |

A twenty-fold reduction in average update rate yields roughly twenty-fold lifetime in this transmit-dominated regime. The result is illustrative; real devices have different energy per update, idle currents, and radio wake-up costs.

#### Computation Energy and DVFS

CMOS dynamic power scales as $P_{dyn} = C_{eff} V^2 f$, and supply voltage typically scales with frequency, so energy per task scales roughly with $V^2$. When a control task has slack before its deadline, **dynamic voltage and frequency scaling** lowers $f$ and $V$ to just meet the deadline, reducing energy per job. Static (leakage) power limits the benefit at low frequency, and the optimum is often "run at a moderate speed then sleep" (race-to-idle). [Inference: the best strategy depends on the processor's leakage and sleep-state costs.] Because stretching execution increases input latency, the delay penalty must be included in the control analysis.

#### Energy Harvesting and Intermittent Operation

- **Energy neutrality:** over any window, consumed energy must not exceed harvested energy plus stored energy: $\int P_{cons}\,dt \le \int P_{harv}\,dt + \Delta E_{storage}$. Update policies become **energy-triggered**: skip or lengthen the period when the storage level is low, and tighten it when the storage is full.
- **Batteryless devices:** computation proceeds intermittently with checkpointing of state in non-volatile memory; the controller must be designed for irregular, possibly long gaps (a weakly hard / survival-time view of availability).
- **Duty cycling and wake-up radios:** time-slotted channel hopping and wake-up receivers allow nodes to sleep nearly all the time; self-triggered schedules align the next sensing instant with a pre-agreed radio slot.

---

### Actuator-Aware and Memory-Aware Control

#### Sparse and Hands-Off Control

Actuators wear out with switching and motion (valves, relays, hydraulics), and some actuators consume energy only when active. Several formulations promote sparsity:

- **Minimum attention control:** penalize the *change* or the activity of the input, trading control performance against how often the actuator moves.
- **L1 / total-variation regularization:** add $\gamma\sum_k |u_k - u_{k-1}|$ to the cost so that the optimal input is piecewise constant.
- **Maximum hands-off control:** minimize the $L^0$ "support" (the time during which the input is nonzero), usually relaxed to an $L^1$ norm; the resulting control is often exactly zero over large intervals, reducing energy and wear (relevant to start-stop systems and on-off actuators).
- **Practical measures:** deadbands, hysteresis, minimum on/off times, and rate limits, which also protect against chattering from event-triggered updates.

#### Memory and Word Length

- Replace large lookup tables and long-horizon explicit MPC with approximations, low-order models (balanced truncation), and reduced-order observers.
- Use **fixed-point** realizations with analyzed word-length effects (coefficient quantization shifts poles; round-off noise and limit cycles must be bounded). Prefer structures (for example cascade or state-space forms with scaling) that are less sensitive to coefficient quantization.
- Budget stack and heap statically; avoid dynamic allocation in the control loop.

---

### Multi-Loop Resource Sharing

#### Stochastic Network Optimization View

When many loops share a resource whose supply varies, the **drift-plus-penalty** method from stochastic network optimization provides run-time policies. With virtual queues $Q_i(t)$ tracking resource-budget violations, each decision slot minimizes

$$\Delta L(t) + V\cdot \text{(control cost penalty)}$$

where $L$ is a quadratic Lyapunov function of the queues and $V$ is a tuning parameter. Larger $V$ places more weight on control performance (cost gap shrinking as $O(1/V)$ in standard results) and permits larger queue backlogs (growing as $O(V)$), giving the designer a direct knob between performance and constraint-violation transients.

#### Criticality and Graceful Degradation

- Rank loops by **criticality** and by **sensitivity** to resource reduction.
- Under overload, first degrade low-criticality loops (longer periods, lower-fidelity models), then reduce quality of medium-criticality loops within pre-verified bounds, and never compromise safety functions.
- Predefine **service levels** per loop (for example nominal, reduced, minimal), each with verified stability and performance, and switch between them using hysteresis to avoid oscillation.
- Keep a **fixed-rate fallback controller** for each loop for the case where the adaptive mechanism itself fails.

---

### Offloading and Edge/Cloud Resource Decisions

A resource-limited device can offload heavy computation (for example a large MPC problem, state estimation, or neural-network inference) to an edge or cloud node. A basic decision rule compares local and offloaded execution:

- **Local:** time $t_{loc} = C/f_{loc}$ and energy $E_{loc} = P_c\, t_{loc}$.
- **Offload:** time $t_{off} = t_{up} + t_{rem} + t_{down}$ and device energy $E_{off} = P_{tx}\,t_{up} + P_{idle}\,(t_{rem}+t_{down}) + P_{rx}\,t_{down}$.

Offload only if $t_{off}$ meets the loop deadline (including **tail** latency, not only the mean) *and* the offload improves the relevant resource ($E_{off} < E_{loc}$, or CPU freed). For control, offloading is typically applied to the *supervisory or slow* part (optimization, adaptation, learning), with a **local safe controller** retained. Cloud resource cost (billing per compute-second and egress) adds a monetary term to the formulation; autoscaling delay must be shorter than load transients or capacity must be pre-provisioned.

---

### Implementation Examples

#### Example 1: Event-Triggered Versus Periodic Update Counts (Python)

This script simulates the scalar unstable plant $\dot{x} = x + u$ with $K=-3$ and small process noise under (a) periodic sampling and (b) a mixed event trigger, and reports update counts and integral absolute error. It uses Euler integration; exact numbers depend on the step size, noise seed, and parameters.

```python
import numpy as np


def run(mode, a=1.0, b=1.0, K=-3.0, sigma=0.5, delta=0.0, h=0.15,
        dt=1e-3, T=20.0, x0=1.0, noise_std=0.05, seed=0):
    rng = np.random.default_rng(seed)
    n = int(T / dt)
    x = x0
    x_sent = x0
    u = K * x_sent
    events = 1                      # initial transmission
    last_event = 0.0
    min_iet = np.inf
    next_sample = h
    iae = 0.0

    for k in range(n):
        t = k * dt
        if mode == "periodic":
            if t >= next_sample:
                x_sent, u = x, K * x
                events += 1
                next_sample += h
        else:  # event-triggered with mixed threshold
            if abs(x_sent - x) > sigma * abs(x) + delta:
                x_sent, u = x, K * x
                events += 1
                min_iet = min(min_iet, t - last_event)
                last_event = t
        x += dt * (a * x + b * u) + np.sqrt(dt) * noise_std * rng.standard_normal()
        iae += abs(x) * dt
    return events, iae, min_iet


for label, kwargs in [
    ("periodic h=0.15 s      ", dict(mode="periodic", h=0.15)),
    ("event sigma=0.5        ", dict(mode="event", sigma=0.5, delta=0.0)),
    ("event sigma=0.5 d=0.05 ", dict(mode="event", sigma=0.5, delta=0.05)),
]:
    ev, iae, miet = run(**kwargs)
    print(f"{label} events={ev:5d}  IAE={iae:7.3f}  min inter-event={miet:.4f}s")
```

**Output (expected qualitative behavior):** All three runs keep the unstable plant bounded near the origin. With $\delta = 0$ the event rate stays roughly constant even as $x$ becomes small (the homogeneous-trigger effect), so its update count is comparable to that of a periodic design with a similar mean interval. Adding the absolute floor $\delta = 0.05$ markedly reduces the number of events at the cost of a somewhat larger steady-state excursion and IAE. The minimum observed inter-event time should not fall below the analytical bound of about $0.15$ s except through discretization and noise effects (the analytical bound is derived for the noise-free continuous-time case).

#### Example 2: Self-Triggered Interval Computation (Python)

This function computes the next update time for a linear plant using the nominal model: it finds the first prediction time at which the held-input error reaches $\sigma\|x\|$, clamped between a minimum and maximum interval. The matrix exponential of an augmented matrix yields $\Phi(s)$ and $\Gamma(s)$ together. The loop is written for clarity; production code would use a precomputed table, a closed form, or a root finder, and must include margins for model error.

```python
import numpy as np
from scipy.linalg import expm


def next_trigger_interval(A, B, K, xk, sigma, tau_min=0.01, tau_max=2.0, ds=1e-3):
    n, m = A.shape[0], B.shape[1]
    aug = np.block([[A, B], [np.zeros((m, n + m))]])
    uk = K @ xk
    s = max(ds, tau_min)
    while s < tau_max:
        E = expm(aug * s)
        Phi, Gam = E[:n, :n], E[:n, n:]
        x_pred = Phi @ xk + Gam @ uk          # predicted state under the held input
        err = xk - x_pred                      # predicted sampling error
        if np.linalg.norm(err) >= sigma * np.linalg.norm(x_pred):
            return s
        s += ds
    return tau_max                             # heartbeat: never wait longer than this


# Example: double integrator with state feedback
A = np.array([[0.0, 1.0], [0.0, 0.0]])
B = np.array([[0.0], [1.0]])
K = np.array([[-2.0, -3.0]])
xk = np.array([1.0, 0.0])
print(next_trigger_interval(A, B, K, xk, sigma=0.3))
```

The returned interval would be sent to the actuator as the validity time of the command and to the sensor as the next wake-up time; the heartbeat `tau_max` guards against disturbances that the nominal prediction does not capture.

#### Example 3: Closed-Form Period Allocation with Clamping (Python)

```python
import numpy as np


def allocate_periods(C, alpha, U_ref, h_min, h_max, iters=20):
    """Minimize sum(alpha_i*h_i) s.t. sum(C_i/h_i) = U_ref, with h_min <= h <= h_max.
    Active-set iteration: clamp violators, re-solve for the rest."""
    C, alpha = np.asarray(C, float), np.asarray(alpha, float)
    h_min, h_max = np.asarray(h_min, float), np.asarray(h_max, float)
    n = len(C)
    free = np.ones(n, dtype=bool)
    h = np.zeros(n)
    for _ in range(iters):
        fixed_util = sum(C[i] / h[i] for i in range(n) if not free[i])
        U_free = U_ref - fixed_util
        if U_free <= 0 or not free.any():
            raise ValueError("Infeasible: utilization budget too small for the clamps")
        sqrt_mu = np.sum(np.sqrt(C[free] * alpha[free])) / U_free
        h[free] = sqrt_mu * np.sqrt(C[free] / alpha[free])
        too_small, too_large = free & (h < h_min), free & (h > h_max)
        if not (too_small.any() or too_large.any()):
            return h
        h[too_small], h[too_large] = h_min[too_small], h_max[too_large]
        free &= ~(too_small | too_large)
    return h


h = allocate_periods(C=[1, 2, 1], alpha=[1, 4, 0.25], U_ref=0.5,
                     h_min=[5, 5, 5], h_max=[50, 50, 50])
print(h)   # approximately [8.66, 6.12, 17.31] ms
```

#### Example 4: Reservation-Based Scheduling on Linux

`SCHED_DEADLINE` provides CPU reservations (runtime within a period, deadline) with admission control. The command below reserves 200 µs of CPU in every 1 ms period for a control process; it requires appropriate privileges and a kernel with the policy enabled. Exact behavior, admission limits, and interaction with CPU isolation depend on the kernel version and configuration.

```bash
# runtime=200 us, deadline=1 ms, period=1 ms (values in nanoseconds)
sudo chrt --deadline \
    --sched-runtime 200000 \
    --sched-deadline 1000000 \
    --sched-period 1000000 0 ./control_loop
```

If the task exceeds its runtime budget, the kernel throttles it until the next period, providing temporal isolation from other tasks; the control code must therefore detect and handle skipped jobs.

---

### Technique Selection

```mermaid
flowchart TD
    A["Identify the bottleneck resource"] --> B{"Which resource limits the design?"}
    B -->|"Bandwidth or radio duty cycle"| C["Event-triggered or self-triggered communication, quantization, scheduling"]
    B -->|"CPU time"| D["Feedback scheduling, anytime control, RTI MPC, reservations"]
    B -->|"Battery or harvested energy"| E["Self-triggered sampling, duty cycling, DVFS, energy-neutral policy"]
    B -->|"Memory or code size"| F["Explicit MPC pruning, model reduction, fixed-point realization"]
    B -->|"Actuator wear"| G["Sparse or hands-off control, deadband, rate penalty"]
    C --> H["Prove stability and minimum inter-event time"]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I["Add heartbeat, fallback controller, and graceful degradation levels"]
    I --> J["Validate with worst-case load, fault injection, and resource telemetry"]
```

---

### Metrics and Validation

- **Resource metrics:** average and peak update rate, minimum and distribution of inter-event times, CPU utilization and worst-case execution time, deadline-miss ratio, bandwidth consumption, energy per update, battery lifetime, actuator switching count.
- **Performance metrics:** integral absolute error $IAE=\int|e|\,dt$, integral squared error $ISE=\int e^2\,dt$, settling time, overshoot, constraint violations, steady-state error (especially with mixed triggers), and robustness measures (delay margin, sensitivity peaks).
- **Trade-off reporting:** plot control cost versus average update rate (or utilization, or energy) for periodic, event-based, and co-designed policies, over a range of disturbances and operating conditions, rather than at a single point.
- **Worst-case validation:** measure peak rates during disturbances and transients (burst of events), since the bound that matters for a shared network is the *peak*, not the average.
- **Fault injection:** simulate sensor dropouts, network congestion, CPU overload, and loss of the resource manager to confirm fallback behavior.
- **Formal verification:** Lyapunov and LMI analysis for triggering rules (including delays and dropouts), switched-system analysis for weakly hard constraints, and timing analysis (worst-case execution time and response-time analysis) for scheduled tasks.

---

### Design Methodology

1. **Establish the resource budget** for each loop (bandwidth, CPU, energy, actuator cycles) and identify which is binding.
2. **Design a baseline periodic controller** with adequate margins, and quantify its resource use.
3. **Select a resource-saving mechanism** matched to the bottleneck (see the selection diagram), keeping the stabilizing local loop simple.
4. **Derive guarantees:** stability or ultimate bound for the triggering rule, MIET or peak-rate bound, schedulability, and worst-case execution time.
5. **Add safeguards:** a heartbeat or maximum interval, a minimum interval, rate limiters, and a fixed-rate fallback.
6. **Define service levels** and degradation rules with hysteresis for multi-loop systems.
7. **Evaluate the trade-off curve** under realistic disturbances, then choose parameters ($\sigma$, $\delta$, $h$, $U_{ref}$) with margin.
8. **Test in the loop** (hardware-in-the-loop with network and processor load emulation), and monitor the deployed system for rate, latency, and quality drift.

**Common Pitfalls**

- Assuming that event-triggering always saves resources: with a purely relative threshold on a linear plant, the event rate may not drop near equilibrium, and noise can cause bursts of events.
- Omitting a **minimum inter-event time** or **maximum interval**: the first permits Zeno-like bursts that overload the network, the second hides sensor or link failures.
- Evaluating **average** rates only; the shared network or CPU must handle **simultaneous** events from many loops.
- Using a self-triggered schedule with an inaccurate model or ignoring disturbances, resulting in unsafe long intervals.
- Reducing sampling rates without re-verifying phase margin and disturbance rejection.
- Ignoring **jitter** and variable delay introduced by the resource manager itself (for example period changes mid-flight), which can destabilize loops; period switching must be analyzed as a switched system.
- Designing adaptive resource management without a **bumpless** transfer of controller states when rates or modes change.
- Treating energy savings per update as the total picture: radio wake-up, synchronization overhead, and idle currents can dominate.
- Allowing the resource-aware layer to become a single point of failure for safety functions.

**Conclusion**

Resource aware control turns timing, communication, computation, and energy into explicit design variables. Event-triggered and self-triggered methods reduce updates while retaining Lyapunov-based guarantees, provided minimum and maximum inter-update intervals are enforced. Control-scheduling co-design allocates periods and execution budgets across loops in proportion to their cost and sensitivity, and anytime or reservation-based mechanisms handle limited computation. Communication-aware methods quantify the minimum information rate needed for stabilization and schedule shared channels by need, while energy-aware and actuator-aware methods extend lifetime and reduce wear. In practice, the best designs combine a robust local stabilizing loop with adaptive, verified, resource-saving layers, defined degradation levels, and thorough validation of both control performance and resource consumption under worst-case conditions.

---

### Related Topics

**Related Topics**

- Event-triggered, self-triggered, and periodic event-triggered control (LMI-based analysis and tuning)
- Dynamic and learning-based triggering rules (reinforcement learning for communication policies)
- Control and scheduling co-design, elastic scheduling, and feedback scheduling
- Real-time scheduling theory (response-time analysis, reservation servers, mixed criticality)
- Weakly hard real-time systems and $(m,K)$-firm constraints
- Embedded MPC (explicit MPC, real-time iteration, code generation, worst-case execution time analysis)
- Quantized control and data-rate theorems
- Networked control over shared channels (TOD, MATI/MAD, wireless scheduling)
- Energy-aware control (DVFS, energy harvesting, intermittent computing)
- Sparse and hands-off control, minimum-attention control
- Stochastic network optimization and drift-plus-penalty methods
- Edge and cloud offloading for control, tail-latency management, and autoscaling
- Event-based state estimation and remote estimation under communication constraints
- Fixed-point controller implementation and word-length analysis
- Resource-aware security (denial-of-service resilience and resource exhaustion)
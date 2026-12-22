## Network Calculus and Latency Analysis


### Overview

**Network calculus** is a mathematical framework for computing deterministic, worst-case bounds on delay, backlog (buffer occupancy), and output traffic in packet networks. It models traffic with **arrival curves** and network elements with **service curves**. Both are functions of time. The bounds follow from algebra over these curves in the **min-plus** algebra, a dioid (semiring-like structure) where "addition" is minimum and "multiplication" is ordinary addition.

In Cyber-Physical Systems (CPS) and Industry 4.0, the framework answers a design question: *given the topology, the configured queuing and shaping mechanisms, and the declared traffic of every stream, what is the latest a frame can possibly arrive?* It is the analytical counterpart to the engineering mechanisms of Time-Sensitive Networking (TSN), the IEEE 802.1 family that adds time synchronization, scheduling, shaping, policing, and redundancy to Ethernet bridges. It also supports IETF Deterministic Networking (DetNet) bounded-latency models. [Unverified: confirm the current IETF RFC covering the DetNet bounded-latency model before citing it.]

**Latency analysis** is the broader discipline. It composes a budget of all delay sources, such as software, network, and actuation, and compares the sum with an application requirement. Network calculus supplies the network term of that budget.

**Guarantee versus statistics.** Network calculus bounds are *guarantees* under stated assumptions: traffic stays within its arrival curve, and each node provides at least its service curve. They are not averages or percentiles. Simulation and measurement can only observe a lower bound on the true worst case:

$$L_{observed,max} \;\le\; L_{true\ worst\ case} \;\le\; L_{network\ calculus\ bound}$$

### Anatomy of Latency

The one-way latency of a frame through a store-and-forward path decomposes into per-hop and end-station terms.

| Component | Expression | Typical magnitude | Nature |
| --- | --- | --- | --- |
| Serialization (transmission) | $t_{tx}=\frac{S\cdot 8}{R}$ | 12.3 µs for 1542 B at 1 Gb/s, 123 µs at 100 Mb/s | Deterministic |
| Propagation | $t_{prop}=\frac{d}{v}$, $v\approx 2\times10^{8}$ m/s (about 5 ns/m) | 0.5 µs per 100 m | Deterministic |
| Bridge processing (residence, excluding queuing) | Datasheet or measured bound | Roughly 1–10 µs, device-dependent [Unverified] | Bounded |
| Queuing and blocking | Computed by network calculus | From zero to many ms | Depends on load and scheduling |
| Gate waiting (scheduled windows) | Offset to next open window | Up to the cycle time | Schedule-defined |
| End-station software (stack, driver, OS scheduling) | Measured, real-time analysis | Microseconds to milliseconds | Platform-dependent |
| Clock synchronization error | $\epsilon$ | Tens to hundreds of ns | Affects scheduled traffic |

The worst-case latency of a path of $n$ hops is:

$$L_{max} = L_{app,tx} + L_{stack,tx} + \sum_{h=1}^{n}\left(t_{tx,h} + t_{prop,h} + t_{proc,h} + d_{queue,h}\right) + L_{stack,rx} + L_{app,rx}$$

**Key Points**

- Serialization, propagation, and processing are deterministic or datasheet-bounded. Queuing is the only term that depends on other traffic, and it is the term network calculus computes.
- Serialization is paid again at every store-and-forward hop. Cut-through forwarding avoids this, but bounds must then reflect the cut-through behavior of the specific device. [Unverified: cut-through latency models vary by vendor.]
- Averages hide the tail. A control loop fails on the one late frame, not on the mean.

### Min-Plus Algebra Refresher

All functions are **wide-sense increasing** and non-negative, with $f(t)=0$ for $t\le 0$. Time is continuous, and data is measured in bits.

**Min-plus convolution** combines two curves by taking the minimum over all ways to split the time interval:

$$(f \otimes g)(t) = \inf_{0\le s\le t}\left\{ f(s) + g(t-s) \right\}$$

**Min-plus deconvolution** measures the maximum "excess" of one curve over a shifted other curve:

$$(f \oslash g)(t) = \sup_{u\ge 0}\left\{ f(t+u) - g(u) \right\}$$

Useful properties:

- Convolution is commutative and associative, so a chain of servers can be collapsed into one.
- Convolution distributes over minimum: $f\otimes\min(g,h)=\min(f\otimes g, f\otimes h)$.
- For convex curves through the origin, convolution is a pointwise **merge of linear pieces sorted by slope**.

For rate-latency curves, the result is simple: the rate is the minimum of the rates and the latency is the sum of the latencies. This is the algebraic origin of the "pay bursts only once" principle covered below.

### Cumulative Curves and Arrival Curves

For a flow crossing a point in the network, the **cumulative arrival function** $A(t)$ is the number of bits that have arrived by time $t$. The **cumulative departure function** $D(t)$ is the number that have left the server by time $t$. At any time, the backlog is $A(t)-D(t)$, and the delay of a bit that arrives at $t$ is the time until $D$ reaches $A(t)$.

A flow has **arrival curve** $\alpha$ if, for every interval of length $\tau\ge 0$, the data arriving in that interval never exceeds $\alpha(\tau)$:

$$A(t) - A(s) \le \alpha(t-s) \quad \forall\, s\le t \qquad\Longleftrightarrow\qquad A \le A\otimes\alpha$$

#### Common Arrival Curves

| Model | Curve (for $t>0$) | Parameters | Typical source |
| --- | --- | --- | --- |
| Token bucket (affine) | $\alpha(t)=b+r\,t$ | Rate $r$, burst $b$ | Policers, AVB/ATS shaping |
| Periodic stream | $\alpha(t)=N\,L\left\lceil \frac{t}{I}\right\rceil$ | $N$ frames of size $L$ every interval $I$ | Cyclic control traffic |
| Periodic with jitter $J$ | $\alpha(t)=N\,L\left\lceil \frac{t+J}{I}\right\rceil$ | Adds release jitter $J$ | Stack and OS jitter |
| Link-limited token bucket | $\alpha(t)=\min\left(C\,t + L_{max},\; b + r\,t\right)$ | Link rate $C$, max frame $L_{max}$ | Output of a physical port |
| Staircase upper-bounded by token bucket | $b=N L\left(1+\frac{J}{I}\right),\; r=\frac{N L}{I}$ | Uses $\lceil x\rceil\le 1+x$ | Simplified analysis |

The staircase is the natural curve for a periodic stream, and the token bucket is a convenient upper bound. The bound is looser, but the algebra is much simpler.

#### Arrival Curves from TSN Stream Descriptions

IEEE 802.1Qcc stream requests carry a traffic specification with an **interval**, a **maximum number of frames per interval**, and a **maximum frame size**. These map directly to the periodic-stream curve above, after adding Ethernet overhead (preamble, MAC header, VLAN tag, FCS, inter-frame gap, typically 42 bytes) to each frame's payload.

**Per-stream filtering and policing** (IEEE 802.1Qci) uses flow meters with a committed information rate and committed burst size. These are token-bucket parameters, so a policer *enforces* the arrival curve that the analysis assumes. Without an enforcement mechanism, an arrival curve is a hope, not a guarantee.

### Service Curves

A server offers a **service curve** $\beta$ to a flow if its departures satisfy:

$$D \ge A\otimes\beta$$

A **strict service curve** is the stronger property that $\beta(t-s)$ is guaranteed as service during any *backlogged period* from $s$ to $t$. Strictness is required for some derivations, such as the residual service of a flow sharing a server.

#### Common Service Curves

| Model | Curve | Meaning |
| --- | --- | --- |
| Constant rate | $\beta(t)=R\,t$ | Ideal work-conserving link |
| Pure delay | $\delta_T(t)=\begin{cases}0 & t\le T\\ \infty & t>T\end{cases}$ | Fixed processing latency |
| Rate-latency | $\beta_{R,T}(t)=R\,(t-T)^{+}$ | Latency $T$, then rate $R$, where $(x)^+=\max(x,0)$ |
| Periodic gate (time-aware shaper) | See "Time-Aware Shaper" below | Open window $w$ per cycle $T_c$ |

**Rate-latency** is the workhorse of practical analysis. A non-preemptive link of rate $C$ that may be blocked by one maximum-size lower-priority frame $L_{low}$ and has a bridge residence time $t_{proc}$ is modeled as:

$$\beta(t) = C\,(t - T)^{+},\qquad T = \frac{L_{low,max}\cdot 8}{C} + t_{proc}$$

A **maximum service curve** $\bar\beta$ bounds how fast a server can serve. It tightens output bounds, because a link cannot emit a burst faster than its line rate.

### Fundamental Bounds

For a flow with arrival curve $\alpha$ crossing a server with service curve $\beta$, the following hold.

| Quantity | Definition | Bound |
| --- | --- | --- |
| Backlog | $A(t)-D(t)$ | $x\le v(\alpha,\beta)=\sup_{s\ge0}\{\alpha(s)-\beta(s)\}$ (maximum **vertical** deviation) |
| Delay | Time for a bit to be served | $d\le h(\alpha,\beta)=\sup_{s\ge 0}\inf\{\tau\ge 0:\alpha(s)\le\beta(s+\tau)\}$ (maximum **horizontal** deviation) |
| Output flow | Departures | $\alpha^{*}=\alpha\oslash\beta$ is an arrival curve of the output |

#### Closed Forms for Token Bucket and Rate-Latency

With $\alpha(t)=b+r\,t$, $\beta(t)=R\,(t-T)^+$, and the stability condition $r\le R$:

$$d_{max} = T + \frac{b}{R}$$



$$x_{max} = b + r\,T$$



$$\alpha^{*}(t) = b + r\,T + r\,t$$

**Derivation sketch.** The horizontal gap is largest at $s\to0^+$, where $\alpha=b$. The service curve first reaches height $b$ at time $T+b/R$. For $s>0$ the gap shrinks by $s(1-r/R)$. The vertical gap is largest at $s=T$, where the service curve starts rising, and equals $b+rT$. The output curve gains the extra burst $rT$ that accumulates while the server is "silent" during its latency $T$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" role="img">
<rect width="700" height="400" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Delay, Backlog, and Output Bounds from Arrival and Service Curves (svg_diagram)</text>
<line x1="80" y1="320" x2="640" y2="320" stroke="#111111" stroke-width="1.5" />
<line x1="80" y1="320" x2="80" y2="50" stroke="#111111" stroke-width="1.5" />
<text x="640" y="340" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">time t</text>
<text x="36" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 36 130)">data (bits)</text>
<rect x="95" y="48" width="310" height="64" fill="#f3f4f6" stroke="#9ca3af" />
<text x="105" y="66" font-family="sans-serif" font-size="12" fill="#111111">D = T + b/R (horizontal deviation: delay bound)</text>
<text x="105" y="84" font-family="sans-serif" font-size="12" fill="#111111">B = b + r·T (vertical deviation at t = T: backlog bound)</text>
<text x="105" y="102" font-family="sans-serif" font-size="12" fill="#111111">α*(t) = b + r·T + r·t (output arrival curve)</text>
<line x1="80" y1="250" x2="600" y2="146" stroke="#1d4ed8" stroke-width="2.5" />
<line x1="80" y1="232" x2="600" y2="128" stroke="#7c3aed" stroke-width="2" stroke-dasharray="6 4" />
<polyline points="80,320 170,320 600,105" fill="none" stroke="#15803d" stroke-width="2.5" />
<line x1="310" y1="250" x2="310" y2="320" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="250" x2="308" y2="250" stroke="#b91c1c" stroke-width="2" marker-end="url(#ncArrow)" />
<line x1="170" y1="318" x2="170" y2="234" stroke="#b91c1c" stroke-width="2" marker-end="url(#ncArrow)" />
<text x="200" y="244" font-family="sans-serif" font-size="12" font-weight="bold" fill="#b91c1c">D</text>
<text x="178" y="292" font-family="sans-serif" font-size="12" font-weight="bold" fill="#b91c1c">B</text>
<text x="72" y="254" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">b</text>
<text x="72" y="236" text-anchor="end" font-family="sans-serif" font-size="11" fill="#7c3aed">b+rT</text>
<text x="80" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0</text>
<text x="170" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">T</text>
<text x="310" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">T + b/R</text>
<text x="608" y="108" font-family="sans-serif" font-size="12" fill="#15803d">β(t)</text>
<text x="608" y="131" font-family="sans-serif" font-size="12" fill="#7c3aed">α*(t)</text>
<text x="608" y="150" font-family="sans-serif" font-size="12" fill="#1d4ed8">α(t)</text>
<text x="350" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">blue: arrival curve α(t) = b + r·t (token bucket); green: rate-latency service curve β(t) = R·(t − T)⁺</text>
<text x="350" y="380" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">purple dashed: output arrival curve α*(t); red arrows: delay bound D and backlog bound B (requires r ≤ R)</text>
</svg>

**Key Points**

- The delay bound is the horizontal distance between the curves. The buffer bound is the vertical distance. Both are read off the same picture.
- Stability ($r\le R$ at every server, summed over all flows sharing it) is a precondition. If the sustained load reaches the service rate, the bounds diverge.
- The burst $b$ dominates the delay at moderate utilization. Reducing bursts is often more effective than adding bandwidth.

### Concatenation and Pay Bursts Only Once

For a path of servers with service curves $\beta_1,\dots,\beta_n$, the path as a whole offers:

$$\beta_{e2e}=\beta_1\otimes\beta_2\otimes\cdots\otimes\beta_n$$

For rate-latency servers $(R_i,T_i)$ this is again rate-latency:

$$R_{e2e}=\min_i R_i,\qquad T_{e2e}=\sum_{i=1}^{n}T_i$$

The end-to-end delay bound for a token-bucket flow is then:

$$d_{e2e}=\sum_{i=1}^{n}T_i+\frac{b}{\min_i R_i}$$

The burst term $b/R$ appears **once**, not once per hop. This is the *pay bursts only once* effect.

Analyzing hop by hop and summing is looser. Each hop's delay bound includes $b_i/R$ again, and the burst also grows at every hop by $r\,T_i$ (from the output curve $\alpha^*$), so the per-hop sum charges the same burst repeatedly. The more hops, the larger the gap.

Concatenation applies cleanly to an *aggregate* that enters the path together and leaves together. If flows join or leave at intermediate hops, the aggregate changes along the path, and the analysis methods described later are needed.

### Multiplexing and Residual Service

Real servers are shared. The **residual service curve** is what remains for a flow of interest after other traffic is accounted for.

#### Blind (Arbitrary) Multiplexing

If nothing is known about the scheduling among flows, a strict service curve $\beta$ shared with cross traffic $\alpha_2$ leaves the flow of interest with:

$$\beta_1(t)=\left[\beta(t)-\alpha_2(t)\right]^{+}$$

For $\beta=R\,(t-T)^+$ and $\alpha_2=b_2+r_2\,t$ with $r_2<R$:

$$\beta_1(t) = (R-r_2)\left(t-T'\right)^{+},\qquad T'=\frac{b_2+R\,T}{R-r_2}$$

The residual rate is the leftover rate $R-r_2$, and the cross-traffic burst becomes extra latency. The latency grows as $1/(R-r_2)$, which grows without bound as the link approaches full utilization.

#### FIFO Multiplexing

If the server is known to be **FIFO** (first-in-first-out), the aggregate bound applies to every flow in it:

$$d_{FIFO}=T+\frac{b_1+b_2}{R}$$

This is generally tighter than blind multiplexing, because it uses the scheduling knowledge. A family of residual curves parameterized by a delay variable $\theta\ge 0$ yields the same FIFO result and is the basis of tighter per-flow bounds when flows have different path structures.

#### Strict Priority

With **strict priority** scheduling, a higher-priority class is always served first. Each class has its own service curve:

- **Highest-priority class:** rate-latency with $R=C$ and latency $T$ equal to the blocking time of one maximum-size lower-priority frame (non-preemptive link) plus processing time.
- **Lower-priority class:** the residual after the higher-priority class, $\beta_L(t)=\left[C\,t-\alpha_H(t)\right]^{+}$, which is the blind-multiplexing form.

#### Rate-Proportional Schedulers

For a generalized processor sharing (GPS) or weighted fair queuing (WFQ) scheduler with weights $\phi_i$, flow $i$ is guaranteed the rate $R_i=\frac{\phi_i}{\sum_j \phi_j}\,C$ whenever it is backlogged. Packet-level variants add a latency of the order of one maximum frame time. [Unverified: the exact latency term depends on the WFQ variant.]

### Shapers and Regulators

A **greedy shaper** with shaping curve $\sigma$ (sub-additive, $\sigma(0)=0$) delays traffic just enough that its output conforms to $\sigma$. Its output satisfies $D = A\otimes\sigma$.

Important results from the theory:

- Shaping a flow to an arrival curve that it already satisfies never increases its worst-case end-to-end delay bound. The shaper adds delay locally but removes burstiness downstream ("re-shaping is for free" in the end-to-end sense).
- The shaper buffer is bounded by $v(\alpha,\sigma)$ and the shaper delay by $h(\alpha,\sigma)$.
- Shaping to a smaller burst reduces downstream interference for *other* flows, which is why shapers are a design tool for protecting lower-priority traffic.

An **interleaved regulator** (IR) is the per-flow reshaping element used in IEEE 802.1Qcr asynchronous traffic shaping (ATS). Flows from one input port to one output queue share a single FIFO queue, and a regulator releases only the head-of-line frame when it conforms to its flow's token-bucket parameters. The theory shows that, under FIFO assumptions at the preceding hop, an interleaved regulator that reshapes each flow to its original arrival curve does not increase the worst-case delay bound of the system. It also breaks cyclic dependencies by restoring burst bounds. [Unverified: the precise conditions are in the original regulator theory publications and should be checked before relying on them for a given product.]

### Packetization and Store-and-Forward

The fluid model assumes bits flow continuously. Real Ethernet bridges are packet-based and, in the usual case, store-and-forward: a frame cannot be forwarded until it is fully received. Two corrections follow.

1. **Packetizer at the output.** A node followed by a packetizer offers a service curve $\left[\beta-l_{max}\right]^{+}$, where $l_{max}$ is the maximum packet length (in bits) of the flow aggregate. For a rate-latency server this is equivalent to adding $l_{max}/R$ to the latency:

$$\beta_{R,T}\;\to\;\beta_{R,\,T+l_{max}/R}$$

2. **Output curve.** The output arrival curve of a packetized flow gains up to one maximum packet: $\alpha^{*}_{pkt}=\alpha\oslash\beta+l_{max}$.

Omitting these terms yields bounds that are slightly optimistic for packet networks. Tool implementations usually include them.

### Modeling TSN Mechanisms

| Mechanism | Standard | Typical service-curve model | Notes |
| --- | --- | --- | --- |
| Strict priority | IEEE 802.1Q | Rate-latency per class; latency includes blocking by one lower-priority frame | Residual curves for lower classes |
| Credit-based shaper (CBS) | IEEE 802.1Qav | Rate-latency with rate equal to the idle slope | Latency depends on higher-priority bursts and blocking [Inference] |
| Time-aware shaper (TAS) | IEEE 802.1Qbv | Periodic gate: rate-latency lower bound $R=C\,w/T_c$, $T=T_c-w$ | Exact analysis uses the gate schedule |
| Frame preemption | IEEE 802.1Qbu, 802.3br | Reduces blocking from a full frame to about one fragment | Reclaims guard-band time |
| Cyclic queuing and forwarding (CQF) | IEEE 802.1Qch | Closed-form bounds in cycle multiples | No per-flow schedule |
| Asynchronous traffic shaping (ATS) | IEEE 802.1Qcr | Interleaved regulators plus FIFO or priority queues | Per-flow regulation, no time synchronization required |
| Per-stream filtering and policing | IEEE 802.1Qci | Enforces token-bucket arrival curves | Makes arrival assumptions trustworthy |
| Frame replication and elimination (FRER) | IEEE 802.1CB | Delay bound is that of the surviving paths | Replication also adds load |

#### Time-Aware Shaper

A queue whose gate is open for a window $w$ in every cycle $T_c$ on a link of rate $C$ receives at least the following service in any interval of length $t$:

$$\left\lfloor \frac{t}{T_c}\right\rfloor w+\max\left(0,\;\left(t \bmod T_c\right)-\left(T_c-w\right)\right)\quad\text{of open time}$$

A convenient rate-latency lower bound on this staircase is:

$$\beta(t)=\frac{C\,w}{T_c}\left(t-\left(T_c-w\right)\right)^{+}$$

It is conservative, touching the exact curve at the end of each full window. Two refinements matter in practice.

- **Guard bands.** If a frame must fit entirely in the window, the usable window shrinks by up to one maximum frame time unless preemption is used.
- **Synchronization error.** With a clock error bound $\epsilon$, a conservative effective window is $w-2\epsilon$. [Inference: this is an engineering margin, and the exact treatment depends on how adjacent devices' schedules are aligned.]

For **scheduled traffic with a network-wide computed schedule**, the end-to-end latency is determined by the schedule offsets directly and is typically a few frame times plus offsets. Network calculus is then used mainly for the *unscheduled* classes (audio/video, best effort, and acyclic control), whose service is the residual left by gate closures and scheduled windows.

#### Cyclic Queuing and Forwarding

CQF alternates two queues per bridge each cycle $T_{cyc}$. One queue receives while the other transmits. For a path of $h$ hops with per-hop processing and propagation delay in $[D_{min},D_{max}]$:

$$(h-1)\,T_{cyc}+D_{min}\;\le\;L\;\le\;(h+1)\,T_{cyc}+D_{max}$$

The jitter is therefore bounded by about $2\,T_{cyc}$. The cycle must be long enough to carry all frames scheduled for that cycle. The hop-counting convention follows IEEE 802.1Qch. [Unverified: verify the exact convention in the standard.]

#### Frame Preemption

Preemption lets an express frame interrupt a preemptable frame at a fragment boundary. The blocking term for the highest class falls from $L_{max}\cdot 8/C$ to roughly the time of one minimum-size fragment plus overhead. [Unverified: on the order of 1 µs at 1 Gb/s and 10 µs at 100 Mb/s, depending on fragment size rules and implementation.]

#### Credit-Based Shaper

For an AVB-style class with idle slope $I$ on a link of rate $C$, the guaranteed rate is $I$. A first-order latency estimate collects the blocking by one lower-priority maximum frame and the burst of higher-priority classes:

$$T_{CBS}\approx\frac{b_{H}+l_{L,max}}{C-r_{H}}$$

[Inference: this is a simplified estimate. Published analyses add credit-related terms, and tools should be used for sign-off.]

#### Redundancy (FRER)

With frame replication over two disjoint paths and elimination at the receiver, the delivered latency is that of the first-arriving copy. For a design that must survive a single path failure, the guaranteed bound is the *maximum* of the two per-path bounds. The bound for the fault-free case is the *minimum*. Reordering and recovery buffers add their own terms. Replication doubles the load on both paths, which must be included as traffic in the analysis of every shared link.

### Analysis Algorithms for Networks

When flows share multiple servers, simply concatenating curves is not enough. Several algorithm families exist.

| Method | Idea | Strength | Weakness |
| --- | --- | --- | --- |
| **TFA** (total flow analysis) | Analyze each server with the aggregate of all flows, propagate output arrival curves | Simple, scales well | Bursts accumulate, so bounds can be loose |
| **SFA** (separated flow analysis) | Compute a per-flow residual service curve at each server, concatenate along the flow's path | Pays the flow's own burst once | Pays cross-traffic bursts at each server |
| **PMOO** (pay multiplexing only once) | Concatenate servers first, then remove cross traffic | Tighter for long paths | More complex, limited topologies |
| **LP-based analysis** | Formulate bounds as a linear program over all flows and servers | Tightest bounds among the family | Costly for large networks |
| **Exact analysis** (for example via MILP) | Search for the true worst case | Reference for validation | Intractable for realistic networks [Unverified] |

#### Feed-Forward versus Cyclic Dependencies

A network is **feed-forward** if flows never create circular dependencies between servers. Then servers can be analyzed in a topological order. Rings, bidirectional flows over shared queues, and FRER loops can create **cyclic dependencies**, where the arrival curve at one server depends on the output of a server that itself depends on the first. Approaches include:

- **Fixed-point iteration** of burst bounds. Convergence and validity of the result need care and depend on utilization.
- **Time-stopping** arguments from the original theory.
- **Regulators**, such as interleaved regulators or per-flow shapers, which reshape traffic to known curves and cut the dependency cycle.

Ring topologies are common in industrial plants, so cyclic analysis is not a theoretical corner case.

```mermaid
flowchart TD
    A["Need a guaranteed latency bound"] --> B{"Feed-forward network without cyclic dependencies?"}
    B -->|"Yes"| C{"Tight bounds required, network small to medium?"}
    C -->|"Yes"| D["LP-based analysis or PMOO"]
    C -->|"No, fast screening"| E["TFA or SFA"]
    B -->|"No, rings or FRER loops"| F{"Regulators or shapers can cut the cycles?"}
    F -->|"Yes"| G["Analyze as feed-forward with regulators in place"]
    F -->|"No"| H["Fixed-point iteration or time-stopping method"]
    D --> I["Compare bound with deadline"]
    E --> I
    G --> I
    H --> I
    I --> J{"Bound below deadline with margin?"}
    J -->|"Yes"| K["Accept configuration, validate by measurement"]
    J -->|"No"| L["Reduce bursts, change priorities or schedule, add bandwidth, reroute"]
    L --> A
```

#### Tooling

Research and commercial tools implement these methods, for example DiscoDNC, the Real-Time Calculus Toolbox, xTFA, and RTaW-Pegase. [Unverified: capabilities, supported TSN mechanisms, and licensing differ and change between releases.] Such tools typically accept a topology, a flow list with arrival curves, and a per-port scheduler model, and return delay and backlog bounds per flow.

### Real-Time Calculus

**Real-Time Calculus (RTC)** is a closely related framework, developed for embedded and distributed real-time systems. It uses *pairs* of curves: an upper arrival curve $\alpha^{u}$ and lower arrival curve $\alpha^{l}$ for events, and upper and lower service curves $\beta^{u}$ and $\beta^{l}$ for resources. The delay and backlog bounds use the upper arrival and lower service curves:

$$d\le\sup_{s\ge0}\inf\{\tau\ge 0:\alpha^{u}(s)\le\beta^{l}(s+\tau)\},\qquad x\le\sup_{s\ge0}\{\alpha^{u}(s)-\beta^{l}(s)\}$$

RTC models processing components that consume resources, so it also fits CPU scheduling and bus arbitration. This makes it suitable for end-to-end analysis across network, processing, and sensor-actuator elements in one model.

### Alternatives and Validation

| Technique | Output | Role |
| --- | --- | --- |
| Network calculus | Proven upper bound | Admission control, design sign-off |
| Trajectory or holistic analysis | Upper bound with different modeling assumptions | Cross-check on bounds |
| Model checking (timed automata, for example UPPAAL) | Exact worst case for small models | Reference for validation, limited scale |
| Simulation (for example OMNeT++ with TSN models) | Observed distribution | Exploration, lower bound on worst case |
| Measurement (hardware-timestamped captures) | Observed latency of the real system | Validation of model assumptions |

Bounds can be pessimistic for several reasons: loose arrival curves, aggregation, burst accumulation, and worst-case alignment of events that rarely coincide. Use the sandwich relation as a sanity check. A measured value *above* the bound means the model is wrong. A measured value far below the bound means the bound is pessimistic or the stress scenario was not reached. Stress tests should deliberately align bursts across flows.

### End-to-End Budget and Control Performance

#### Budget Composition

A control-loop budget stacks the network bound with host and application terms:

$$\tau_{loop}=\tau_{sense}+\tau_{app,c}+\tau_{net,up}+\tau_{ctrl}+\tau_{net,down}+\tau_{app,a}+\tau_{act}$$

Each term needs a *worst-case* value. A common mistake is to use a network worst case and a software average.

#### Delay and Stability

A pure delay $\tau$ in a feedback loop adds phase lag. At the gain-crossover angular frequency $\omega_c$, the phase margin loss is:

$$\Delta\varphi=\omega_c\,\tau\quad\text{(radians)}$$

**Example**

A servo loop has a crossover frequency of 200 Hz, so $\omega_c=2\pi\cdot200\approx1257$ rad/s. A worst-case loop delay of 500 µs costs $1257\times0.0005=0.628$ rad, about 36°. If the design phase margin was 60°, only about 24° remains. The network's delay *variation* is also relevant, since the controller either uses the worst case in its design or compensates with timestamped sampling.

**Key Points**

- Derive the delay budget from the control requirement (phase margin, deadline, watchdog), then check that the analytical bound fits with margin.
- A watchdog or supervision timeout is a *time-out on the worst case*: set it from the proven bound plus the application's tolerance for missed cycles.

### Worked Example and Implementation

**Example**

Four hops of 100 Mb/s links carry an aggregate of 11 periodic streams. Each stream sends one 300 B frame (wire size, including overhead) every 1 ms. All 11 streams enter at the first hop and follow the same path, in the highest strict-priority class.

- Aggregate: $b=11\times2400=26{,}400$ bits, $r=26.4$ Mb/s.
- Per hop: the class may be blocked by one 1542 B lower-priority frame, which takes 123.36 µs. Bridge processing adds 5 µs, so $T=128.36$ µs and $R=100$ Mb/s.
- A second scenario shares one server with cross traffic. The server is rate-latency with $R=100$ Mb/s, $T=10$ µs. The flow of interest has $r_1=20$ Mb/s, $b_1=12{,}000$ bits, and the cross traffic has $r_2=30$ Mb/s, $b_2=12{,}000$ bits.
- A third scenario puts a flow behind a time-aware gate, open 200 µs per 1000 µs cycle on a 1 Gb/s link, with an 8000-bit burst.

```python
import math
from dataclasses import dataclass

@dataclass
class TokenBucket:          # alpha(t) = b + r*t  (t > 0)
    r: float                # sustained rate, bit/s
    b: float                # burst, bit

@dataclass
class RateLatency:          # beta(t) = R*(t - T)^+
    R: float                # service rate, bit/s
    T: float                # latency, s

def delay_bound(a, s):
    assert a.r <= s.R, "unstable: sustained rate exceeds service rate"
    return s.T + a.b / s.R

def backlog_bound(a, s):
    return a.b + a.r * s.T

def output_curve(a, s):
    return TokenBucket(a.r, a.b + a.r * s.T)

def concatenate(servers):
    return RateLatency(min(s.R for s in servers), sum(s.T for s in servers))

def residual_blind(s, cross):
    assert cross.r < s.R
    R = s.R - cross.r
    return RateLatency(R, (cross.b + s.R * s.T) / R)

def packetize(s, l_max_bits):
    """Packetizer after a node: beta -> [beta - l_max]^+, i.e. T grows by l_max/R."""
    return RateLatency(s.R, s.T + l_max_bits / s.R)

def tas_service(link_rate, window, cycle):
    """Conservative rate-latency lower bound for a periodic gate."""
    return RateLatency(link_rate * window / cycle, cycle - window)

def phase_loss_deg(f_cross_hz, delay_s):
    return math.degrees(2 * math.pi * f_cross_hz * delay_s)

# Scenario 1: aggregate through 4 hops, strict priority, highest class
C = 100e6
L_FRAME = 300 * 8                      # bit, wire size
agg = TokenBucket(r=11 * L_FRAME / 1e-3, b=11 * L_FRAME)
hop = RateLatency(R=C, T=1542 * 8 / C + 5e-6)
HOPS = 4

a, per_hop_sum = agg, 0.0
for h in range(1, HOPS + 1):
    d = delay_bound(a, hop)
    per_hop_sum += d
    a = output_curve(a, hop)
    print(f"hop {h}: {d * 1e6:.2f} us")

e2e = concatenate([hop] * HOPS)
e2e_pkt = concatenate([packetize(hop, L_FRAME)] * HOPS)
print(f"Per-hop sum:            {per_hop_sum * 1e6:.2f} us")
print(f"Concatenated:            {delay_bound(agg, e2e) * 1e6:.2f} us")
print(f"Concatenated+packetizer: {delay_bound(agg, e2e_pkt) * 1e6:.2f} us")
print(f"Backlog bound (e2e):    {backlog_bound(agg, e2e) / 8:.0f} B")

# Scenario 2: shared server, blind versus FIFO
srv = RateLatency(R=100e6, T=10e-6)
cross = TokenBucket(r=30e6, b=12000)
flow = TokenBucket(r=20e6, b=12000)
res = residual_blind(srv, cross)
print(f"Residual (blind): R={res.R / 1e6:.1f} Mb/s, T={res.T * 1e6:.2f} us, "
      f"delay {delay_bound(flow, res) * 1e6:.2f} us")
fifo = TokenBucket(flow.r + cross.r, flow.b + cross.b)
print(f"FIFO aggregate delay:  {delay_bound(fifo, srv) * 1e6:.2f} us")

# Scenario 3: time-aware gate, 200 us open per 1000 us cycle on 1 Gb/s
gate = tas_service(1e9, 200e-6, 1e-3)
burst = TokenBucket(r=8e6, b=8000)
exact = (1e-3 - 200e-6) + burst.b / 1e9
print(f"TAS: rate-latency {delay_bound(burst, gate) * 1e6:.2f} us, "
      f"exact {exact * 1e6:.2f} us")

# Control-loop phase loss
print(f"Phase loss: {phase_loss_deg(200, 500e-6):.1f} deg")
```

**Output**

```text
hop 1: 392.36 us
hop 2: 426.25 us
hop 3: 460.13 us
hop 4: 494.02 us
Per-hop sum:            1772.76 us
Concatenated:            777.44 us
Concatenated+packetizer: 873.44 us
Backlog bound (e2e):    4994 B
Residual (blind): R=70.0 Mb/s, T=185.71 us, delay 357.14 us
FIFO aggregate delay:  250.00 us
TAS: rate-latency 840.00 us, exact 808.00 us
Phase loss: 36.0 deg
```

**Interpretation**

- **Concatenation versus per-hop sum:** 777 µs versus 1773 µs for the same flow set. The per-hop method charges the 264 µs burst term four times and lets the burst grow at each hop. Adding the packetizer term raises the concatenated bound to 873 µs, which is the safer figure for a packet network.
- **Blind versus FIFO:** with no scheduling knowledge, the cross-traffic burst becomes 185.71 µs of latency and the bound is 357 µs. Knowing the server is FIFO gives 250 µs, which shows how modeling the actual scheduler tightens the bound.
- **Gate-based service:** the rate-latency approximation (840 µs) is conservative against the exact staircase result (808 µs). The dominant term is the 800 µs gate-closed interval, which is why unscheduled traffic behind gates sees latency of the order of the cycle time.

### Workflow for Latency Sign-Off

```mermaid
flowchart LR
    A["Inputs: topology, flows, traffic specs, device datasheets"] --> B["Model: arrival curves per flow, service curves per port"]
    B --> C["Add packetizer, processing, propagation, sync error terms"]
    C --> D["Compute residual service, propagate curves along paths"]
    D --> E["Delay and backlog bounds per flow"]
    E --> F{"Deadline met with margin?"}
    F -->|"Yes"| G["Configure bridges: queues, gates, policers, shapers"]
    F -->|"No"| H["Adjust bursts, priorities, schedule, routes, link speed"]
    H --> B
    G --> I["Validate: hardware-timestamped measurement under stress"]
    I --> J["Monitor: policer counters, queue occupancy, clock offset"]
```

### Design Guidelines and Pitfalls

| Concern | Guideline |
| --- | --- |
| Arrival curves must be true | Enforce them with per-stream policing. An unpoliced talker invalidates every other flow's guarantee |
| Include every delay term | Add serialization, propagation, processing, packetizer, and synchronization error. Omitting the packetizer term makes bounds optimistic |
| Model the real scheduler | Using FIFO, strict priority, or rate-proportional models instead of blind multiplexing tightens bounds |
| Utilization | Latency grows roughly as $1/(R-r)$. Keep headroom in the highest-load links |
| Burst control | Reduce burst sizes at the source, for example by spreading frames across the cycle. This lowers every downstream bound |
| Aggregation | Aggregate analysis is simple but loose. Use per-flow methods when bounds are near the deadline |
| Cyclic topologies | Rings and replicated streams may form cyclic dependencies. Use regulators or an analysis method that handles cycles |
| Redundancy | Replication adds load on every path. Include the duplicate traffic in the analysis of shared links |
| Software terms | Measure and bound end-station jitter separately, for example with a real-time kernel and isolated CPUs |
| Validation | Compare bounds with stress measurements. A measurement above the bound indicates a model error |
| Margin | Keep a margin between bound and requirement, since configuration errors and component tolerances are not modeled |
| Re-analysis | Repeat the analysis whenever a flow is added, a link speed changes, or a device is replaced |

**Key Points**

- Network calculus models traffic with arrival curves and servers with service curves. The delay bound is the horizontal deviation, the backlog bound is the vertical deviation, and the output curve is $\alpha\oslash\beta$.
- For a token-bucket flow through a rate-latency server, $d_{max}=T+b/R$, $x_{max}=b+rT$, and the output burst grows by $rT$.
- Concatenation of rate-latency servers sums the latencies and keeps the minimum rate, so the burst is paid only once. Per-hop summation is looser.
- Residual service curves handle sharing. FIFO and priority knowledge yields tighter bounds than blind multiplexing.
- TSN mechanisms map to service curves: strict priority and CBS to rate-latency, TAS to periodic gates, CQF to closed-form cycle bounds, and ATS to interleaved regulators.
- Bounds are guarantees only while their assumptions hold. Policing, synchronization monitoring, and measurement-based validation are part of the analysis, not optional extras.

**Conclusion**

Network calculus turns the question "how late can a frame be?" into algebra over traffic and service curves, yielding bounds that hold for every admissible traffic pattern rather than for the patterns that were simulated. Combined with an accurate model of the TSN or DetNet mechanisms, it supports admission control, configuration sign-off, and delay budgeting for control loops. Its results are only as trustworthy as its inputs: arrival curves must be enforced, service curves must reflect real device behavior including packetization and blocking, and end-station software must be bounded too. Practical latency analysis therefore pairs analytical bounds with stress-test measurements and ongoing monitoring.

**Related Topics**

- Min-plus algebra: sub-additive closure, convex and concave curves
- Arrival-curve extraction from traces and measurement-based curve estimation
- Interleaved regulators and IEEE 802.1Qcr asynchronous traffic shaping theory
- Credit-based shaper analysis for AVB classes
- IEEE 802.1Qbv schedule synthesis and gate control list verification
- Cyclic dependencies and stability in TSN ring topologies
- DetNet bounded-latency models and queuing mechanism analysis
- Real-Time Calculus for compositional CPS performance analysis
- Stochastic network calculus and probabilistic delay bounds
- Worst-case execution time analysis for end-station software
- Control-theoretic design under network-induced delay and jitter
- OMNeT++ TSN simulation models and validation methodology
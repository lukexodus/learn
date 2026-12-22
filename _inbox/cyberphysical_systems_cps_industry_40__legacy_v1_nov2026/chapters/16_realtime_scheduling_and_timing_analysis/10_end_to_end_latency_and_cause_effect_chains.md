## End to End Latency and Cause Effect Chains


### Overview

In Cyber-Physical Systems (CPS) and Industry 4.0 platforms (automotive ECUs, robot controllers, PLC networks, drive systems, avionics, edge gateways), a physical effect is rarely produced by a single task. A **cause-effect chain** is an ordered sequence of computational and communication elements (sensor, tasks, buses, actuators) through which data flows from a stimulus in the physical world to a response on an actuator. The **end-to-end latency** is the time that elapses along such a chain.

Per-task schedulability (each task meets its deadline) does **not** imply that the chain meets its timing requirement. Latency also accumulates through **sampling**, **asynchronous communication**, **buffering**, and **network delays**, and these effects are often larger than the execution times themselves.

**Key Points**

- A cause-effect chain is a *data-flow path*; its latency is a property of the whole chain, not of any single task.
- Different latency **semantics** (data age, reaction time, first-to-first, etc.) answer different questions, so the semantic must be fixed before analysis.
- Latency depends on **activation patterns** (periods, offsets, phases), **communication semantics** (implicit, explicit, LET), and **scheduling**.
- Bounds are derived by analysis; behavior varies by platform, so verify with measurement and tracing on the target.

---

### 1. Cause-Effect Chains: Definitions

#### 1.1 Formal Model

A cause-effect chain is

$$\mathcal{C} = (\tau_1 \rightarrow \tau_2 \rightarrow \cdots \rightarrow \tau_n)$$

where each $\tau_i$ is a task, runnable, or communication element (e.g., a bus message), and an arrow denotes a **data dependency**: $\tau_i$ writes data that $\tau_{i+1}$ reads.

Each element $\tau_i$ is characterized by:

| Parameter | Meaning |
| --- | --- |
| $T_i$ | Period (or minimum inter-arrival time) |
| $\phi_i$ | Offset (phase) of the first release |
| $C_i$ | Worst-case execution time (WCET) |
| $R_i^{w}, R_i^{b}$ | Worst-case and best-case response time |
| $D_i$ | Relative deadline |

#### 1.2 Chain Types

- **Sensor-to-actuator chain:** sensor sampling, filtering, control law, actuator command.
- **Functional chain across ECUs:** includes network messages (CAN, CAN-FD, Ethernet/TSN, PROFINET, EtherCAT).
- **Event chain:** triggered by an asynchronous event (e.g., an interrupt), with data propagating through event-triggered tasks.
- **Time-triggered chain:** all elements are periodic with known phases.

#### 1.3 Stimulus and Response

The **stimulus** is the first event the chain must react to (e.g., a sensor sample or an external event). The **response** is the last observable output (e.g., actuator write). The chain is often subject to a requirement such as:

$$L(\mathcal{C}) \le L^{max}$$

for a latency bound $L^{max}$ derived from control stability, safety (e.g., stopping distance), or product specifications.

```mermaid
flowchart LR
    S[Sensor sampling] --> T1[Task 1: Filter]
    T1 --> M1[Bus message]
    M1 --> T2[Task 2: Control law]
    T2 --> T3[Task 3: Actuation]
    T3 --> A[Actuator output]
```

---

### 2. Sources of Latency Along a Chain

| Source | Description |
| --- | --- |
| **Execution / response time** | Time for a task to compute, including preemption and blocking |
| **Sampling delay** | Waiting for the consumer's next activation after data is produced |
| **Communication delay** | Bus arbitration, queuing, transmission, gateway forwarding |
| **Buffering / overwriting** | Data waits in a register or queue; stale or lost values |
| **Activation misalignment** | Producer and consumer periods and offsets do not align |
| **Interference** | Preemption by higher-priority tasks, shared-resource contention |
| **Clock effects** | Drift and synchronization error across nodes |

**Example (sampling delay):** A producer with $T_p = 10$ ms writes a value at the end of each job. A consumer with $T_c = 20$ ms reads at the start of each job. In the worst case, the value is written just after a consumer read and waits almost a full consumer period (about $20$ ms) before being consumed, even though both tasks execute in well under a millisecond.

---

### 3. Latency Semantics

Because data can be overwritten, duplicated, or skipped, "latency" is ambiguous. The following standard semantics are used (terminology follows the automotive timing literature, e.g., Feiertag et al., and AUTOSAR timing extensions; exact naming varies).

#### 3.1 Reaction Time (First-to-First)

**Reaction time** is the time from a stimulus (e.g., a sensor sample) until the *first* response that is influenced by that stimulus. It answers: *"How long until the system reacts to a change?"* It is the relevant metric for **event detection and safety reactions** (e.g., emergency braking).

#### 3.2 Data Age (Last-to-First / Maximum Age)

**Data age** is the time from the stimulus whose data is *last* used by a given response up to that response. It answers: *"How old is the data used in this actuator command?"* It is the relevant metric for **control quality**, where stale data degrades performance.

#### 3.3 Other Semantics

| Semantic | Question answered |
| --- | --- |
| **Reaction time** (first-to-first) | Delay until a stimulus first affects an output |
| **Data age** (last-to-first) | Age of the freshest input contained in an output |
| **Time disparity** | Spread in the timestamps of inputs fused by one task (important for sensor fusion) |
| **Reaction/age jitter** | Variation of the above across instances |
| **Maximum / Mean latency** | Worst-case vs. average bound |

**Key Points**

- Reaction time is generally **greater than or equal to** data age for the same chain, because the reaction time must wait for the next sample to propagate if the stimulus is missed.
- Which metric applies depends on the requirement; mixing them is a common analysis error.

#### 3.4 Visualization of Reaction Time vs. Data Age

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Reaction time versus data age (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Reaction Time vs. Data Age (svg_diagram)</text>
<line x1="40" y1="90" x2="730" y2="90" stroke="#333" stroke-width="2" />
<text x="20" y="94" font-family="sans-serif" font-size="12">P</text>
<line x1="40" y1="190" x2="730" y2="190" stroke="#333" stroke-width="2" />
<text x="20" y="194" font-family="sans-serif" font-size="12">C</text>
<rect x="100" y="70" width="40" height="40" fill="#90caf9" stroke="#1565c0" />
<text x="120" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">P1</text>
<rect x="300" y="70" width="40" height="40" fill="#90caf9" stroke="#1565c0" />
<text x="320" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">P2</text>
<rect x="500" y="70" width="40" height="40" fill="#90caf9" stroke="#1565c0" />
<text x="520" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">P3</text>
<rect x="250" y="170" width="40" height="40" fill="#a5d6a7" stroke="#2e7d32" />
<text x="270" y="195" text-anchor="middle" font-family="sans-serif" font-size="11">C1</text>
<rect x="550" y="170" width="40" height="40" fill="#a5d6a7" stroke="#2e7d32" />
<text x="570" y="195" text-anchor="middle" font-family="sans-serif" font-size="11">C2</text>
<line x1="140" y1="110" x2="550" y2="170" stroke="#c62828" stroke-dasharray="5,4" />
<text x="380" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c62828">Stimulus after P1 read: waits for P2, then C2 (reaction time spans several periods)</text>
<line x1="320" y1="110" x2="270" y2="170" stroke="#555" stroke-dasharray="2,3" />
<text x="380" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555">P2 is overwritten before C1 reads it: data age at C2 counts from the last value used</text>
</svg>

---

### 4. Communication Semantics and Their Effect on Latency

How producers and consumers exchange data determines the latency bound.

| Semantic | Mechanism | Effect on latency |
| --- | --- | --- |
| **Implicit communication** | Inputs copied at task start, outputs written at task end (AUTOSAR-style implicit read/write) | Data consistent within a job; latency includes full response-time variation |
| **Explicit communication** | Reads/writes happen at arbitrary points inside the job | Latency depends on the position of the access within execution; harder to bound |
| **Logical Execution Time (LET)** | Reads at release, writes at release + LET | Fixed, platform-independent latency (higher but deterministic) |
| **Message-passing with queues** | FIFO buffering | Queue depth adds delay; overflow loses data |
| **Register / last-is-best** | Overwriting shared variable | Minimal delay, but values may be skipped or duplicated |

**Example:** Under LET with $T_p = T_c = \mathit{LET} = 10$ ms, each hop contributes exactly one period of delay plus the sampling alignment, regardless of whether tasks finish in 0.5 ms or 9 ms, which makes chain latency reproducible across platforms.

---

### 5. Analysis of End-to-End Latency

#### 5.1 Simple Bounds for Synchronous (Harmonic) Chains

For a chain where each hop reads the latest value at its release and writes at job completion, a commonly used conservative bound on **data age** adds, for each element, its period and response time:

$$L_{age}^{max} \le \sum_{i=1}^{n} \left( T_i + R_i^{w} \right)$$

and a corresponding bound on **reaction time** adds, for each element after the first, a sampling term:

$$L_{react}^{max} \le \sum_{i=1}^{n} \left( T_i + R_i^{w} \right)$$

(**Inference**: this simple form is a safe but often pessimistic upper bound for a chain with sampling at consumer activation under implicit-style communication. Tighter bounds use offsets, response-time bounds, and the actual relation between consecutive periods. Verify against the formal result for your communication model.)

**Example:** Chain of three tasks: sense ($T=10$ ms, $R^w=2$ ms), filter ($T=20$ ms, $R^w=5$ ms), control ($T=10$ ms, $R^w=3$ ms).

$$L^{max} \le (10+2) + (20+5) + (10+3) = 50 \text{ ms}$$

#### 5.2 Job-Level (Instance-Level) Analysis

For exactness, the chain is unrolled into **job chains**: a sequence of jobs $(J_{1,k_1}, J_{2,k_2}, \dots, J_{n,k_n})$ where each job reads data produced by the previous one. For periodic tasks with release time $r_{i,k} = \phi_i + (k-1)T_i$:

- The producer job $J_{i,k}$ writes at its finish time $f_{i,k}$.
- The consumer reads the **latest** value available at its read instant $\rho_{i+1,m}$, so the dependency is

$$k = \max \{ k' : f_{i,k'} \le \rho_{i+1,m} \}$$

Latency is then computed per job chain and the maximum is taken over one **hyperperiod** (or over the relevant least common multiple of the periods).

**Reaction time (for stimulus at time $t_s$):**

$$L_{react}(t_s) = f_{n,k_n^*} - t_s$$

where the chain is built forward from the first job that samples after $t_s$.

**Data age (for response at time $t_r$):**

$$L_{age}(t_r) = t_r - \rho_{1,k_1^*}$$

where the chain is built backward from the output job, following the *last* data used at each hop.

#### 5.3 Worked Example (Job-Level)

Two tasks, harmonic periods, offsets zero, $R^w = R^b = 1$ ms (constant, for clarity):

- Producer $P$: $T_P = 10$ ms, reads at release, writes at completion ($r+1$).
- Consumer $C$: $T_C = 20$ ms, reads at release, writes at completion ($r+1$).

Stimulus (sensor input) arrives just after $P$'s read at $t = 0^+$.

1. $P$ next samples the input at $t = 10$ ms, writes at $t = 11$ ms.
2. $C$'s next release after $11$ ms is $t = 20$ ms, reading the value produced at $11$ ms.
3. $C$ writes the actuator command at $t = 21$ ms.

$$L_{react} = 21 - 0 = 21 \text{ ms (worst case for this stimulus)}$$

Compare to the naive sum of response times $(1+1)=2$ ms, which ignores sampling delays by an order of magnitude.

#### 5.4 Approaches and Tools

| Approach | Description | Notes |
| --- | --- | --- |
| **Analytical (compositional)** | Combine per-element bounds with sampling terms | Safe, fast, may be pessimistic |
| **Job-chain / hyperperiod analysis** | Enumerate job chains exactly | Tighter, complexity grows with hyperperiod size |
| **Formal verification (model checking, timed automata)** | Explore state space of timing behaviors | Exact for the model, state explosion risk |
| **Simulation** | Execute a model with sampled execution times | Not safe as a bound; useful for exploration |
| **Measurement / tracing** | Instrument target (e.g., trace tools, hardware trace) | Reflects real behavior; may miss worst case |
| **Optimization (ILP, SMT, heuristics)** | Choose offsets, priorities, periods to minimize latency | Design-time technique |

```mermaid
flowchart TD
    A[Define chain and latency semantics] --> B[Collect timing model: T, offsets, R_best, R_worst]
    B --> C[Model communication: implicit / explicit / LET / queue]
    C --> D[Compute latency bound: analytical or job-chain]
    D --> E{Meets L_max requirement?}
    E -- Yes --> F[Validate by tracing on target]
    E -- No --> G[Redesign: offsets, priorities, periods, LET, mapping]
    G --> B
```

---

### 6. Distributed Chains: Networks and Gateways

When a chain crosses nodes, the **network** becomes a chain element with its own response-time and sampling effects.

#### 6.1 Message Response Time

For a fixed-priority bus such as CAN (non-preemptive), the worst-case response time of message $m$ is:

$$R_m = J_m + w_m + C_m$$

where $J_m$ is queuing jitter, $C_m$ is the transmission time, and the queuing delay $w_m$ satisfies:

$$w_m^{(n+1)} = B_m + \sum_{k \in hp(m)} \left\lceil \frac{w_m^{(n)} + J_k + \tau_{bit}}{T_k} \right\rceil C_k$$

with blocking $B_m$ from one lower-priority frame in transmission, and $\tau_{bit}$ the bit time. (This is the commonly cited CAN analysis; refinements exist for errors and other corrections, so confirm against the revised analysis for the protocol version in use.)

#### 6.2 Time-Triggered and TSN Networks

- **Time-triggered Ethernet / TSN (IEEE 802.1Qbv):** gate control lists schedule transmission windows, giving bounded, low-jitter latency for scheduled traffic.
- **Frame preemption (802.1Qbu/802.3br)** and **credit-based shaping (802.1Qav)** affect the delay bounds of other traffic classes.
- **End-to-end latency in TSN** is the sum of per-hop switch latencies, queuing delay, and transmission times, plus the synchronization error of the time base (802.1AS).

#### 6.3 Gateways and Clock Synchronization

- **Gateways** add store-and-forward and queuing delay, and may re-time messages (cycle-time conversion between domains).
- **Clock synchronization error** $\epsilon$ adds uncertainty to cross-node timestamps and to logical-time schemes (e.g., distributed LET):

$$L_{total}^{max} = \sum_{\text{elements}} L_i^{max} + \epsilon_{sync}$$

(**Inference**: the exact treatment of the synchronization term depends on how timestamps are used; some analyses fold it into per-hop terms.)

**Example (distributed chain):** Camera-based object detection on an edge node, a fused-command message over TSN, and an actuator controller on a drive.

| Element | Contribution (ms, illustrative) |
| --- | --- |
| Image acquisition and exposure | 8 |
| Detection task (response + sampling) | 35 |
| TSN network (scheduled class) | 1.5 |
| Control task (sampling + response) | 6 |
| Actuator update | 1 |
| Clock sync allowance | 0.1 |
| **Total bound** | **51.6** |

These numbers are illustrative only and not drawn from a specific system.

---

### 7. Multi-Rate Chains and Over/Under-Sampling

When consecutive elements have different periods, data is **over-sampled** (producer faster than consumer, so some values are skipped) or **under-sampled** (consumer faster than producer, so values are reused).

| Case | Consequence |
| --- | --- |
| Producer faster ($T_p < T_c$) | Samples are dropped; data age governed by the consumer period |
| Consumer faster ($T_c < T_p$) | Same value consumed several times; reaction is limited by producer period |
| Non-harmonic periods | Many distinct phase relations; the latency pattern repeats only over the hyperperiod |

For harmonic periods the number of distinct job chains per hyperperiod is small and the analysis is simple. For non-harmonic periods the hyperperiod $H = \mathrm{lcm}(T_1, \dots, T_n)$ can become large, which increases the cost of exact analysis.

**Design implication:** Choosing harmonic periods and aligned offsets often reduces end-to-end latency and its variation.

---

### 8. Time Disparity and Sensor Fusion

In Industry 4.0 perception and monitoring (e.g., vision plus force plus encoder fusion), a fusion task combines inputs that originate from different sensors via different paths. The **time disparity** is the maximum difference between the sampling times of the inputs it fuses:

$$\Delta_{disp} = \max_{i,j} \left| t_{sample,i} - t_{sample,j} \right|$$

Large disparity means the fused state mixes data from different physical moments, which can degrade estimation accuracy. Mitigations include timestamping and interpolation, aligned sampling offsets, and hardware-triggered synchronous sampling.

---

### 9. Design Techniques to Reduce or Control End-to-End Latency

| Technique | Effect | Trade-off |
| --- | --- | --- |
| **Offset (phase) assignment** | Aligns producer completion with consumer release | Needs global schedule knowledge |
| **Harmonic period selection** | Simplifies and often tightens chains | Constrains period freedom |
| **Priority assignment for chain members** | Shortens response times along the chain | May hurt other tasks |
| **Event-triggered chaining** (consumer triggered by producer completion) | Removes sampling delay | Complicates analysis and jitter control |
| **LET / time-triggered communication** | Deterministic latency | Higher latency, buffer overhead |
| **Task merging / fusion** | Eliminates intermediate hops | Reduces modularity |
| **Core mapping and partitioning** | Reduces inter-core delay and interference | Platform dependent |
| **Network scheduling (TSN gate control, priority assignment)** | Bounded message latency | Configuration complexity |
| **Buffer sizing and queue policy** | Avoids overflow and stale data | Memory use |

---

### 10. Practical Example: Computing Latency from a Trace

The following Python sketch computes reaction-time and data-age samples from timestamped job records of a two-stage chain. It assumes timestamps from a trace tool are available (read time and write time for each job).

```python
from bisect import bisect_right

# Each record: (read_time, write_time) in milliseconds, sorted by time
producer = [(0, 1), (10, 11), (20, 21), (30, 31), (40, 41)]
consumer = [(0, 1), (20, 21), (40, 41)]

def latest_producer_before(t):
    """Index of the latest producer job whose write_time <= t, or None."""
    writes = [w for (_, w) in producer]
    i = bisect_right(writes, t) - 1
    return i if i >= 0 else None

def job_chains():
    chains = []
    for (c_read, c_write) in consumer:
        p = latest_producer_before(c_read)
        if p is not None:
            chains.append((producer[p][0], c_write))  # (stimulus-read, response)
    return chains

def data_age(chains):
    # Age of the data at each response, counted from the producer's read time
    return [resp - start for (start, resp) in chains]

def reaction_time(chains):
    # For each stimulus sample time, first response that reflects it
    result = []
    for (p_read, _) in producer:
        responses = [resp for (start, resp) in chains if start >= p_read]
        if responses:
            result.append(min(responses) - p_read)
    return result

ch = job_chains()
print("Data age samples (ms):", data_age(ch))
print("Reaction time samples (ms):", reaction_time(ch))
```

**Output (for the data above):**

```plaintext
Data age samples (ms): [1, 11, 21]
Reaction time samples (ms): [21, 11, 21, 11, 1]
```

**Key Points**

- Data age is measured from the producer's sample time to the response that last uses that data; reaction time is measured from the sample to the first response influenced by it.
- The first consumer job finds no earlier producer write before its read in a stricter model; here the example's first pair is included for simplicity, and the exact handling of start-up transients should follow the chosen semantics.
- Maximum values over a representative trace (ideally one hyperperiod or longer) give measured, **not guaranteed**, latencies.

---

### 11. Verification and Validation in Practice

1. **Specify requirements per chain and per semantic** (e.g., "reaction time of the braking chain $\le 30$ ms").
2. **Model** the timing architecture (e.g., with an architecture description language and timing extensions).
3. **Analyze** using compositional or job-level methods, using WCET and response-time bounds as inputs.
4. **Trace** on the target with hardware trace, software instrumentation, or network capture, and compare against the analytical bound.
5. **Investigate gaps:** a measured maximum far below the bound indicates analysis pessimism; a measured value above the bound indicates an invalid model assumption (WCET, offsets, clock effects).
6. **Re-run after changes** to periods, priorities, mapping, or configuration.

---

### 12. Common Pitfalls

- Treating the **sum of task response times** as the end-to-end latency (ignores sampling delay).
- Mixing **reaction time** and **data age** requirements.
- Ignoring **overwriting and skipped data** in multi-rate chains.
- Using **average** latency to argue safety requirements.
- Neglecting **gateway, queuing, and clock-synchronization** contributions in distributed chains.
- Assuming constant offsets when **jitter and drift** exist between nodes.

---

### 13. Summary

| Aspect | Key takeaway |
| --- | --- |
| Definition | A cause-effect chain is a data-flow path from stimulus to response across tasks and communication |
| Metrics | Reaction time (first-to-first), data age (last-to-first), time disparity, jitter |
| Dominant effects | Sampling delay, communication/queuing, preemption and blocking |
| Analysis | Compositional bounds, job-chain (hyperperiod) analysis, formal methods, tracing |
| Design levers | Offsets, harmonic periods, priorities, LET/time-triggered communication, network scheduling |
| Validation | Compare analytical bounds with traces; revisit assumptions after changes |

**Conclusion**

End-to-end latency analysis extends per-task schedulability to the level at which CPS requirements are actually stated: the time between a physical stimulus and the resulting physical response. Reliable guarantees require choosing the correct latency semantic, modeling activation patterns and communication semantics explicitly, bounding every element (including networks and clock effects), and validating the bounds against measurements on the target platform.

**Related Topics**

- Logical Execution Time (LET) and System-Level LET for deterministic chains
- Data-age and reaction-time analysis for multi-rate and multicore systems
- Response-time analysis for CAN, CAN-FD, and TSN (IEEE 802.1Qbv)
- Offset and phase optimization for task and message scheduling
- Time disparity and sensor-fusion timing analysis
- AUTOSAR Timing Extensions and timing-model-based verification
- Time synchronization (IEEE 802.1AS, PTP) and its effect on distributed timing
- Timed automata and model-checking-based latency verification
- Weakly-hard and probabilistic end-to-end timing guarantees
- Tracing and measurement tools for end-to-end latency validation
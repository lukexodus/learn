## Discrete Event Simulation


### Definition and Scope

**Discrete event simulation (DES)** models a system as a sequence of **events** that occur at specific points in time. Each event changes the system state instantaneously, and the state is assumed constant between events. Examples are a customer order arriving, a truck departing, a machine failing, a shipment being received, or a replenishment order being placed. The simulation clock jumps from one event time to the next, skipping the idle intervals between them.

In supply chain architecture, DES represents a tiered network (Tier-n suppliers, Tier-1 suppliers, the OEM or focal firm, distribution centers, retailers, customers) at the level of individual orders, shipments, production lots, and resources. It answers operational and tactical questions that depend on **randomness, queueing, and resource contention**, such as:

- What fill rate does a given reorder policy achieve when lead times are variable?
- How long do orders wait at a constrained plant, port, or cross-dock?
- How many dock doors, trucks, or machines are needed to meet a service target?
- How does a supplier disruption propagate through downstream inventories?
- How much inventory does lead-time variability force the network to hold?

**Key characteristics**

- **Discrete state changes:** state variables change only at event times.
- **Stochastic:** inputs such as inter-arrival times, service times, and lead times are random variables, so outputs are random and must be analyzed statistically.
- **Dynamic:** time evolution matters, so results depend on the sequence and timing of events.
- **Entity-level detail:** individual orders, items, or vehicles can carry attributes and be tracked.
- **Experimental:** a simulation is a sampling experiment, and conclusions require replication and confidence intervals.

### Core Concepts

| Concept | Definition | Supply chain example |
| --- | --- | --- |
| **System state** | The set of variables describing the system at a point in time | On-hand inventory, backorders, queue length, number of busy machines |
| **Entity** | An object that flows through or acts on the system | Customer order, pallet, truck, production lot |
| **Attribute** | A property of an entity | Order size, due date, origin, priority |
| **Event** | An instantaneous occurrence that may change the state | Demand arrival, shipment receipt, machine breakdown |
| **Activity** | An operation with a known duration, bounded by start and end events | Production run, transit, unloading |
| **Delay** | A duration of unknown length determined by system conditions | Waiting in a queue for a dock door |
| **Resource** | A limited-capacity entity that other entities compete for | Machine, forklift, dock, carrier capacity |
| **Queue** | A waiting line with a discipline | FIFO order queue, priority queue by due date |
| **Simulation clock** | The current simulated time | Hours or days from the start |
| **Future event list (FEL)** | Events scheduled but not yet executed, ordered by time | Pending arrivals and receipts |
| **Statistical counters** | Accumulators for outputs | Total demand, units filled, area under the inventory curve |
| **Random variate generator** | Produces samples from input distributions | Exponential inter-arrival times, gamma lead times |

### World Views (Modeling Paradigms)

| World view | How the model is organized | Typical tools |
| --- | --- | --- |
| **Event scheduling** | The modeler writes an event routine for each event type. Each routine updates the state and schedules future events. | Hand-coded engines, most teaching examples |
| **Process interaction** | The modeler writes the life cycle of an entity (arrive, wait, seize resource, delay, release). The tool converts it to events. | SimPy, Arena, Simio, Simul8, Salabim |
| **Activity scanning** | At each time step, the model scans all activities and starts those whose conditions are met. | Some older languages and conditional-activity models |
| **Three-phase** | Time advance, then execute unconditional events (B-events), then scan conditional events (C-events). | Some commercial tools and teaching frameworks |

The event-scheduling approach is used in the worked examples below because it makes the engine mechanics visible.

### The Simulation Engine: Next-Event Time Advance

```mermaid
flowchart TD
    A["Initialize: clock = 0, state, counters, schedule first events"] --> B{"Future event list empty or stop condition reached?"}
    B -- "No" --> C["Remove the imminent event with the smallest time"]
    C --> D["Advance clock to that event's time"]
    D --> E["Update time-weighted statistics using the old state"]
    E --> F["Execute event routine: change state, schedule new events, collect statistics"]
    F --> B
    B -- "Yes" --> G["Compute and report output statistics"]
```

**Algorithm**

1. Initialize the clock, state variables, statistical counters, and the future event list (FEL) with the first events.
2. Remove the **imminent event** (smallest scheduled time) from the FEL.
3. Advance the clock to that time.
4. Update time-weighted counters using the state that held since the previous event.
5. Execute the event routine, which changes state, may schedule new events (inserted into the FEL), and may update counters.
6. Repeat from step 2 until a stop condition is met (clock limit, event count, or empty FEL).

**Implementation notes**

- The FEL is typically a **priority queue** (binary heap), giving $O(\log n)$ insertion and removal for $n$ pending events.
- **Ties:** simultaneous events need a deterministic tie-breaking rule (for example, a sequence number) so runs are reproducible.
- **Time-weighted averages** (such as mean inventory) are computed by accumulating $\text{state} \times \Delta t$ before each state change, then dividing by total observed time:

$$\bar{X} = \frac{1}{T}\int_{0}^{T} X(t)\,dt = \frac{1}{T}\sum_{k} X_k\,(t_{k+1} - t_k)$$

- **Observation-based averages** (such as mean waiting time) are the ordinary mean of per-entity measurements.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Tiered supply chain DES event flow (svg_diagram)">
<rect width="760" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Tiered Supply Chain as Events and State (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="30" y="70" width="140" height="80" fill="#dbe9f6" />
<rect x="215" y="70" width="140" height="80" fill="#cfe8cf" />
<rect x="400" y="70" width="140" height="80" fill="#f9d9a8" />
<rect x="585" y="70" width="140" height="80" fill="#f4cccc" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="100" y="95" font-weight="bold">Tier-1 supplier</text>
<text x="100" y="115">stochastic supply</text>
<text x="100" y="131">lead time</text>
<text x="285" y="95" font-weight="bold">Manufacturer</text>
<text x="285" y="115">on hand, backlog,</text>
<text x="285" y="131">on order</text>
<text x="470" y="95" font-weight="bold">Distribution center</text>
<text x="470" y="115">on hand, backorders,</text>
<text x="470" y="131">on order</text>
<text x="655" y="95" font-weight="bold">Customers</text>
<text x="655" y="115">random demand</text>
<text x="655" y="131">arrivals</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none">
<line x1="170" y1="100" x2="213" y2="100" marker-end="url(#arrDES)" />
<line x1="355" y1="100" x2="398" y2="100" marker-end="url(#arrDES)" />
<line x1="585" y1="130" x2="542" y2="130" marker-end="url(#arrDES)" />
<line x1="400" y1="140" x2="357" y2="140" stroke-dasharray="5,4" />
<line x1="215" y1="140" x2="172" y2="140" stroke-dasharray="5,4" />
</g>
<g font-family="Arial, sans-serif" font-size="10" fill="#444444" text-anchor="middle">
<text x="192" y="92">receipt</text>
<text x="377" y="92">receipt</text>
<text x="563" y="122">demand</text>
<text x="378" y="158">order</text>
<text x="193" y="158">order</text>
</g>

<text x="380" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Future Event List (ordered by time)</text>

<g stroke="`#333333`" stroke-width="1.2" fill="`#fdf6ec`">

<rect x="40" y="215" width="130" height="52" />

<rect x="175" y="215" width="130" height="52" />

<rect x="310" y="215" width="130" height="52" />

<rect x="445" y="215" width="130" height="52" />

<rect x="580" y="215" width="130" height="52" />

</g>

<g font-family="Arial, sans-serif" font-size="11" fill="`#222222`" text-anchor="middle">

<text x="105" y="237">t = 12.4</text><text x="105" y="254">Demand arrival</text>

<text x="240" y="237">t = 12.9</text><text x="240" y="254">DC receipt (40)</text>

<text x="375" y="237">t = 14.1</text><text x="375" y="254">Demand arrival</text>

<text x="510" y="237">t = 16.8</text><text x="510" y="254">Mfr receipt (200)</text>

<text x="645" y="237">t = 21.3</text><text x="645" y="254">Machine failure</text>

</g>

<line x1="40" y1="285" x2="710" y2="285" stroke="`#555555`" stroke-width="1.5" marker-end="url(#arrDES)" />

<text x="725" y="289" font-family="Arial, sans-serif" font-size="10" fill="`#555555`">time</text>

<text x="105" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#b03a2e`">imminent event</text>

<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="40" y="335">1. Pop the imminent event and set the clock to its time.</text>
<text x="40" y="355">2. Update time-weighted statistics, then run the event routine.</text>
<text x="40" y="375">3. The routine changes state and inserts new events into the list.</text>
<text x="40" y="395">Solid arrows = material flow, dashed arrows = replenishment orders.</text>
</g>
</svg>

### Input Modeling

Output quality depends on how well the random inputs represent reality.

**Common distributions in supply chain models**

| Quantity | Typical choices | Notes |
| --- | --- | --- |
| Customer arrivals | Exponential inter-arrival times (Poisson process), non-homogeneous Poisson for time-varying rates | Check for time-of-day or seasonal rate changes |
| Order size | Geometric, empirical, lognormal | Often heavy-tailed |
| Service or processing time | Lognormal, gamma, Erlang, Weibull, triangular | Exponential is rarely a good fit for physical processes |
| Transit and supplier lead time | Gamma, lognormal, empirical | Skewed with a lower bound |
| Time to failure | Weibull, exponential | Depends on failure mechanism |
| Repair time | Lognormal, gamma | Skewed |
| No data available | Triangular (min, mode, max) or uniform | A placeholder, and results should be flagged as sensitive to it |

**Fitting process**

1. Collect data and check independence and stationarity (autocorrelation plots, trends).
2. Propose candidate distributions from the data shape and physical reasoning.
3. Estimate parameters (maximum likelihood or method of moments).
4. Assess fit with goodness-of-fit tests (chi-square, Kolmogorov-Smirnov, Anderson-Darling) and Q-Q plots.
5. If no standard distribution fits, use an empirical distribution or resample the data (bootstrap).

**Parameterizing by mean and coefficient of variation.** A gamma distribution with mean $m$ and coefficient of variation $CV$ has

$$\text{shape } k = \frac{1}{CV^2}, \qquad \text{scale } \theta = m\,CV^2$$

so $k\theta = m$ and the standard deviation equals $m \cdot CV$. This makes it easy to test how lead-time variability alone affects performance with the mean held fixed, as in the second worked example.

**Random number generation**

- Use a well-tested pseudo-random generator, and record seeds for reproducibility.
- Use **separate random streams** for different sources of randomness (demand, lead times, failures) so that changing one part of the model does not shift the random numbers consumed elsewhere.
- Generate non-uniform variates from uniform ones by inverse transform, acceptance-rejection, or library routines.

### Output Analysis

A single simulation run is one random sample, so output must be analyzed statistically.

**Terminating and non-terminating simulations**

- **Terminating:** the system has a natural start and end (a promotion week, a production batch, a disruption scenario). Use independent replications from the same initial conditions.
- **Non-terminating (steady state):** long-run behavior matters (a distribution center in routine operation). The initial transient (**warm-up**) should be removed because the starting state is usually unrepresentative.

**Warm-up detection.** Plot a running average across replications (Welch's method) and choose a truncation point after which it stabilizes. A conservative truncation is better than a short one.

**Replications and confidence intervals.** With $n$ independent replications producing estimates $x_1,\dots,x_n$:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n}x_i,\qquad s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar{x})^2,\qquad \bar{x} \pm t_{n-1,\,1-\alpha/2}\,\frac{s}{\sqrt{n}}$$

To reach a desired half-width $e$, a pilot-based estimate of the required number of replications is

$$n \approx \left(\frac{t_{n_0-1,\,1-\alpha/2}\; s_0}{e}\right)^2$$

where $s_0$ is the standard deviation from $n_0$ pilot replications. Treat this as an estimate and verify with the final runs.

**Single long run methods.** When only one long run is feasible, use **batch means**: discard the warm-up, split the run into batches long enough to be roughly independent, and treat batch averages like replications.

**Comparing alternatives**

- Use **common random numbers (CRN):** run all scenarios with the same random streams so differences reflect the scenario and not luck.
- Compute **paired differences** per replication and build a confidence interval on the difference.
- For many alternatives, use ranking and selection or multiple-comparison procedures.

**Other variance reduction.** Antithetic variates (pair runs using $U$ and $1-U$) can reduce variance when responses are monotone in the inputs. Control variates use correlated quantities with known expectations.

**Typical performance measures in supply chain DES**

| Measure | Definition |
| --- | --- |
| Fill rate (Type 2 service) | Units shipped immediately from stock divided by total units demanded |
| Cycle service level (Type 1) | Fraction of replenishment cycles without a stockout |
| Average inventory | Time-weighted mean on-hand units |
| Backorders | Time-weighted mean units on backorder |
| Lead time or flow time | Order placement to delivery |
| Queue length and waiting time | Number or time waiting for a resource |
| Resource utilization | Fraction of time a resource is busy |
| Throughput | Completed units per unit time |
| Cost | Holding, ordering, shortage, and transport costs combined |

### Verification and Validation

- **Verification** asks whether the model is implemented as intended (the code does what the conceptual model says).
- **Validation** asks whether the model is an adequate representation of the real system for the intended purpose.

| Technique | Purpose |
| --- | --- |
| Analytic cross-check | Compare simulated output to known formulas on simplified cases (for example, M/M/1 queue results) |
| Trace and animation | Step through event sequences for small cases to confirm logic |
| Conservation checks | Confirm units are neither created nor lost (inventory plus in transit plus consumed equals total supplied) |
| Extreme-condition tests | Zero demand, infinite capacity, deterministic inputs should give predictable outputs |
| Degenerate tests | Replace random inputs with constants and compare with hand calculation |
| Historical replication | Run the model on past inputs and compare with observed outputs |
| Face validation | Subject-matter experts review structure and results |
| Sensitivity analysis | Identify inputs that strongly affect outputs, and prioritize data quality there |
| Independent model comparison | Compare with another model type (analytic, spreadsheet, system dynamics) |

### Worked Example 1: Engine Verification with an M/M/1 Queue

A single-server queue with Poisson arrivals (rate $\lambda$) and exponential service (rate $\mu$) has closed-form results for utilization $\rho = \lambda/\mu < 1$:

$$W_q = \frac{\rho}{\mu - \lambda},\qquad L_q = \frac{\rho^2}{1-\rho},\qquad W = W_q + \frac{1}{\mu},\qquad L = \lambda W$$

The last identity is Little's law. This model verifies the event engine before it is used for a supply chain: one resource could stand for a loading dock, a packing station, or a customs inspection lane.

**Parameters:** $\lambda = 0.8$ arrivals per time unit, $\mu = 1.0$, so $\rho = 0.8$ and the theoretical waiting time is $W_q = 0.8/0.2 = 4.0$ time units. The model uses 30 replications of 100,000 customers each, discards the first 10,000 customers of every run as warm-up, and builds a 95% confidence interval.

**Example**

```python
import heapq, math, random, statistics

class Sim:
    """Minimal next-event simulation engine."""
    def __init__(self):
        self.now = 0.0
        self.fel = []            # future event list (min-heap keyed on time)
        self.seq = 0             # tie-breaker for simultaneous events
    def schedule(self, delay, handler, *args):
        heapq.heappush(self.fel, (self.now + delay, self.seq, handler, args))
        self.seq += 1
    def run(self):
        while self.fel:
            self.now, _, handler, args = heapq.heappop(self.fel)
            handler(*args)

def mm1(lam, mu, n_customers, warmup, seed):
    rng = random.Random(seed)
    sim, queue = Sim(), []
    state = {"busy": False, "arrived": 0}
    waits = []

    def arrival():
        state["arrived"] += 1
        queue.append((sim.now, state["arrived"]))
        if state["arrived"] < n_customers:
            sim.schedule(rng.expovariate(lam), arrival)
        if not state["busy"]:
            start_service()

    def start_service():
        t_arrival, idx = queue.pop(0)
        state["busy"] = True
        if idx > warmup:                       # discard warm-up customers
            waits.append(sim.now - t_arrival)
        sim.schedule(rng.expovariate(mu), departure)

    def departure():
        state["busy"] = False
        if queue:
            start_service()

    sim.schedule(rng.expovariate(lam), arrival)
    sim.run()
    return sum(waits) / len(waits)

lam, mu = 0.8, 1.0
reps = [mm1(lam, mu, n_customers=100_000, warmup=10_000, seed=1000 + r) for r in range(30)]
mean = statistics.mean(reps)
half = 2.045 * statistics.stdev(reps) / math.sqrt(len(reps))   # t(0.975, 29 df) = 2.045
theory = (lam / mu) / (mu - lam)

print(f"Theoretical Wq : {theory:.3f}")
print(f"Simulated Wq   : {mean:.3f} +/- {half:.3f} (95% CI, 30 replications)")
print(f"Theory inside CI: {mean - half <= theory <= mean + half}")
```

**Output**

```text
Theoretical Wq : 4.000
Simulated Wq   : 4.028 +/- 0.056 (95% CI, 30 replications)
Theory inside CI: True
```

**Interpretation**

- The 95% confidence interval (about 3.97 to 4.08) contains the theoretical value of 4.0, which supports the correctness of the engine and queue logic.
- A 95% interval will miss the true value in roughly 1 of 20 independent experiments, so a single miss would not by itself prove a bug. In a preliminary run of this same model with 20 replications of 50,000 customers each, the interval narrowly missed the theoretical value, and the larger experiment above resolved the question. Verification should therefore rely on adequate run length and, ideally, several independent checks.
- Waiting time at high utilization has high variance (at $\rho = 0.8$ the output autocorrelation is strong), which is why long runs, warm-up removal, and many replications are needed.

### Worked Example 2: Two-Tier Inventory Chain with Lead-Time Variability

This model represents a manufacturer supplying a distribution center (DC) that serves random customer demand. Both stages use continuous-review $(R, S)$ policies: when the inventory position falls to or below the reorder point $R$, an order is placed to raise the inventory position to the order-up-to level $S$. The inventory position is on hand plus on order minus backorders (or backlog).

**Structure**

- Customer demand arrives at the DC as a Poisson process of 20 units/day, one unit at a time. Unmet demand is backordered.
- DC policy $(R, S) = (60, 100)$. DC orders go to the manufacturer. The manufacturer ships what it has and backlogs the remainder, serving the backlog first-come-first-served when stock arrives.
- Manufacturer policy $(R, S) = (150, 300)$, ordering from a Tier-1 supplier with gamma-distributed lead time of mean 5 days.
- Manufacturer-to-DC transit is gamma-distributed with mean 2 days and coefficient of variation 0.2.
- **Experiment:** hold the Tier-1 mean lead time fixed at 5 days and vary only its coefficient of variation: 0.2, 0.5, and 1.0.
- Each scenario runs 20 replications of 1,500 days with the first 200 days discarded. Scenarios share demand random streams (common random numbers), so differences are paired.

**Example**

```python
import heapq, math, random, statistics

class Sim:
    def __init__(self):
        self.now, self.fel, self.seq = 0.0, [], 0
    def schedule(self, delay, handler, *args):
        heapq.heappush(self.fel, (self.now + delay, self.seq, handler, args))
        self.seq += 1
    def run(self, until):
        while self.fel and self.fel[0][0] <= until:
            self.now, _, handler, args = heapq.heappop(self.fel)
            handler(*args)

def gamma_lt(rng, mean, cv):
    """Gamma-distributed lead time with given mean and coefficient of variation."""
    shape = 1.0 / cv**2
    return rng.gammavariate(shape, mean / shape)

def run_chain(cv_supplier, seed, horizon=1500.0, warmup=200.0,
              demand_rate=20.0, dc=(60, 100), mfr=(150, 300),
              transit_mean=2.0, supplier_mean=5.0, cv_transit=0.2):
    rng_d = random.Random(seed)             # demand stream (common random numbers across scenarios)
    rng_l = random.Random(seed + 10_000)    # lead-time stream
    sim = Sim()
    R_dc, S_dc = dc
    R_m, S_m = mfr

    # State
    dc_on, dc_bo, dc_oo = S_dc, 0, 0                 # DC on hand, backorders, on order
    m_on, m_backlog, m_oo = S_m, [], 0               # Mfr on hand, FIFO backlog of DC orders, on order
    stats = {"demand": 0, "filled": 0, "dc_area": 0.0, "m_area": 0.0, "last": 0.0}

    def accumulate():
        dt = sim.now - stats["last"]
        if sim.now > warmup:
            dt = sim.now - max(stats["last"], warmup)
            stats["dc_area"] += dc_on * dt
            stats["m_area"] += m_on * dt
        stats["last"] = sim.now

    def m_position():
        return m_on - sum(m_backlog) + m_oo

    def dc_position():
        return dc_on - dc_bo + dc_oo

    def mfr_check_reorder():
        nonlocal m_oo
        if m_position() <= R_m:
            q = S_m - m_position()
            m_oo += q
            sim.schedule(gamma_lt(rng_l, supplier_mean, cv_supplier), mfr_receipt, q)

    def mfr_ship(q):
        """Ship up to q units to the DC now; backlog the rest."""
        nonlocal m_on
        ship = min(m_on, q)
        m_on -= ship
        if ship > 0:
            sim.schedule(gamma_lt(rng_l, transit_mean, cv_transit), dc_receipt, ship)
        if q - ship > 0:
            m_backlog.append(q - ship)

    def dc_check_reorder():
        nonlocal dc_oo
        if dc_position() <= R_dc:
            q = S_dc - dc_position()
            dc_oo += q
            mfr_ship(q)
            mfr_check_reorder()

    def demand():
        nonlocal dc_on, dc_bo
        accumulate()
        if sim.now > warmup:
            stats["demand"] += 1
        if dc_on > 0:
            dc_on -= 1
            if sim.now > warmup:
                stats["filled"] += 1
        else:
            dc_bo += 1
        dc_check_reorder()
        sim.schedule(rng_d.expovariate(demand_rate), demand)

    def dc_receipt(q):
        nonlocal dc_on, dc_bo, dc_oo
        accumulate()
        dc_oo -= q
        dc_on += q
        fill = min(dc_on, dc_bo)
        dc_on -= fill; dc_bo -= fill

    def mfr_receipt(q):
        nonlocal m_on, m_oo
        accumulate()
        m_oo -= q
        m_on += q
        while m_backlog and m_on > 0:           # serve backlog FIFO
            need = m_backlog.pop(0)
            ship = min(m_on, need)
            m_on -= ship
            sim.schedule(gamma_lt(rng_l, transit_mean, cv_transit), dc_receipt, ship)
            if need - ship > 0:
                m_backlog.insert(0, need - ship)
        mfr_check_reorder()

    sim.schedule(rng_d.expovariate(demand_rate), demand)
    sim.run(horizon)
    accumulate()
    span = horizon - warmup
    return (stats["filled"] / stats["demand"], stats["dc_area"] / span, stats["m_area"] / span)

def summarize(xs, t=2.093):          # t(0.975, 19 df)
    m = statistics.mean(xs); h = t * statistics.stdev(xs) / math.sqrt(len(xs))
    return m, h

n_rep = 20
results = {}
for cv in (0.2, 0.5, 1.0):
    out = [run_chain(cv_supplier=cv, seed=r) for r in range(n_rep)]
    results[cv] = out
    fr = summarize([o[0] for o in out]); dci = summarize([o[1] for o in out]); mci = summarize([o[2] for o in out])
    print(f"Tier-1 lead-time CV={cv:.1f}  fill rate {fr[0]:.4f} +/- {fr[1]:.4f}   "
          f"avg DC inv {dci[0]:7.1f}   avg Mfr inv {mci[0]:7.1f}")

diff = [a[0] - b[0] for a, b in zip(results[0.2], results[1.0])]
m, h = summarize(diff)
print(f"Paired difference in fill rate (CV 0.2 minus CV 1.0): {m:.4f} +/- {h:.4f}")
```

**Output**

```text
Tier-1 lead-time CV=0.2  fill rate 0.9955 +/- 0.0006   avg DC inv    40.5   avg Mfr inv   139.7
Tier-1 lead-time CV=0.5  fill rate 0.9880 +/- 0.0015   avg DC inv    39.8   avg Mfr inv   140.0
Tier-1 lead-time CV=1.0  fill rate 0.9595 +/- 0.0055   avg DC inv    38.1   avg Mfr inv   141.5
Paired difference in fill rate (CV 0.2 minus CV 1.0): 0.0360 +/- 0.0053
```

**Interpretation**

- **Variability, not the mean, drives the service loss.** The Tier-1 mean lead time is 5 days in all three scenarios. Raising its coefficient of variation from 0.2 to 1.0 lowers the DC fill rate from about 99.6% to about 96.0%, a drop of about 3.6 percentage points (95% CI on the paired difference: roughly 3.1 to 4.1 points).
- **Inventory did not compensate.** Average inventory at both tiers is almost unchanged (the manufacturer's average is within about 2 units across scenarios), so the policy parameters $(R, S)$ that suffice at low variability leave the network under-buffered at high variability.
- **The effect crosses tiers.** The consumer-facing service level degrades even though the variability sits two echelons upstream of the customer. The mechanism is that a late supplier delivery creates a manufacturer backlog, which delays DC replenishment and eventually produces DC stockouts.
- **A fix is testable.** The model can now compare options such as raising the manufacturer's $R$, adding a second supplier, or shortening the transit time, each evaluated with paired replications.
- **Caveat:** these numbers depend on the chosen policies, distributions, parameters, and the one-unit demand assumption, and results may vary for other settings.

**Conclusion:** DES makes the interaction between stochastic lead times, finite buffers, and multi-tier replenishment explicit, and common random numbers give a precise comparison with only 20 replications per scenario.

### Modeling Supply Chain Elements

| Element | Typical DES representation |
| --- | --- |
| **Customer demand** | Arrival process of orders with size and due-date attributes, possibly with seasonality or promotion effects |
| **Inventory policy** | Event-triggered reorder rules such as $(R, Q)$, $(R, S)$, $(s, S)$, or periodic review $(T, S)$ checked at demand or time events |
| **Order processing** | Delay with a resource (staff or system) and a queue |
| **Production** | Resource with processing-time distribution, changeover times, batch sizes, and failure or repair events |
| **Transportation** | Activity with stochastic transit time, vehicle capacity, consolidation rules, and dispatch policies (full-truck, time-window) |
| **Warehouse operations** | Picking, packing, and loading resources with queues and shift calendars |
| **Supplier availability** | Random on/off states or capacity reductions (disruption events with random start and duration) |
| **Information flow** | Events representing order transmission, with optional communication delays |
| **Costs and emissions** | Counters accumulating holding, transport, and shortage costs, or emissions per movement |

**Network structure.** Tiered networks are modeled as a graph in which each node has local state and event routines, and each arc carries material or information with a delay distribution. Tiers beyond Tier-1 are often simplified into stochastic supply sources when data is sparse, and this simplification should be stated explicitly.

**Disruption modeling.** A disruption can be represented as an event pair (start, end) with random timing, scale, and duration, and recovery can be modeled as a gradual ramp-up of capacity. Because disruptions are rare, simulating enough of them for stable estimates may require many replications or importance-sampling approaches [Inference: rare-event techniques add complexity, and their suitability depends on the model].

### Comparison with Other Modeling Approaches

| Aspect | Discrete event simulation | System dynamics | Agent-based simulation | Analytical (queueing, inventory theory) |
| --- | --- | --- | --- | --- |
| Granularity | Individual entities and events | Aggregate stocks and rates | Autonomous agents with rules | Aggregate distributions |
| Time handling | Event-driven | Continuous, small time steps | Stepped or event-driven | Steady-state formulas |
| Strength | Queueing, resource contention, stochastic operations | Feedback loops, delays, long-term policy behavior | Heterogeneous adaptive behavior, emergence | Fast, exact for simplified models |
| Typical question | Service level, waiting time, utilization | Why does the system oscillate or amplify? | How do interactions of adaptive actors produce network patterns? | What is the optimal policy under stylized assumptions? |
| Data needs | Detailed process and distribution data | Moderate, aggregate | High, behavioral | Low to moderate |
| Weakness | Data hungry, computationally heavier, sampling error | Hides individual variation and discrete events | Calibration and validation are difficult | Limited realism for complex networks |

Hybrid models are common: DES for plant and warehouse operations combined with system dynamics for demand feedback or agent-based layers for supplier decision-making. DES is also frequently paired with optimization (simulation-optimization), where a search procedure proposes policy parameters and DES evaluates them.

### Software Tools

| Tool | Notes |
| --- | --- |
| **SimPy** (Python) | Open-source process-interaction library built on generators, suited to custom models and analysis pipelines |
| **Salabim** (Python) | Open-source process-oriented library with animation features |
| **Arena** | Commercial, flowchart-style DES with a long history in operations modeling |
| **Simio** | Commercial, object-oriented DES with 3D animation and scheduling features |
| **AnyLogic** | Commercial, multi-method (DES, system dynamics, agent-based) with supply chain libraries |
| **FlexSim** | Commercial, 3D DES focused on logistics, warehousing, and manufacturing |
| **Simul8** | Commercial, process-flow DES |
| **Hand-coded engines** | Priority-queue engines in Python, Java, C++, or Julia, used for research or high-performance runs |

Features, licensing, and versions change, so verify current documentation before selecting a tool.

### Experimental Design and Decision Analytics

- **Factorial and fractional-factorial designs:** vary several inputs (reorder points, lot sizes, number of resources) to identify main effects and interactions.
- **Metamodeling:** fit a regression or surrogate model (such as Gaussian process) to simulation results to approximate the response surface and enable fast what-if analysis.
- **Simulation-optimization:** search for the best policy parameters when evaluation is noisy and expensive. Methods include response-surface methods, ranking and selection, stochastic approximation, and metaheuristics.
- **Scenario analysis:** evaluate named scenarios such as supplier loss, demand surge, or port closure, with replications for each.
- **Risk analysis:** report distributions and percentiles (for example, the 5th percentile of fill rate), not just means.
- **Digital twins:** DES models fed with live operational data to evaluate near-term decisions, which require continuous input validation and recalibration.

### Common Pitfalls

- **Using single-run results:** one run is one random sample, so always replicate and report confidence intervals.
- **Ignoring warm-up:** starting from an empty or full system biases steady-state estimates.
- **Treating means as sufficient inputs:** replacing lead-time or demand distributions with averages removes the variability that drives most service problems (see the second worked example).
- **Assuming exponential everything:** convenient but often inaccurate for processing and lead times.
- **Sharing random streams unintentionally:** changing one part of the model alters random draws elsewhere and confounds comparisons. Use separate streams and common random numbers deliberately.
- **Ignoring autocorrelation:** consecutive waiting times or inventory observations are correlated, so naive standard errors from one run are too small.
- **Over-detailed models:** unnecessary detail increases data demands, run time, and validation difficulty without improving decisions.
- **Under-modeled constraints:** omitting capacity, batching, or calendars can produce overly optimistic results.
- **No verification:** unverified code may contain event-ordering bugs (negative inventory, lost entities). Use analytic cross-checks and conservation tests.
- **Overconfidence in validation:** a model that matches history on average may still mis-predict tail behavior or new policies.
- **Behavioral caveat:** results depend on assumed distributions, policies, and parameters, and they may vary in real systems.

**Key Points**

- DES represents a system as stochastic events that change state instantaneously, with the clock jumping from event to event via a future event list (a priority queue).
- The core loop is: remove the imminent event, advance the clock, update time-weighted statistics, execute the event routine, and schedule follow-on events.
- Common world views are event scheduling, process interaction, activity scanning, and three-phase, and process-interaction tools (SimPy, Arena, Simio) generate events from entity life cycles.
- Valid results require sound input modeling (fitted distributions, mean and CV parameterization), separate random streams, warm-up handling, replications, and confidence intervals.
- Verification with analytic benchmarks (such as M/M/1) catches engine and logic errors. In the first example, 30 replications gave a mean waiting time of 4.028 ± 0.056 against a theoretical 4.0.
- In the two-tier inventory example, raising Tier-1 lead-time variability (CV 0.2 to 1.0) at a fixed mean lowered the DC fill rate from about 99.6% to about 96.0% with essentially unchanged average inventory, showing why variability must be modeled explicitly.
- Common random numbers and paired differences give efficient comparisons among policies.
- DES complements system dynamics (feedback and delays), agent-based models (adaptive behavior), and analytic models (fast, stylized), and it is often combined with optimization and live data in digital twins.

**Related Topics**

- Queueing theory and Little's law for supply chain nodes
- Input modeling, distribution fitting, and goodness-of-fit testing
- Variance reduction techniques (common random numbers, antithetic variates, control variates)
- Warm-up detection and batch-means methods
- Multi-echelon inventory optimization and simulation-based validation
- Simulation-optimization and ranking-and-selection methods
- Agent-based simulation of supply networks
- System dynamics modeling of supply chain feedback
- Hybrid simulation (DES with system dynamics or agent-based layers)
- Supply chain disruption and rare-event simulation
- SimPy and process-interaction modeling in Python
- Digital twins and real-time simulation for logistics
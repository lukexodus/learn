## Dependent Events in a Production or Process Chain

### Conceptual Foundation

Dependent events are a core structural property of production and process chains in which the output of one step serves as a required input or precondition for the next step, such that each step's performance is constrained by, and cannot exceed, what the preceding step has made available. Eliyahu Goldratt used dependent events — in combination with statistical fluctuation — as the theoretical basis for explaining why sequential systems behave in ways that defy simple additive or averaging intuition, and why local efficiency at any single step does not translate into proportional system-level throughput gains.

**Key Points**

- A step in a chain is "dependent" when it cannot begin, or cannot produce output, until a prior step has completed and passed along its output.
- Dependent events interact with statistical fluctuation (variability in processing times) to produce system behavior that is worse than the average of the individual steps would suggest — a phenomenon that is mathematically provable and not merely anecdotal.
- The combination of dependent events and statistical fluctuation is the theoretical foundation for why Drum-Buffer-Rope scheduling, buffer management, and the weakest-link/chain logic are necessary, rather than optional refinements to conventional scheduling.

### Defining Dependent Events Formally

An event (a process step, an operation, a task) is dependent on a prior event when:

$$\text{Output}_{i} \text{ is available at time } t \text{ only if } \text{Output}_{i-1} \text{ was completed at some time} \leq t$$

This is distinct from **independent events**, where a step's ability to produce output does not rely on the completion of any other specific step (e.g., two parallel, unrelated operations each working from their own independent input source).

In a production line, dependency typically flows in one direction — downstream steps depend on upstream steps — creating a directed chain (or more generally, a directed network in complex routings) where delays and gains can propagate but cannot flow backward.

**Example**

In an assembly line producing electronic devices: Component Insertion → Soldering → Quality Testing → Packaging. Packaging cannot begin work on a unit until that unit has passed Quality Testing; Quality Testing cannot test a unit until it has been soldered; Soldering cannot proceed until Component Insertion has placed the components. Each step is dependent on the one before it.

### The Interaction of Dependent Events with Statistical Fluctuation

Statistical fluctuation refers to the natural variability in processing times, arrival rates, quality outcomes, and resource availability at each step of a process — no real-world operation produces perfectly identical cycle times unit after unit. When statistical fluctuation occurs within a chain of dependent events, a critical asymmetry emerges:

- **Downstream propagation of delays**: If an upstream step runs slower than average on a given unit, the delay is passed forward — the downstream step cannot start early to compensate, because the input was not yet available.
- **Non-propagation of gains (in isolation)**: If an upstream step runs faster than average on a given unit, the downstream step can only use that gain if it, too, has spare capacity available at that exact moment. If the downstream step is still working on a previous unit, or if its own capacity is otherwise engaged, the upstream gain is not captured — it simply results in the completed unit waiting in queue.

This asymmetry means that in a chain of dependent events with statistical fluctuation, delays accumulate more than gains offset them, causing the average completion time and total queue/inventory in the system to be systematically worse than the average processing times of the individual steps would predict if steps were evaluated independently. [Inference: the magnitude of this accumulation effect depends on the variance and correlation structure of the specific fluctuations involved, and is not a fixed universal quantity, though the directional effect — delays compound, gains do not fully offset — is a well-established result in queuing theory and TOC literature.]

### Illustrative Numeric Example: The Dice Game Principle

Goldratt's well-known "dice and matchsticks" thought experiment (popularized in *The Goal*) demonstrates this effect using a simplified model: a line of workstations, each with identical average capacity but random (dice-roll-determined) daily output, where each station can only pass forward the minimum of what it produced and what it received from the prior station.

Even though every station has the *same average capacity*, the line's total throughput over time is consistently *lower* than that average capacity, and work-in-process inventory accumulates between stations — purely as a consequence of dependent events combined with statistical fluctuation, with no other cause (no true bottleneck, no quality defects, no equipment failure). This demonstrates that variability itself, propagating through a dependent chain, degrades system performance below what a naive average-based calculation would predict.

$$\text{Expected Line Output} < \text{Average}(\text{Individual Station Capacities})$$

This single result underlies why conventional planning approaches — which typically schedule each resource to its average or nominal capacity — systematically overestimate real-world throughput and underestimate required lead times and buffer stock.

### Diagram: Delay Propagation Versus Gain Non-Propagation in a Dependent Chain

```mermaid
flowchart LR
    subgraph Scenario A: Upstream Delay
        A1["Station 1: runs SLOW (fluctuation)"] -->|late output| A2["Station 2: must wait, cannot start early"]
        A2 -->|delay passes through| A3["Station 3: receives late input, also delayed"]
    end

    subgraph Scenario B: Upstream Gain
        B1["Station 1: runs FAST (fluctuation)"] -->|early output ready| B2["Station 2: still busy on prior unit"]
        B2 -->|gain NOT captured - unit queues| B3["Station 3: receives input at normal time, no benefit"]
    end
```

### Implications for Chain Logic and the Weakest Link

Dependent events explain *why* the weakest link analogy holds even more strongly than a simple minimum-capacity model suggests. In a purely static model (no variability), chain strength equals the minimum link capacity. Once statistical fluctuation is introduced into a chain of dependent events, the effective throughput of the entire system tends to fall *below* even the constraint's nominal average capacity, because:

1. The constraint itself experiences fluctuation, and any idle time it incurs while waiting for upstream input (due to upstream fluctuation) is capacity permanently lost — a constraint's idle hour cannot be "banked" and used later, since lost constraint time equals lost system throughput.
2. Non-constraint resources, even with excess average capacity, may occasionally fail to have work ready for the constraint due to their own fluctuation, directly starving the constraint of input.

This is the theoretical justification for the **buffer** concept in Drum-Buffer-Rope scheduling: a time or stock buffer placed in front of the constraint exists specifically to absorb upstream statistical fluctuation, protecting the constraint from ever being starved of work due to dependent-event delay propagation.

### Practical Consequences for Process and System Design

**Key Points**

- **Balanced-capacity plants underperform**: A plant designed with every resource sized to exactly match average demand (a "balanced" line) will, under dependent-event dynamics, experience chronic idle time cascading through the line and lower-than-expected throughput, because no resource carries protective capacity to absorb fluctuation from its neighbors.
- **Protective capacity is necessary at non-constraints**: Deliberately maintaining excess capacity (capacity above the constraint's throughput rate) at non-constraint resources allows them to "catch up" after a fluctuation-induced delay, preventing that delay from propagating indefinitely downstream.
- **Buffers, not tight synchronization, protect against variability**: Attempting to synchronize every step to a precise schedule without buffers is fragile under dependent-event dynamics; time or stock buffers absorb fluctuation without requiring perfect predictability at every step.
- **Batch-size and transfer-batch policies affect dependent-event exposure**: Smaller transfer batches (moving partial batches forward before a full batch is complete) reduce the degree to which downstream steps must wait for upstream completion, mitigating (though not eliminating) dependent-event delay accumulation.

### Boundary Conditions

- The dependent-event/statistical-fluctuation effect is most pronounced in long chains with many sequential steps and high per-step variability; short chains or chains with very low variability exhibit a smaller gap between naive average-capacity predictions and actual throughput. [Inference: the specific threshold at which this effect becomes materially significant depends on the number of steps and the variance at each step, and is not given as a fixed number in TOC theory.]
- In networks with parallel or converging paths (rather than a single linear chain), dependent-event effects compound at convergence points, since a converging step depends on the *slowest* of multiple incoming paths, not merely one predecessor; this generalizes but complicates the single-chain analysis presented here.

### Related Topics

- The weakest link analogy and chain logic
- Buffer management and buffer penetration monitoring
- Drum-Buffer-Rope (DBR) scheduling methodology
- Protective capacity versus balanced-capacity plant design
- Transfer batch versus process batch sizing
- Critical Chain Project Management and variability in project networks
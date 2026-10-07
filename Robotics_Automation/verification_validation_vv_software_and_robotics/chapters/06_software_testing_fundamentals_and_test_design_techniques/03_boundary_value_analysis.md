## Boundary Value Analysis

### Definition and Theoretical Basis

Boundary Value Analysis (BVA) is a black-box test design technique that concentrates test-case selection on the edges of equivalence partitions, rather than arbitrary interior values. Its underlying premise is that software defects statistically cluster near partition boundaries, arising predominantly from off-by-one errors, incorrect relational operators (`<` used where `<=` is required, or vice versa), incorrect boundary constants in specification-to-code translation, and integer/floating-point representation edge cases.

**Refresher:** *Equivalence Partitioning (EP)* divides an input domain into subsets assumed to be handled uniformly by the software under test (SUT); BVA is applied within and across the boundaries of those partitions to select high-value representative test points, rather than arbitrary interior values.

### Boundary Selection Strategy

For a partition boundary at value $n$ (the last value in one partition, adjacent to the first value of the next), classical BVA selects test values at:

- $n$ (on the boundary, valid side)
- $n - 1$ or $n + 1$ (just inside the adjacent partition, whichever direction crosses into invalid/different territory)

Two established variants differ in rigor:

- **2-value (or "boundary-pair") BVA**: tests only the boundary value itself and its immediate neighbor across the boundary (2 points per boundary).
- **3-value BVA**: additionally tests the value immediately inside the same partition as the boundary (i.e., $n-1$, $n$, $n+1$ for an upper boundary), providing stronger evidence that the boundary condition in code (`<` vs `<=`) is implemented correctly, at the cost of one additional test case per boundary.

### Worked Example: Single Boundary

Specification: "A robotic gripper accepts a force-limit input as an integer percentage, valid range $1$ to $100$ inclusive."

| Boundary | 2-Value BVA | 3-Value BVA (adds) |
| --- | --- | --- |
| Lower boundary (1) | $0$ (invalid), $1$ (valid) | $2$ (valid) |
| Upper boundary (100) | $100$ (valid), $101$ (invalid) | $99$ (valid) |

3-value BVA for this single variable yields 6 test cases: $\{0, 1, 2, 99, 100, 101\}$, versus 4 for 2-value BVA: $\{0, 1, 100, 101\}$.

```mermaid
flowchart LR
    A["0 - invalid"] --> B["1 - valid, lower boundary"]
    B --> C["2 - valid, interior near lower boundary"]
    C -.-> D["... interior values ..."]
    D --> E["99 - valid, interior near upper boundary"]
    E --> F["100 - valid, upper boundary"]
    F --> G["101 - invalid"]
```

### Robust and Worst-Case Boundary Value Analysis

- **Robust BVA**: extends standard BVA by explicitly including invalid values beyond both boundaries for each variable (as in the example above), rather than assuming invalid-input handling is out of scope. This is the variant most commonly applied in practice, since safety-relevant systems must define behavior for invalid inputs, not merely accept/reject valid ones.
- **Worst-case BVA**: for multi-variable functions, instead of varying one variable's boundary at a time while holding others at nominal values (as in standard/robust BVA), worst-case BVA constructs the Cartesian product of boundary-value sets across all variables, testing combinations such as "variable A at its minimum boundary AND variable B at its maximum boundary simultaneously." This targets defects arising specifically from the *interaction* of multiple variables being simultaneously at extreme values — relevant in robotics where, for example, maximum commanded velocity combined with minimum battery voltage may reveal power-budget-related control defects invisible when varying either variable alone.

**Refresher:** *Worst-case testing* combinatorics grow as the product of boundary-set sizes per variable across all variables involved, distinguishing it from *single-fault* boundary strategies that vary only one variable's boundary at a time.

### Worked Example: Multi-Variable Worst-Case BVA

Consider a robotic arm's motion command accepting two independent parameters: velocity $v \in [0, 10]$ m/s and joint angle $\theta \in [-90°, 90°]$.

**Standard/robust BVA** (single-fault, one variable varied at a time, other held nominal):

| Test Case | $v$ | $\theta$ |
| --- | --- | --- |
| TC1 | $-1$ (invalid) | $0$ (nominal) |
| TC2 | $0$ (boundary) | $0$ (nominal) |
| TC3 | $10$ (boundary) | $0$ (nominal) |
| TC4 | $11$ (invalid) | $0$ (nominal) |
| TC5 | $5$ (nominal) | $-91°$ (invalid) |
| TC6 | $5$ (nominal) | $-90°$ (boundary) |
| TC7 | $5$ (nominal) | $90°$ (boundary) |
| TC8 | $5$ (nominal) | $91°$ (invalid) |

**Worst-case BVA** (Cartesian product of boundary sets $\{0, 10\}$ for $v$ and $\{-90°, 90°\}$ for $\theta$, valid-boundary combinations only):

| Test Case | $v$ | $\theta$ |
| --- | --- | --- |
| WC1 | $0$ | $-90°$ |
| WC2 | $0$ | $90°$ |
| WC3 | $10$ | $-90°$ |
| WC4 | $10$ | $90°$ |

WC4 (maximum velocity combined with maximum joint angle) is precisely the combination most likely to reveal a torque-limit or power-budget defect that neither single-fault test case (TC3 or TC7 alone) would expose.

### Boundary Value Analysis on Non-Numeric Domains

BVA is not restricted to numeric ranges; it generalizes to any ordered or bounded domain:

- **String length boundaries**: minimum/maximum permitted string length for a configuration field (e.g., a robot identifier string with a 1–32 character limit) — test at 0, 1, 32, and 33 characters.
- **Collection size boundaries**: minimum/maximum number of elements in an array or list input (e.g., a waypoint list accepted by a path-planning module with a 1–500 waypoint limit).
- **Time/timing boundaries**: minimum/maximum permitted timeout durations, or boundary conditions around a real-time deadline (e.g., a control loop deadline of exactly 10ms — testing execution completing at 9.9ms, 10.0ms, and 10.1ms).
- **State-count boundaries**: for a bounded queue or buffer (common in robotics message-passing), testing at zero elements, one element, capacity−1, capacity, and capacity+1 (overflow attempt).

### Application to Robotics and Safety-Critical Systems

- **Sensor input validation**: physical sensor ranges (e.g., a LIDAR reporting distance in millimeters with a specified maximum range) are prime BVA targets, since values at or beyond the physical sensor limit often require distinct error-handling code paths (e.g., "no return" vs. "out of range" vs. "valid maximum range").
- **Actuator command limits**: torque, velocity, and position command boundaries in motor-control firmware, where boundary defects can directly cause unsafe actuator behavior (e.g., a boundary-adjacent off-by-one error allowing a joint to command 1° beyond its mechanical limit).
- **Real-time deadline boundaries**: testing schedulability and control-loop behavior precisely at worst-case execution time (WCET) boundaries is a specialized application of BVA to the *timing* domain rather than the *value* domain.
- **Battery/power boundary conditions**: minimum operating voltage boundaries where safe-shutdown or degraded-mode logic must engage — a common source of field defects if boundary logic is off by a small margin.

```mermaid
flowchart TD
    A["Specification: Sensor Range 0-4000mm"] --> B["Partition: below 0 - invalid"]
    A --> C["Partition: 0 to 4000 - valid"]
    A --> D["Partition: above 4000 - invalid / no-return code"]
    B --> E["Test: -1mm"]
    C --> F["Test: 0mm, 1mm, 3999mm, 4000mm"]
    D --> G["Test: 4001mm, sensor no-return sentinel value"]
```

### Advantages and Limitations

**Key Points:**

- Delivers disproportionately high fault-detection value per test case relative to arbitrary interior-partition sampling, due to the empirical concentration of defects at boundaries.
- Directly derivable from specification range statements, supporting requirements-based test traceability required in regulated safety domains.
- Combinatorial cost under worst-case BVA grows as the product of boundary-set sizes across variables, becoming impractical beyond a handful of variables without combinatorial reduction techniques (e.g., pairwise/orthogonal-array selection of boundary combinations).
- Assumes boundaries are correctly and completely specified; an unstated or undocumented internal boundary (e.g., an internal buffer size limit not exposed in the external specification) will not be identified by specification-driven BVA alone — this class of hidden boundary is better addressed by white-box structural testing or code review. [Inference: the prevalence of such undocumented internal boundaries is codebase- and process-dependent and cannot be quantified in general terms.]
- BVA alone does not validate behavior for the bulk of the interior-partition value space; it is a complement to, not a replacement for, equivalence partitioning's interior representative values.

### Comparative Position Among Test Design Techniques

| Technique | Basis | Relationship to BVA |
| --- | --- | --- |
| Equivalence Partitioning | Behavioral classes across input domain | BVA refines EP's representative-value selection toward partition edges |
| Decision Table Testing | Condition/action rule combinations | Complementary; BVA can supply boundary values as condition inputs within table rows |
| State Transition Testing | Finite-state model transitions | Complementary; BVA applies to threshold values that trigger state transitions (e.g., a sensor value crossing a fault threshold) |
| Combinatorial/Pairwise Testing | Interaction coverage across parameters | Used to reduce worst-case BVA's combinatorial explosion across multiple boundary variables |

**Related Topics:**

- Equivalence Partitioning: Partition Identification and Uniformity Hypothesis
- Decision Table Testing for Multi-Condition Business Rules
- State Transition Testing and Threshold-Triggered Transitions
- Pairwise and Orthogonal Array Combinatorial Test Design
- Worst-Case Execution Time (WCET) Boundary Testing for Real-Time Deadlines
- Requirements-Based Test Design and Traceability Matrices
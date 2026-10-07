## Benchmarking Physics Engine Accuracy and Performance

### The Dual Axes of Physics Engine Evaluation

Benchmarking a physics engine requires evaluating two largely distinct, and frequently competing, dimensions: **accuracy** (how closely simulated behavior matches the true physical behavior it is intended to represent) and **performance** (how quickly the engine can compute that behavior, typically measured as achievable simulation steps or real-time factor per unit of wall-clock time). As established across the engine comparisons and time-stepping discussions in this chapter, engines make deliberate design tradeoffs between these axes — a rigorous benchmarking methodology must characterize both, since optimizing for one without regard to the other produces a benchmark that is only half the story.

### Performance Benchmarking Metrics

**Key Points**

- **Real-time factor (RTF)**: The ratio of simulated time to wall-clock time required to compute it — an RTF of 1.0 means the simulation runs exactly as fast as real time, RTF greater than 1.0 means faster than real time (common and often necessary for RL training throughput), and RTF less than 1.0 means the simulation cannot keep pace with real-time requirements, a critical constraint for hardware-in-the-loop or human-interactive simulation use cases.
- **Steps per second (throughput)**: The raw number of simulation timesteps computed per second of wall-clock time, often the more directly relevant metric for RL training contexts where simulated wall-clock realism matters less than raw sample-generation throughput — this metric must always be reported alongside the timestep size used, since a smaller timestep achieving the same steps-per-second represents less simulated time per second than a larger timestep would.
- **Environment-instances-per-second (for parallel engines)**: For GPU-accelerated engines exploiting inter-scene parallelism (as covered under GPU-accelerated physics simulation), aggregate throughput across all simultaneously running environment instances is the more meaningful performance metric than any single instance's individual speed, since the entire value proposition of that parallelization strategy is aggregate throughput at scale.
- **Scaling behavior with scene complexity**: How performance degrades as body count, contact count, or constraint count increases is often more informative than a single fixed-scene performance number, since real applications vary enormously in complexity — a benchmark reporting performance only at one fixed, possibly unrepresentative scene size can misrepresent an engine's suitability for a different target application's actual complexity profile.

### Accuracy Benchmarking Approaches

Because "ground truth" for complex contact-rich dynamics is often unavailable analytically, accuracy benchmarking relies on several complementary strategies, each with different strengths and limitations.

**Key Points**

- **Analytical solution comparison**: For simple systems with known closed-form solutions (a frictionless pendulum, a projectile under gravity alone, an undamped harmonic oscillator, as covered under Newtonian mechanics and energy methods), comparing simulated trajectories against the exact analytical solution provides an unambiguous accuracy measure — but this approach is inherently limited to simple systems, since most robotics-relevant scenarios (contact-rich manipulation, multi-body articulated dynamics with friction) lack closed-form analytical solutions to compare against.
- **Conservation-law validation**: As covered under energy methods and conservation principles, testing whether an engine correctly conserves energy and momentum for idealized isolated, frictionless, unforced systems is a widely used indirect accuracy and stability check — a system exhibiting spurious energy gain or drift under conditions where energy should be conserved indicates either a numerical integration issue or a modeling inaccuracy, even without needing a full analytical ground-truth trajectory for comparison.
- **Cross-engine comparison**: Running the identical scene description (accounting for necessary parameter reconciliation, as covered under scene description languages) across multiple different physics engines and comparing resulting trajectories can reveal where engines diverge, though this approach identifies *disagreement* between engines rather than establishing which engine (if any) is closer to physical ground truth — cross-engine divergence is informative but does not by itself resolve which result is more accurate. [Inference: resolving which engine is "more correct" in a case of cross-engine divergence generally requires either a real-world physical experiment for comparison or a case with an independently known analytical or highly-trusted numerical solution]
- **Real-world experimental comparison**: The most rigorous accuracy validation compares simulated behavior directly against measured behavior of a real physical system under matched conditions — this is the gold-standard approach for sim-to-real fidelity assessment, but is substantially more resource-intensive than purely computational benchmarking, requiring physical hardware, careful experimental controls, and precise measurement instrumentation.

```mermaid
flowchart TD
    A["Physics Engine Accuracy Benchmarking"] --> B["Analytical Solution Comparison"]
    A --> C["Conservation-Law Validation"]
    A --> D["Cross-Engine Comparison"]
    A --> E["Real-World Experimental Comparison"]
    B --> F["Limited to simple systems with closed-form solutions"]
    C --> G["Indirect: detects numerical/modeling errors without full ground truth"]
    D --> H["Reveals disagreement, not necessarily which engine is correct"]
    E --> I["Gold standard, but resource-intensive"]
```

### Standardized Benchmark Suites and Test Scenarios

**Key Points**

- Common benchmark scenario categories used across physics engine evaluation include: **stacking stability** (how many rigid boxes can be stacked before the simulation exhibits visible instability or drift, testing constraint-solver convergence under coupled contacts), **friction cone accuracy** (does a body on an inclined plane at an angle below the friction angle remain correctly static, per the Coulomb friction model covered under friction models), **restitution/bounce accuracy** (does a dropped ball's bounce height sequence match the expected decay pattern for a given coefficient of restitution), and **joint constraint drift** (how much does a constrained joint's position error accumulate over a long simulated duration, testing the stabilization techniques covered under constraint solvers).
- Reinforcement learning-oriented benchmarking increasingly emphasizes **task-based benchmarks** — standardized locomotion or manipulation tasks (from established RL benchmark suites) run identically across multiple engines, comparing not just raw simulation speed but downstream metrics such as policy training sample efficiency or final achieved task performance, reflecting the reality that for RL applications, an engine's practical value is ultimately measured by learning outcomes rather than physics accuracy in isolation. [Inference: the degree to which raw physics accuracy correlates with downstream RL training success is an active empirical question rather than a settled, universally quantified relationship]
- Benchmark result comparability across engines requires careful control of confounding variables — timestep size, solver iteration count, and contact stiffness/damping parameters (as covered under time-stepping schemes and material properties) all substantially affect both speed and accuracy independently of the underlying engine's inherent capability, meaning a naive "engine A vs. engine B" benchmark that fails to match these configuration parameters as closely as possible may simply be comparing different configuration choices rather than genuine engine-to-engine differences. [Inference: achieving genuinely fair, configuration-matched cross-engine comparisons is a known methodological challenge in physics engine benchmarking literature, though the precise degree of difficulty varies by how directly comparable the engines' configuration parameters are]

### The Accuracy-Performance Tradeoff Curve

**Example**

Consider benchmarking two engines on an identical contact-rich manipulation scene: Engine A might achieve substantially higher steps-per-second throughput using a smooth, regularized contact model and few solver iterations, while Engine B achieves markedly better joint-drift and stacking-stability accuracy using a more exact LCP-based solver with many iterations, at correspondingly lower throughput. Neither result alone identifies a "better" engine in the abstract — the appropriate choice depends entirely on the downstream application's specific tolerance for contact inaccuracy versus its need for raw throughput, exactly the kind of application-specific tradeoff introduced under comparing physics engines. Reporting only one axis (pure speed, or pure accuracy) without the other systematically misrepresents this tradeoff to a reader trying to select an engine for their own application.

**Key Points**

- Because most engines expose tunable parameters that directly trade accuracy for performance (solver iteration count, timestep size, contact stiffness/regularization), a meaningful benchmark should ideally report **accuracy-versus-performance curves** across a range of these settings for each engine, rather than single point estimates — a single-point comparison risks comparing one engine's fast-but-inaccurate configuration against another's slow-but-accurate configuration, an unfair and uninformative comparison. [Inference: the practical feasibility of producing full accuracy-versus-performance curves depends on the resources available for a given benchmarking effort, and single-point comparisons remain common in practice despite this limitation]
- Hardware dependency is a significant confound in performance benchmarking specifically: GPU-accelerated engines' reported performance is tied closely to the specific GPU model and its available parallel throughput, meaning cross-engine performance comparisons are only meaningful when conducted on identical (or at least comparable) hardware, and published benchmark numbers should always be interpreted alongside their stated hardware configuration rather than treated as hardware-independent, universal figures.

### Practical Benchmarking Recommendations

**Key Points**

- When benchmarking for a specific target application (rather than general engine comparison), the most informative approach uses **representative scenes drawn from or closely resembling the actual target use case** (the specific robot morphology, contact scenarios, and complexity level intended for production use) rather than generic, possibly unrepresentative standardized test scenes, since engine performance and accuracy characteristics can vary substantially based on scene-specific factors (contact density, constraint topology, presence of closed kinematic loops) that a generic benchmark may not capture. [Inference: this recommendation follows general software-benchmarking best practice of representative workload testing, applied specifically to physics simulation]
- Reproducibility of benchmark results (as covered under deterministic versus stochastic simulation) should itself be verified and reported — a performance or accuracy benchmark run only once, without characterizing run-to-run variance (from non-deterministic parallel execution, or from stochastic elements such as randomized initial conditions), risks reporting a result that is not representative of the engine's typical behavior, particularly for performance metrics that can vary due to system-level factors (thermal throttling, other concurrent system load) independent of the engine itself.

**Conclusion**

Rigorous physics engine benchmarking requires deliberately separating and independently characterizing accuracy and performance rather than conflating them into a single undifferentiated notion of "which engine is better," since the entire point of engine diversity across PhysX, Bullet, ODE, DART, MuJoCo, and Newton (as covered under comparing physics engines) is that each occupies a different point along this tradeoff space suited to different applications. A benchmarking methodology that reports accuracy-versus-performance curves across representative, application-relevant scenes, on clearly specified and comparable hardware, with reproducibility characterized rather than assumed, provides the most actionable basis for engine selection.

**Related Topics**

- Comparing physics engines: PhysX, Bullet, ODE, DART, MuJoCo, Newton
- Time-stepping schemes and simulation stability (timestep/iteration tuning for benchmarks)
- Deterministic versus stochastic simulation (reproducibility in benchmark results)
- Energy methods and conservation principles (conservation-law validation techniques)
- Sim-to-real transfer and real-world experimental validation
- GPU-accelerated physics simulation principles (hardware-dependent performance factors)
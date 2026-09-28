## Strategy and Factory Patterns for Interchangeable Algorithms

### Overview

While the Strategy and Factory patterns were introduced in the context of hardware abstraction, their application to *interchangeable algorithms*—path planners, perception backends, control laws, grasp strategies—is a distinct and equally important use case in robotic software design. Here the variability isn't across hardware revisions but across algorithmic approaches to the same conceptual problem, each with different performance characteristics, computational cost, and applicability conditions. This topic focuses specifically on structuring algorithm interchangeability: selecting, composing, and runtime-switching between algorithmic implementations in a way that supports experimentation, tuning, and mission-adaptive behavior.

### Strategy Pattern for Algorithmic Interchangeability

**Core structure**: define a common interface for the algorithmic operation, implement multiple concrete algorithms behind it, and let the context class hold a reference to whichever strategy is currently selected.

```cpp
// Strategy interface for path planning algorithms
class IPathPlanner {
public:
    virtual ~IPathPlanner() = default;
    virtual Path plan(const Pose& start, const Pose& goal,
                       const OccupancyGrid& map) = 0;
    virtual std::string name() const = 0;
};

class AStarPlanner : public IPathPlanner {
public:
    Path plan(const Pose& start, const Pose& goal,
               const OccupancyGrid& map) override {
        // grid-based A* search
    }
    std::string name() const override { return "AStar"; }
};

class RRTStarPlanner : public IPathPlanner {
public:
    Path plan(const Pose& start, const Pose& goal,
               const OccupancyGrid& map) override {
        // sampling-based RRT* search
    }
    std::string name() const override { return "RRTStar"; }
};

class NavigationContext {
    std::unique_ptr<IPathPlanner> planner_;
public:
    explicit NavigationContext(std::unique_ptr<IPathPlanner> p)
        : planner_(std::move(p)) {}
    void setPlanner(std::unique_ptr<IPathPlanner> p) {
        planner_ = std::move(p);
    }
    Path computePath(const Pose& start, const Pose& goal,
                       const OccupancyGrid& map) {
        return planner_->plan(start, goal, map);
    }
};
```

**Key Points**

- Algorithmic Strategy differs from the hardware-variant use case in an important way: the choice between algorithms is often a genuine *engineering trade-off decision* (A* is typically faster and more predictable in structured environments; RRT* handles high-dimensional or cluttered spaces better but with less predictable runtime) rather than a fixed hardware fact—this makes runtime or configuration-based switching, and the ability to compare strategies empirically, a first-class design goal rather than an incidental convenience.
- Each concrete strategy should expose enough metadata (like `name()`, and ideally computational cost characteristics) to support logging, comparison, and runtime decision-making about which strategy to select for a given situation.

### Factory Pattern for Algorithm Selection

**Use Case**: selecting the appropriate algorithm implementation based on runtime context—mission profile, environment characteristics, available compute budget—rather than a fixed configuration choice made once at startup.

```cpp
class PathPlannerFactory {
public:
    static std::unique_ptr<IPathPlanner> create(
            const EnvironmentProfile& env, const ComputeBudget& budget) {
        if (env.is_structured_indoor && budget.cpu_headroom_percent > 20) {
            return std::make_unique<AStarPlanner>();
        } else if (env.has_dynamic_obstacles || env.dimensionality > 2) {
            return std::make_unique<RRTStarPlanner>();
        }
        return std::make_unique<AStarPlanner>();  // conservative default
    }
};
```

**Key Points**

- Unlike the hardware-variant Factory (which typically selects based on a fixed, known hardware revision), an algorithm-selection Factory can incorporate dynamic, situational criteria—making the selection logic itself a piece of engineering judgment that should be documented, tested, and ideally traceable to the requirements or scenarios (from operational scenario modeling) that motivated choosing one algorithm over another for a given situation.
- A conservative, well-understood default (falling back to the more predictable A* above) is a common defensive pattern when selection criteria don't clearly indicate one algorithm—preferring predictability over potentially-better-but-less-certain performance when the decision is ambiguous.

### Combining Strategy and Factory with Runtime Switching

For systems needing to switch algorithms *during* operation (not just at initialization), the Strategy and Factory patterns combine with a monitoring/decision component that triggers re-selection based on observed conditions:

```mermaid
flowchart TD
    A[Navigation Context - Active Strategy] --> B[Execute current planning strategy]
    B --> C{Monitor: planning success rate,<br/>compute time, environment change}
    C -- Performance degraded or<br/>environment changed --> D[Factory: reselect strategy<br/>based on current conditions]
    D --> E[Context: setStrategy new selection]
    E --> A
    C -- Performing within bounds --> A
```

**Key Points**

- Runtime strategy switching should have explicit hysteresis or minimum-dwell-time logic to avoid rapid oscillation between strategies when conditions are borderline (e.g., an environment metric fluctuating near the selection threshold)—switching algorithms too frequently can itself introduce instability or wasted computation from repeated re-initialization.
- Every strategy switch should be logged with the triggering condition, since this is frequently the first thing investigated when diagnosing unexpected navigation behavior—an undocumented, silent algorithm switch mid-mission is a common source of confusing field debugging sessions.

### A/B Comparison and Empirical Algorithm Evaluation

A specific benefit of Strategy-based algorithm interchangeability in robotics is supporting **structured empirical comparison** between algorithms, both offline (simulation) and in staged field deployment:

**Key Points**

- Because all algorithm variants share a common interface, the same test harness (simulation scenarios, HIL bench tests) can be run against each strategy implementation to produce directly comparable performance data (success rate, path quality, computation time)—this is the same testability benefit the HAL design patterns provide for hardware variants, applied to algorithms instead.
- This structure directly supports the canary/feature-flag-gated rollout pattern from trunk-based development for continuously deployed robots: a new planning algorithm can be deployed as an additional Strategy implementation, enabled for a canary subset of the fleet via configuration, and compared against the existing default before full rollout—without requiring separate binaries or branches per algorithm variant.

**Example: comparative evaluation harness concept**

```python
strategies = {
    "astar": AStarPlanner(),
    "rrtstar": RRTStarPlanner(),
}

results = {}
for name, planner in strategies.items():
    results[name] = run_scenario_suite(planner, test_scenarios)

# results now directly comparable: success_rate, avg_path_length,
# avg_compute_time_ms per strategy across the same scenario set
```

### Configuration-Driven vs. Code-Driven Strategy Selection

**Key Points**

- For strategies that don't need runtime switching based on dynamic conditions, a simpler configuration-driven selection (reading the desired strategy name from a config file at startup, looked up in a registry/map) is often preferable to a full Factory with embedded decision logic—reserving the more complex conditional Factory pattern for cases where the selection genuinely depends on runtime-observed conditions rather than a fixed deployment choice.
- This connects to the versioning/configuration bundle practices discussed for firmware/software/config versioning: which algorithm strategy is active for a given deployment should be part of the versioned configuration bundle, traceable alongside the software and firmware versions it was validated against.

### Performance Considerations

**Key Points**

- As with the HAL design patterns generally, Strategy's virtual dispatch introduces a small overhead—for algorithm selection this is typically negligible relative to the algorithm's own computation time (path planning computation dwarfs a single virtual call), unlike the tightest hard-real-time control loops where dispatch overhead was a more significant concern; algorithmic Strategy use is therefore less likely to need a compile-time-polymorphic alternative than hardware-abstraction Strategy use on a control loop's critical path.
- Where algorithm switching involves expensive re-initialization (loading a different neural network model, rebuilding a search data structure), the switching logic should account for and bound this transition cost, potentially preloading or warm-starting the next likely strategy rather than incurring full initialization latency at the moment of switch.

### Common Anti-Patterns

- **Hardcoding a single algorithm implementation with conditional branches inside it** to approximate different behaviors, rather than genuinely separating implementations behind a Strategy interface—this reintroduces exactly the tangled, hard-to-test conditional logic Strategy is meant to eliminate.
- **Runtime strategy switching without hysteresis**, causing oscillation between algorithms under borderline conditions.
- **Silent, unlogged strategy switches**, complicating field diagnosis of navigation or planning behavior changes.
- **Embedding complex, undocumented situational selection logic directly in a Factory** without tracing that logic back to the scenarios or requirements that justify the selection criteria.
- **Comparing algorithm strategies using non-identical test harnesses or scenario sets**, undermining the validity of an A/B comparison meant to inform which strategy should be the default.

**Conclusion**

Strategy and Factory patterns applied to interchangeable algorithms provide the structural foundation for principled algorithm selection, empirical comparison, and safe runtime or staged-rollout switching between planning, perception, or control algorithm variants. The key robotics-specific practices are: exposing enough metadata per strategy to support meaningful comparison, applying hysteresis and logging discipline to any runtime switching logic, using a common test harness across strategy variants for valid empirical comparison, and choosing between simple configuration-driven selection and dynamic condition-based Factory selection based on whether the use case genuinely requires adapting to runtime-observed conditions.

**Related Topics**

- Design Patterns for Hardware Abstraction Layers
- Trunk-Based Development for Continuously Deployed Robots
- Versioning Firmware, Software, and Configuration Together
- Use Case and Operational Scenario Modeling
- SOLID Principles Applied to Robotic Codebases
- Writing Verifiable Acceptance Criteria for Robotic Behaviors
## Scoping an End-to-End Simulation or Digital Twin Project


### Overview

**Scoping** is the disciplined process of deciding what a project will and will not deliver, for whom, under which constraints, and how success will be judged. In a simulation or digital twin capstone, scoping is the single strongest predictor of whether the project finishes as a coherent, demonstrable, portfolio-worthy artifact or stalls as an unfinished collection of components.

Three definitions anchor this topic:

- **Simulation:** a computational model that reproduces the behavior of a system under specified conditions, used for analysis, design, training, or prediction. A simulation may run entirely offline and need no connection to a real system.
- **Digital twin:** a virtual representation of a specific physical asset, process, or system that is kept synchronized with its real counterpart through data flows and used to monitor, predict, or support decisions. The defining difference from a plain simulation is the **persistent, bidirectional (or at least ingesting) coupling to a real or emulated physical system**.
- **End-to-end:** the project spans the full chain from data or physical inputs, through modeling and computation, to a decision, visualization, or actuation output, together with the validation evidence that justifies trusting it. "End-to-end" does not mean "large"; it means *complete along a thin vertical slice*.

A common failure mode in capstones is building a broad, shallow, or purely horizontal system (a beautiful 3D scene, or a sophisticated physics engine) that is never connected to data, a decision, or validation evidence. Good scoping favors a **narrow vertical slice with credible validation** over a wide, unvalidated system.

**Key Points**

- Scope around a **decision or question**, not around a technology.
- Prefer a **thin, complete pipeline** (input, model, output, validation) over a thick partial one.
- Define **acceptance criteria and validation evidence** before writing code.
- Explicitly document **out-of-scope items and assumptions**; this is a strength in a portfolio, not a weakness.
- Plan for the **portfolio artifact** (repository, demo, report) from day one.

### Scoping Workflow

```mermaid
flowchart TB
    A["1. Frame the problem & decision"] --> B["2. Identify stakeholders & users"]
    B --> C["3. Define twin / simulation purpose & fidelity requirements"]
    C --> D["4. Inventory data, tools, and constraints"]
    D --> E["5. Decompose into a vertical slice (MVP)"]
    E --> F["6. Define metrics, acceptance criteria, validation plan"]
    F --> G["7. Risk & feasibility assessment"]
    G --> H["8. Plan: milestones, buffer, deliverables"]
    H --> I{"Feasible within time & resources?"}
    I -->|"No"| J["Cut scope: reduce fidelity, breadth, or features"]
    J --> E
    I -->|"Yes"| K["9. Freeze scope baseline & begin build"]
    K --> L["10. Scope-change control & periodic re-baselining"]
```

The loop between feasibility assessment and decomposition is deliberate: scoping is iterative, and the honest answer to "does this fit?" is often "not yet."

### Step 1: Frame the Problem and the Decision

Start with a **decision statement**: *Who will decide what, using what information, and how will this project improve that decision?*

| Weak Framing | Stronger Framing |
| --- | --- |
| "Build a digital twin of a robot arm." | "Predict, from live joint-current telemetry, whether a pick-and-place cell will exceed its motor thermal limit within the next 30 minutes, so an operator can schedule a cool-down." |
| "Simulate a warehouse." | "Determine the smallest AMR fleet size that keeps mean order-picking latency under 4 minutes at forecast peak demand." |
| "Create a 3D model of a hospital." | "Forecast next-4-hour emergency-department occupancy from admissions data to trigger surge staffing." |
| "Make a drone simulator." | "Evaluate whether a candidate waypoint-following controller keeps cross-track error below 0.5 m under 8 m/s gusts." |

A strong framing has four ingredients:

1. **A specific user or stakeholder** (operator, engineer, planner, researcher).
2. **A decision or question** with a measurable outcome.
3. **A time horizon** (real-time, minutes, days, design-time).
4. **An action** the model output would inform or trigger.

A useful template:

> *For [user], the [twin/simulation] will [predict/estimate/evaluate/optimize] [quantity] so that they can [decision/action], with accuracy sufficient to [threshold], within [latency/time budget].*

### Step 2: Classify the Project Type

Different project types demand different scoping emphasis.

| Type | Defining Trait | Typical Scope Emphasis | Portfolio Signal |
| --- | --- | --- | --- |
| Pure simulation study | Offline model, experiments and analysis | Model validity, experiment design, uncertainty quantification | Rigor, analytical depth |
| Simulation-based design/optimization | Simulation used to search a design space | Parameterization, objective functions, optimization method | Engineering judgment |
| Digital shadow | One-way data flow from real system to model | Data pipeline, state estimation, visualization | Data engineering + modeling |
| Digital twin (monitoring/prediction) | Synchronized model with forecasts | Synchronization, drift handling, forecasting | Systems integration |
| Digital twin (control/actuation) | Model influences the physical system | Safety, latency, fail-safes | Robotics and control rigor |
| Sim-to-real learning project | Train in simulation, deploy on hardware | Domain randomization, calibration, transfer evaluation | Machine learning + robotics |
| Virtual commissioning / HIL | Real controller tested against a virtual plant | Interface fidelity, real-time execution | Industrial automation |

**Digital shadow vs. digital twin** is a scoping choice with large consequences. A common, defensible capstone strategy is to build a *shadow* first (one-way ingestion, synchronization, state estimation) and add a *twin* feature (predictive or advisory output) as a stretch goal, rather than committing to closed-loop actuation up front.

### Step 3: Define Purpose and Fidelity Requirements

Fidelity should be the **minimum sufficient to support the decision**, not the maximum achievable. Higher fidelity increases cost superlinearly (development, calibration data, compute, and validation effort).

**Fidelity dimensions to specify separately:**

| Dimension | Options (low to high) |
| --- | --- |
| Geometric | Boxes/primitives, simplified meshes, CAD-derived, scanned |
| Physical | Kinematic only, rigid-body dynamics, contact/friction, flexible bodies, multiphysics |
| Behavioral | Scripted, rule-based, statistical, learned, physics-informed |
| Temporal | Offline batch, faster-than-real-time, real-time, hard real-time |
| Sensor/actuator | Ideal, noisy, latency-and-dropout modeled, hardware-in-the-loop |
| Environment | Static, parametric variations, stochastic, recorded-replay |
| Data coupling | None, replayed logs, streaming, live bidirectional |

A **fidelity-to-decision matrix** helps justify choices:

| Decision Need | Minimum Physical Fidelity | Rationale |
| --- | --- | --- |
| Fleet sizing | Queueing/discrete-event, simple kinematics | Interactions matter more than dynamics |
| Path-planning validation | Kinematic + occupancy map | Collision and reachability dominate |
| Controller tuning | Rigid-body dynamics with actuator limits and latency | Stability depends on dynamics and delay |
| Grasp-success prediction | Contact/friction model with sensor noise | Contact physics drives outcomes |
| Thermal-limit prediction | Lumped thermal model with measured loads | A simple RC model may suffice |

**Fidelity budgeting rule of thumb:** put fidelity where the *sensitivity of the decision* to the model error is highest, and keep everything else deliberately crude. A sensitivity analysis on a rough first model quickly reveals which components deserve refinement.

### Step 4: Inventory Data, Tools, Hardware, and Constraints

Before committing scope, inventory what you actually have.

| Resource Category | Questions to Answer |
| --- | --- |
| Data | Do real data exist? What volume, quality, labeling, licensing, and access? Can synthetic or public datasets substitute? |
| Hardware | Is physical hardware available (robot, sensors, embedded boards)? If not, is an emulator or public dataset adequate? |
| Software | Which simulator, middleware, and language ecosystem fit your skills and the timeline? |
| Compute | Local CPU/GPU, cloud budget, real-time constraints? |
| Knowledge | Which components require skills you must still learn? (Estimate learning time explicitly.) |
| Time | Total available effort in hours, not calendar weeks alone |
| Access and permissions | Are there confidentiality, safety, or ethical restrictions on data or hardware? |

**Data availability is the most common hidden scope killer.** If a twin requires live telemetry that you cannot obtain, you must decide early between: (a) public datasets, (b) a hardware or simulator-generated "ground truth" stand-in, or (c) a redefined project that relies on synthetic data with clearly stated limitations. Each is valid when disclosed honestly.

**A "physical system" can be emulated.** A common capstone pattern is to use a high-fidelity simulator as the *stand-in physical system* (the "plant"), generate telemetry from it, and build the twin as a *separate, lower-fidelity model* that ingests that telemetry. This demonstrates the full twin architecture, including synchronization and drift, without requiring hardware. The limitation (the "real" system is itself simulated) must be stated.

### Step 5: Decompose into a Vertical Slice

An end-to-end project has a canonical chain. Scoping means choosing a **thin implementation of every link**, then thickening selectively.

```mermaid
flowchart LR
    S["Source: hardware / simulator / dataset"] --> I["Ingestion & time alignment"]
    I --> Q["Data quality checks"]
    Q --> E["State estimation / calibration"]
    E --> M["Model: physics / statistical / learned"]
    M --> F["Forecast / what-if / optimization"]
    F --> O["Output: dashboard / alert / recommendation / actuation"]
    O --> V["Validation against ground truth"]
    V -->|"error, drift"| E
```

**Minimum Viable Twin (MVT)** or **Minimum Viable Simulation (MVS):** the smallest version that touches every link and yields a validated, demonstrable result.

**Scope layering (MoSCoW prioritization)**

| Priority | Definition | Example (robot-cell thermal twin) |
| --- | --- | --- |
| Must have | Project fails without it | Telemetry ingestion, lumped thermal model, prediction vs. measured comparison, validation report |
| Should have | Important but a workaround exists | Drift detection, parameter re-estimation, basic dashboard |
| Could have | Desirable if time permits | Uncertainty bands, what-if scenarios, alerting |
| Won't have (this release) | Explicitly deferred | Closed-loop control, multi-robot scaling, 3D visualization |

Documenting **Won't have** items is a scoping best practice and reads as maturity in a portfolio.

**Work breakdown structure (WBS).** Decompose deliverables into tasks of roughly 4 to 16 hours each. Tasks larger than that hide uncertainty; tasks smaller add tracking overhead.

```plaintext
WBS example: Robot-cell thermal digital twin
1. Foundation
   1.1 Repository, environment, CI, data schema
   1.2 Data source (simulator or dataset) and telemetry generator
2. Data pipeline
   2.1 Ingestion (MQTT or file replay) and timestamp alignment
   2.2 Quality checks (range, flatline, missing data)
3. Modeling
   3.1 Lumped thermal model (RC) implementation
   3.2 Parameter identification from data
   3.3 State estimator (Kalman filter)
4. Prediction and decision layer
   4.1 30-minute-ahead forecast with uncertainty
   4.2 Threshold-exceedance alerting
5. Validation
   5.1 Train/validation/test split by time
   5.2 Metrics computation and report
   5.3 Sensitivity and failure-case analysis
6. Presentation
   6.1 Dashboard or notebook demo
   6.2 README, architecture diagram, write-up
   6.3 Demo video
```

### Step 6: Define Metrics, Acceptance Criteria, and the Validation Plan

**Write acceptance criteria before building.** This prevents post-hoc goalpost shifting and makes the portfolio claim credible.

**Categories of metrics**

| Category | Example Metrics |
| --- | --- |
| Model accuracy | RMSE, MAE, MAPE, R², max error, coverage of prediction intervals |
| Decision quality | Precision/recall of alerts, false-alarm rate, lead time, cost or throughput improvement |
| Synchronization | End-to-end latency, staleness, drift over time, recovery time after data dropout |
| Performance | Real-time factor, throughput, memory, energy |
| Robustness | Performance under noise, missing data, parameter perturbation |
| Reproducibility | Deterministic reruns, seed control, environment pinning |
| Usability | Time-to-insight for a test user, clarity of outputs |

**Verification vs. validation**

- **Verification:** "Did I build the model right?" Unit tests, conservation checks (energy, mass), comparison to analytical solutions, convergence studies.
- **Validation:** "Did I build the right model?" Comparison against independent real or high-fidelity data on cases not used in calibration.

**A credible validation plan includes:**

1. **A held-out test set** chosen to be representative and, where relevant, **temporally separated** from training and calibration data (avoid leakage).
2. **A baseline** for comparison (a naive persistence forecast, a linear model, a simple heuristic). A twin that cannot beat a trivial baseline has not demonstrated value.
3. **Stress cases** (out-of-distribution conditions, sensor failures, extreme parameter values).
4. **Uncertainty reporting** (confidence or prediction intervals, multiple stochastic replications).
5. **A statement of the validated domain**, meaning the range of conditions over which the model is claimed to hold.

A useful skill-score formulation compares the model against a baseline:

$$\text{Skill} = 1 - \frac{\text{MSE}_{\text{model}}}{\text{MSE}_{\text{baseline}}}$$

A skill of 0 means no improvement over the baseline; 1 would be perfect prediction; negative values mean the model is worse than the baseline.

For stochastic simulations, the number of replications $n$ needed to estimate a mean output within a half-width $h$ at confidence level $1-\alpha$ is approximately:

$$n \approx \left(\frac{z_{1-\alpha/2}\,s}{h}\right)^{2}$$

where $s$ is the sample standard deviation from a pilot run and $z_{1-\alpha/2}$ the standard normal quantile (about 1.96 for 95% confidence). Using a normal approximation is standard for pilot planning; small pilot samples warrant the Student $t$ quantile instead.

**Example: an acceptance-criteria specification as version-controlled code**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class AcceptanceCriteria:
    """Written BEFORE building. Changes require a documented scope-change entry."""
    forecast_horizon_min: int = 30
    max_rmse_degC: float = 2.0                 # on held-out test period
    min_skill_vs_persistence: float = 0.20     # must beat persistence baseline by >= 20% in MSE
    max_false_alarm_per_day: float = 1.0
    min_alert_lead_time_min: float = 10.0
    max_pipeline_latency_s: float = 2.0
    interval_coverage_target: float = 0.90     # nominal 90% interval should cover >= ~88-92%

def evaluate(results: dict, crit: AcceptanceCriteria) -> dict:
    checks = {
        "rmse":        results["rmse"] <= crit.max_rmse_degC,
        "skill":       results["skill"] >= crit.min_skill_vs_persistence,
        "false_alarm": results["false_alarms_per_day"] <= crit.max_false_alarm_per_day,
        "lead_time":   results["median_lead_time_min"] >= crit.min_alert_lead_time_min,
        "latency":     results["p95_latency_s"] <= crit.max_pipeline_latency_s,
        "coverage":    abs(results["interval_coverage"] - 0.90) <= 0.03,
    }
    return {"passed": all(checks.values()), "checks": checks}

# Example use after an evaluation run
results = {"rmse": 1.7, "skill": 0.34, "false_alarms_per_day": 0.6,
           "median_lead_time_min": 14.0, "p95_latency_s": 1.1, "interval_coverage": 0.89}
print(evaluate(results, AcceptanceCriteria()))
```

**Output** (illustrative)



```
{'passed': True, 'checks': {'rmse': True, 'skill': True, 'false_alarm': True, 'lead_time': True, 'latency': True, 'coverage': True}}
```

### Step 7: Risk and Feasibility Assessment

Identify risks early, estimate their likelihood and impact, and plan mitigations or scope reductions.

| Risk | Likelihood | Impact | Mitigation |
| --- | --- | --- | --- |
| Real data unavailable or too noisy | High | High | Use public datasets or a simulator-as-plant; state limitation |
| Simulator learning curve exceeds estimate | Medium | High | Time-box a spike task (1 to 2 days) before committing |
| Sim-to-real gap invalidates results | High (if hardware) | High | Calibrate with measured data; report gap quantitatively |
| Real-time constraint unattainable | Medium | Medium | Relax to near-real-time; profile early |
| Scope creep from "one more feature" | High | Medium | Frozen baseline plus change-control log |
| Toolchain/version breakage | Medium | Medium | Pin dependencies; containerize |
| Hardware failure or access loss | Medium | High | Recorded datasets as fallback; emulation path |
| Integration complexity between components | High | High | Integrate a crude end-to-end pipeline in the first third of the project |
| Validation data leakage | Medium | High | Time-based splits; independent test set locked away |
| Team/time attrition | Medium | High | Modular deliverables; incremental demos |

**Risk score** can be computed as a simple product of likelihood and impact ratings, useful for ranking:

$$\text{Risk score} = L \times I, \qquad L, I \in \{1,\dots,5\}$$

Address the highest-scoring risks with **spike tasks** early: short experiments whose only purpose is to reduce uncertainty (for example, "can I stream telemetry from the simulator at 100 Hz into a database within 1 ms latency?").

**Feasibility check via effort estimation.** Use three-point estimation for uncertain tasks:

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$

where $O$ is the optimistic, $M$ the most likely, and $P$ the pessimistic estimate (PERT). Sum the expected values for the plan and add a **contingency buffer** (commonly 20 to 40% for projects with substantial unknowns) rather than assuming everything goes to plan. [Inference] Software and research projects systematically underestimate effort, so applying a personal historical correction factor, if you have one, is prudent.

**Example: PERT-based schedule estimate with contingency and Monte Carlo confidence**

```python
import numpy as np

# (task, optimistic, most likely, pessimistic) in hours
tasks = [
    ("Environment, repo, CI",            4,  8, 16),
    ("Telemetry source / generator",     8, 16, 40),
    ("Ingestion & time alignment",       8, 16, 32),
    ("Data quality checks",              4,  8, 16),
    ("Thermal model implementation",     8, 16, 32),
    ("Parameter identification",         8, 20, 48),
    ("State estimator (Kalman)",         8, 16, 40),
    ("Forecast + uncertainty",           8, 16, 32),
    ("Alerting logic",                   4,  8, 16),
    ("Validation & metrics",            12, 24, 48),
    ("Dashboard / demo",                 8, 20, 40),
    ("Documentation & write-up",         8, 16, 24),
]

O = np.array([t[1] for t in tasks], float)
M = np.array([t[2] for t in tasks], float)
P = np.array([t[3] for t in tasks], float)
E = (O + 4 * M + P) / 6
sigma = (P - O) / 6

print(f"Expected total effort: {E.sum():.0f} h")
print(f"Approx. std dev of total (independent tasks): {np.sqrt((sigma**2).sum()):.0f} h")

# Monte Carlo using triangular distributions (a common practical approximation)
rng = np.random.default_rng(0)
samples = np.array([rng.triangular(o, m, p, 20000) for o, m, p in zip(O, M, P)]).sum(axis=0)
for q in (50, 80, 90):
    print(f"P{q} total effort: {np.percentile(samples, q):.0f} h")

available_hours = 220
prob_fit = (samples <= available_hours).mean()
print(f"Probability of finishing within {available_hours} h (independent-task assumption): {prob_fit:.2f}")
```

Tasks in real projects are correlated (a delayed data source delays many downstream tasks), so the independence assumption in such simulations tends to **understate** total-duration variance. Treat output percentiles as optimistic.

### Step 8: Define Deliverables and the Portfolio Artifact

A portfolio project is judged by what a reviewer can inspect in minutes. Plan the artifact alongside the technical work.

| Deliverable | Purpose | Quality Bar |
| --- | --- | --- |
| Repository | Primary evidence of engineering | Clean structure, README with quick start, pinned dependencies, tests, CI badge |
| Architecture diagram | Communicates system design | One page; shows data flow, components, boundaries |
| Scope statement | Demonstrates professional scoping | Problem, users, in/out-of-scope, assumptions, acceptance criteria |
| Validation report | Provides credibility | Metrics, baselines, plots, limitations, failure cases |
| Demo (video or live) | Shows the system working end to end | 2 to 5 minutes; shows input, model, output, and comparison to ground truth |
| Reproducibility package | Enables independent verification | One-command run; fixed seeds; sample data; container or lockfile |
| Technical write-up or blog post | Communicates reasoning and lessons | Decisions, trade-offs, what failed, what you would do next |
| Decision log / ADRs | Shows engineering judgment | Short records of key design decisions and alternatives rejected |

**Recommended repository layout**

```plaintext
project-root/
├── README.md                 # Problem, results summary, quick start, architecture figure
├── docs/
│   ├── scope.md              # Scope statement, MoSCoW, assumptions, acceptance criteria
│   ├── architecture.md
│   ├── validation_report.md
│   ├── decisions/            # ADR-0001-simulator-choice.md, ...
│   └── risks.md
├── src/
│   ├── ingestion/
│   ├── models/
│   ├── estimation/
│   ├── forecasting/
│   └── app/                  # dashboard or CLI
├── sim/                      # simulator configs / worlds / plant models
├── data/
│   ├── raw/                  # (small samples only; large data linked or downloaded by script)
│   └── processed/
├── notebooks/                # exploration and figures
├── tests/                    # unit, integration, regression, model-verification tests
├── scripts/                  # reproduce_results.sh, download_data.sh
├── Dockerfile / environment.yml / pyproject.toml
└── .github/workflows/ci.yml
```

### Step 9: Architecture Decisions and Technology Selection

Choose technology **after** the decision, fidelity, and constraints are set, and prefer tools you can operate confidently within the schedule.

| Concern | Considerations | Example Options |
| --- | --- | --- |
| Simulator | Physics fidelity, sensor support, ecosystem, license, learning curve | Gazebo, MuJoCo, NVIDIA Isaac Sim, PyBullet, Webots, CARLA, SUMO, SimPy, Modelica/OpenModelica |
| Robotics middleware | Standard interfaces, community, tooling | ROS 2 |
| Twin/asset modeling | Semantic structure, cloud integration | Custom graph model, Eclipse Ditto, Azure Digital Twins, AWS IoT TwinMaker |
| Messaging | Latency, delivery guarantees, simplicity | MQTT, ZeroMQ, Kafka, ROS 2 topics |
| Storage | Time-series volume and queries | TimescaleDB, InfluxDB, SQLite/Parquet for small projects |
| State estimation | Model type and nonlinearity | Kalman/EKF/UKF, particle filters, moving-horizon estimation |
| ML | Data volume, interpretability | scikit-learn, PyTorch, JAX; physics-informed approaches when data are scarce |
| Visualization | Audience and effort | Grafana, Streamlit, Plotly Dash, web front end, Unity/Unreal for 3D |
| Reproducibility | Environment control | Docker, conda/uv/poetry lockfiles, DVC or Git LFS for data |
| CI and testing | Automated regression checks | GitHub Actions, pytest |

**Build vs. buy vs. reuse:** favor reusing established libraries and standard formats (URDF/SDF for robot descriptions, FMI/FMU for model exchange, standard message schemas) over custom infrastructure. Original contribution should sit in the *modeling, integration, and validation insight*, not in reimplementing solved plumbing.

**Decoupling for flexibility.** Define **interfaces** (data schemas and APIs) between the plant/data source, ingestion, model, and application layers so that a component can be swapped (for example, replacing a simulated plant with real hardware or a recorded dataset) without rewriting the rest. This is the technical basis for the "emulated physical system now, real hardware later" strategy.

**Example: a minimal interface contract for swapping data sources**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import Iterator, Mapping

@dataclass(frozen=True)
class Telemetry:
    t: float                      # seconds since epoch or scenario start (declare which!)
    values: Mapping[str, float]   # e.g., {"joint1_current_A": 3.2, "motor1_temp_C": 41.0}
    quality: Mapping[str, bool]   # per-channel validity flags

class TelemetrySource(ABC):
    @abstractmethod
    def stream(self) -> Iterator[Telemetry]: ...

class SimulatorSource(TelemetrySource):
    """Emulated plant: high-fidelity sim stands in for the physical system."""
    def __init__(self, sim, dt): self.sim, self.dt = sim, dt
    def stream(self):
        while True:
            state = self.sim.step(self.dt)
            yield Telemetry(state.t, state.channels, {k: True for k in state.channels})

class ReplaySource(TelemetrySource):
    """Recorded dataset replay for deterministic tests and demos."""
    def __init__(self, rows): self.rows = rows
    def stream(self):
        for r in self.rows:
            yield Telemetry(r["t"], r["values"], r.get("quality", {k: True for k in r["values"]}))

class HardwareSource(TelemetrySource):
    """Real hardware adapter: implemented only if hardware access materializes."""
    def stream(self): raise NotImplementedError("Stretch goal: real hardware adapter")
```

### Step 10: Milestones, Timeline, and the "Crude End-to-End First" Principle

Plan a schedule in which a **crude but complete end-to-end pipeline exists by roughly the first third of the timeline**, then iterate to improve fidelity, accuracy, and polish. This exposes integration problems while there is still time to address them.

```mermaid
gantt
    title Capstone Timeline (illustrative 12-week plan)
    dateFormat  YYYY-MM-DD
    axisFormat  %b %d
    section Scoping
    Problem framing & scope baseline      :done, s1, 2025-01-06, 7d
    Spikes: tool & data feasibility       :s2, after s1, 7d
    section Crude end-to-end
    Data source + ingestion               :b1, after s2, 7d
    Baseline model + output               :b2, after b1, 7d
    Baseline validation                   :b3, after b2, 4d
    section Iteration
    Model refinement + estimation         :i1, after b3, 14d
    Forecast/decision layer               :i2, after i1, 10d
    Robustness & stress tests             :i3, after i2, 7d
    section Delivery
    Final validation report               :d1, after i3, 7d
    Demo, docs, portfolio polish          :d2, after d1, 7d
    Buffer / contingency                  :d3, after d2, 7d
```

**Milestone definitions** should be **demonstrable**, not activity-based:

| Milestone | Demonstrable Criterion |
| --- | --- |
| M0: Scope baseline | Scope statement and acceptance criteria approved (by advisor or self-review) |
| M1: Walking skeleton | Data flows from source through a trivial model to an output; automated test passes |
| M2: Baseline validated | Baseline model compared against ground truth with recorded metrics |
| M3: Feature-complete | All "Must" and agreed "Should" items work end to end |
| M4: Validated | Acceptance criteria evaluated on locked test data; limitations documented |
| M5: Portfolio-ready | README, demo, report, reproducibility package complete |

**Walking skeleton:** an automated, minimal system that connects every component with placeholder logic. It is the antidote to late integration failures.

### Step 11: Scope Control and Re-baselining

Even well-scoped projects face pressure to expand. Manage this deliberately.

- **Freeze a baseline** at M0 and store it in the repository.
- Maintain a **change log** in which each scope change records: what changed, why, its effort impact, and what was cut to compensate. (Rule: *adding scope requires removing scope or extending time.*)
- Keep a **parking lot** (backlog of "future work") so good ideas are captured without derailing the plan; this later doubles as the "Next Steps" section of your write-up.
- **Time-box explorations.** Set a hard limit (for example, two days) after which you either adopt the approach, simplify, or abandon it.
- **Re-baseline at fixed checkpoints** (for example, at M2) using measured velocity, not hopes.
- Apply the **80/20 rule to polish:** stop improving a component when further gains no longer change the decision or the demonstration.

**Example: lightweight scope-change log entry**

```markdown
### SC-004 — Replace 3D Unity visualization with Grafana dashboard
- Date: 2025-02-10
- Trigger: Unity–ROS 2 bridge consumed 3 days with unresolved latency issues (see spike S-02).
- Change: Remove 3D scene (Could-have). Add time-series dashboard with model-vs-measured overlay (Should-have).
- Effort impact: -40 h (Unity work), +12 h (dashboard).
- Risk impact: Reduces integration risk; loses visual "wow" factor but strengthens validation presentation.
- Compensating action: Add short recorded simulator-viewer clip to demo instead.
- Approved by: self / advisor review.
```

### Worked Example: Scoping a Capstone End to End

**Idea (too vague):** "Digital twin of a warehouse robot fleet."

**Step 1: Decision framing**

> For a warehouse operations planner, the twin will estimate mean order-fulfillment latency for a given AMR fleet size and demand profile, so they can choose the smallest fleet that keeps latency under 5 minutes at peak demand, with predicted latency within 10% of a higher-fidelity reference simulation.

**Step 2: Project type:** simulation-based design/optimization now; digital-shadow-style ingestion of logged task data as a stretch goal.

**Step 3: Fidelity:** discrete-event model with a graph-based navigation network, simplified kinematics, and stochastic task arrivals. Contact physics and 3D rendering are deliberately excluded because fleet sizing is dominated by queueing and traffic interactions.

**Step 4: Inventory:** no real warehouse data. Plan: use a public order-log dataset or a synthetic demand generator calibrated to published patterns; use a higher-fidelity ROS 2 and Gazebo simulation of a small sub-area as the "reference plant" for validation.

**Step 5: Vertical slice (MVS):** demand generator, discrete-event fleet model on a graph, KPI computation, comparison to the reference simulation on a small layout.

**MoSCoW:**

- Must: demand generator, DES fleet model, KPI outputs, validation against the reference simulation, sensitivity analysis on fleet size.
- Should: congestion and deadlock handling, battery/charging model, confidence intervals over replications.
- Could: online recalibration from replayed logs, simple dashboard.
- Won't: real hardware, 3D visualization, multi-floor elevators.

**Step 6: Acceptance criteria:** mean-latency error at most 10% and 95th-percentile-latency error at most 20% versus the reference across at least 5 demand scenarios; 30 or more stochastic replications per scenario; results reproducible from a single command.

**Step 7: Top risks:** reference simulation effort could balloon (spike: build a two-robot, single-corridor reference in 2 days); deadlock behavior may differ between models (mitigation: define identical traffic rules and document any residual differences).

**Step 8 to 10: Deliverables and plan:** repository with README and one-command reproduction, validation report with error tables and plots, 3-minute demo video, and a decision log; walking skeleton by the end of week 3 of 12.

**Example: skeleton of the core discrete-event model that the walking skeleton would contain**

```python
import simpy
import numpy as np

def run_fleet(n_robots, seed, demand_per_hr=120.0, sim_hours=4.0, mean_service_min=4.5):
    rng = np.random.default_rng(seed)
    env = simpy.Environment()
    robots = simpy.Resource(env, capacity=n_robots)
    latencies = []

    def order(env):
        t_created = env.now
        with robots.request() as req:
            yield req
            service = rng.gamma(shape=4.0, scale=mean_service_min / 4.0)   # minutes
            yield env.timeout(service)
        latencies.append(env.now - t_created)

    def arrivals(env):
        rate_per_min = demand_per_hr / 60.0
        while True:
            yield env.timeout(rng.exponential(1.0 / rate_per_min))
            env.process(order(env))

    env.process(arrivals(env))
    env.run(until=sim_hours * 60)
    lat = np.array(latencies)
    return lat.mean(), np.percentile(lat, 95)

def study(n_robots, reps=30):
    res = np.array([run_fleet(n_robots, seed=s) for s in range(reps)])
    mean_lat, p95_lat = res[:, 0], res[:, 1]
    half = 1.96 * mean_lat.std(ddof=1) / np.sqrt(reps)
    return mean_lat.mean(), half, p95_lat.mean()

for n in range(8, 15):
    m, h, p95 = study(n)
    print(f"fleet={n:2d}  mean latency={m:6.1f} ± {h:4.1f} min   p95={p95:6.1f} min")
```

This skeleton is intentionally crude (no spatial routing, no congestion), which is exactly its purpose: proving the pipeline and the analysis workflow before investing in fidelity where sensitivity analysis says it matters.

### Scoping Templates and Checklists

**One-page scope statement template**

```markdown
# Project Scope Statement

## 1. Problem and Decision
- Stakeholder/user:
- Decision or question:
- Time horizon and latency requirement:

## 2. Objectives (SMART)
- O1: ...
- O2: ...

## 3. System Boundary
- In scope (physical/logical system, environments, conditions):
- Out of scope (explicit):
- External interfaces and assumptions:

## 4. Fidelity Requirements
| Dimension | Chosen Level | Justification |

## 5. Data and Resources
- Data sources, licenses, volume, quality risks:
- Hardware/software/compute:
- Skills to acquire (with time estimates):

## 6. Deliverables
- ...

## 7. Acceptance Criteria and Validation Plan
- Metrics and thresholds:
- Baselines:
- Test data and splits:
- Stress cases:
- Validated domain statement (to be filled at completion):

## 8. Risks and Mitigations
| Risk | L | I | Score | Mitigation |

## 9. Plan
- Milestones (demonstrable):
- Effort estimate with contingency:
- Scope-change procedure:

## 10. Ethics, Safety, and Legal
- Data privacy, licensing, safety-relevant behavior, dual-use considerations:
```

**Pre-commit scoping checklist**

- [ ] I can state the decision this project supports in one sentence.
- [ ] Every "Must" item is necessary for the end-to-end chain and validation.
- [ ] I know where the data come from and have verified access.
- [ ] Fidelity in each dimension is justified by the decision, not by ambition.
- [ ] Acceptance criteria are quantitative and were written before implementation.
- [ ] A baseline for comparison is defined.
- [ ] The test set is separate from calibration data and protected from leakage.
- [ ] The top three risks have spike tasks or fallbacks.
- [ ] Effort estimates include contingency and a fallback scope.
- [ ] A walking skeleton is planned within roughly the first third of the timeline.
- [ ] Out-of-scope items and assumptions are written down.
- [ ] The portfolio artifacts (README, demo, report, reproducibility) are scheduled, not left to the end.
- [ ] Ethical, safety, licensing, and privacy implications have been considered.

### Ethics, Safety, Licensing, and Responsible Scoping

- **Data licensing and privacy:** confirm the license of datasets and models; avoid personally identifiable data unless properly authorized and protected. Regulations such as GDPR and national laws (for example, the Data Privacy Act of 2012 in the Philippines) may apply when personal data are involved.
- **Safety for actuating twins:** if the twin's output can influence a physical system, define fail-safes, human-in-the-loop approval, rate limits, and independent safety layers. For a capstone, prefer **advisory** rather than autonomous actuation unless a formal safety case exists.
- **Honest claims:** state the validated domain and known limitations. Do not imply that a simulator-derived result demonstrates real-world performance without physical validation.
- **Intellectual property and confidentiality:** if work involves an employer, lab, or client, clarify what may be published in a portfolio.
- **Dual-use and misuse:** consider whether the simulation could be repurposed for harmful ends and whether disclosure decisions are warranted.
- **Reproducibility and transparency:** publish code, seeds, and configuration where permitted; disclose the use of generative tools or borrowed components.
- **Bias and representativeness:** ensure training and test scenarios represent the intended operating conditions, not only convenient ones.

### Common Pitfalls

- **Technology-first scoping:** choosing a simulator or platform before defining the decision leads to feature-driven, purposeless builds.
- **Horizontal over vertical:** polishing one layer (for example, rendering) while leaving no complete pipeline or validation.
- **Undefined success:** no acceptance criteria means the project cannot be shown to have succeeded or failed.
- **Validation on training data:** reporting accuracy on data used for calibration overstates performance; use held-out, ideally temporally separated, data.
- **No baseline:** without a trivial comparison, accuracy numbers lack meaning.
- **Hidden data dependency:** assuming data will be available without verifying access, format, and quality.
- **Fidelity inflation:** chasing realism that does not affect the decision, consuming time that validation needed.
- **Late integration:** building components in isolation and connecting them at the end.
- **Underestimating learning curves and tooling friction:** simulator installation, middleware bridging, and GPU drivers routinely consume days.
- **Ignoring calibration effort:** parameter identification and validation typically take longer than model implementation.
- **Scope creep and gold-plating:** accepting "one more feature" without cutting anything.
- **Neglecting the portfolio layer:** excellent engineering that is undocumented, unreproducible, or undemonstrable has low portfolio value.
- **Overclaiming:** presenting a simulation study as a validated real-world result.
- **Single-point-of-failure dependencies:** relying on one piece of hardware, one dataset, or one library version without fallback.

### Conclusion

Scoping an end-to-end simulation or digital twin project is an engineering activity in its own right: it converts an appealing idea into a bounded, testable, achievable plan. The strongest capstones start from a **specific decision**, choose the **minimum sufficient fidelity**, inventory **data and resources honestly**, build a **thin vertical slice early**, define **quantitative acceptance criteria and a validation plan before coding**, manage **risk with spikes and fallbacks**, control **scope through a frozen baseline and change log**, and plan the **portfolio artifacts** alongside the technical work. A modest project that is complete, validated, reproducible, and candid about its limitations is consistently more valuable, both technically and as portfolio evidence, than an ambitious system that is unvalidated, unfinished, or unreproducible. Effort and schedule estimates are inherently uncertain, and the figures and templates above should be adapted to the specific project, team, and constraints.

### Related Topics

- **Next Steps:**
  - Requirements engineering and writing testable acceptance criteria
  - Fidelity selection and sensitivity analysis for simulation models
  - Verification, validation, and uncertainty quantification (including NASA-STD-7009-style credibility assessment)
  - Digital shadow versus digital twin architectures and synchronization patterns
  - Simulator-as-plant patterns and hardware-in-the-loop emulation
  - Data engineering for twins: time alignment, quality checks, and drift detection
  - Experiment design and statistical analysis of stochastic simulations
  - Effort estimation, risk management, and agile planning for research-style projects
  - Reproducible research practices: containers, lockfiles, data versioning, and CI for simulation
  - Architecture decision records and technical documentation for portfolios
  - Building demos, dashboards, and validation reports that communicate credibility
  - Safety cases and human-in-the-loop design for advisory versus autonomous twins
  - Presenting capstone work: resumes, project write-ups, and interview storytelling
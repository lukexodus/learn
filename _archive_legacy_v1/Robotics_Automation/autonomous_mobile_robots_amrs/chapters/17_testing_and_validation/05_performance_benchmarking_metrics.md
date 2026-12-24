## Performance Benchmarking Metrics


### Overview

**Performance benchmarking** for Autonomous Mobile Robots (AMRs) is the systematic measurement of how well a robot, a subsystem, or a fleet performs against defined criteria, using repeatable procedures and comparable metrics. A **metric** is a precisely defined quantity (with units, measurement method, and aggregation rule) that maps observed behavior to a number. A **benchmark** is a metric (or set of metrics) combined with a fixed scenario, protocol, and dataset, so that results are comparable across software versions, hardware variants, sites, or vendors.

Benchmarking serves several purposes:

- **Regression detection:** identify performance degradation between software releases.
- **Design comparison:** compare algorithms, sensors, compute platforms, or configurations objectively.
- **Acceptance and contractual evidence:** demonstrate that a deployment meets agreed key performance indicators (KPIs).
- **Capacity planning:** predict the fleet size needed for a given workload.
- **Continuous improvement:** locate bottlenecks and quantify the effect of changes.

A metric is only useful when its **definition, measurement conditions, and aggregation** are specified. "Average speed" or "success rate" without those details cannot be compared across teams.

### Metric Taxonomy

| Category | Question Answered | Example Metrics |
| --- | --- | --- |
| Safety | Is the robot safe around people and assets? | Collision count, minimum separation, stopping distance, protective-stop rate |
| Task performance | Does the robot get the work done? | Task success rate, cycle time, throughput |
| Navigation | How well does it move? | Path efficiency, smoothness, time stuck, recovery count |
| Localization and mapping | How accurate is its position estimate? | Absolute and relative pose error, relocalization time |
| Perception | How well does it detect obstacles and features? | Precision, recall, false-stop rate, detection latency |
| Reliability and availability | How dependable is it over time? | MTBF, MTTR, availability, interventions per hour |
| Energy and charging | How efficiently does it use energy? | Energy per task, runtime per charge, docking success rate |
| Computational | Does the software meet timing and resource budgets? | Latency percentiles, CPU/GPU load, memory growth |
| Fleet and system | How does the fleet perform collectively? | Fleet throughput, deadlock count, queue times, utilization |
| Human and operational | How does it fit operations? | Nuisance stop rate, operator intervention time, acceptance scores |

```mermaid
flowchart TD
    GOAL[Business and safety goals] --> KPI[KPIs: throughput, availability, safety]
    KPI --> SYS[System-level metrics]
    SYS --> SUB1[Navigation and localization metrics]
    SYS --> SUB2[Perception metrics]
    SYS --> SUB3[Energy and charging metrics]
    SYS --> SUB4[Compute and timing metrics]
    SUB1 --> RAW[Raw logged signals]
    SUB2 --> RAW
    SUB3 --> RAW
    SUB4 --> RAW
```

Outcome metrics (for example throughput) are influenced by many lower-level metrics. A useful benchmark set links the two levels, so that a drop in a KPI can be traced to a subsystem cause.

### Principles of Sound Benchmarking

- **Define before measuring:** fix the metric definition, units, sampling, and pass criteria first.
- **Repeatability:** the same procedure yields statistically equivalent results.
- **Comparability:** same scenario, map, payload, and conditions across compared systems.
- **Representativeness:** scenarios reflect real operational distributions, not only convenient cases.
- **Report distributions, not only means:** percentiles and worst cases reveal tail behavior.
- **Report uncertainty:** confidence intervals and sample sizes accompany every result.
- **Separate invalid from failed runs:** measurement or infrastructure problems must not be counted as robot failures.
- **Version everything:** software, firmware, map, parameters, and hardware revision.
- **Avoid single-number summaries for safety:** a composite score can hide a critical failure.

### Safety Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Collision count | Number of contacts with obstacles, people, or infrastructure | Usually a hard gate: any collision fails |
| Minimum separation distance | $\min_t d(t)$ between robot and nearest person or obstacle | Report distribution across trials |
| Time to collision (TTC) | $TTC = d / v_c$ for closing speed $v_c > 0$ | Track minimum TTC per run |
| Stopping distance | Distance from stop trigger to standstill | Evaluate worst case, at maximum speed and payload |
| Protective-stop rate | Protective stops per hour or per km | Separate genuine hazards from nuisance stops |
| Speed-in-proximity compliance | Fraction of time speed limits near people are respected | Assess with runtime monitors |
| Near-miss count | Events below a defined separation threshold | Threshold must be defined in advance |

Stopping distance decomposes as

$$d_{stop} = v\,t_{react} + \frac{v^2}{2a_{dec}}$$

where $v$ is speed at trigger, $t_{react}$ is system reaction time, and $a_{dec}$ is deceleration. Safety metrics should be judged by **worst case and high percentiles**, not the mean. Thresholds come from the safety analysis and the applicable standards (for example ISO 3691-4), never from an example.

### Task and Throughput Metrics

| Metric | Definition |
| --- | --- |
| Task success rate | $\text{completed tasks} / \text{attempted tasks}$ |
| Task cycle time | Time from assignment to verified completion; report mean and percentiles |
| Throughput | Completed tasks per unit time, per robot and per fleet |
| On-time completion rate | Tasks completed before their due time |
| Wait / queue time | Time a task waits before a robot starts it |
| Idle ratio | Time idle while work is pending |
| Blocked time | Time stalled by traffic, doors, elevators, or people |

Fleet-level throughput for $N$ robots each completing a task in mean cycle time $T_{cycle}$ with utilization $U$:

$$\Theta = \frac{N\,U}{T_{cycle}}$$

Utilization is defined as

$$U = \frac{T_{productive}}{T_{operational}}$$

Throughput does not scale linearly with $N$ once congestion sets in. Benchmark throughput versus fleet size, and identify the knee where marginal gain falls.

### Navigation Metrics

#### Path and Motion Quality

| Metric | Definition |
| --- | --- |
| Path length ratio | $L_{actual} / L_{optimal}$ (or versus the planned path) |
| Travel time ratio | $T_{actual} / T_{ideal}$ at nominal speed |
| Average and maximum speed | Over the traversed route, excluding scheduled stops |
| Path smoothness | Integrated curvature change or heading-rate variation |
| Jerk | RMS of third derivative of position; relates to load stability and comfort |
| Oscillation count | Direction reversals or repeated recovery behaviors per route |
| Recovery-behavior count | Invocations of recovery routines per km or per task |
| Time stuck | Time with zero progress while a goal is active |
| Goal reach accuracy | Final pose error at the goal (position and heading) |

Path efficiency:

$$\eta_{path} = \frac{L_{optimal}}{L_{actual}}, \qquad 0 < \eta_{path} \le 1$$

Cross-track error against a reference path $\mathcal{P}$:

$$e_{ct}(t) = \min_{\mathbf{q}\in\mathcal{P}} \lVert \mathbf{p}(t) - \mathbf{q} \rVert$$

#### Repeatability vs. Accuracy

**Accuracy** is closeness to a true or commanded value. **Repeatability** is the spread of results across repeated attempts. For a goal-reaching test with $n$ trials and final positions $\mathbf{p}_i$ around mean $\bar{\mathbf{p}}$:

$$\text{Repeatability} = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\lVert \mathbf{p}_i - \bar{\mathbf{p}}\rVert^2}$$

A robot can be repeatable and inaccurate (a consistent offset), and both quantities should be reported.

### Localization and Mapping Metrics

Let $\mathbf{p}_k^{est}$ and $\mathbf{p}_k^{gt}$ be estimated and ground-truth positions.

| Metric | Definition |
| --- | --- |
| Absolute trajectory error (ATE) | Error of the whole trajectory after alignment to ground truth |
| Relative pose error (RPE) | Error of relative motion over a fixed interval; measures local drift |
| Position error percentiles | Median, 95th, 99th percentile, maximum |
| Heading error | Wrapped angular difference |
| Localization confidence calibration | Agreement between reported covariance and actual error |
| Tracking-loss events | Count per operating hour or per km |
| Relocalization time and success | After a kidnapped-robot or reset event |
| Map quality | Consistency with survey (wall position error, loop-closure accuracy) |

Root-mean-square ATE:

$$\text{ATE}_{RMSE} = \sqrt{\frac{1}{N}\sum_{k=1}^{N}\lVert \mathbf{p}_k^{est} - \mathbf{p}_k^{gt}\rVert^2}$$

Heading error must be wrapped to avoid discontinuities:

$$\Delta\theta = \text{atan2}\big(\sin(\theta^{est}-\theta^{gt}),\ \cos(\theta^{est}-\theta^{gt})\big)$$

**Consistency check:** the normalized estimation error squared (NEES) should average near the state dimension for a consistent estimator:

$$\text{NEES}_k = (x_k - \hat{x}_k)^T P_k^{-1}(x_k - \hat{x}_k)$$

An estimator that reports overconfident covariances is dangerous even if its average error looks small, because downstream planners trust the reported uncertainty.

### Perception Metrics

For detection tasks (obstacles, people, pallets), define a match rule (for example, an overlap or distance threshold) first, then count:

| Term | Meaning |
| --- | --- |
| True positive (TP) | Correct detection |
| False positive (FP) | Detection with no real object (may cause nuisance stops) |
| False negative (FN) | Missed object (safety-critical) |

$$\text{Precision} = \frac{TP}{TP+FP}, \qquad \text{Recall} = \frac{TP}{TP+FN}, \qquad F_1 = \frac{2PR}{P+R}$$

For a safety-relevant detector, **recall in the danger zone** and **worst-case detection latency** typically matter more than average precision. Additional metrics:

- **Detection range:** distance at which an object class is detected with a target probability.
- **Detection latency:** time from object appearance to detection output.
- **Mean average precision (mAP):** aggregate for learned detectors; depends on the matching threshold and dataset.
- **False-stop rate:** protective stops per hour caused by non-hazards.
- **Robustness by condition:** metrics stratified by lighting, surface reflectivity, occlusion, and object class.

Perception metrics computed on a dataset transfer to deployment only if the dataset is representative, so stratify results and state the data source.

### Reliability and Availability Metrics

$$MTBF = \frac{T_{operating}}{N_{failures}}, \qquad MTTR = \frac{T_{repair}}{N_{repairs}}$$



$$A_{inherent} = \frac{MTBF}{MTBF + MTTR}, \qquad A_{operational} = \frac{T_{operational}}{T_{scheduled}}$$

| Metric | Definition |
| --- | --- |
| Interventions per operating hour | Manual interventions divided by operating hours |
| Mean distance between interventions (MDBI) | Distance traveled divided by interventions |
| Mean time between interventions (MTBI) | Operating time divided by interventions |
| Downtime by cause | Breakdown of unavailable time by fault class |
| Software crash rate | Process restarts per day |
| Recovery success rate | Faults resolved autonomously divided by faults occurring |

**Define "failure" and "intervention" precisely** before collecting data (for example, any human physical action on the robot or any remote command not part of normal operation). Ambiguity here changes results dramatically.

A point estimate of failure rate is $\hat{\lambda} = r/T$ for $r$ failures over time $T$. With zero failures, a one-sided upper bound at confidence $C$ under a constant-rate assumption is

$$\lambda_{upper} = \frac{-\ln(1-C)}{T}$$

Real failure rates vary with wear and software versions, so state the assumption used.

### Energy and Charging Metrics

| Metric | Definition |
| --- | --- |
| Energy per task | kWh consumed per completed task |
| Energy per distance | Wh per meter or per km |
| Runtime per charge | Operating time from full charge to the low-battery threshold |
| Charge time | Time from dock contact to target state of charge (SoC) |
| Docking success rate | Successful docks divided by attempts |
| Charge duty ratio | Fraction of time spent charging |
| Battery efficiency | Energy delivered divided by energy drawn from the grid |
| Capacity fade | Decrease in usable capacity per equivalent full cycle |

Runtime estimate:

$$t_{runtime} = \frac{E_{battery}\,(SoC_{start} - SoC_{min})}{P_{avg}}$$

where $P_{avg}$ is the mean total power draw (drive, compute, sensors, auxiliaries). Report energy per task under a defined payload and route mix, since energy depends strongly on both.

### Computational and Timing Metrics

| Metric | Definition |
| --- | --- |
| Node/stage latency | Processing time per stage, as percentiles |
| End-to-end latency | Sensor timestamp to actuator command |
| Loop rate and jitter | Achieved frequency and its variation |
| Deadline miss rate | Fraction of cycles exceeding the deadline |
| CPU, GPU, memory utilization | Mean, peak, and trends over time |
| Memory growth rate | Slope of resident memory during long runs |
| Network latency and loss | Round trip and packet loss for fleet links |
| Startup time | Power-on to operational readiness |

Pipeline latency is approximately

$$L_{total} = \sum_i L_i + L_{queue}$$

**Report tail latency (99th and 99.9th percentile and maximum), not just the mean**, because deadlines are missed in the tail. Measure on target hardware under representative load and thermal conditions, since results on a development machine do not transfer reliably.

### Fleet and System Metrics

| Metric | Definition |
| --- | --- |
| Fleet throughput | Tasks per hour for the whole fleet |
| Fleet utilization | Mean productive fraction across robots |
| Deadlock / livelock count | Events where robots block one another without progress |
| Average and percentile queue time | Waiting at stations, chargers, or intersections |
| Traffic conflict rate | Yielding or rerouting events per hour |
| Charger utilization | Occupied time divided by available time |
| Task allocation efficiency | Deviation from a reference or optimal assignment cost |
| Scalability curve | Throughput and latency as functions of fleet size |
| Recovery time after disruption | Time to restore normal throughput after a robot failure or network outage |

Sizing check for the number of robots needed for arrival rate $\lambda$:

$$N_{robots} = \frac{\lambda\,T_{cycle}}{U_{target}}$$

Compare the benchmarked scalability curve against this first-order prediction to expose congestion effects.

### Composite Scores and Normalization

Composite scores aid ranking but can hide failures.

$$S = \sum_k w_k\, s_k, \qquad \sum_k w_k = 1, \quad s_k \in [0,1]$$

Each metric $m_k$ is normalized to $s_k$, for example by min-max scaling against reference bounds:

$$s_k = \frac{m_k - m_k^{min}}{m_k^{max} - m_k^{min}}$$

(inverted for metrics where lower is better).

Guidelines:

- **Gate before scoring:** apply hard pass/fail gates (safety metrics) first, and compute composites only among systems that pass.
- **Document weights:** weights encode priorities and are a business decision.
- **Run sensitivity analysis:** verify that the ranking is stable under plausible weight changes.
- **Keep the components visible:** publish per-metric results alongside any composite.

### Statistical Treatment

#### Descriptive Statistics

Report for each metric: sample size $n$, mean, median, standard deviation, selected percentiles (5th, 50th, 95th, 99th), minimum, and maximum. Use box plots or empirical cumulative distribution functions to show distributions.

#### Confidence Intervals

For a success rate with $k$ successes in $n$ trials, use a Wilson or Clopper-Pearson interval instead of a normal approximation, especially near 0% or 100%.

With zero failures in $n$ independent trials, an approximate 95% upper bound on failure probability (the "rule of three") is

$$p_{upper} \approx \frac{3}{n}$$

Bootstrap resampling gives confidence intervals for arbitrary statistics such as percentiles, though tail percentiles need large samples to be estimated reliably.

#### Comparing Two Versions

To decide whether version B differs from version A:

1. Interleave or randomize runs so that time-varying conditions affect both.
2. Choose the test to fit the data. Use a paired test when the same scenarios and seeds are used, and a non-parametric test (Mann-Whitney U or Wilcoxon signed-rank) for skewed distributions.
3. Report the **effect size** and its confidence interval, not only a p-value.
4. Correct for multiple comparisons when testing many metrics, since some will appear significant by chance.
5. Predefine the metrics and analysis method, to avoid selective reporting.

#### Sample Size

Required trials depend on the metric's variance and the smallest difference worth detecting. For estimating a mean within margin $E$ at confidence with critical value $z$ and standard deviation $\sigma$:

$$n \approx \left(\frac{z\,\sigma}{E}\right)^2$$

Rare-event metrics (collision, safety violation) need far larger samples than mean-value metrics. Simulation or accelerated testing helps, but its statistics describe only the modeled distribution.

#### Handling Non-Determinism

Log seeds and versions. Run multiple seeds per scenario and report the spread, since one run may be lucky or unlucky. Confirm whether the benchmark itself is reproducible (identical inputs should give identical or statistically equivalent results).

### Benchmark Design

#### Elements of a Benchmark Specification

| Element | Content |
| --- | --- |
| Purpose | Question the benchmark answers |
| Scenario | Map, obstacles, dynamic actors, task set, payloads |
| Protocol | Steps, start conditions, repetitions, randomization |
| Metrics | Precise definitions, units, aggregation, thresholds |
| Ground truth | Reference source and its accuracy |
| Environment | Simulation or field conditions, hardware, versions |
| Validity rules | What makes a run valid or invalid |
| Reporting | Required tables, plots, and uncertainty |
| Baseline | Reference results for comparison |

#### Benchmark Types

| Type | Use | Strength | Weakness |
| --- | --- | --- | --- |
| Micro-benchmark | One function or algorithm (for example scan matching time) | Precise, fast | Ignores system interaction |
| Component benchmark | One subsystem (localization, planner) on recorded or synthetic data | Isolates cause | May not reflect closed-loop behavior |
| Closed-loop scenario benchmark | Robot or stack in simulation or test area | Captures interaction | Environment dependent |
| System / KPI benchmark | Whole deployment under realistic workload | Business relevance | Expensive, noisy |
| Standard-suite benchmark | Shared public scenarios and datasets | Cross-team comparability | May not match your site |

Closed-loop evaluation matters because open-loop metrics computed on recorded data cannot capture how a system's own decisions change what it sees next.

#### Baselines and Reference Points

- **Previous release baseline** for regression tracking.
- **Ideal or theoretical bound** (for example, straight-line travel time at nominal speed).
- **Human or manual-process baseline** for business comparisons.
- **Competitor or alternative configuration** under identical conditions.

### Measurement and Instrumentation

- **Ground truth:** use a reference substantially more accurate than the quantity being measured (motion capture, total station, surveyed markers, RTK-GNSS outdoors). A common rule of thumb is a factor of about 3 to 10 [Inference], and the appropriate ratio depends on the tolerance.
- **Time synchronization:** align robot logs, reference systems, and video with NTP or PTP, and record offsets.
- **Instrumentation overhead:** logging and tracing consume CPU and I/O, so confirm that measurement does not distort the performance measured.
- **Sampling:** choose rates above the dynamics of interest, and record timestamps at source.
- **Calibration and drift checks:** verify sensors and reference equipment before each campaign.
- **Event logging:** record task events, faults, interventions, and mode changes with timestamps for later metric computation.
- **Data formats:** rosbag or MCAP recordings, plus structured event logs, enable automatic metric extraction.

### Automated Metric Computation

Compute metrics from logs with scripts that are version-controlled and tested, so results are reproducible and auditable.

```mermaid
flowchart LR
    A[Runs: simulation, HIL, field] --> B[Logs: bag/MCAP and event logs]
    B --> C[Metric extraction scripts]
    C --> D[Per-run metrics with validity flags]
    D --> E[Aggregation: percentiles, confidence intervals]
    E --> F[Comparison against baseline and thresholds]
    F --> G[Dashboard, report, CI gate]
```

#### Example: Metric Extraction and Aggregation (Python)

The log schema is illustrative. Adapt field names to the actual recording format.

```python
import numpy as np
from dataclasses import dataclass


@dataclass
class Run:
    t: np.ndarray            # timestamps [s]
    pos_est: np.ndarray      # (N, 2) estimated position [m]
    pos_gt: np.ndarray       # (N, 2) ground-truth position [m]
    min_sep: np.ndarray      # per-timestep separation to nearest person [m]
    path_len_m: float
    optimal_len_m: float
    task_ok: bool
    interventions: int
    distance_m: float
    valid: bool


def run_metrics(r: Run) -> dict:
    err = np.linalg.norm(r.pos_est - r.pos_gt, axis=1)
    return {
        "ate_rmse_m": float(np.sqrt(np.mean(err**2))),
        "loc_err_p95_m": float(np.percentile(err, 95)),
        "loc_err_max_m": float(err.max()),
        "min_separation_m": float(r.min_sep.min()),
        "path_efficiency": float(r.optimal_len_m / max(r.path_len_m, 1e-9)),
        "task_ok": r.task_ok,
        "interventions": r.interventions,
        "distance_m": r.distance_m,
    }


def wilson_interval(k: int, n: int, z: float = 1.96):
    """Wilson score interval for a proportion."""
    if n == 0:
        return (float("nan"), float("nan"))
    p = k / n
    denom = 1.0 + z**2 / n
    centre = (p + z**2 / (2 * n)) / denom
    half = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (float(centre - half), float(centre + half))


def aggregate(runs: list[Run]) -> dict:
    valid = [r for r in runs if r.valid]          # invalid runs excluded, but counted
    m = [run_metrics(r) for r in valid]
    n = len(m)
    k = sum(x["task_ok"] for x in m)
    lo, hi = wilson_interval(k, n)
    total_dist = sum(x["distance_m"] for x in m)
    total_int = sum(x["interventions"] for x in m)
    return {
        "runs_total": len(runs),
        "runs_invalid": len(runs) - n,
        "task_success_rate": k / n if n else None,
        "task_success_ci95": (lo, hi),
        "ate_rmse_median_m": float(np.median([x["ate_rmse_m"] for x in m])) if n else None,
        "loc_err_p99_m": float(np.percentile([x["loc_err_max_m"] for x in m], 99)) if n else None,
        "min_separation_worst_m": float(min(x["min_separation_m"] for x in m)) if n else None,
        "mean_distance_between_interventions_m": (total_dist / total_int) if total_int else float("inf"),
    }
```

Key points reflected in the sketch: invalid runs are counted separately, success rates carry a confidence interval, safety metrics use the worst case, and tail statistics are reported next to medians.

### Regression Benchmarking in CI

- **Tiered suites:** a small micro-benchmark and smoke set on every commit, a fixed-seed regression set before merge, and larger campaigns nightly.
- **Pinned environment:** fixed container images and hardware class to reduce noise.
- **Baseline comparison with tolerance:** flag a regression when a metric worsens by more than its noise band, established by repeated runs of the same version.
- **Trend tracking:** store results over time to catch slow degradation that no single comparison shows.
- **Hard gates for safety:** any safety-metric violation blocks release regardless of other improvements.
- **Noise management:** for timing benchmarks, control CPU frequency scaling, background load, and thermal state, and use multiple repetitions with medians.
- **Attribution:** record the commit, configuration, and environment with each result, to bisect regressions.

### Interpreting and Reporting Results

- **Lead with the question,** then the answer, then the uncertainty.
- **Show distributions** (histograms, ECDFs, box plots) next to summary numbers.
- **Stratify:** break results down by scenario type, zone, payload, time of day, and lighting, since averages conceal condition-specific weaknesses.
- **Compare against thresholds and baselines** explicitly.
- **State limitations:** which conditions were not covered, the reference accuracy, and how representative the scenarios are.
- **Avoid over-interpretation:** differences within the noise band are not improvements.
- **Preserve raw data and scripts** so others can reproduce the analysis.

### Standards and Community Benchmarks

- **Safety and performance standards:** documents such as ISO 3691-4 (driverless industrial trucks) and related safety standards specify some test methods and safety-function requirements. Confirm current versions and applicability.
- **Interoperability and data standards:** VDA 5050 and the MassRobotics interoperability standard define status and telemetry exchange that can support KPI computation across vendors. [Unverified] Coverage of specific KPIs varies by version and vendor, so confirm details in the current specifications.
- **Research benchmarks:** public datasets and evaluation suites exist for SLAM, detection, and navigation (with trajectory-error tools and standard metrics such as ATE and RPE). Applicability to a given site depends on how closely their conditions match.
- **Test-method development:** standards bodies and research organizations have published test methods for mobile robot performance, and the details vary by organization and edition, so consult the current publications before adopting a procedure.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Undefined or shifting metric definitions | Incomparable results | Specify definition, units, aggregation, and validity rules |
| Reporting only means | Tail failures hidden | Report percentiles and worst cases |
| No uncertainty reported | False precision | Confidence intervals and sample sizes |
| Zero failures read as zero risk | Overconfidence | Confidence bounds, state the tested distribution |
| Non-representative scenarios | Results do not transfer | Base scenarios on operational data |
| Weak or misaligned ground truth | Error dominated by measurement | Use a more accurate reference and synchronize clocks |
| Mixing invalid and failed runs | Distorted rates | Track validity separately |
| Composite score hides a safety failure | Unsafe system ranked well | Gate on safety first |
| Benchmark gaming (overfitting to the suite) | Gains that do not generalize | Hold-out scenarios and periodic benchmark refresh |
| Measuring on unrepresentative hardware | Timing results do not transfer | Benchmark on target hardware under thermal load |
| Instrumentation perturbs the system | Distorted performance | Measure and bound overhead |
| Comparing without paired design | Noise mistaken for difference | Interleave runs, paired tests, effect sizes |
| Ignoring nuisance stops | Safe but unusable robot | Track false-positive stops as a first-class metric |
| Multiple comparisons uncorrected | Spurious "improvements" | Predefine metrics and correct for multiplicity |

### Diagram: Benchmark Metric Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="12">
<title>Benchmark metric hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-weight="bold">Benchmark Metric Hierarchy (svg_diagram)</text>
<rect x="200" y="44" width="300" height="56" fill="#e8f1fa" stroke="#1f77b4" />
<text x="350" y="68" text-anchor="middle" font-weight="bold">Level 1: Business and Safety KPIs</text>
<text x="350" y="88" text-anchor="middle">Throughput | Availability | Safety events</text>
<rect x="120" y="130" width="460" height="56" fill="#eaf6ea" stroke="#2ca02c" />
<text x="350" y="154" text-anchor="middle" font-weight="bold">Level 2: Task and System Metrics</text>
<text x="350" y="174" text-anchor="middle">Success rate | Cycle time | Interventions | Fleet queues</text>
<rect x="40" y="216" width="620" height="56" fill="#fff4e5" stroke="#ff7f0e" />
<text x="350" y="240" text-anchor="middle" font-weight="bold">Level 3: Subsystem Metrics</text>
<text x="350" y="260" text-anchor="middle">Localization error | Path efficiency | Detection recall | Docking success | Energy</text>
<rect x="40" y="302" width="620" height="56" fill="#f3e8fa" stroke="#9467bd" />
<text x="350" y="326" text-anchor="middle" font-weight="bold">Level 4: Raw Signals and Timing</text>
<text x="350" y="346" text-anchor="middle">Pose, sensor data, latency, CPU/GPU, battery, events (logged with timestamps and versions)</text>
<line x1="350" y1="100" x2="350" y2="130" stroke="#333333" />
<line x1="350" y1="186" x2="350" y2="216" stroke="#333333" />
<line x1="350" y1="272" x2="350" y2="302" stroke="#333333" />
</svg>

### Key Points

- A metric is meaningful only with a precise definition, units, measurement method, aggregation rule, and validity criteria; a benchmark adds a fixed scenario and protocol.
- Cover the full taxonomy: safety, task performance, navigation, localization, perception, reliability, energy, computation, and fleet behavior, and link low-level metrics to business KPIs.
- Judge safety metrics by worst case and high percentiles, and gate on them before computing any composite score.
- Report distributions, sample sizes, and confidence intervals (Wilson or Clopper-Pearson for proportions), and never treat zero observed failures as zero risk.
- Use accurate, time-synchronized ground truth, and separate invalid runs from failed runs.
- Compare versions with interleaved, paired designs, effect sizes, and corrections for multiple comparisons.
- Automate metric extraction from logs and integrate benchmarks into CI with noise-aware regression thresholds and trend tracking.
- Prefer closed-loop and representative scenarios, refresh benchmarks periodically to avoid overfitting, and state limitations clearly.
- Standards, dataset suites, and vendor interfaces evolve, so verify against current documentation.

### Conclusion

Performance benchmarking metrics turn AMR behavior into comparable, auditable numbers. A sound framework defines each metric precisely, organizes metrics from raw signals up to business and safety KPIs, measures against reliable ground truth, and treats results statistically with distributions, tail values, and confidence intervals rather than single averages. Safety metrics act as hard gates, composites are used cautiously, and automation in CI keeps regressions visible over time. Benchmarks are only as credible as their scenarios and measurement quality, so representativeness, validity handling, and clearly stated limitations are part of the method. Thresholds, procedures, and evidence expectations depend on the application, site, and applicable standards, and should be confirmed with current documentation and responsible safety and compliance authorities.

### Related Topics

- ATE and RPE evaluation tooling for SLAM and localization
- Statistical methods: bootstrap, Wilson/Clopper-Pearson intervals, paired tests
- Reliability engineering: MTBF, Weibull analysis, and failure-rate modeling
- Latency tracing and tail-latency analysis for ROS 2 pipelines
- Fleet-level discrete-event simulation for throughput and scalability curves
- Perception evaluation: mAP, recall in danger zones, stratified analysis
- Safety-function measurement per ISO 3691-4 and ISO 13849
- Benchmark CI pipelines with noise-aware regression detection
- Ground-truth systems: motion capture, total stations, RTK-GNSS
- KPI dashboards and reporting for AMR operations
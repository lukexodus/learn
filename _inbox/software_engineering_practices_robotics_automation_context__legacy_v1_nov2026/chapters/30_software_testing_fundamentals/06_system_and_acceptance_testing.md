## System and Acceptance Testing


**System testing** verifies the complete, integrated product against its specified requirements in an environment that resembles real operation. **Acceptance testing** determines whether that product is fit for its intended purpose and meets the agreed criteria of the customer, operator, or regulator, so that it can be accepted for release or handover. Both sit at the top of the testing hierarchy. In robotics and automation they must deal with physics, safety, sensor noise, long-running operation, and hardware that is expensive, scarce, and potentially dangerous. As a result, evidence usually comes from a mix of simulation, hardware-in-the-loop benches, instrumented test cells, and supervised site trials. Pass/fail decisions often need statistical reasoning rather than a single run.

---

### Terminology Refresher

- **Test Pyramid**: a heuristic model with many fast unit tests at the base, fewer integration tests in the middle, and a small number of slow system-level tests at the top.
- **Integration test**: verifies that several real components cooperate across their interfaces. System testing extends this to the whole product.
- **Verification**: "Did we build the product right?" Checking work products against specifications.
- **Validation**: "Did we build the right product?" Checking that the product satisfies real user needs.
- **System under test (SUT)**: the integrated product, including software, firmware, configuration, and often hardware.
- **Acceptance criteria**: explicit, measurable conditions a product or feature must satisfy to be accepted.
- **UAT (user acceptance testing)**: acceptance testing performed by or on behalf of end users or business stakeholders.
- **OAT (operational acceptance testing)**: checks operability: installation, backup and restore, monitoring, maintenance procedures, recovery, and documentation.
- **FAT / SAT (factory / site acceptance test)**: acceptance runs performed at the supplier's facility (FAT) and again at the customer's installation (SAT). These terms are common in industrial automation.
- **Commissioning**: bringing an installed system into operation and confirming it works in its real environment.
- **Software-in-the-loop (SIL)**: running the real control software against a simulated plant and environment.
- **Hardware-in-the-loop (HIL)**: running real controller hardware or firmware against simulated or partially real signals.
- **Operational design domain (ODD)**: the conditions a system is designed to operate in (environment, speed, payload, lighting, surfaces, and so on). Tests should cover the ODD and its boundaries.
- **Test oracle**: the mechanism that decides whether an observed result is correct.
- **BDD / Gherkin**: behavior-driven development writes examples as readable `Given / When / Then` scenarios. Gherkin is the plain-text syntax for them.
- **Traceability matrix**: a table linking each requirement to the tests that verify it and the results of those tests.
- **Flaky test**: a test that passes and fails non-deterministically without a code change.

---

### Verification, Validation, and the V-Model

The V-model pairs each level of specification with the test level that checks it. System testing checks the system against its system-level requirements. Acceptance testing checks the product against stakeholder needs.

#### V-Model (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>V-Model of Verification and Validation (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#888888">V-Model of Verification and Validation (svg_diagram)</text>
<rect x="20" y="50" width="180" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="110" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Stakeholder needs</text>
<rect x="70" y="115" width="180" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="160" y="143" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">System requirements</text>
<rect x="120" y="180" width="180" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="210" y="208" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Architecture design</text>
<rect x="170" y="245" width="180" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="260" y="273" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Component design</text>
<rect x="270" y="310" width="220" height="45" rx="8" fill="#f9dc9b" stroke="#555555" stroke-width="1.5" />
<text x="380" y="338" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Implementation</text>
<rect x="410" y="245" width="180" height="45" rx="8" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="500" y="273" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Unit testing</text>
<rect x="460" y="180" width="180" height="45" rx="8" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="550" y="208" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Integration testing</text>
<rect x="510" y="115" width="180" height="45" rx="8" fill="#b5dcb5" stroke="#555555" stroke-width="3" />
<text x="600" y="143" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">System testing</text>
<rect x="560" y="50" width="180" height="45" rx="8" fill="#b5dcb5" stroke="#555555" stroke-width="3" />
<text x="650" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Acceptance testing</text>
<line x1="120" y1="95" x2="120" y2="113" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="170" y1="160" x2="170" y2="178" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="220" y1="225" x2="220" y2="243" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="260" y1="290" x2="320" y2="308" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="440" y1="308" x2="500" y2="292" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="500" y1="243" x2="500" y2="227" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="550" y1="178" x2="550" y2="162" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="600" y1="113" x2="600" y2="97" stroke="#888888" stroke-width="2" marker-end="url(#vmarrow)" />
<line x1="200" y1="72" x2="560" y2="72" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="250" y1="137" x2="510" y2="137" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="300" y1="202" x2="460" y2="202" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="350" y1="267" x2="410" y2="267" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="380" y="66" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">validates</text>
<text x="380" y="131" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">verifies</text>
<text x="380" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">verifies</text>
<text x="380" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Dashed links pair each specification level with the test level that checks it</text>
</svg>

| Aspect | System Testing | Acceptance Testing |
| --- | --- | --- |
| Primary question | Does the integrated product meet its specified requirements? | Is the product fit for purpose and acceptable to the customer or operator? |
| Orientation | Verification (against specification) | Validation (against needs) plus contractual or regulatory sign-off |
| Typically performed by | Test engineers, system integrators | Customers, operators, product owners, regulators, with supplier support |
| Basis | System requirements, architecture, use-case and mission specifications | Acceptance criteria, contract, operational procedures, regulations |
| Environment | Simulation, HIL, test cell, staging | Customer-like or real site, real workflows and data |
| Outcome | Defect reports, requirement coverage, release-readiness evidence | Accept / reject / accept with conditions decision |

**Key Points**

- System testing treats the product as a black box (or "gray box" with extra observability) and drives it through its external interfaces.
- Acceptance testing is a decision activity: its output is a sign-off, not just a defect list.
- A product can pass system tests and fail acceptance if the requirements themselves did not capture what the user needs. This is the verification versus validation gap.

---

### System Testing

#### Scope and Objectives

System testing exercises everything that ships together: application software, middleware, firmware, configuration, calibration data, deployment packaging, and, where possible, real or high-fidelity hardware.

Typical objectives:

1. Confirm that each system requirement is satisfied, with traceable evidence.
2. Exercise end-to-end missions and workflows, not isolated functions.
3. Characterize non-functional behavior: latency, throughput, accuracy, endurance, resource use.
4. Verify behavior under faults and at the edges of the operating domain.
5. Establish release-readiness evidence for the next stage.

#### Types of System Tests

| Type | What It Verifies | Robotics and Automation Illustration |
| --- | --- | --- |
| Functional / requirements-based | Each stated capability | "Robot docks at the charger within 5 cm lateral error" |
| Mission / scenario | End-to-end workflows | Pick an item, transport it, deliver it, return to base |
| Performance | Latency, cycle time, accuracy, throughput | Pick-and-place cycle time; localization error statistics |
| Load and stress | Behavior at and beyond design limits | Many robots on one fleet server; message rates above nominal; saturated CPU |
| Endurance / soak | Behavior over long durations | Memory growth, handle leaks, thermal drift over many hours |
| Reliability | Probability of correct completion | Mission success rate over many trials |
| Recovery and fault tolerance | Detection, safe state, and restart | Power loss mid-task; sensor unplugged; network partition |
| Safety | Safe-state behavior and response times | Emergency stop, protective stops, speed limits near humans |
| Security | Resistance to misuse | Authentication on control interfaces, signed updates, exposed ports |
| Compatibility and interoperability | Cooperation with external systems and versions | Warehouse management system, fleet manager, firmware versions |
| Configuration, installation, upgrade, rollback | Deployment lifecycle | Upgrade with persisted maps; rollback after a failed update |
| Usability / HMI | Operator workflows | Alarm clarity; teach-pendant or tablet task flow |
| Regression | No loss of previously working behavior | Re-run the scenario suite on each release candidate |

#### Test Environments and Fidelity

No single environment is both high-fidelity and cheap. A layered approach spends effort where each environment is strongest.

| Environment | Fidelity | Cost per Run | Repeatability | Safety Risk | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Software-in-the-loop simulation | Model-dependent | Very low | High (seeded) | None | Large scenario sweeps, regression, fault injection |
| Recorded-data replay | Real sensor data, open loop | Low | High | None | Perception and estimation pipelines |
| Hardware-in-the-loop bench | Real controller or firmware, simulated plant | Medium | High | Low | Timing, real-time behavior, I/O, fault handling |
| Instrumented test cell | Real robot, controlled environment | High | Medium | Medium | Dynamics, calibration, safety functions |
| Site trial / pilot | Real robot, real environment | Highest | Low | Highest | Final validation, acceptance |

```mermaid
flowchart TD
    A["System-level behavior to verify"] --> B{"Observable in a software-only run with modeled sensors and plant?"}
    B -- Yes --> C["Simulation system test (SIL)"]
    B -- No --> D{"Depends on real controller, firmware, timing, or I/O signals?"}
    D -- Yes --> E["Hardware-in-the-loop bench test"]
    D -- No --> F{"Depends on real mechanics, sensors, or the real environment?"}
    F -- Yes --> G["Supervised physical test: test cell, then site"]
    F -- No --> C
```

A passing simulation result is evidence only to the extent that the simulator has been validated for the behavior in question. Validate simulators by comparing distributions of key metrics (stopping distance, localization error, cycle time) against measurements from real runs, and record the known gaps. Tests that move real actuators should run only under a written safety plan with supervision, physical safeguards, and an emergency stop within reach.

#### Designing System Tests

**Requirements-based design.** Derive at least one test for each requirement, and write requirements so that they are testable (quantified, unambiguous, with conditions).

**Scenario-based design.** Describe missions as data: initial state, environment, disturbances, and expected outcomes. Keeping scenarios in declarative files (or small dataclasses) makes them reviewable, versionable, and easy to sweep.

**Operational profile.** Weight tests toward what the system will actually do most often, and separately cover rare but high-consequence events (the safety path).

**Covering the ODD.** Identify the factors that define the operating domain and sample them deliberately:

| Factor | Levels |
| --- | --- |
| Payload | 0 kg, 10 kg, 20 kg |
| Floor surface | dry, wet |
| Lighting | bright, dim |
| Obstacle type | static, crossing pedestrian |
| Network | nominal, 20% packet loss |

A full factorial design has $\prod_i |L_i|$ combinations, here $3 \times 2 \times 2 \times 2 \times 2 = 48$, and this grows multiplicatively with every added factor. **Pairwise (all-pairs) combinatorial testing** selects a much smaller set in which every pair of factor levels appears at least once. This is based on the empirical observation that many defects are triggered by one or two interacting factors, but that is an observation, not a guarantee. Use full factorial coverage for factors tied to safety. Test the boundaries of each range as well as nominal values.

**Handling the oracle problem.** Exact expected trajectories are rarely reproducible. Prefer predicates on measurable outcomes:

- *Invariants*: "minimum clearance to any obstacle never falls below 0.5 m"
- *Bounds*: "mission completes within 15 s"
- *Relations (metamorphic tests)*: transforming the input in a way that should not change the result, such as translating the whole map or rerunning with a different random seed, and checking that the key outputs stay within tolerance.

**Determinism.** Seed every random number generator, log the seed with the result, and drive the simulation with a controlled clock when possible. A failing run must be reproducible from its recorded seed and scenario.

#### Entry and Exit Criteria

| Criterion Type | Example |
| --- | --- |
| Entry | Build is reproducible and passes static analysis, unit, and integration suites; test environment and data are available and versioned; test plan is reviewed |
| Exit | All planned tests executed; every requirement covered or waived with a recorded reason; no open critical or high-severity defects; statistical criteria met with the declared confidence; results archived |
| Suspension | Environment instability or a blocking defect makes further results meaningless |
| Resumption | Blocking defect fixed and verified; environment restored |

---

### Acceptance Testing

#### Forms of Acceptance Testing

| Form | Focus | Typical Evidence |
| --- | --- | --- |
| User acceptance (UAT) | Does the product support real user tasks? | Operators run representative workflows and record outcomes |
| Operational acceptance (OAT) | Can the product be operated and maintained? | Backup and restore, monitoring, upgrade, recovery drills, runbook walkthroughs |
| Contractual acceptance | Does it meet the contract's measurable criteria? | Pass/fail results against contract clauses |
| Regulatory acceptance | Does it satisfy applicable standards and regulations? | Compliance evidence, third-party assessment where required |
| Factory acceptance test (FAT) | Is it ready to ship? | Supplier-site test report, witnessed by the customer |
| Site acceptance test (SAT) | Does it work as installed? | Customer-site test report, including integration with existing equipment |
| Alpha and beta testing | Real-world feedback from internal (alpha) or external (beta) users | Field reports, telemetry |

#### Writing Good Acceptance Criteria

A criterion is useful only if two independent people would reach the same pass/fail verdict.

| Weak Criterion | Testable Criterion |
| --- | --- |
| "The robot should be fast." | "Completes the 50 m transfer with a 20 kg payload in at most 60 s." |
| "The robot is safe around people." | "In every run of the crossing-pedestrian scenario, no contact occurs and minimum separation is at least 0.5 m." |
| "The system is reliable." | "Mission success rate is at least 95% (95% confidence) over at least 60 consecutive runs." |
| "It starts up quickly." | "From power-on to ready state in at most 90 s, measured over 10 cold starts." |
| "Operators can recover from errors." | "A trained operator clears a blocked-path fault using only the HMI in at most 3 minutes." |

Good criteria state the **condition** (payload, environment), the **measure**, the **threshold**, and the **sampling rule** (how many runs, what confidence).

#### Acceptance Lifecycle

```mermaid
flowchart LR
    R["Agreed requirements and acceptance criteria"] --> P["Acceptance test plan approved"]
    P --> FAT["Factory acceptance test (supplier site)"]
    FAT --> SAT["Site acceptance test (customer site)"]
    SAT --> OAT["Operational acceptance (procedures, training, recovery)"]
    OAT --> G{"Exit criteria met and sign-off given?"}
    G -- Yes --> H["Handover or go-live"]
    G -- No --> D["Defect fixes"]
    D -- "retest affected scope" --> SAT
```

#### Acceptance in Agile Teams

- **Acceptance criteria per story**: each backlog item carries criteria that define "done" from the user's perspective.
- **Acceptance test-driven development (ATDD)**: the team agrees on executable acceptance examples before implementation.
- **Behavior-driven development (BDD)**: examples are written in `Given / When / Then` form that product owners, operators, and engineers can all read. The executable examples serve as both specification and regression tests.
- **Definition of Done**: a team-level checklist (tests passing, documentation updated, acceptance criteria demonstrated) applied to every item.

#### Standards for Orientation

Several standards frequently shape acceptance and safety evidence in robotics and automation, for example ISO 10218 (industrial robots), ISO 3691-4 (driverless industrial trucks), ISO 13482 (personal care robots), ISO 13849-1 and IEC 62061 (safety-related control systems), IEC 61508 (functional safety), IEC 62443 (industrial cybersecurity), and ISO/IEC/IEEE 29119 (software testing processes). Applicability, required evidence, and current editions vary by product, application, and jurisdiction, so consult the current texts and the responsible safety or compliance authority rather than relying on this list.

---

### Statistics of Pass/Fail Criteria

A robot operating in a noisy world does not have a single outcome. It has a distribution of outcomes. A finite number of trials gives only a statistical bound on the true success probability.

#### Zero-Failure Demonstration

If $n$ independent trials all succeed, the one-sided exact (Clopper–Pearson) lower confidence bound on the true success probability $R$ at confidence $C$ satisfies $R_L^{\,n} = 1 - C$, so:

$$R_L = (1 - C)^{1/n}$$

Equivalently, to demonstrate reliability $R$ at confidence $C$ with zero failures requires:

$$n \ge \frac{\ln(1 - C)}{\ln R}$$

| Target Reliability $R$ | Confidence $C$ | Required Failure-Free Trials $n$ |
| --- | --- | --- |
| 0.90 | 0.95 | 29 |
| 0.95 | 0.95 | 59 |
| 0.99 | 0.95 | 299 |
| 0.999 | 0.95 | 2995 |

A quick approximation at 95% confidence is the "rule of three": after $n$ failure-free trials, the true failure probability is below about $3/n$.

These calculations assume independent, identically distributed trials drawn from the conditions you care about. Runs that share a seed, a map, or a cached state are not independent, and results do not transfer to conditions outside the sampled scenarios.

#### Allowing Failures

With $f$ observed failures in $n$ trials, the exact lower bound is obtained by solving the binomial tail equation (the Clopper–Pearson interval, available through the beta distribution quantile function in statistics libraries). The Wilson interval is a common alternative, but it can be less conservative than the exact bound near 0% or 100%, which matters for safety claims.

#### Operating Characteristic of an Acceptance Plan

A plan "run $n$ trials, accept if at most $c$ failures" accepts a system with true failure probability $p$ with probability:

$$P_a(p) = \sum_{k=0}^{c} \binom{n}{k}\, p^{k} (1 - p)^{n-k}$$

For $n = 60$ (computed directly from the formula):

| True failure probability $p$ | $P_a$ with $c = 0$ | $P_a$ with $c = 1$ |
| --- | --- | --- |
| 0.001 | 0.942 | 0.998 |
| 0.01 | 0.547 | 0.879 |
| 0.05 | 0.046 | 0.192 |

A system with a true 1% failure rate has a better than even chance of passing a 60-run, zero-failure test. A small acceptance sample cannot distinguish "good" from "somewhat bad". Choose $n$ and $c$ from the risk you are willing to accept on both sides: wrongly rejecting a good system (supplier's risk) and wrongly accepting a bad one (customer's risk).

**Key Points**

- Report counts, not just percentages: "60 of 60 runs succeeded" carries the sample size that "100%" hides.
- State the confidence level and the conditions the sample covers.
- For continuous measures (latency, error), compare a high percentile (for example p95 or p99) against the budget instead of only the mean, since means hide rare slow or inaccurate outcomes.

---

### Practical Examples

#### Example 1: Scenario-Driven System Test with Statistical Acceptance

The following harness runs a mission scenario under many seeds against a headless simulation and evaluates acceptance criteria statistically. The simulation here is a deliberately small stand-in (a one-dimensional corridor with a noisy range sensor) for the deployed stack, so that the harness pattern is clear and self-contained. In a real project the `run_mission` function would launch the actual system in a simulator or on a bench and return the same kind of result record. The code requires Python 3.10 or later.

**Example**

```python
# stats_utils.py
import math


def zero_failure_runs_required(reliability: float, confidence: float) -> int:
    """Failure-free trials needed to show success probability >= reliability."""
    if not (0.0 < reliability < 1.0 and 0.0 < confidence < 1.0):
        raise ValueError("reliability and confidence must be in (0, 1)")
    return math.ceil(math.log(1.0 - confidence) / math.log(reliability))


def clopper_pearson_lower(successes: int, n: int, confidence: float = 0.95) -> float:
    """One-sided exact lower confidence bound on the true success probability.

    Pure-Python bisection on the binomial tail. Adequate for n up to roughly a
    thousand trials; for larger n use scipy.stats.beta.ppf(1 - confidence,
    successes, n - successes + 1).
    """
    if not 0 <= successes <= n or n <= 0:
        raise ValueError("require 0 <= successes <= n and n > 0")
    if successes == 0:
        return 0.0
    alpha = 1.0 - confidence

    def upper_tail(p: float) -> float:  # P(X >= successes | p), increasing in p
        return sum(
            math.comb(n, i) * p**i * (1.0 - p) ** (n - i)
            for i in range(successes, n + 1)
        )

    lo, hi = 0.0, 1.0
    for _ in range(100):
        mid = (lo + hi) / 2.0
        if upper_tail(mid) < alpha:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2.0
```

```python
# sim_mission.py  (toy stand-in for the deployed system)
import math
import random
from dataclasses import dataclass


@dataclass(frozen=True)
class Scenario:
    name: str
    goal_m: float = 10.0
    obstacle_m: float | None = None      # static obstacle blocking the path
    sensor_sigma_m: float = 0.05         # range sensor noise (standard deviation)
    max_time_s: float = 30.0


@dataclass(frozen=True)
class Result:
    outcome: str                         # reached_goal | stopped_blocked | collision | timeout
    elapsed_s: float
    min_clearance_m: float


def run_mission(sc: Scenario, seed: int) -> Result:
    rng = random.Random(seed)
    dt, cruise, accel, decel, margin = 0.02, 1.0, 1.0, 1.0, 1.0
    x = v = t = 0.0
    min_clearance = math.inf
    while t < sc.max_time_s:
        if sc.obstacle_m is None:
            measured = math.inf
        else:
            true_gap = sc.obstacle_m - x
            min_clearance = min(min_clearance, true_gap)
            measured = true_gap + rng.gauss(0.0, sc.sensor_sigma_m)
        braking_gap = v * v / (2.0 * decel) + margin
        target_v = 0.0 if measured <= braking_gap else cruise
        v += max(-decel * dt, min(accel * dt, target_v - v))
        x += v * dt
        t += dt
        if sc.obstacle_m is not None and x >= sc.obstacle_m:
            return Result("collision", t, 0.0)
        if x >= sc.goal_m:
            return Result("reached_goal", t, min_clearance)
    blocked = sc.obstacle_m is not None and v <= 0.1
    return Result("stopped_blocked" if blocked else "timeout", t, min_clearance)
```

```python
# tests/system/test_mission_criteria.py
import pytest

from sim_mission import Scenario, run_mission
from stats_utils import clopper_pearson_lower, zero_failure_runs_required

N_RUNS = 60
SEEDS = range(N_RUNS)
CONFIDENCE = 0.95
REQUIRED_SUCCESS_RATE = 0.95
TIME_BUDGET_S = 15.0
MIN_CLEARANCE_M = 0.5


def test_sample_size_is_sufficient_for_the_claim():
    # The plan is only meaningful if N_RUNS can demonstrate the target at all.
    assert N_RUNS >= zero_failure_runs_required(REQUIRED_SUCCESS_RATE, CONFIDENCE)


def test_clear_corridor_meets_success_rate_and_time_budget():
    scenario = Scenario(name="clear-corridor")
    results = [(seed, run_mission(scenario, seed)) for seed in SEEDS]

    failures = [
        (seed, r)
        for seed, r in results
        if r.outcome != "reached_goal" or r.elapsed_s > TIME_BUDGET_S
    ]
    successes = N_RUNS - len(failures)
    lower = clopper_pearson_lower(successes, N_RUNS, CONFIDENCE)

    assert lower >= REQUIRED_SUCCESS_RATE, (
        f"{successes}/{N_RUNS} successes, {CONFIDENCE:.0%} lower bound {lower:.4f} "
        f"< {REQUIRED_SUCCESS_RATE}; failing seeds: {[s for s, _ in failures]}"
    )


@pytest.mark.parametrize("sensor_sigma_m", [0.0, 0.05, 0.10])
def test_blocked_corridor_never_collides_and_keeps_clearance(sensor_sigma_m):
    scenario = Scenario(name="blocked", obstacle_m=6.0, sensor_sigma_m=sensor_sigma_m)
    results = [(seed, run_mission(scenario, seed)) for seed in SEEDS]

    violations = [
        (seed, r)
        for seed, r in results
        if r.outcome != "stopped_blocked" or r.min_clearance_m < MIN_CLEARANCE_M
    ]

    assert not violations, (
        f"{len(violations)}/{N_RUNS} runs violated the safety criteria; "
        f"first: seed={violations[0][0]} result={violations[0][1]}"
    )
```

**Output** (illustrative)



```
tests/system/test_mission_criteria.py ....                     [100%]
4 passed in 1.4s
```

How the pieces map to practice:

- **Scenario as data**: each scenario is an immutable record that can be reviewed, stored, and swept.
- **Seeds as part of reproducibility**: every failure message lists the seeds, so the exact run can be replayed.
- **Statistical criterion**: with 60 failure-free runs the 95% lower bound is $0.05^{1/60} \approx 0.9513$, which clears the 0.95 target. A single failure in 60 pushes the bound below 0.95, so at this sample size the plan effectively requires zero failures.
- **Safety criterion stated as an invariant**: "never collides, always keeps clearance" is checked on every run, not averaged.
- **Meaningful sample-size check**: the first test fails the plan itself if $n$ is too small to support the claim.

The thresholds, margins, and time budgets are properties of this toy model. Real values come from requirements and measured system behavior.

#### Example 2: Executable Acceptance Criteria in Gherkin

Gherkin scenarios let non-programmers read, review, and approve the acceptance criteria, while the same text drives automated checks. This example uses the `behave` framework with the harness from the previous example.

**Example**

```gherkin
# features/corridor_delivery.feature
Feature: Corridor delivery
  As a hospital logistics operator
  I want the delivery robot to stop short of obstacles in its path
  So that staff and patients are never at risk of contact

  Scenario: Robot delivers across a clear corridor
    Given a clear corridor of 10 metres
    When the robot runs the delivery mission 60 times with different random seeds
    Then every run reaches the goal within 15 seconds

  Scenario Outline: Robot stops short of a blocking obstacle
    Given a corridor of 10 metres with an obstacle at <obstacle> metres
    And a range sensor with <noise> metres of noise
    When the robot runs the delivery mission 60 times with different random seeds
    Then no run collides
    And the closest approach is at least 0.5 metres

    Examples:
| obstacle | noise |
| 6.0      | 0.00  |
| 6.0      | 0.05  |
| 4.0      | 0.10  |
```

```python
# features/steps/corridor_steps.py
from dataclasses import replace

from behave import given, then, when

from sim_mission import Scenario, run_mission


@given("a clear corridor of {length:f} metres")
def step_clear_corridor(context, length):
    context.scenario = Scenario(name="clear", goal_m=length)


@given("a corridor of {length:f} metres with an obstacle at {obstacle:f} metres")
def step_blocked_corridor(context, length, obstacle):
    context.scenario = Scenario(name="blocked", goal_m=length, obstacle_m=obstacle)


@given("a range sensor with {sigma:f} metres of noise")
def step_sensor_noise(context, sigma):
    context.scenario = replace(context.scenario, sensor_sigma_m=sigma)


@when("the robot runs the delivery mission {runs:d} times with different random seeds")
def step_run_missions(context, runs):
    context.results = [(seed, run_mission(context.scenario, seed)) for seed in range(runs)]


@then("every run reaches the goal within {limit:d} seconds")
def step_all_reach_goal(context, limit):
    late = [(s, r) for s, r in context.results if r.outcome != "reached_goal" or r.elapsed_s > limit]
    assert not late, f"{len(late)} runs failed; first: seed={late[0][0]} {late[0][1]}"


@then("no run collides")
def step_no_collisions(context):
    collided = [(s, r) for s, r in context.results if r.outcome == "collision"]
    assert not collided, f"collisions at seeds {[s for s, _ in collided]}"


@then("the closest approach is at least {clearance:f} metres")
def step_clearance(context, clearance):
    close = [(s, r) for s, r in context.results if r.min_clearance_m < clearance]
    assert not close, f"clearance below {clearance} m at seeds {[s for s, _ in close]}"
```

```bash
PYTHONPATH=. behave features
```

**Output** (illustrative)



```
1 feature passed, 0 failed, 0 skipped
4 scenarios passed, 0 failed, 0 skipped
18 steps passed, 0 failed, 0 skipped, 0 undefined
```

Keep scenarios declarative (what the system must do, not how a script drives it). The sampling requirement (how many runs, what confidence) should be documented alongside the criteria so that reviewers can judge whether "60 runs" is enough for the claim being signed off.

#### Example 3: Soak Test with Leak Detection

Endurance defects (memory growth, leaked file descriptors, accumulating queues) appear only after hours of operation. A soak test runs the system under representative load, samples resource usage periodically, and checks the growth trend against a budget.

**Example**

```python
# soak_analysis.py
def growth_per_hour(samples: list[tuple[float, float]]) -> float:
    """Least-squares slope of (time_s, value) samples, expressed per hour."""
    if len(samples) < 2:
        raise ValueError("need at least two samples")
    t_mean = sum(t for t, _ in samples) / len(samples)
    y_mean = sum(y for _, y in samples) / len(samples)
    den = sum((t - t_mean) ** 2 for t, _ in samples)
    if den == 0:
        raise ValueError("samples must span a non-zero time interval")
    num = sum((t - t_mean) * (y - y_mean) for t, y in samples)
    return 3600.0 * num / den
```

The slope of the least-squares line through samples $(t_i, y_i)$ is:

$$m = \frac{\sum_i (t_i - \bar{t})(y_i - \bar{y})}{\sum_i (t_i - \bar{t})^2}$$

```python
# soak_sampling.py  (requires: pip install psutil)
import time

import psutil


def sample_rss_mb(pid: int, duration_s: float, interval_s: float = 30.0, warmup_s: float = 300.0):
    """Collect (elapsed_s, resident memory in MB), skipping the warm-up period."""
    process = psutil.Process(pid)
    start = time.monotonic()
    samples = []
    while (elapsed := time.monotonic() - start) < duration_s:
        if elapsed >= warmup_s:
            samples.append((elapsed, process.memory_info().rss / 1e6))
        time.sleep(interval_s)
    return samples
```

```python
# tests/system/test_soak_analysis.py
import random

import pytest

from soak_analysis import growth_per_hour


def make_series(rate_mb_per_h, hours=4.0, step_s=30.0, noise_mb=2.0, seed=1):
    rng = random.Random(seed)
    n = int(hours * 3600 / step_s)
    return [
        (i * step_s, 200.0 + rate_mb_per_h * (i * step_s / 3600.0) + rng.gauss(0.0, noise_mb))
        for i in range(n + 1)
    ]


def test_flat_memory_trend_is_near_zero():
    assert abs(growth_per_hour(make_series(0.0))) < 1.0


def test_synthetic_leak_is_recovered_by_the_analysis():
    assert growth_per_hour(make_series(5.0)) == pytest.approx(5.0, abs=0.5)
```

An acceptance gate then reads, for example, `assert growth_per_hour(samples) < 2.0 # MB per hour budget`, with the budget taken from a stated reliability requirement. Practical notes:

- Exclude a warm-up period, since caches and allocators legitimately grow at the start.
- Run long enough that a real leak stands out from allocator behavior. A short window cannot distinguish a leak from a one-time growth step.
- Track several resources (memory, file descriptors, threads, queue depths, disk usage), and also correctness over time (control-loop deadline misses, message latency percentiles).
- Testing the analysis code on synthetic series, as above, makes sure the gate itself works before it guards a release.

#### Example 4: Requirement Traceability in the Test Suite

Linking tests to requirement identifiers lets a report show which requirements have evidence and which do not.

**Example**

```toml
# pyproject.toml (excerpt)
[tool.pytest.ini_options]
addopts = "--strict-markers"
markers = [
    "requirement(id): links a test to a requirement identifier",
]
```

```python
# tests/conftest.py
import pytest


@pytest.fixture(autouse=True)
def _record_requirement_ids(request, record_property):
    """Write linked requirement IDs into the JUnit XML report."""
    for marker in request.node.iter_markers("requirement"):
        record_property("requirement", marker.args[0])
```

```python
# tests/system/test_traceable.py
import pytest

from sim_mission import Scenario, run_mission


@pytest.mark.requirement("REQ-NAV-012")
def test_robot_stops_before_blocking_obstacle():
    result = run_mission(Scenario(name="blocked", obstacle_m=6.0), seed=7)
    assert result.outcome == "stopped_blocked"
    assert result.min_clearance_m >= 0.5
```

```bash
pytest tests/system --junitxml=system-results.xml
```

A short script can then read the XML, group results by requirement identifier, and flag requirements with no passing test. The exact XML layout of recorded properties depends on the pytest version and `junit_family` setting. A traceability matrix is also a review artifact:

| Requirement | Statement | Verification Method | Test(s) | Latest Result |
| --- | --- | --- | --- | --- |
| REQ-NAV-012 | Robot shall keep at least 0.5 m clearance from static obstacles | Simulation, then bench | `test_robot_stops_before_blocking_obstacle` | Pass |
| REQ-REL-004 | Resident memory growth shall not exceed 2 MB/h in steady state | Soak test (8 h) | `soak_run_memory` | Pass |
| REQ-SAF-001 | Emergency stop shall bring motion to zero within 300 ms | HIL measurement and physical test | `hil_estop_response` | Pending |

Requirements verified by inspection, analysis, or demonstration (not just test) should appear in the matrix too, with the method recorded.

---

### Fault, Safety, and Recovery Scenarios

System testing is the main place where failure handling is exercised end to end. Script faults deliberately instead of waiting for them.

| Fault or Condition | How to Introduce | Expected System Behavior |
| --- | --- | --- |
| Sensor dropout, stuck value, spike, or NaN | Fault-injecting sensor model or signal-level injection on a bench | Staleness or plausibility detection; safe stop or degraded mode |
| Actuator no-response or saturation | Simulated plant fault; disabled drive on a bench | Fault reported; controller does not wind up |
| Communication loss or delay | Network emulation (delay, loss, partition) | Timeout detection; safe state; clean recovery on reconnect |
| Process or node crash | Terminate a process mid-mission | Supervisor detects and restarts, or the system reaches a safe state |
| Power interruption | Bench power cycling | Safe restart; no corrupted persistent data; defined resume behavior |
| Emergency stop and protective stop | Trigger at several points in a mission | Motion stops within the specified time; restart requires deliberate action |
| Out-of-ODD input | Conditions beyond design limits | Graceful refusal, degradation, or safe stop, not undefined behavior |
| Invalid operator or API commands | Malformed or conflicting commands | Rejection with a clear error; no unsafe motion |
| Failed software update | Interrupt or corrupt an update | Rollback to the previous working version |

Measured safety response times (for example, emergency-stop reaction and stopping distance) should be recorded with calibrated instrumentation on the real system. Software timestamps alone may not capture hardware latency. Treat any claim that software testing demonstrates a safety integrity level as requiring review by the responsible functional-safety authority.

---

### Automation and CI Organization

System and acceptance suites are slow and costly, so they run in stages and at a cadence that matches their cost.

| Stage | Trigger | Content |
| --- | --- | --- |
| Pull request | Each change | Static analysis, unit, integration, a handful of smoke scenarios |
| Nightly | Scheduled | Full simulation scenario sweep, fault injection, performance regression |
| Weekly or pre-release | Scheduled or gated | Long soak runs, HIL bench suite, upgrade and rollback |
| Release candidate | Manual gate | Full regression, traceability report, FAT run |
| Site | Per installation | SAT and OAT with the customer |

```yaml
name: nightly-system
on:
  schedule:
    - cron: "0 2 * * *"
  workflow_dispatch:

jobs:
  simulation:
    runs-on: ubuntu-22.04
    timeout-minutes: 120
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install pytest behave psutil
      - run: pytest tests/system -q --junitxml=system-results.xml
        env:
          PYTHONPATH: .
      - run: behave features --junit --junit-directory=behave-reports
        env:
          PYTHONPATH: .
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: system-test-evidence
          path: |
            system-results.xml
            behave-reports/

  hil-bench:
    if: github.event_name == 'workflow_dispatch'
    runs-on: [self-hosted, hil-bench]
    timeout-minutes: 240
    steps:
      - uses: actions/checkout@v4
      - run: pytest tests/hil -q -m hardware --junitxml=hil-results.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: hil-evidence
          path: hil-results.xml
```

Adjust runners, labels, and versions to your environment. The HIL job uses a dedicated self-hosted runner attached to the bench and is gated behind a manual trigger because hardware is limited and shared.

Operational practices:

- **Preserve evidence**: seeds, scenario files, logs, recorded messages or bag files, simulator version, software and configuration versions, and result reports. Acceptance decisions may need to be audited later.
- **Version everything under test**: the build, configuration, calibration, and simulator model. A result without its versions cannot be reproduced.
- **Quarantine flaky tests quickly**, and fix their root causes. For stochastic scenarios, separate genuine low-probability failures (which the statistics should surface) from infrastructure flakiness.
- **Parallelize with isolation**: unique ports, middleware domains, directories, and simulator instances per worker.

---

### Defect Management and Sign-off

| Severity | Description | Example | Typical Acceptance Rule |
| --- | --- | --- | --- |
| Critical | Safety hazard, data loss, or complete loss of core function | Robot fails to stop for an obstacle | Must be zero open |
| High | Major function unusable, no reasonable workaround | Docking fails repeatedly | Zero open, or a documented waiver by the accountable owner |
| Medium | Function impaired, workaround exists | HMI shows stale battery value for 10 s | Allowed with a plan and target date |
| Low | Cosmetic or minor | Misaligned label | Allowed |

An acceptance decision usually takes one of three forms: **accept**, **reject**, or **accept with conditions** (a documented punch list of residual items with owners and dates). Record who decided, on what evidence, and under which versions. Retest at the scope that the fix could have affected, not just the failing case.

---

### Metrics and Governance

| Metric | Purpose | Caution |
| --- | --- | --- |
| Requirement coverage (requirements with at least one passing test) | Shows verification gaps | Coverage says nothing about test depth or quality |
| Scenario and ODD coverage | Shows which operating conditions were exercised | Requires an explicit model of the ODD |
| Mission success rate with confidence bound | Quantifies reliability | Valid only for sampled conditions and independent trials |
| Percentile latencies and accuracy (p95, p99) | Compares performance with budgets | Needs enough samples for the percentile |
| Escaped defects by phase of origin | Shows where earlier testing is weak | Needs disciplined defect tagging |
| Suite duration and flake rate | Tracks feedback cost and trust | Track per test, not only suite averages |
| Open defects by severity | Release-readiness indicator | Counts can hide a single decisive defect |
| Simulation-to-real discrepancy on key metrics | Indicates simulator validity | Requires paired real measurements |

---

### Anti-Patterns and Pitfalls

| Anti-Pattern | Symptom | Remedy |
| --- | --- | --- |
| **Vague acceptance criteria** | Disputes at sign-off | Quantify condition, measure, threshold, and sampling rule |
| **Testing only the happy path** | Field failures in faults and edge cases | Add scripted fault, boundary, and out-of-ODD scenarios |
| **Too few trials for the claim** | "It passed once" treated as proof of reliability | Compute sample size from the target reliability and confidence |
| **Unvalidated simulator** | Green simulation, failing robot | Compare simulated and real metrics; document model limits |
| **Relying on system tests for all defects** | Slow, ambiguous failures | Push checks down to unit and integration tests; keep system tests focused on end-to-end behavior |
| **Unseeded randomness** | Failures that cannot be reproduced | Seed generators and log seeds |
| **Unversioned environments** | Results that cannot be reproduced | Pin software, configuration, and simulator versions |
| **Late acceptance** | Rejection discovered at the end | Agree criteria early and demonstrate incrementally |
| **Mean-only performance checks** | Rare slow responses go unnoticed | Check percentiles and worst cases |
| **Real-actuator tests without a safety plan** | Risk of injury or equipment damage | Written safety plan, supervision, safeguards, emergency stop |
| **Requirements nobody can test** | "User-friendly", "robust" | Rewrite as measurable statements |
| **Blanket retries** | Real intermittent faults hidden | Quarantine, investigate, and fix |
| **Treating sign-off as the end** | No feedback from operation | Feed field data and incidents back into scenarios and requirements |

---

### Best Practices Checklist

- Write testable requirements and acceptance criteria early, with measurable thresholds and stated conditions.
- Keep a traceability matrix from requirements to tests, results, and verification method.
- Use a layered environment strategy: wide simulation sweeps, HIL for timing and I/O, and a small number of supervised physical and site tests.
- Validate simulators against real measurements and record their known limits.
- Describe scenarios as versioned data, seed all randomness, and log seeds and versions with every result.
- Define the ODD, sample it deliberately (pairwise or factorial as risk demands), and test its boundaries.
- Use predicates on invariants, bounds, and relations instead of exact trajectories.
- Choose sample sizes from the target reliability and confidence, and report counts with confidence bounds.
- Cover fault, recovery, upgrade, and rollback paths explicitly.
- Run soak tests to catch time-dependent defects, with warm-up exclusion and resource budgets.
- Keep system and acceptance suites few, focused, and staged by cost, with cheaper layers doing most of the work.
- Preserve evidence for audit: logs, recordings, reports, and version identifiers.
- Treat acceptance as a recorded decision with explicit exit criteria, severity rules, and conditions.
- Execute real-hardware tests only under a written, reviewed safety plan.

**Conclusion**

System testing establishes whether the integrated product meets its specified requirements, and acceptance testing establishes whether it is fit for the people and organization that will rely on it. Both sit at the top of the test hierarchy, so they should be few, deliberate, and carefully designed. They need testable criteria, scenario and ODD coverage, reproducible environments, validated simulators, scripted fault and recovery cases, and evidence that is traceable to requirements. Because robots operate in noisy, physical settings, pass/fail judgments often rest on statistical reasoning: sample sizes sufficient for the claim, confidence bounds instead of bare percentages, and percentiles instead of averages. Combined with staged automation, preserved evidence, and clear sign-off rules, these practices turn late-stage testing from a hopeful final check into a defensible basis for release and handover.

**Related Topics**

- Test Pyramid and Testing Trophy
- Integration testing and contract testing
- Simulation-based testing, scenario generation, and digital twins
- Software-in-the-loop and hardware-in-the-loop testing
- Behavior-driven development and acceptance test-driven development
- Requirements engineering and traceability management
- Reliability engineering and statistical test planning (confidence bounds, sequential testing)
- Combinatorial and pairwise test design
- Metamorphic testing
- Fault injection and chaos engineering for robot software
- Performance, load, and soak testing
- Functional safety verification and validation (ISO 13849, IEC 61508)
- Factory and site acceptance testing procedures and commissioning
- Release management, change control, and field monitoring
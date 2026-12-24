## Quality Metrics and Release Readiness Criteria


A **quality metric** is a defined, repeatable measurement of some property of a product, process, or project. A **release readiness criterion** is a pre-agreed condition, usually built on one or more metrics, that must hold before software or a robot product may be released. Together they replace "it feels ready" with evidence. In robotics and automation, release decisions carry physical consequences (damaged equipment, scrapped product, injured people, and expensive field recalls), and failures are often rare, intermittent, and hardware-dependent. Good criteria therefore combine defect, test, reliability, timing, safety, security, and field-performance evidence, and they treat the strength of the evidence (sample size, representativeness) as seriously as the measured value.

**Key Points**

- Metrics **inform** a decision. They do not make it, and a green dashboard does not prove the absence of defects.
- Criteria must be agreed **before** the data is seen, otherwise thresholds drift toward whatever the current release happens to achieve.
- Safety-relevant criteria should be **non-compensatory**: a strong score elsewhere never offsets a failing safety criterion.

---

### Purpose and Principles

| Principle | Meaning | Consequence |
| --- | --- | --- |
| **Goal-driven** | Every metric traces to a decision or goal | Drop metrics nobody acts on |
| **Defined precisely** | Formula, data source, window, and owner are written down | Numbers are comparable across releases |
| **Evidence-based thresholds** | Targets come from hazard analysis, requirements, contracts, or history | Avoids arbitrary round numbers |
| **Balanced** | Covers several quality dimensions | One good number cannot hide a bad one |
| **Interpreted with uncertainty** | Sample size and confidence are reported | Small samples do not produce false certainty |
| **Reviewed and recalibrated** | Escaped defects and field data adjust criteria | Criteria improve over time |

**Goal-Question-Metric (GQM)** is a standard way to choose metrics: state a **goal**, derive the **questions** whose answers show whether the goal is met, then pick **metrics** that answer them.

| Goal | Question | Metric |
| --- | --- | --- |
| The new navigation release must not increase operator interventions | How often do operators intervene? | Interventions per 100 operating hours |
|  | Is that worse than the previous release? | Rate ratio versus baseline, with confidence bounds |
| Timing-critical control must stay within its deadline | How long does the control loop take? | p99 and maximum loop latency; deadline misses per hour |
| Safety requirements must be demonstrably satisfied | Is every safety requirement verified? | Verified safety requirements divided by total safety requirements |

**Key Points**

- Measurement scales matter. **Severity** is *ordinal* (S4 is worse than S3, but not "twice" as bad), so do not average severities. Counts, times, and rates are *ratio* scales and can be added and compared.
- Distinguish **leading** indicators (predict future quality, such as defect arrival trend and test coverage) from **lagging** indicators (observe outcomes, such as field failures and customer-reported defects). Release decisions need both.

---

### Metric Taxonomy

| Category | Measures | Examples |
| --- | --- | --- |
| **Process** | How work is done | Review coverage, requirement-to-test traceability, time to triage |
| **Product** | Properties of the artifact | Defect counts, code health, coverage, timing, safety evidence |
| **Project** | Progress against the plan | Test execution progress, backlog trend, schedule variance |
| **Operational (field)** | Behavior in service | MTBF, availability, intervention rate, mission success rate, overall equipment effectiveness |

---

### Core Product Quality Metrics

#### Defect Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Open defects by severity | Count of unresolved defects per severity class | Direct input to release gates (for example, zero open S4) |
| Defect density | $\dfrac{\text{defects}}{\text{size (KLOC or function points)}}$ | Compares modules and releases; size measures vary in meaning |
| Defect removal efficiency (DRE) | $\dfrac{E}{E + D}$ ($E$ found before release, $D$ found after) | Effectiveness of verification, known only after release |
| Escape rate | $\dfrac{D}{E + D} = 1 - \text{DRE}$ | Share of defects reaching the field |
| Defect arrival rate | New defects per period | Falling trend suggests stabilization, if test effort is steady |
| Fix rate and backlog trend | Closed minus opened per period | Whether the team is keeping up |
| Reopen rate | $\dfrac{\text{reopened}}{\text{fixed}}$ | Fix and verification quality |
| Defect age | Time open, by severity | Neglected items and hidden risk |

#### Test and Verification Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Pass rate | $\dfrac{\text{passed}}{\text{executed}}$ | Meaningful only with stable, non-flaky tests |
| Requirement verification coverage | $\dfrac{\text{requirements with passing verification}}{\text{total requirements}}$ | Needs traceability from requirement to test |
| Statement and branch coverage | $C = \dfrac{\text{covered items}}{\text{total items}}$ | Measures what code ran, not whether results were checked |
| MC/DC (modified condition/decision coverage) | Each condition shown to independently affect the decision outcome | For $n$ conditions, at least $n+1$ test cases are needed; standards for the highest integrity levels typically require or strongly recommend it, so check the applicable standard |
| Mutation score | $\text{MS} = \dfrac{\text{killed mutants}}{\text{total mutants} - \text{equivalent mutants}}$ | Measures whether tests detect injected faults |
| Flaky test rate | $\dfrac{\text{tests with inconsistent results on identical code}}{\text{tests run}}$ | Flaky tests erode trust in every other test metric |
| Scenario coverage | $C_{\text{scn}} = \dfrac{\text{scenario classes exercised}}{\text{scenario classes in the operational design domain}}$ | The *operational design domain* (ODD) is the set of conditions the robot is designed to operate in |
| Automation ratio | $\dfrac{\text{automated tests}}{\text{all tests}}$ | Predicts regression-testing cost |

#### Reliability and Operational Metrics

| Metric | Definition |
| --- | --- |
| MTBF | $\dfrac{\text{total operating time}}{\text{number of failures}}$ |
| MTTR | $\dfrac{\text{total repair time}}{\text{number of repairs}}$ |
| Availability | $A = \dfrac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$ |
| Mean time (or distance) between interventions | Operating time or distance per human intervention (common for mobile robots) |
| Mission or task success rate | $\dfrac{\text{successful missions}}{\text{attempted missions}}$ |
| Overall equipment effectiveness (OEE), for automation cells | $\text{OEE} = A \times P \times Q$, with availability $A$, performance $P = \dfrac{\text{ideal cycle time} \times \text{total count}}{\text{run time}}$, and quality $Q = \dfrac{\text{good count}}{\text{total count}}$ |

#### Performance and Real-Time Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Latency percentiles (p50, p95, p99, max) | Distribution of response or loop times | Averages hide tail behavior that causes deadline misses |
| Jitter | Variation in period or latency | Matters for control stability |
| Deadline miss rate | $\dfrac{\text{missed deadlines}}{\text{activations}}$ | For hard real-time loops the criterion is usually zero |
| Timing margin | $\dfrac{D - \text{WCET}}{D}$ ($D$ deadline, WCET worst-case execution time) | Measured maxima are not proofs of WCET [Unverified as a safe bound unless justified by analysis] |
| CPU and memory headroom | Peak utilization versus capacity | Predicts behavior under load |

#### Safety, Security, and Code Health Metrics

| Area | Metrics |
| --- | --- |
| **Safety** | Hazard closure ($\dfrac{\text{hazards with verified mitigation}}{\text{hazards identified}}$), safety requirement verification coverage, open safety-related anomalies, completeness of the safety case |
| **Security** | Open vulnerabilities by severity, dependency age, software bill of materials completeness, time to patch |
| **Code health** | Static analysis findings by severity, cyclomatic complexity, technical debt ratio, code churn in late phases, review coverage |
| **Robotics-specific** | Intervention rate, localization failure rate, grasp or pick success rate, near-miss rate, simulation-versus-hardware result parity, hardware-in-the-loop (HIL) pass rate |

**Key Points**

- Software **systematic** failures (design and coding faults) are not reliably quantified by failure-rate numbers. Functional safety standards address them through process rigor and integrity levels, while quantitative rates such as probability of dangerous failure per hour apply mainly to hardware and random failures. Do not present a software "MTBF" as a safety argument by itself.
- Code coverage measures execution, not correctness. Pair it with assertions, requirement coverage, and mutation testing.

---

### Quality Gates and Exit Criteria

| Term | Meaning |
| --- | --- |
| **Entry criteria** | Conditions required before an activity starts (for example, a stable build before system testing) |
| **Exit criteria** | Conditions required to finish an activity (for example, all planned tests executed, no open S4) |
| **Quality gate** | An automated or reviewed checkpoint that blocks progress unless criteria are met |
| **Definition of Done** | Team-level criteria for completing a work item |
| **Go/No-Go decision** | The final, accountable decision at release |
| **Waiver (deviation)** | A documented, approved exception to a criterion |

#### Criterion Types

| Type | Example | Behavior |
| --- | --- | --- |
| **Absolute** | Zero open S4 defects; zero open safety anomalies | Binary; not tradeable |
| **Threshold** | Branch coverage on critical modules at least 80% | Pass or fail against a limit |
| **Trend** | Weekly new defects falling and below a floor | Needs several data points |
| **Statistical** | Lower confidence bound on mission success above a target | Accounts for sample size |
| **Checklist** | Release notes, rollback plan, training complete | Evidence of completion |
| **Sign-off** | Safety lead approves the safety case | Human accountability |

#### Illustrative Criteria by Release Type

These thresholds are examples only. Real values must come from the hazard analysis, contracts, and organizational history.

| Criterion | Hotfix | Minor release | Major release | Safety-critical release |
| --- | --- | --- | --- | --- |
| Open S4 defects | 0 | 0 | 0 | 0 |
| Open S3 defects | 0 related to the change | Few, each assessed | Few, each assessed | 0 unwaived |
| Regression suite | Targeted subset plus smoke tests | Full automated suite | Full suite plus exploratory | Full suite plus independent verification |
| Coverage on changed code | No decrease | No decrease | Target met | Required structural coverage level met |
| HIL testing | Affected functions | Full HIL suite | Full HIL suite | Full HIL suite with evidence retained |
| Soak or endurance test | Short smoke soak | Moderate | Extended | Extended with reliability demonstration |
| Field pilot | Optional with monitoring | Optional | Recommended | Required |
| Security scan | No new critical or high | Clean | Clean plus review | Clean plus assessment |
| Safety assessment | Change impact analysis | Impact analysis | Updated safety case | Independent functional safety assessment |
| Operations readiness | Release note | Release note and docs | Docs, training, support runbooks | Docs, training, support runbooks, regulatory documentation |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="960" height="330" role="img">
<title>Staged Release Quality Gates (svg_diagram)</title>
<rect x="0" y="0" width="960" height="330" fill="#ffffff" />
<text x="480" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Staged Release Quality Gates (svg_diagram)</text>
<rect x="20" y="60" width="170" height="190" rx="8" fill="#eef2ff" stroke="#4f46e5" stroke-width="1.5" />
<text x="105" y="84" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">1. Commit gate</text>
<text x="105" y="102" font-family="sans-serif" font-size="11" font-style="italic" text-anchor="middle" fill="#333333">every change</text>
<text x="30" y="132" font-family="sans-serif" font-size="11" fill="#111111">- Build and unit tests pass</text>
<text x="30" y="160" font-family="sans-serif" font-size="11" fill="#111111">- Static analysis clean</text>
<text x="30" y="188" font-family="sans-serif" font-size="11" fill="#111111">- No coverage regression</text>
<text x="30" y="216" font-family="sans-serif" font-size="11" fill="#111111">- Code review approved</text>
<polygon points="191,149 203,155 191,161" fill="#111111" />
<rect x="205" y="60" width="170" height="190" rx="8" fill="#e0e7ff" stroke="#4f46e5" stroke-width="1.5" />
<text x="290" y="84" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">2. Integration gate</text>
<text x="290" y="102" font-family="sans-serif" font-size="11" font-style="italic" text-anchor="middle" fill="#333333">nightly</text>
<text x="215" y="132" font-family="sans-serif" font-size="11" fill="#111111">- Simulation scenarios pass</text>
<text x="215" y="160" font-family="sans-serif" font-size="11" fill="#111111">- Timing within budget</text>
<text x="215" y="188" font-family="sans-serif" font-size="11" fill="#111111">- No new S3 or S4 defects</text>
<text x="215" y="216" font-family="sans-serif" font-size="11" fill="#111111">- Flaky rate under limit</text>
<polygon points="376,149 388,155 376,161" fill="#111111" />
<rect x="390" y="60" width="170" height="190" rx="8" fill="#c7d2fe" stroke="#4f46e5" stroke-width="1.5" />
<text x="475" y="84" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">3. System gate</text>
<text x="475" y="102" font-family="sans-serif" font-size="11" font-style="italic" text-anchor="middle" fill="#333333">release candidate</text>
<text x="400" y="132" font-family="sans-serif" font-size="11" fill="#111111">- HIL suite passes</text>
<text x="400" y="160" font-family="sans-serif" font-size="11" fill="#111111">- Soak test passes</text>
<text x="400" y="188" font-family="sans-serif" font-size="11" fill="#111111">- Safety reqs verified</text>
<text x="400" y="216" font-family="sans-serif" font-size="11" fill="#111111">- Security scan clean</text>
<polygon points="561,149 573,155 561,161" fill="#111111" />
<rect x="575" y="60" width="170" height="190" rx="8" fill="#a5b4fc" stroke="#4f46e5" stroke-width="1.5" />
<text x="660" y="84" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">4. Field gate</text>
<text x="660" y="102" font-family="sans-serif" font-size="11" font-style="italic" text-anchor="middle" fill="#333333">pilot deployment</text>
<text x="585" y="132" font-family="sans-serif" font-size="11" fill="#111111">- Pilot hours reached</text>
<text x="585" y="160" font-family="sans-serif" font-size="11" fill="#111111">- Mission success bound met</text>
<text x="585" y="188" font-family="sans-serif" font-size="11" fill="#111111">- No safety incidents</text>
<text x="585" y="216" font-family="sans-serif" font-size="11" fill="#111111">- Intervention rate met</text>
<polygon points="746,149 758,155 746,161" fill="#111111" />
<rect x="760" y="60" width="170" height="190" rx="8" fill="#fde68a" stroke="#4f46e5" stroke-width="1.5" />
<text x="845" y="84" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">5. Release gate</text>
<text x="845" y="102" font-family="sans-serif" font-size="11" font-style="italic" text-anchor="middle" fill="#333333">go/no-go review</text>
<text x="770" y="132" font-family="sans-serif" font-size="11" fill="#111111">- All gates PASS or WAIVED</text>
<text x="770" y="160" font-family="sans-serif" font-size="11" fill="#111111">- Waivers approved, expiring</text>
<text x="770" y="188" font-family="sans-serif" font-size="11" fill="#111111">- Safety case updated</text>
<text x="770" y="216" font-family="sans-serif" font-size="11" fill="#111111">- Rollback plan ready</text>
<rect x="20" y="272" width="920" height="40" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="1.5" />
<text x="480" y="297" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#064e3b">Post-release monitoring: field metrics and escaped defects feed back into thresholds for every earlier gate</text>
</svg>

---

### Statistical Evidence for Reliability and Success Rates

Failures in robotics are often rare, so "no failures observed" is weaker evidence than it sounds. The methods below make the strength of the evidence explicit. All rely on assumptions (independent trials, a representative operating profile, a constant failure rate for the time-based bound), which real systems may violate, so treat results as indicative.

#### Rule of Three

If $n$ independent trials produce **zero** failures, the approximate 95% upper bound on the per-trial failure probability is

$$p_{\text{upper}} \approx \dfrac{3}{n}$$

This follows from solving $(1-p)^n = 0.05$, giving $p \approx -\ln(0.05)/n \approx 3/n$.

#### Success-Run Theorem (Trials Needed to Demonstrate a Reliability)

To claim reliability $R$ per trial at confidence $C$ using failure-free trials:

$$n \ge \dfrac{\ln(1 - C)}{\ln R}$$

| Target reliability $R$ | Confidence $C$ | Failure-free trials needed |
| --- | --- | --- |
| 0.99 | 0.95 | 299 |
| 0.99 | 0.99 | 459 |
| 0.999 | 0.95 | 2995 |

Demonstrating very high reliability with testing alone is expensive, which is why high-integrity systems also rely on process evidence, analysis, and design measures.

#### MTBF Lower Confidence Bound

For a time-terminated test with total accumulated operating time $T$ and $r$ observed failures, assuming a constant failure rate (exponential model), a one-sided lower bound on MTBF at confidence $C$ is

$$\text{MTBF}_{L} = \dfrac{2T}{\chi^2_{C;\,2r+2}}$$

where $\chi^2_{C;\,2r+2}$ is the $C$-quantile of the chi-square distribution with $2r+2$ degrees of freedom. At $C = 0.95$ the quantile is 5.991 for $r=0$, 9.488 for $r=1$, and 12.592 for $r=2$.

| Total test time $T$ | Failures $r$ | $\text{MTBF}_{L}$ (95%) |
| --- | --- | --- |
| 2000 h | 0 | 667.7 h |
| 2000 h | 1 | 421.6 h |
| 2000 h | 2 | 317.7 h |

A single extra failure cuts the demonstrable MTBF substantially, which is why the bound, not the point estimate $T/r$, belongs in the criterion.

#### Confidence Interval for a Success Rate (Wilson Score)

For $s$ successes in $n$ trials with $\hat{p} = s/n$ and $z = 1.96$ (95%), the lower bound is

$$p_{L} = \dfrac{\hat{p} + \dfrac{z^2}{2n} - z\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n} + \dfrac{z^2}{4n^2}}}{1 + \dfrac{z^2}{n}}$$

The Wilson interval behaves better than the simple normal approximation for rates near 0 or 1 and for moderate $n$. For example, 1962 successes in 2000 missions gives $\hat{p} = 0.981$ but a lower bound of about 0.974.

#### Estimating Remaining Defects

- **Reliability growth models** fit the defect discovery curve. The Goel–Okumoto model gives expected cumulative detected defects $m(t) = a\left(1 - e^{-bt}\right)$, where $a$ is the expected total defects and $b$ the detection rate. The expected remaining count is $a - m(t) = a\,e^{-bt}$. It assumes steady test effort and perfect repair, so predictions are indicative only [Speculation as to accuracy on any specific project].
- **Error seeding** injects $S$ known faults, then estimates the native defect total as $\hat{N} = \dfrac{n_{\text{native}} \, S}{s_{\text{found}}}$, where $n_{\text{native}}$ is the number of native defects found and $s_{\text{found}}$ the number of seeded faults found. It assumes seeded faults are as easy to find as real ones, which is often optimistic.

**Key Points**

- Report the **bound and the sample size**, not only the observed rate.
- A bound is valid only for conditions like those tested. Test across hardware revisions, environments, payloads, and operating modes that the release will actually encounter.
- Statistics cannot prove the absence of defects. They quantify confidence under stated assumptions.

---

### Release Readiness Decision Process

```mermaid
flowchart TD
    A["Release candidate frozen and baselined"] --> B["Collect metrics and evidence"]
    B --> C["Evaluate each gate: PASS, FAIL, or WAIVED"]
    C --> D{"Any non-waivable gate failing?"}
    D -->|"Yes"| E["No-Go: fix, re-test, re-baseline"]
    E --> B
    D -->|"No"| F{"Any gate failing but waivable?"}
    F -->|"Yes"| G["Risk assessment and waiver request"]
    G --> H{"Approver accepts risk?"}
    H -->|"No"| E
    H -->|"Yes"| I["Conditional Go with expiry and compensating controls"]
    F -->|"No"| J["Go"]
    I --> K["Staged rollout with rollback triggers"]
    J --> K
    K --> L["Post-release monitoring"]
    L --> M["Compare field data to criteria and recalibrate"]
```

#### Roles in the Readiness Review

| Role | Contribution |
| --- | --- |
| Release manager | Runs the review, owns the decision record |
| Test or QA lead | Presents verification evidence and coverage |
| Development lead | Explains open defects and change risk |
| Safety or system engineer | Confirms hazard closure and safety case status |
| Security representative | Reports vulnerability and dependency status |
| Operations or support | Confirms documentation, training, spares, and runbooks |
| Product owner or customer representative | Weighs business and field impact |

#### Waivers

A waiver accepts a known gap on purpose. A responsible waiver record contains:

- the gate and the measured value versus the criterion,
- the **risk assessment** (who or what is affected, likelihood, severity),
- **compensating controls** (monitoring, operating restrictions, workarounds),
- a named **approver** with appropriate authority,
- an **expiry date**, after which the gate fails again unless renewed.

An organization may decide that certain criteria (safety, timing guarantees, security of critical severity) are **non-waivable**. The worked example below encodes that rule.

---

### Worked Example: Automated Release Readiness Scorecard

The script evaluates absolute, threshold, statistical, and trend gates, applies waivers that expire, enforces non-waivable gates, and returns an exit code a pipeline can act on (0 Go, 2 Conditional Go, 1 No-Go). Thresholds and data are illustrative.

```python
#!/usr/bin/env python3
"""Release readiness evaluation: absolute, threshold, and trend gates with expiring waivers."""
import argparse
import math
import sys
from datetime import date

CHI2_95 = {2: 5.991, 4: 9.488, 6: 12.592, 8: 15.507, 10: 18.307, 12: 21.026}  # 95% quantiles


def wilson_lower(successes, n, z=1.96):
    """Lower bound of the Wilson score interval for a proportion."""
    p = successes / n
    centre = p + z * z / (2 * n)
    margin = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return (centre - margin) / (1 + z * z / n)


def mtbf_lower_95(total_hours, failures):
    """One-sided 95% lower bound on MTBF, time-terminated test, constant failure rate."""
    return 2 * total_hours / CHI2_95[2 * failures + 2]


def success_run_trials(reliability, confidence):
    """Failure-free trials needed to demonstrate a reliability at a confidence level."""
    return math.ceil(math.log(1 - confidence) / math.log(reliability))


data = {
    "open_s4": 0, "open_s3": 3, "open_safety_anomalies": 0,
    "safety_req_verified": 1.00, "all_req_verified": 0.934,
    "branch_cov_critical": 0.86, "flaky_rate": 0.014, "hil_pass_rate": 0.994,
    "p99_latency_ms": 1.7, "soak_deadline_misses": 0,
    "soak_hours": 2000.0, "soak_failures": 1,
    "mission_successes": 1962, "mission_trials": 2000,
    "weekly_new_defects": [14, 9, 4],
    "open_high_vulns": 1,
}

waivers = {
    "open_s3": {"approver": "Safety lead", "expires": date(2026, 10, 20)},
}

mtbf_lb = mtbf_lower_95(data["soak_hours"], data["soak_failures"])
mission_lb = wilson_lower(data["mission_successes"], data["mission_trials"])
weekly = data["weekly_new_defects"]
trend_ok = all(b <= a for a, b in zip(weekly, weekly[1:])) and weekly[-1] <= 5

# (id, description, value, op, limit, waivable)
gates = [
    ("open_s4",        "Open S4 defects",                      data["open_s4"], "<=", 0, False),
    ("open_safety",    "Open safety-related anomalies",        data["open_safety_anomalies"], "<=", 0, False),
    ("open_s3",        "Open S3 defects",                      data["open_s3"], "<=", 2, True),
    ("safety_req",     "Safety requirements verified",         data["safety_req_verified"], ">=", 1.00, False),
    ("all_req",        "All requirements verified",            data["all_req_verified"], ">=", 0.95, True),
    ("branch_cov",     "Branch coverage, critical modules",    data["branch_cov_critical"], ">=", 0.80, True),
    ("flaky",          "Flaky test rate",                      data["flaky_rate"], "<=", 0.02, True),
    ("hil_pass",       "HIL suite pass rate",                  data["hil_pass_rate"], ">=", 0.99, True),
    ("p99_latency",    "p99 control-loop latency (ms)",        data["p99_latency_ms"], "<=", 2.0, False),
    ("deadline_miss",  "Deadline misses during soak",          data["soak_deadline_misses"], "<=", 0, False),
    ("mtbf_lb",        "MTBF lower bound, 95% (h)",            mtbf_lb, ">=", 400.0, True),
    ("mission_lb",     "Mission success lower bound (Wilson)", mission_lb, ">=", 0.97, True),
    ("arrival_trend",  "Defect arrivals falling and low",      1 if trend_ok else 0, ">=", 1, True),
    ("high_vulns",     "Open critical/high vulnerabilities",   data["open_high_vulns"], "<=", 0, False),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--today", default=date.today().isoformat())
    today = date.fromisoformat(ap.parse_args().today)

    fails = waived = 0
    print(f"{'Gate':<38}{'Value':>10}  {'Criterion':<12}Result")
    for gid, desc, value, op, limit, waivable in gates:
        ok = value >= limit if op == ">=" else value <= limit
        result = "PASS"
        if not ok:
            w = waivers.get(gid)
            if waivable and w and w["expires"] >= today:
                result, waived = f"WAIVED ({w['approver']}, to {w['expires']})", waived + 1
            else:
                result, fails = "FAIL", fails + 1
        print(f"{desc:<38}{value:>10.4g}  {op} {limit:<9g}{result}")

    decision = "NO-GO" if fails else ("CONDITIONAL GO" if waived else "GO")
    print(f"\nFailing: {fails}   Waived: {waived}   Decision: {decision}")
    print(f"\nDerived evidence: MTBF_L = {mtbf_lb:.1f} h (T={data['soak_hours']:.0f} h, r={data['soak_failures']}), "
          f"mission success = {data['mission_successes']/data['mission_trials']:.4f}, Wilson lower = {mission_lb:.4f}")
    for R, C in [(0.99, 0.95), (0.999, 0.95), (0.99, 0.99)]:
        print(f"Failure-free trials for R={R}, C={C}: {success_run_trials(R, C)}")
    for r in (0, 1, 2):
        print(f"MTBF_L for T=2000 h, r={r}: {mtbf_lower_95(2000, r):.1f} h")
    sys.exit(1 if fails else (2 if waived else 0))


if __name__ == "__main__":
    main()
```

Run: `python3 release_gate.py --today 2026-10-06`

**Output**



```
Gate                                       Value  Criterion   Result
Open S4 defects                                0  <= 0        PASS
Open safety-related anomalies                  0  <= 0        PASS
Open S3 defects                                3  <= 2        WAIVED (Safety lead, to 2026-10-20)
Safety requirements verified                   1  >= 1        PASS
All requirements verified                  0.934  >= 0.95     FAIL
Branch coverage, critical modules           0.86  >= 0.8      PASS
Flaky test rate                            0.014  <= 0.02     PASS
HIL suite pass rate                        0.994  >= 0.99     PASS
p99 control-loop latency (ms)                1.7  <= 2        PASS
Deadline misses during soak                    0  <= 0        PASS
MTBF lower bound, 95% (h)                  421.6  >= 400      PASS
Mission success lower bound (Wilson)       0.974  >= 0.97     PASS
Defect arrivals falling and low                1  >= 1        PASS
Open critical/high vulnerabilities             1  <= 0        FAIL

Failing: 2   Waived: 1   Decision: NO-GO

Derived evidence: MTBF_L = 421.6 h (T=2000 h, r=1), mission success = 0.9810, Wilson lower = 0.9740
Failure-free trials for R=0.99, C=0.95: 299
Failure-free trials for R=0.999, C=0.95: 2995
Failure-free trials for R=0.99, C=0.99: 459
MTBF_L for T=2000 h, r=0: 667.7 h
MTBF_L for T=2000 h, r=1: 421.6 h
MTBF_L for T=2000 h, r=2: 317.7 h
```

**Interpretation**

- The decision is **No-Go** because two gates fail with no valid waiver: requirement verification is 93.4% against a 95% target, and one critical or high vulnerability is open (a non-waivable gate in this illustrative policy).
- The open S3 gate (3 defects against a limit of 2) is waived by a named approver, and the waiver **expires on 2026-10-20**. After that date the same data would fail the gate again, so the exception cannot quietly become permanent.
- The raw mission success rate (0.981) looks comfortable, but the Wilson lower bound (0.974) is the quantity compared to the 0.97 target. With fewer trials the lower bound would drop, and the gate could fail even at the same observed rate.
- The soak test's one failure gives an MTBF lower bound of 421.6 h against a 400 h target. A second failure would reduce the bound to 317.7 h and fail the gate.

#### Pipeline Integration

```yaml
- name: Release readiness gate
  id: gate
  run: |
    set +e
    python3 tools/release_gate.py --today "$(date -u +%F)"
    code=$?
    echo "gate_exit=$code" >> "$GITHUB_OUTPUT"
    [ "$code" -ne 1 ]          # exit 1 (No-Go) fails the job; 0 and 2 continue
- name: Require approval for conditional go
  if: steps.gate.outputs.gate_exit == '2'
  run: echo "Conditional Go: waiver approval record required before publishing"
```

The script path and the approval mechanism are placeholders. Thresholds should live in version-controlled configuration so that changes to criteria are reviewed like code.

---

### Robotics-Specific Readiness Considerations

#### Evidence From Simulation, HIL, and the Field

| Evidence source | What it establishes | Limit |
| --- | --- | --- |
| Unit and component tests | Logic correctness in isolation | Misses integration and timing effects |
| Simulation (software-in-the-loop) | Scenario coverage at scale, repeatability | Model fidelity; the simulation-to-real gap |
| Hardware-in-the-loop | Timing, I/O, and driver behavior on real controllers | Plant and environment are still modeled |
| Soak and endurance testing | Long-run stability, leaks, wear-related effects | Representative load and conditions required |
| Field pilot | Behavior in the real environment with real operators | Costly; limited sample; safety controls required |

Track **parity** between simulation and hardware results for the same scenarios. A large gap means simulation passes carry less weight as release evidence.

#### Operational Design Domain Coverage

Define the ODD explicitly (floor types, lighting, payload range, temperature, human traffic, network quality) and measure **scenario coverage** $C_{\text{scn}}$ against it. Weight scenarios by hazard and by expected frequency, and identify untested corners deliberately. A high pass rate on an easy subset says little about the hard cases.

#### Compatibility Matrix

A robot release is a combination of software, firmware, calibration data, and hardware revision. Readiness criteria should list the **supported combinations** and confirm that each was verified or is explicitly excluded, since many field failures occur on hardware revisions or calibration versions that were not tested.

#### Staged Rollout and Rollback

| Mechanism | Purpose |
| --- | --- |
| Canary or ring deployment (a small fraction, then widening groups) | Limits exposure to an undiscovered defect |
| Pre-defined **rollback triggers** | Remove judgment under pressure (for example, any safety event, or an intervention rate whose confidence interval exceeds the baseline by a set margin) |
| Verified rollback path | Confirms previous software, firmware, and configuration can be restored |
| Update safety | Updates must not be applied mid-task or leave a robot in an unsafe or unrecoverable state |

#### Operational Readiness

Documentation, operator and maintenance training, spare parts, support runbooks, escalation paths, telemetry and evidence capture, and (where applicable) regulatory and conformity documentation should be complete before release. Applicable obligations depend on product type, market, and standards, so confirm them with the responsible safety and compliance functions.

#### Safety Release Evidence

For safety-related releases, readiness typically includes: all safety requirements traced to passing verification, hazard log items closed or with accepted residual risk, **change impact analysis** for any late changes (including tests re-run for affected safety functions), an updated safety case, a frozen and reproducible baseline, and an assessment appropriate to the required integrity level (independent assessment at higher levels). Required evidence and independence differ by standard and integrity level, so follow the applicable standard.

---

### Dashboards and Reporting

- Show each criterion with its **value, threshold, status, trend, and a link to the evidence**.
- Roll up status by the **worst required criterion**, not by averaging. A traffic-light summary built from a weighted average hides failures.
- Display **uncertainty** (confidence bounds, sample size) beside rates.
- Keep the definition of every metric one click away, and version changes to definitions so trends stay interpretable.
- Preserve the **decision record** (data snapshot, waivers, approvers, date) as a release artifact for later audits and for calibrating criteria against escaped defects.

---

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| **Goodhart's law** (a measure that becomes a target stops being a good measure) | Teams optimize the number, not quality | Use several complementary metrics; review for gaming; include qualitative review |
| Coverage as a goal | Tests execute code without checking results | Pair with assertions, requirement coverage, mutation score |
| Compensatory scoring | A weighted average hides a failing safety gate | Non-compensatory gates for critical criteria |
| Averaging ordinal data | Meaningless "average severity" | Report counts per severity class |
| Small or unrepresentative samples | False confidence from a lucky run | Report confidence bounds; test across the ODD and hardware revisions |
| Flaky tests | Pass rates become noise; real failures dismissed | Measure and quarantine flakiness; fix root causes |
| Shifting definitions | Trends become incomparable | Version metric definitions; record changes |
| Lowering thresholds to hit a date | Release proceeds on weaker evidence | Fix thresholds in advance; formal waivers with expiry |
| Counting only reported defects | Survivor bias; hidden problems stay invisible | Telemetry, field data, and operator feedback channels |
| Late-change blindness | Last-minute fixes ship with little verification | Change freeze, impact analysis, targeted regression for late changes |
| Metric overload | Dashboards nobody reads | GQM discipline; retire unused metrics |
| Ignoring field feedback | Criteria never improve | Compare escaped defects to gates and adjust criteria |

---

### Best Practices

- Derive criteria from **goals and hazards** (GQM, hazard analysis), and write them down before testing completes.
- Combine **absolute, threshold, statistical, and trend** criteria, and make safety and security criteria non-compensatory.
- Report **bounds with sample sizes**, and design tests to reach the evidence strength a criterion demands.
- Automate gate evaluation in the pipeline and keep thresholds in reviewed, version-controlled configuration.
- Use **expiring, approved waivers** with compensating controls, and report them at the next review.
- Stage the rollout, define rollback triggers in advance, and monitor field metrics against the same definitions used for gating.
- After each release, compare escaped defects and field results with the gates that passed, and **recalibrate**.

**Conclusion**

Release readiness is a decision made under uncertainty, and quality metrics supply the evidence for it. Effective criteria come from goals and hazards, use well-defined metrics across defects, testing, reliability, timing, safety, security, and field behavior, and account for the strength of evidence through confidence bounds. Non-compensatory gates protect safety-critical properties, expiring waivers keep exceptions visible, and staged rollout with predefined rollback triggers limits exposure to what testing missed. The criteria themselves should improve by comparing field outcomes with what the gates predicted.

**Related Topics**

- Goal-Question-Metric and Measurement Program Design
- Structural Coverage Criteria (Statement, Branch, MC/DC) and Mutation Testing
- Reliability Demonstration Testing and Reliability Growth Models
- Hardware-in-the-Loop and Simulation-Based Release Testing
- Safety Case Construction and Independent Functional Safety Assessment
- Operational Design Domain Definition and Scenario Coverage
- Staged Rollout, Canary Deployment, and Over-the-Air Update Safety
- Vulnerability Management and Software Bill of Materials
- Field Telemetry, Intervention Rate Analysis, and Post-Release Monitoring
- Risk Acceptance, Waivers, and Deviation Management
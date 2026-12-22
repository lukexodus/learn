## Technical Debt Measurement and Management


### Definition and Scope

**Technical debt** is the accumulated cost of design, implementation, and process decisions that make future changes slower, riskier, or more expensive than they would otherwise be. Ward Cunningham introduced the financial metaphor in 1992. Shipping something imperfect resembles taking a loan: it buys speed now and incurs *interest* in the form of extra effort on every later change, until the *principal* is repaid through refactoring or redesign.

In robotics and automation software, debt is amplified by factors that pure web or enterprise systems rarely face:

- **Hardware coupling:** drivers, calibration constants, and kinematic assumptions are baked into application code.
- **Long lifecycles:** production cells and fielded robots run for 10–20 years, far longer than typical middleware and OS support windows.
- **Safety obligations:** debt in safety functions (e-stop handling, speed and separation monitoring, interlocks) carries risk beyond productivity loss.
- **Real-time constraints:** timing-sensitive code resists refactoring because behavior depends on scheduling and latency, not just logic.
- **Simulation/reality divergence:** simulators, digital twins, and test rigs drift from the deployed hardware.
- **Ecosystem churn:** for example, migrating from ROS 1 to ROS 2, or tracking vendor SDK changes.

### Classification of Debt

#### Fowler's Debt Quadrant

Martin Fowler's quadrant classifies debt along two axes, deliberate vs. inadvertent and reckless vs. prudent.

|  | **Reckless** | **Prudent** |
| --- | --- | --- |
| **Deliberate** | "We don't have time for design." | "Ship now, then handle the consequences." |
| **Inadvertent** | "What's layering?" | "Now we know how we should have built it." |

Deliberate-prudent debt is a legitimate tool if it is *recorded, sized, and scheduled for repayment*. Reckless debt signals process or skill gaps that measurement alone cannot fix.

#### Debt Types

| Type | Typical Symptoms | Robotics/Automation Example |
| --- | --- | --- |
| **Code debt** | High complexity, duplication, unclear naming | 800-line state machine callback in a pick-and-place node |
| **Architecture debt** | Cyclic dependencies, layering violations, god modules | Motion planning code importing UI and fleet-management modules directly |
| **Test debt** | Low coverage, flaky tests, no hardware-in-the-loop (HIL) tests | Controller tested only on the physical robot |
| **Documentation debt** | Stale or missing docs, tribal knowledge | Wiring and frame conventions known by one engineer |
| **Build/infra debt** | Non-reproducible builds, slow CI | Firmware built on one developer's laptop |
| **Dependency debt** | Outdated or unmaintained libraries, unpinned versions | End-of-life middleware distribution |
| **Configuration debt** | Hardcoded parameters, environment-specific branching | Gains and joint limits embedded in source |
| **Data/model debt** | Unversioned datasets, unreproducible model training | Perception model with no record of its training data |
| **Requirements debt** | Ambiguous or undocumented behavior | Undefined behavior on sensor dropout |
| **Process debt** | No code review, no release checklist | Field patches applied without regression testing |

### The Financial Model

#### Principal, Interest, and Interest Rate

- **Principal ($R$):** effort required to eliminate the debt item (remediation cost, in hours or story points).
- **Interest ($I$):** recurring extra effort caused by the debt. A useful approximation for one item is

$$I = f \times \Delta e$$

where $f$ is how often the affected area is changed per period and $\Delta e$ is the extra effort per change compared with a clean implementation.

- **Payback period:** how long until repayment breaks even.

$$T_{pb} = \frac{R}{I}$$

**Example:** Hardcoded joint limits in a palletizer controller. Remediation takes $R=24$ hours. The module is touched $f=6$ times per quarter, each costing $\Delta e=2$ extra hours, so $I=12$ hours per quarter and $T_{pb}=24/12=2$ quarters. Repayment is attractive for a module with a multi-year lifespan.

For longer horizons, discount future interest with rate $r$ to get a net present value:

$$NPV = \sum_{t=1}^{T}\frac{I_t}{(1+r)^t} - R$$

Repay when $NPV>0$. [Inference] In practice $f$ and $\Delta e$ are estimates, so treat $NPV$ as a ranking aid rather than a precise number.

#### Technical Debt Ratio

The **Technical Debt Ratio (TDR)** normalizes remediation cost against the estimated cost of building the system:

$$TDR = \frac{RC}{DC}\times 100$$

where $RC$ is estimated remediation cost and $DC$ is estimated development cost, often $DC = \text{lines of code} \times \text{cost per line}$.

**Example:** 40,000 lines of code at 0.5 hours per line gives $DC=20{,}000$ hours. With $RC=320$ hours, $TDR=320/20{,}000\times100=1.6\%$. SonarQube's default maintainability rating maps ratios of up to 5% to rating A, 6–10% to B, 11–20% to C, 21–50% to D, and above 50% to E. The default cost-per-line and thresholds are configurable and may vary by version.

### Measurement Techniques

#### Static Analysis Metrics

**Cyclomatic complexity** counts linearly independent paths through a function:

$$V(G) = E - N + 2P$$

where $E$ is edges, $N$ is nodes, and $P$ is connected components of the control-flow graph. In practice it is roughly the number of decision points plus one. A commonly cited guideline flags functions above 10.

**Cognitive complexity** is a related metric that penalizes nested control flow and jumps more heavily, to reflect how hard code is for a human to understand.

**Maintainability Index (MI)** is a composite metric. The original formulation is

$$MI = 171 - 5.2\ln(V) - 0.23\,G - 16.2\ln(LOC)$$

where $V$ is Halstead Volume, $G$ is cyclomatic complexity, and $LOC$ is lines of code. Some tools rescale it to a 0–100 range. [Inference] MI is coarse and works best for trend tracking, not for judging individual files.

**Coupling and stability metrics** (Robert C. Martin):

$$I = \frac{C_e}{C_a + C_e}, \qquad D = |A + I - 1|$$

$C_e$ is efferent coupling (outgoing dependencies) and $C_a$ is afferent coupling (incoming dependencies). $I$ is instability, ranging from 0 (maximally stable) to 1 (maximally unstable). $A$ is abstractness, the ratio of abstract types to total types in a module, and $D$ is the distance from the "main sequence." Large $D$ suggests modules that are rigid and concrete, or abstract and unused.

**Other static signals:** code duplication percentage, lines per function/class, parameter counts, class cohesion (LCOM), lint and compiler warning counts, and deprecation warning counts.

#### Hotspot Analysis (Churn × Complexity)

Debt matters most where code is both *complex* and *frequently changed*. A complex file nobody touches costs little interest. Mining version-control history and multiplying churn by complexity ranks files by their likely interest payments. This approach was popularized by Adam Tornhill.

#### Self-Admitted Technical Debt (SATD)

**SATD** is debt that developers acknowledge in comments or commit messages, such as `TODO`, `FIXME`, `HACK`, and `WORKAROUND`. It is cheap to detect with pattern matching and gives a direct, human-authored signal of known compromises. Its limitation is that it misses debt developers are unaware of.

#### Process and Delivery Metrics

Debt often shows up in delivery data before it shows up in code metrics:

- **Lead time for changes** and **change failure rate** (two of the DORA metrics)
- **Defect density** and **escaped defects** (bugs found in the field or on hardware vs. in CI)
- **Rework ratio:** share of effort spent modifying code recently written
- **Onboarding time** for new engineers to make a first safe change
- **Time spent on unplanned work** (hotfixes, field debugging)

#### Dependency Debt Metrics

**Libyears** measures dependency staleness:

$$\text{libyears} = \sum_{d\in\text{deps}}\frac{\text{date}(\text{latest}_d)-\text{date}(\text{used}_d)}{365}$$

Track this alongside known vulnerability counts, end-of-support dates for OS and middleware distributions, and the number of dependencies with no upstream maintenance.

#### Test and Documentation Debt Metrics

- Line and branch **coverage**, ideally also **mutation score** (share of injected faults that tests detect)
- **Flaky test rate** and CI duration
- Share of requirements or safety functions covered by HIL or simulation tests
- **Docstring coverage** and share of modules with architecture docs updated in the last N months

#### Robotics-Specific Indicators

- Count of hardcoded numeric constants in control code (magic numbers)
- Simulation scenario replay pass rate against recorded field logs (measures sim/real divergence)
- Real-time deadline misses per hour of operation
- Number of robot- or site-specific conditionals (`if robot_id == ...`)
- Number of unversioned calibration files or manually edited configs on deployed systems

### Tooling Landscape

| Purpose | Representative Tools |
| --- | --- |
| Multi-language quality platform | SonarQube / SonarCloud, Codacy, CodeClimate |
| Complexity metrics | radon (Python), lizard (multi-language), `gocyclo` (Go) |
| Hotspot and history analysis | CodeScene, `git log` scripts, `code-maat` |
| Architecture rules | ArchUnit (Java), import-linter (Python), deptrac (PHP) |
| Dependency freshness | Dependabot, Renovate, `pip list --outdated`, libyear tools |
| Docstring coverage | interrogate (Python) |
| C/C++ and embedded static analysis | clang-tidy, cppcheck, MISRA-oriented analyzers |
| Mutation testing | mutmut (Python), PIT (Java), Stryker |

### Worked Example: Debt Scanner

**Example**

The following Python script combines SATD counts, churn, and complexity into a hotspot ranking. Install the dependency with `pip install radon`.

```python
#!/usr/bin/env python3
"""debt_scan.py - SATD counts and churn x complexity hotspot ranking."""
import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

from radon.complexity import cc_visit

SATD_PATTERN = re.compile(r"#\s*(TODO|FIXME|HACK|XXX|WORKAROUND)\b", re.IGNORECASE)


def churn(repo: str, since: str = "6 months ago") -> Counter:
    """Number of commits touching each file in the window."""
    out = subprocess.run(
        ["git", "-C", repo, "log", f"--since={since}", "--name-only", "--pretty=format:"],
        capture_output=True, text=True, check=True,
    ).stdout
    return Counter(line.strip() for line in out.splitlines() if line.strip())


def file_metrics(path: Path) -> tuple[int, int]:
    """Return (total cyclomatic complexity, SATD marker count) for a Python file."""
    source = path.read_text(encoding="utf-8", errors="ignore")
    try:
        complexity = sum(block.complexity for block in cc_visit(source))
    except SyntaxError:
        complexity = 0
    satd = len(SATD_PATTERN.findall(source))
    return complexity, satd


def main(repo: str, top_n: int = 10) -> None:
    commits = churn(repo)
    rows, total_satd = [], 0
    for rel, n_commits in commits.items():
        path = Path(repo) / rel
        if path.suffix != ".py" or not path.exists():
            continue
        complexity, satd = file_metrics(path)
        total_satd += satd
        rows.append({"file": rel, "churn": n_commits, "complexity": complexity,
                     "satd": satd, "hotspot": n_commits * complexity})
    rows.sort(key=lambda r: r["hotspot"], reverse=True)

    print(f"{'file':45} {'churn':>6} {'cplx':>6} {'satd':>5} {'hotspot':>8}")
    for r in rows[:top_n]:
        print(f"{r['file']:45} {r['churn']:>6} {r['complexity']:>6} {r['satd']:>5} {r['hotspot']:>8}")

    metrics = {
        "satd_count": total_satd,
        "avg_complexity": round(sum(r["complexity"] for r in rows) / max(len(rows), 1), 2),
    }
    Path("debt_metrics.json").write_text(json.dumps(metrics, indent=2))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
```

**Output**

Illustrative output (values are hypothetical):

```plaintext
file                                           churn   cplx  satd  hotspot
src/palletizer/controller.py                      41    118     6     4838
src/perception/grasp_planner.py                   27     96     3     2592
src/fleet/task_dispatcher.py                      19    112     4     2128
src/drivers/gripper_driver.py                     33     44     2     1452
```

The controller ranks first because it is changed often *and* is complex. That combination makes it the strongest candidate for repayment, regardless of what a coverage or duplication number alone would suggest.

### Configuration Debt Example: Hardcoded Parameters

A common robotics debt item is control parameters embedded in source.

**Before (debt):**

```python
KP = 4.2   # TODO: values tuned on cell 3 only, differs on cell 5
KD = 0.15
MAX_JOINT_VELOCITY = 1.0  # HACK: raised for demo, never reverted

def compute_command(error, d_error):
    return KP * error + KD * d_error
```

**After (repaid), using ROS 2 parameters:**

```python
import rclpy
from rclpy.node import Node


class ArmController(Node):
    def __init__(self) -> None:
        super().__init__("arm_controller")
        self.declare_parameter("kp", 4.2)
        self.declare_parameter("kd", 0.15)
        self.declare_parameter("max_joint_velocity", 0.5)

    def compute_command(self, error: float, d_error: float) -> float:
        kp = self.get_parameter("kp").value
        kd = self.get_parameter("kd").value
        return kp * error + kd * d_error
```

```yaml
# config/cell_5.yaml (versioned per site)
arm_controller:
  ros__parameters:
    kp: 3.8
    kd: 0.12
    max_joint_velocity: 0.5
```

Parameters are now per-site, versioned, reviewable, and overridable at launch without a code change. The velocity limit is also an explicit, reviewable value rather than a forgotten demo hack. Safety-relevant limits should still be validated against the system's documented safety requirements before deployment.

### Debt Register

Measurement only pays off when findings are tracked as first-class work items. A **debt register** is a living backlog of known debt with enough metadata to prioritize it.

```yaml
- id: TD-0042
  title: Hardcoded joint limits in palletizer controller
  type: configuration
  quadrant: deliberate-prudent
  location: src/palletizer/controller.py
  introduced: 2025-11-03
  principal_hours: 24
  interest:
    extra_hours_per_touch: 2
    touches_per_quarter: 6
  exposure: high          # how much of the system or how many sites are affected
  safety_relevant: true
  strategy: repay         # repay | contain | accept | retire
  owner: motion-team
  review_date: 2026-Q4
```

**Key Points**

- Record *why* the debt was taken, its owner, and a review date. Undated debt tends to become permanent.
- Separate **known, sized debt** (register items) from **detected signals** (tool output). Promote signals to register items only after triage.
- Flag safety-relevant items explicitly so they cannot be silently deferred behind feature work.

### Prioritization

A simple ranking heuristic weights ongoing cost by reach and risk, and divides by cost to fix:

$$\text{Priority} = \frac{I \times E \times W_{risk}}{R}$$

where $E$ is exposure (number of components, robots, or sites affected) and $W_{risk}$ is a risk weight (higher for safety-critical or customer-visible code). Use ordinal scales (for example 1–5) if precise estimates are unavailable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" role="img">
<title>Debt Prioritization Matrix (svg_diagram)</title>
<rect width="640" height="430" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Debt Prioritization Matrix (svg_diagram)</text>
<rect x="90" y="50" width="260" height="160" fill="#d9f2d9" stroke="#555555" />
<rect x="350" y="50" width="260" height="160" fill="#fde9c9" stroke="#555555" />
<rect x="90" y="210" width="260" height="160" fill="#dbe9fb" stroke="#555555" />
<rect x="350" y="210" width="260" height="160" fill="#eeeeee" stroke="#555555" />
<text x="220" y="105" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Repay now</text>
<text x="220" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">High interest, low cost</text>
<text x="220" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">e.g. hardcoded gains, flaky tests</text>
<text x="480" y="105" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Plan and schedule</text>
<text x="480" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">High interest, high cost</text>
<text x="480" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">e.g. monolithic node, legacy bridge</text>
<text x="220" y="265" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Opportunistic cleanup</text>
<text x="220" y="288" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Low interest, low cost</text>
<text x="220" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">e.g. naming, dead code</text>
<text x="480" y="265" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Accept and monitor</text>
<text x="480" y="288" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Low interest, high cost</text>
<text x="480" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">e.g. stable legacy driver</text>
<text x="350" y="405" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Remediation cost (principal)</text>
<text x="90" y="388" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Low</text>
<text x="610" y="388" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">High</text>
<text transform="rotate(-90 30 210)" x="30" y="210" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Interest (ongoing cost)</text>
<text x="78" y="58" text-anchor="end" font-family="sans-serif" font-size="11" fill="#555555">High</text>
<text x="78" y="370" text-anchor="end" font-family="sans-serif" font-size="11" fill="#555555">Low</text>
</svg>

### Management Strategies

#### Four Dispositions

Every register item should end up with one of four decisions:

1. **Repay:** remove the debt through refactoring or redesign.
2. **Contain:** wrap it behind an interface so its interest stops spreading (an anti-corruption layer around a vendor SDK, for example).
3. **Accept:** consciously tolerate it, with a documented rationale and review date.
4. **Retire:** eliminate the affected component entirely (decommissioning a legacy cell controller).

#### Repayment Tactics

- **Boy Scout Rule:** leave code slightly cleaner than you found it. This suits low-cost items in areas already being changed.
- **Dedicated capacity:** reserve a fixed share of each iteration for debt work. [Inference] Teams commonly cite figures in the 10–20% range, but the right level depends on current debt load and risk.
- **Strangler Fig pattern:** incrementally route functionality from a legacy component to its replacement behind a stable interface until the old component can be removed. It suits ROS 1 to ROS 2 migrations, where a bridge runs while nodes are ported one at a time.
- **Branch by Abstraction:** introduce an abstraction over the code being replaced, build the new implementation behind it, switch over, then delete the old one, all without long-lived branches.
- **Parallel Change (expand-contract):** add the new interface alongside the old one, migrate callers, then remove the old interface. This is useful for message definitions and APIs consumed by multiple robots.
- **Characterization tests:** before refactoring poorly tested code, write tests capturing its *current* behavior, including on recorded sensor logs, so regressions are detectable.

#### Prevention: Ratchets and Quality Gates

A **ratchet** allows a metric to hold or improve but never regress, so existing debt is frozen while new debt is blocked. Apply it to legacy codebases where a hard absolute threshold would fail from day one.

```python
#!/usr/bin/env python3
"""debt_ratchet.py - fail CI when tracked debt metrics regress versus a baseline."""
import json
import sys
from pathlib import Path

BASELINE = Path("debt_baseline.json")
LOWER_IS_BETTER = {"satd_count", "avg_complexity", "duplication_pct",
                   "outdated_deps", "deprecation_warnings"}
HIGHER_IS_BETTER = {"coverage_pct", "docstring_pct"}
TOLERANCE = 0.0  # raise slightly if a metric is noisy


def main(current_path: str) -> int:
    current = json.loads(Path(current_path).read_text())
    if not BASELINE.exists():
        BASELINE.write_text(json.dumps(current, indent=2))
        print("Baseline created.")
        return 0

    baseline = json.loads(BASELINE.read_text())
    failures, updated = [], dict(baseline)
    for key, value in current.items():
        if key not in baseline:
            updated[key] = value
            continue
        base = baseline[key]
        if key in LOWER_IS_BETTER:
            if value > base + TOLERANCE:
                failures.append(f"{key}: {value} > baseline {base}")
            elif value < base:
                updated[key] = value   # tighten the ratchet
        elif key in HIGHER_IS_BETTER:
            if value < base - TOLERANCE:
                failures.append(f"{key}: {value} < baseline {base}")
            elif value > base:
                updated[key] = value

    if failures:
        print("Debt ratchet FAILED:\n  " + "\n  ".join(failures))
        return 1
    BASELINE.write_text(json.dumps(updated, indent=2))
    print("Debt ratchet passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "debt_metrics.json"))
```

A quality-platform configuration can enforce a gate on *new code* (a "clean as you code" approach) so the legacy backlog does not block delivery:

```properties
# sonar-project.properties
sonar.projectKey=palletizer-cell
sonar.sources=src
sonar.tests=tests
sonar.python.coverage.reportPaths=coverage.xml
sonar.qualitygate.wait=true
```

The platform's default gate has typically required, on new code, a maintainability rating of A, duplication of at most 3%, and coverage of at least 80%. Exact defaults may vary by product version and edition.

#### Debt Lifecycle

```mermaid
flowchart TD
    A[Identify debt] --> B[Record in debt register]
    B --> C[Measure principal and interest]
    C --> D{Prioritize}
    D -->|High interest, low cost| E[Repay now]
    D -->|High interest, high cost| F[Plan incremental paydown]
    D -->|Low interest| G[Accept and monitor]
    E --> H[Verify with metrics]
    F --> H
    G --> H
    H --> I[Report trends to stakeholders]
    I --> A
```

### Governance and Communication

- **Definition of Done:** include debt-related criteria (no new SATD without a register entry, no new lint violations, updated docs).
- **Architecture Decision Records (ADRs):** document deliberate debt decisions with context, alternatives considered, and revisit conditions.
- **Stakeholder reporting:** translate metrics into effects stakeholders care about: lead time, incident counts, field-visit costs, delayed features, and risk exposure. "Cyclomatic complexity is 118" is less persuasive than "changes to this module take about three times longer and caused four field incidents last half-year."
- **Trend over snapshot:** report direction over time (TDR, hotspot counts, SATD, libyears) rather than a single absolute value.
- **Safety-critical boundaries:** debt within safety functions should not be accepted through the normal backlog process. Route it through the organization's formal hazard analysis and risk assessment process, and assess it against the applicable machinery-safety or functional-safety standards.

### Pitfalls and Anti-Patterns

- **Goodhart's Law:** when a metric becomes a target, it stops being a good measure. Teams can lower complexity numbers by splitting functions mechanically without improving design. Pair metrics with code review.
- **Tool numbers as truth:** remediation-time estimates from static analyzers are rough approximations. [Inference] They are more reliable for relative comparison than for absolute planning.
- **Treating all debt as bad:** deliberate, prudent, well-documented debt can be the right business decision, for example to meet a commissioning deadline.
- **The big-bang rewrite:** full rewrites often stall or lose undocumented behavior. Incremental patterns (Strangler Fig, Branch by Abstraction) generally carry less risk.
- **Measuring without acting:** dashboards nobody owns become noise. Every tracked metric should have an owner and a response threshold.
- **Ignoring invisible debt:** metrics detect code-level issues well but miss knowledge concentration, undocumented assumptions, and missing tests for rare failure modes. Complement tooling with regular retrospectives and architecture reviews.
- **Refactoring without tests:** in hardware-coupled code, behavior changes can be subtle (timing, numerical precision). Verify with simulation replay and HIL tests where available. Behavior may vary between simulation and real hardware.

### Suggested Adoption Roadmap

1. **Baseline:** run static analysis, hotspot analysis, SATD scan, and dependency audit; store results.
2. **Register:** triage the top 20–30 findings into the debt register with owners and strategies.
3. **Gate new code:** apply quality gates to new and changed code only.
4. **Ratchet legacy metrics:** freeze existing levels so they cannot regress.
5. **Allocate capacity:** schedule repayment work each iteration, starting with the "Repay now" quadrant.
6. **Review cadence:** revisit the register and trends quarterly, and retire or re-rank stale items.

**Conclusion**

Technical debt management combines *measurement* (static metrics, churn-based hotspots, SATD, dependency and process data) with *decision-making* (a register, an interest-based prioritization model, and explicit repay/contain/accept/retire dispositions). In robotics and automation, the stakes are higher because of long lifecycles, hardware coupling, and safety obligations. The most effective programs gate new debt, ratchet existing metrics, pay down high-interest items incrementally, and report trends in business terms.

**Related Topics**

- Static analysis configuration and quality gates in CI/CD
- Refactoring techniques and legacy code characterization testing
- Architecture Decision Records and fitness functions
- Dependency and software supply-chain management
- ROS 1 to ROS 2 migration strategies
- Hardware-in-the-loop and simulation-based regression testing
- Mutation testing and test-suite quality
- Software bill of materials (SBOM) and end-of-life tracking
- Functional-safety software lifecycle practices
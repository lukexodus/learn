## Test Reporting and Traceability to Requirements


### Purpose and Scope

**Test reporting** is the structured communication of what was tested, under which conditions, with which results, and what those results imply for release or acceptance decisions. **Traceability** is the maintained, queryable set of links connecting requirements to the design elements, code, test cases, test executions, results, and defects that implement or verify them.

Together they answer four questions that stakeholders in robotic and automation projects ask repeatedly:

1. **Coverage:** Is every requirement verified by at least one test, and is every test justified by a requirement?
2. **Status:** Which requirements are verified as passing, failing, blocked, or not yet tested, for which system version?
3. **Evidence:** Can the claim "requirement R is satisfied" be backed by retrievable artifacts (logs, recordings, measurements, calibration records)?
4. **Impact:** If a requirement, component, or software version changes, which tests must be re-run and which verification claims become stale?

Robotic systems raise the stakes because they combine mechanical, electrical, software, and safety elements, test across multiple environments (simulation, bench, hardware-in-the-loop, factory, site), and are often subject to contractual acceptance or regulatory scrutiny.

**Key Points**

- Traceability is a data model, not a document. Maintaining it as structured, versioned data allows automated coverage checks, whereas a hand-edited spreadsheet decays.
- A test result is meaningful only when bound to the exact system configuration under test: software commit, firmware and parameter versions, hardware serial or revision, test environment, and tool versions.
- Reports should be generated from machine-readable results, not transcribed, to remove transcription errors and keep evidence linked.
- Bidirectional traceability (requirement to test, and test to requirement) detects both untested requirements and orphan tests.
- "Pass" must be defined by the requirement's acceptance criterion. Reporting a pass rate without requirement linkage hides gaps.
- Requirements for traceability depth vary by industry, safety integrity level, and contract. Treat the structures below as widely used practice and defer to the governing standards and contract.

### Terminology

| Term | Meaning |
| --- | --- |
| Requirement | A uniquely identified, verifiable statement of a needed capability, constraint, or property |
| Verification | Confirmation that the system meets its specified requirements ("built right") |
| Validation | Confirmation that the system meets the user's actual needs ("right thing built") |
| Verification method | How a requirement is verified: test, inspection, analysis, demonstration (commonly abbreviated I/A/D/T) |
| Test case | A specified procedure with preconditions, inputs, steps, and expected results |
| Test run (execution) | One execution of a test case against a specific configuration, producing a result |
| Test suite | A named collection of test cases |
| Evidence | Artifacts supporting a result: logs, bag files, videos, measurement exports, signed checklists |
| Baseline | A frozen, identified set of artifacts (requirements, code, configuration) |
| Traceability link | A typed, directed relation between two artifacts |
| Coverage | Proportion of requirements (or other items) linked to adequate verification |
| Defect / issue | A recorded deviation between expected and observed behavior |
| Waiver / deviation | A documented, authorized acceptance of non-conformance |

### Requirements That Can Be Traced

Traceability is only as good as the requirements. A requirement should be:

- **Uniquely identified** with a stable ID that survives edits and re-ordering (for example `REQ-NAV-014`)
- **Atomic:** one verifiable statement, not a bundle
- **Verifiable:** with a measurable acceptance criterion, a stated condition, and a verification method
- **Versioned:** changes recorded, with the version referenced by tests
- **Classified:** type (functional, performance, safety, interface, environmental, regulatory), priority, and integrity level where applicable

**Example: weak versus traceable requirement**

| Weak | Traceable |
| --- | --- |
| "The AMR should avoid obstacles well." | `REQ-NAV-014`: When an obstacle of at least 0.10 m height is detected within the planned path at ≤1.5 m/s platform speed, the platform shall stop or replan such that minimum clearance is ≥0.30 m. Verification: test (simulation and HIL), then demonstration on site. |
| "Gripper is reliable." | `REQ-GRP-007`: The gripper shall complete ≥99.5% of pick attempts on the reference part set over ≥600 attempts, with failure defined as drop, misgrasp, or timeout >2.0 s. Verification: test. |

For the sample-size logic behind figures like "≥600 attempts", the one-sided 95% upper bound on failure probability after zero failures in $n$ independent trials is approximately $3/n$ (rule of three), so demonstrating a failure rate below $0.5\%$ needs roughly $600$ failure-free trials. Independence of trials is an assumption that should be stated.

### Traceability Model

#### Artifact Types and Link Types

Common artifact types: stakeholder need, system requirement, subsystem requirement, hazard, safety requirement, design element, software module, hardware item, test case, test run, evidence, defect, change request, waiver.

Common link types:

| Link | From → To | Meaning |
| --- | --- | --- |
| `derives` | Subsystem requirement → system requirement | Decomposition |
| `mitigates` | Safety requirement → hazard | Risk control |
| `implements` | Design element or module → requirement | Realization |
| `verifies` | Test case → requirement | Verification coverage |
| `executes` | Test run → test case | Execution record |
| `produces` | Test run → evidence | Evidence attachment |
| `raises` | Test run → defect | Failure record |
| `blocks` | Defect → test case or requirement | Open defects impeding verification |
| `waives` | Waiver → requirement or defect | Authorized exception |
| `supersedes` | New version → old version | Change history |

#### Entity-Relationship View

```mermaid
erDiagram
    REQUIREMENT ||--o{ REQUIREMENT : "derives"
    HAZARD ||--o{ REQUIREMENT : "mitigated by"
    REQUIREMENT ||--o{ DESIGN_ELEMENT : "implemented by"
    REQUIREMENT ||--o{ TEST_CASE : "verified by"
    TEST_CASE ||--o{ TEST_RUN : "executed as"
    TEST_RUN ||--o{ EVIDENCE : "produces"
    TEST_RUN }o--|| CONFIGURATION : "against"
    TEST_RUN ||--o{ DEFECT : "raises"
    DEFECT }o--o{ REQUIREMENT : "affects"
    WAIVER }o--o{ REQUIREMENT : "waives"
    CONFIGURATION ||--o{ BASELINE_ITEM : "consists of"
```

#### Bidirectional Traceability

```mermaid
flowchart LR
    N["Stakeholder need"] --> SR["System requirement"]
    SR --> SUB["Subsystem requirement"]
    SUB --> D["Design / code / hardware"]
    SUB --> TC["Test case"]
    SR --> TC
    TC --> TR["Test run"]
    TR --> EV["Evidence"]
    TR --> DF["Defect"]
    TR -. "reported in" .-> RP["Test report"]
    RP -. "supports" .-> AC["Acceptance / release decision"]
```

**Forward traceability** follows links from needs down to tests and results (is everything covered?). **Backward traceability** follows links from tests up to requirements (is every test purposeful?). Both are needed.

#### Granularity

Links that are too coarse ("module X verifies chapter 4") cannot support impact analysis. Links that are too fine create unmaintainable overhead. A pragmatic default is one link per requirement-to-test-case pair, with test cases written at a size that verifies one requirement or a small coherent group.

### Configuration Binding

A result without a configuration identity cannot be reproduced or defended. Record, for every test run:

| Item | Examples |
| --- | --- |
| Software identity | Git commit SHA, tag, build ID, container image digest |
| Parameters | Parameter file hashes, calibration files, map versions, ML model file hash |
| Firmware | Controller, drive, sensor firmware versions |
| Hardware | Robot serial number, tool and gripper ID, sensor serials, hardware revision |
| Environment | Simulator and version, scenario ID and seed, bench ID, site, ambient conditions where relevant |
| Tools | Test framework version, instrument IDs and calibration due dates |
| People and time | Tester, witness, start and end timestamps (UTC) |

**Example: capturing configuration at test start**

```python
import hashlib
import json
import platform
import subprocess
from datetime import datetime, timezone
from pathlib import Path


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], text=True).strip()


def capture_configuration(param_files: list[Path], extra: dict | None = None) -> dict:
    dirty = bool(git("status", "--porcelain"))
    return {
        "captured_at": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "git_commit": git("rev-parse", "HEAD"),
        "git_dirty": dirty,   # a dirty tree means the result is not reproducible from the commit alone
        "host": platform.node(),
        "os": platform.platform(),
        "python": platform.python_version(),
        "param_hashes": {str(p): sha256_file(p) for p in param_files},
        **(extra or {}),
    }


if __name__ == "__main__":
    cfg = capture_configuration([Path("config/nav.yaml")], {"scenario": "aisle_clear", "seed": 42})
    print(json.dumps(cfg, indent=2))
```

Flag any result produced from a dirty working tree as non-baseline, and exclude it from acceptance evidence unless a waiver says otherwise.

### Embedding Requirement IDs in Tests

The most robust way to keep traceability alive is to declare it next to the test, where it is edited together with the test, and to extract it automatically.

**Example: pytest marker and result capture**

```python
# conftest.py
import json
from pathlib import Path

import pytest

RESULTS: list[dict] = []


def pytest_configure(config):
    config.addinivalue_line("markers", "verifies(*req_ids): requirement IDs this test verifies")
    config.addinivalue_line("markers", "method(name): verification method (test|demo|analysis|inspection)")


@pytest.hookimpl(hookwrapper=True)
def pytest_runtest_makereport(item, call):
    outcome = yield
    rep = outcome.get_result()
    if rep.when != "call" and not (rep.when == "setup" and rep.outcome == "skipped"):
        return
    marker = item.get_closest_marker("verifies")
    RESULTS.append({
        "test_id": item.nodeid,
        "requirements": list(marker.args) if marker else [],
        "outcome": rep.outcome,                       # passed | failed | skipped
        "duration_s": round(rep.duration, 4),
        "message": (str(rep.longrepr)[:2000] if rep.failed else ""),
    })


def pytest_sessionfinish(session, exitstatus):
    Path("reports").mkdir(exist_ok=True)
    Path("reports/results.json").write_text(json.dumps(RESULTS, indent=2))
```

```python
# test_navigation.py
import pytest


@pytest.mark.verifies("REQ-NAV-014")
@pytest.mark.method("test")
def test_obstacle_clearance(sim):
    result = sim.run("static_obstacle_in_aisle", speed=1.5, seed=42)
    assert result.min_clearance_m >= 0.30


@pytest.mark.verifies("REQ-NAV-014", "REQ-SAF-003")
def test_emergency_stop_on_close_obstacle(sim):
    result = sim.run("obstacle_at_0p4m", speed=1.5, seed=7)
    assert result.stopped and result.collisions == 0
```

Many test frameworks and commercial test-management tools provide equivalents (tags, annotations, custom properties). Where tests are produced by tools that do not support markers (instrument exports, manual checklists), keep a mapping file keyed by test ID.

### Verification Methods Beyond Automated Tests

Not every requirement is verified by an automated test. Traceability must handle all methods:

| Method | Typical use in robotics | Evidence form |
| --- | --- | --- |
| Test | Functional, performance, safety function response time | Logs, measurements, recordings |
| Demonstration | Operability, reachability, qualitative behavior | Witnessed checklist, video |
| Inspection | Labeling, guarding, wiring conformance, documentation | Checklist with photos, signed form |
| Analysis | Stopping distance calculation, reliability prediction, structural calculation | Calculation report, model files with version |
| Review / similarity | Use of previously qualified components | Referenced prior evidence, applicability argument |

Each requirement is assigned a verification method up front, and the report shows coverage per method, since a requirement planned for analysis with no analysis document is as uncovered as one with no test.

### Test Result Data Model

Persisting results in a structured form enables queries, trend analysis, and generated reports.

```python
from dataclasses import dataclass, field
from enum import Enum


class Outcome(Enum):
    PASS = "pass"
    FAIL = "fail"
    BLOCKED = "blocked"        # could not execute (environment, defect, missing item)
    NOT_RUN = "not_run"
    WAIVED = "waived"          # failure accepted by a documented waiver


@dataclass
class Evidence:
    kind: str                  # "log" | "video" | "rosbag" | "measurement" | "photo" | "signed_form"
    uri: str
    sha256: str


@dataclass
class TestRun:
    run_id: str
    test_id: str
    requirements: list[str]
    outcome: Outcome
    configuration_id: str
    environment: str           # "sim" | "hil" | "bench" | "fat" | "sat"
    started_utc: str
    ended_utc: str
    executed_by: str
    witnessed_by: str = ""
    measurements: dict[str, float] = field(default_factory=dict)
    evidence: list[Evidence] = field(default_factory=list)
    defect_ids: list[str] = field(default_factory=list)
    waiver_id: str = ""
    notes: str = ""
```

Store evidence by content hash so a report can prove that the artifact it cites has not changed.

### Coverage Analysis

#### Coverage Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Requirement-to-test coverage | Requirements with ≥1 linked test case ÷ total requirements | Planned coverage; says nothing about results |
| Verified coverage | Requirements whose linked tests all pass on the current baseline ÷ total requirements | Actual verified status |
| Orphan test rate | Tests with no requirement link ÷ total tests | Tests lacking justification or missing links |
| Method completeness | Requirements with evidence of the assigned method ÷ total | Covers inspections and analyses as well as tests |
| Staleness | Verified requirements whose last passing run predates a relevant change | Impact of change on prior claims |
| Defect-affected coverage | Requirements linked to open defects of severity ≥ threshold | Risk concentration |

Percentages are only meaningful if the requirement set is complete and each requirement is adequately verified by its linked tests. A requirement linked to a trivial test is "covered" in the matrix but not verified in substance, so coverage numbers need periodic expert review of link quality, not just counting.

#### Automated Coverage Check

```python
import json
from collections import defaultdict


def build_matrix(requirements: dict[str, dict], runs: list[dict], baseline_id: str) -> dict:
    """requirements: {req_id: {"title":..., "method":..., "safety":bool}}
       runs: dicts with keys test_id, requirements, outcome, configuration_id"""
    by_req = defaultdict(list)
    for r in runs:
        if r["configuration_id"] != baseline_id:
            continue                                   # only count results for the baseline under review
        for rid in r["requirements"]:
            by_req[rid].append(r)

    matrix = {}
    for rid, meta in requirements.items():
        rs = by_req.get(rid, [])
        outcomes = {r["outcome"] for r in rs}
        if not rs:
            status = "NOT_COVERED"
        elif "fail" in outcomes:
            status = "FAILING"
        elif "blocked" in outcomes or "not_run" in outcomes:
            status = "INCOMPLETE"
        elif outcomes <= {"pass", "waived"}:
            status = "VERIFIED" if "waived" not in outcomes else "VERIFIED_WITH_WAIVER"
        else:
            status = "INCOMPLETE"
        matrix[rid] = {"title": meta["title"], "method": meta["method"], "status": status,
                       "tests": sorted({r["test_id"] for r in rs})}
    return matrix


def summarize(matrix: dict) -> dict:
    total = len(matrix)
    counts = defaultdict(int)
    for row in matrix.values():
        counts[row["status"]] += 1
    verified = counts["VERIFIED"] + counts["VERIFIED_WITH_WAIVER"]
    return {"total": total, "counts": dict(counts),
            "verified_pct": round(100 * verified / total, 1) if total else 0.0}


def find_orphans(all_test_ids: set[str], runs: list[dict]) -> list[str]:
    linked = {r["test_id"] for r in runs if r["requirements"]}
    return sorted(all_test_ids - linked)
```

Note that the matrix is computed per baseline. A pass on an older configuration does not count toward the current baseline's status unless an impact analysis justifies carrying it forward.

#### Release Gate Based on Traceability

```python
def release_gate(matrix: dict, requirements: dict[str, dict]) -> tuple[bool, list[str]]:
    problems = []
    for rid, row in matrix.items():
        meta = requirements[rid]
        if meta.get("safety") and row["status"] != "VERIFIED":
            problems.append(f"{rid}: safety requirement is {row['status']}")
        elif row["status"] in {"NOT_COVERED", "FAILING"}:
            problems.append(f"{rid}: {row['status']}")
    return (not problems), problems
```

This policy (safety requirements must be fully verified with no waivers; other requirements must not be failing or uncovered) is illustrative. The real gate is a contractual or organizational decision.

### Impact Analysis and Change Management

When a requirement, component, or software version changes, determine which verification claims remain valid.

```mermaid
flowchart TD
    C["Change: requirement, design, code, parameter, or hardware"] --> I["Identify affected artifacts via traceability links"]
    I --> R["Affected requirements"]
    I --> T["Linked test cases"]
    R --> S["Mark prior results stale for those requirements"]
    T --> S
    S --> P["Select regression set: directly affected plus dependents"]
    P --> X["Execute on new baseline"]
    X --> U["Update matrix and report"]
    U --> D{"All affected requirements verified?"}
    D -->|"yes"| G["Release / continue"]
    D -->|"no"| W["Fix, waive with approval, or block"]
```

Impact analysis uses link traversal in both directions:

- **Downward:** requirement changed → design, code, and tests that implement or verify it
- **Upward:** component changed → requirements it implements → tests verifying those requirements
- **Sideways:** shared interfaces, parameter files, and common libraries affect requirements that do not link to the changed component directly. Dependency information from the build system or architecture model supplements the trace links.

**Example: computing stale requirements from a changed file set**

```python
def stale_requirements(changed_files: set[str],
                       file_to_reqs: dict[str, set[str]],
                       req_to_reqs_dependents: dict[str, set[str]]) -> set[str]:
    direct = set().union(*(file_to_reqs.get(f, set()) for f in changed_files)) if changed_files else set()
    stale, frontier = set(direct), list(direct)
    while frontier:
        r = frontier.pop()
        for dep in req_to_reqs_dependents.get(r, set()):
            if dep not in stale:
                stale.add(dep)
                frontier.append(dep)
    return stale
```

Selecting a regression subset using trace links is a risk-based reduction. [Inference] Unlinked shared dependencies (compiler version, OS libraries, middleware) can invalidate results without appearing in link-based impact sets, so run a full regression on a defined cadence and before major releases.

### Defect Reporting and Linkage

A failed test should produce a defect record that is linked to the run, the requirement, and the configuration, so a report can show both that a requirement failed and why.

**Defect record contents**

- Identifier, title, status, and owner
- Severity and priority (using the project's classification scheme)
- Linked test run(s), test case, and requirement(s)
- Configuration identity where the defect was observed
- Reproduction steps, observed versus expected behavior, frequency (always, intermittent with rate)
- Evidence attachments
- Root cause category (requirement, design, implementation, calibration, environment, test error, operator)
- Fix reference (commit, change request) and verification run that confirmed closure

**Severity example**

| Severity | Definition | Release implication |
| --- | --- | --- |
| S1 Critical | Safety impact or loss of core function | Blocks release |
| S2 Major | Significant function impaired, workaround exists | Blocks release unless waived |
| S3 Minor | Limited impact | Tracked, scheduled |
| S4 Cosmetic | No functional impact | Backlog |

Severity schemes differ across organizations and contracts.

**Intermittent failures.** A failure that occurs 2 times in 500 trials is a defect with a measured rate, not a "flaky test" to be rerun until green. Record the rate and trial count, and do not rerun-until-pass without recording every attempt. A rerun policy (for example, automatic retry only for infrastructure failures classified by signature) should be defined and every retry logged.

### Test Reports

#### Report Types

| Report | Audience | Frequency | Content emphasis |
| --- | --- | --- | --- |
| Run summary | Developers | Every CI run | Pass/fail, failing test details, duration, links to logs |
| Daily or nightly report | Team leads | Daily | Trends, new failures, flaky tests, coverage changes |
| Release test report | Project and quality managers | Per release candidate | Coverage by requirement, open defects, waivers, residual risk |
| Acceptance report (FAT/SAT) | Customer and supplier | Per acceptance event | Signed results, deviations, punch list, acceptance decision |
| Verification and validation report | Regulators, assessors, safety authority | Per certification milestone | Full traceability, evidence index, independence, standards mapping |
| Incident or field report | Operations, engineering | On demand | Event timeline, configuration, evidence, link to failed requirement or gap |

#### Release Test Report Structure

1. **Identification:** report ID, version, date, author, reviewer, approver
2. **Scope:** system under test, baseline identity (commit, hardware revision, parameter set), requirement baseline version, in-scope and out-of-scope items
3. **Summary and verdict:** overall status, release recommendation, key risks, in one page
4. **Test environment:** environments used (simulation, HIL, bench, field), tools and versions, instrument calibration status, seeds and scenario catalog versions
5. **Results by requirement:** traceability matrix with status, linked tests, and evidence references
6. **Results by test suite:** counts, durations, stability
7. **Coverage analysis:** requirement coverage, verified coverage, orphan tests, method completeness
8. **Performance and statistical results:** metrics with sample sizes and confidence bounds
9. **Defects:** open defects by severity, newly found, closed since the last report
10. **Deviations and waivers:** each with justification, approver, and expiry or conditions
11. **Changes since the last report:** baseline differences and impact analysis outcome
12. **Limitations and untested areas:** explicitly stated gaps, not omitted
13. **Evidence index:** artifact list with hashes and storage locations
14. **Appendices:** raw tables, full test procedures, calibration certificates

**Verdict wording.** State the verdict against defined criteria ("All safety requirements verified on baseline `v2.3.1`; 3 of 142 non-safety requirements failing, defects D-211, D-214, D-220, S2, waiver W-07 requested for D-214"). Avoid unqualified statements such as "system is safe" or "tests passed".

#### Statistical Reporting

For rate-type metrics, report the estimate with a confidence interval and the sample size, not a bare percentage. For $k$ successes in $n$ trials, the Wilson score interval bounds are

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

with $\hat{p} = k/n$ and $z = 1.96$ for 95% confidence.

```python
import math


def wilson(k: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    d = 1 + z * z / n
    c = p + z * z / (2 * n)
    m = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return ((c - m) / d, (c + m) / d)


def rate_row(name: str, k: int, n: int, threshold: float) -> str:
    lo, hi = wilson(k, n)
    verdict = "PASS" if lo >= threshold else ("FAIL" if hi < threshold else "INCONCLUSIVE")
    return f"| {name} | {k}/{n} | {k/n:.3%} | [{lo:.3%}, {hi:.3%}] | ≥{threshold:.1%} | {verdict} |"


print("| Metric | k/n | Estimate | 95% CI | Requirement | Verdict |")
print("|---|---|---|---|---|---|")
print(rate_row("Pick success (REQ-GRP-007)", 598, 600, 0.995))
print(rate_row("Pick success (REQ-GRP-007)", 3000, 3000, 0.995))
```

Three-valued verdicts (pass, fail, inconclusive) are more honest than binary ones when the interval straddles the threshold. Inconclusive means more trials are needed, not that the system is acceptable.

#### Generating Reports from Data

Generate reports from structured results so that tables, counts, and evidence links are consistent with the underlying data.

```python
import json
from datetime import date


def render_report(meta: dict, matrix: dict, summary: dict, defects: list[dict]) -> str:
    out = []
    out.append(f"# Release Test Report: {meta['system']} {meta['version']}\n")
    out.append(f"- Baseline: `{meta['baseline_id']}` (commit `{meta['commit'][:12]}`)")
    out.append(f"- Requirement baseline: {meta['req_baseline']}")
    out.append(f"- Generated: {date.today().isoformat()}\n")
    out.append("## Summary\n")
    out.append(f"- Requirements: {summary['total']}")
    for k, v in sorted(summary["counts"].items()):
        out.append(f"- {k}: {v}")
    out.append(f"- Verified: {summary['verified_pct']}%\n")
    out.append("## Traceability Matrix\n")
    out.append("| Requirement | Title | Method | Status | Tests |")
    out.append("|---|---|---|---|---|")
    for rid, row in sorted(matrix.items()):
        out.append(f"| {rid} | {row['title']} | {row['method']} | {row['status']} | {', '.join(row['tests']) or '-'} |")
    out.append("\n## Open Defects\n")
    out.append("| ID | Severity | Title | Requirements |")
    out.append("|---|---|---|---|")
    for d in sorted(defects, key=lambda d: d["severity"]):
        out.append(f"| {d['id']} | {d['severity']} | {d['title']} | {', '.join(d['requirements'])} |")
    return "\n".join(out)
```

**Output**

Illustrative excerpt of a generated report (values are examples, not measurements):

```text
# Release Test Report: AMR-Fleet v2.3.1

- Baseline: `bl-2026-09-30-rc2` (commit `9f2c41a7d0be`)
- Requirement baseline: SRS rev 14

## Summary
- Requirements: 142
- FAILING: 3
- INCOMPLETE: 4
- NOT_COVERED: 2
- VERIFIED: 131
- VERIFIED_WITH_WAIVER: 2
- Verified: 93.7%

## Traceability Matrix
| Requirement | Title                       | Method | Status    | Tests                          |
|---|---|---|---|---|
| REQ-NAV-014 | Obstacle clearance          | test   | VERIFIED  | test_obstacle_clearance, ...   |
| REQ-SAF-003 | Emergency stop response     | test   | VERIFIED  | test_emergency_stop_on_close_obstacle |
| REQ-GRP-007 | Pick success rate           | test   | FAILING   | test_pick_endurance_600        |
| REQ-DOC-021 | Operator manual completeness| inspection | NOT_COVERED | -                          |
```

A high aggregate "verified" figure does not by itself support a release decision. The distribution of failures (any safety-relevant failures, which subsystems) matters more than the percentage.

### Evidence Management

Evidence must be findable, immutable, and attributable.

- **Content addressing:** store the SHA-256 hash alongside each artifact reference so the report can prove integrity
- **Retention:** define retention periods by contract and regulation. Large artifacts (sensor logs, videos) require storage planning and a retention policy
- **Immutability:** use write-once storage or append-only manifests for released baselines
- **Time sources:** log UTC timestamps from synchronized clocks. Cross-system correlation (robot controller, PLC, vision, instruments) depends on time sync, and the sync method and its uncertainty should be recorded where timing is part of the requirement
- **Privacy and security:** sensor recordings can contain personal data (camera images of people) or confidential plant information, so access control and anonymization may be required
- **Instrument calibration:** measurements are only valid if instruments were within calibration. Record instrument ID and calibration due date, and flag results obtained with expired instruments

**Example: evidence manifest builder**

```python
import hashlib
import json
from pathlib import Path


def build_evidence_manifest(evidence_dir: Path, run_id: str) -> dict:
    items = []
    for p in sorted(evidence_dir.rglob("*")):
        if not p.is_file():
            continue
        h = hashlib.sha256()
        with p.open("rb") as f:
            for chunk in iter(lambda: f.read(1 << 20), b""):
                h.update(chunk)
        items.append({"path": str(p.relative_to(evidence_dir)),
                      "bytes": p.stat().st_size,
                      "sha256": h.hexdigest()})
    return {"run_id": run_id, "items": items}


def verify_evidence(evidence_dir: Path, manifest: dict) -> list[str]:
    issues = []
    for it in manifest["items"]:
        p = evidence_dir / it["path"]
        if not p.exists():
            issues.append(f"missing: {it['path']}")
            continue
        h = hashlib.sha256()
        with p.open("rb") as f:
            for chunk in iter(lambda: f.read(1 << 20), b""):
                h.update(chunk)
        if h.hexdigest() != it["sha256"]:
            issues.append(f"modified: {it['path']}")
    return issues
```

### Traceability for Safety-Related Systems

For safety-related functions, traceability typically extends to the hazard analysis:

```mermaid
flowchart LR
    H["Hazard (from risk assessment)"] --> RC["Risk control measure"]
    RC --> SR["Safety requirement"]
    SR --> SF["Safety function design"]
    SF --> IMP["Implementation: hardware and software"]
    SR --> VT["Verification test or analysis"]
    VT --> RES["Result and evidence"]
    RES --> VAL["Safety validation record"]
    H -. "residual risk" .-> RR["Residual risk statement"]
```

Typical expectations (which vary by framework and integrity level, so verify against the applicable standard and edition):

- Every identified hazard is linked to at least one risk control measure or an explicit rationale for acceptance
- Every safety requirement is linked to the hazard it addresses and to its verification
- Safety function response time or stopping distance verification is recorded with the instrument and measurement method
- The safety software and configuration identity in the controller matches the identity in the validation record
- Independence of verification (the person or team verifying differs from the designer) is documented where the integrity level calls for it

Relevant standards families include ISO 10218 (industrial robots), ISO 13849-1 and IEC 62061 (safety-related control systems), IEC 61508 (functional safety), ISO 26262 (road vehicles), ISO 21448 (SOTIF), and UL 4600 (autonomous products). The names are given for orientation. Applicable edition and required evidence depend on the domain and jurisdiction.

### Traceability Across Test Levels and Environments

| Level | Typical requirement scope | Evidence | Reporting note |
| --- | --- | --- | --- |
| Unit | Software module behavior | Unit test results, code coverage | Aggregate into module-level status, link to design elements |
| Integration | Interface and subsystem behavior | Integration test logs | Link to interface requirements |
| System (simulation) | End-to-end behavior in modeled environment | Scenario results with seeds | State simulator version and fidelity limits |
| HIL / bench | Timing, real I/O, controller behavior | Bench logs, measurements | State bench configuration and instrument calibration |
| FAT | Contractual conformance at supplier site | Signed protocol, measurements | Distinguish simulated from real hardware tests |
| SAT | Conformance in the operating environment | Signed protocol, endurance data | Reference FAT baseline and changes since |
| Field operation | Continued conformance, drift, incidents | Telemetry, incident reports | Link incidents back to requirements and tests |

One requirement is often verified at several levels. The matrix should record each level's result separately, with the highest-fidelity result carrying the most weight for acceptance. A simulation pass does not substitute for an on-hardware requirement unless the verification plan explicitly allows it and justifies the simulation's validity [Inference: fidelity depends on simulator model quality and sensor modeling].

### Tooling Landscape

| Category | Examples | Notes |
| --- | --- | --- |
| Requirements management | IBM DOORS family, Jama Connect, Polarion, Codebeamer, Doorstop (open source, file-based) | Features and licensing vary. Doorstop stores requirements as version-controlled YAML |
| Test management | TestRail, Xray, Zephyr, qTest | Typically integrate with issue trackers and CI |
| Issue tracking | Jira, GitHub Issues, GitLab Issues | Often the defect store, with link types for traceability |
| ALM / unified platforms | Polarion, Codebeamer, Jama | Combine requirements, tests, and traceability reporting |
| CI / result aggregation | Jenkins, GitLab CI, GitHub Actions, Allure Report, ReportPortal | Allure and ReportPortal visualize results, with labels usable for requirement IDs |
| Test result formats | JUnit XML, xUnit, TAP, JSON | JUnit XML is the common interchange format. Custom properties carry requirement IDs |
| Docs-as-code | Sphinx with sphinx-needs, Doorstop, Markdown plus scripts | Version-controlled traceability, reviewable in pull requests |
| Robotics test infrastructure | ROS 2 `launch_testing`, rosbag recording, Gazebo, Isaac Sim, CARLA | Provide execution and evidence capture, not traceability by themselves |

Tool capabilities and APIs change between versions, so confirm against the documentation of the version in use. Tools do not create traceability. They store and report links that engineers create and maintain.

#### Docs-as-Code Approach

Keeping requirements in the repository, next to code and tests, makes traceability changes reviewable and baseline-able through version control.

**Example: requirement as a version-controlled YAML file**

```yaml
# reqs/REQ-NAV-014.yaml
id: REQ-NAV-014
title: Obstacle clearance
text: >
  When an obstacle of at least 0.10 m height is detected within the planned path
  at a platform speed of at most 1.5 m/s, the platform shall stop or replan such
  that the minimum clearance to the obstacle is at least 0.30 m.
type: functional
safety: false
priority: high
method: test
parent: SYS-007
version: 3
status: approved
verified_by_levels: [sim, hil, sat]
```

**Example: consistency checker run in CI**

```python
import re
import sys
from pathlib import Path

import yaml  # PyYAML


def load_requirements(req_dir: Path) -> dict[str, dict]:
    reqs = {}
    for p in req_dir.glob("*.yaml"):
        d = yaml.safe_load(p.read_text())
        reqs[d["id"]] = d
    return reqs


def collect_test_links(test_dir: Path) -> dict[str, set[str]]:
    """Scan for @pytest.mark.verifies("REQ-...", ...) declarations."""
    pat = re.compile(r'verifies\(([^)]*)\)')
    links: dict[str, set[str]] = {}
    for p in test_dir.rglob("test_*.py"):
        text = p.read_text()
        for m in pat.finditer(text):
            for rid in re.findall(r'"(REQ-[A-Z]+-\d+)"', m.group(1)):
                links.setdefault(rid, set()).add(p.name)
    return links


def main() -> int:
    reqs = load_requirements(Path("reqs"))
    links = collect_test_links(Path("tests"))
    errors = []
    for rid, d in reqs.items():
        if d["status"] == "approved" and d["method"] == "test" and rid not in links:
            errors.append(f"{rid}: approved test-verified requirement has no linked test")
    for rid in links:
        if rid not in reqs:
            errors.append(f"{rid}: referenced by tests but not defined in reqs/")
    for e in errors:
        print("ERROR:", e)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
```

This check detects dangling references in both directions during every pull request, which keeps the matrix from decaying. It checks only link existence, so it cannot judge whether a test adequately verifies its requirement.

#### Exporting Results with Requirement Properties

JUnit XML is widely consumed by CI systems. Custom properties carry requirement IDs through tool chains.

```xml
<testsuite name="navigation" tests="2" failures="0" timestamp="2026-10-05T08:14:00Z">
  <testcase classname="test_navigation" name="test_obstacle_clearance" time="12.304">
    <properties>
      <property name="requirement" value="REQ-NAV-014"/>
      <property name="configuration" value="bl-2026-09-30-rc2"/>
      <property name="scenario_seed" value="42"/>
    </properties>
  </testcase>
</testsuite>
```

Support for `<properties>` on test cases differs between JUnit XML consumers, so verify that the target tool reads them.

### Metrics and Dashboards

Report metrics that drive decisions, and include the denominator and definition.

| Metric | Why it matters | Caution |
| --- | --- | --- |
| Verified requirement coverage by priority and safety class | Release readiness | Counting rule must exclude stale results |
| Open defects by severity and age | Risk and backlog health | Compare against fix verification rate |
| Test stability (flaky rate) | Trust in the test signal | Track by signature and cause, not rerun-until-green |
| Mean time to detect and to fix regressions | Feedback loop health | Depends on test cadence |
| Escaped defects (found in field but not in test) | Test gap indicator | Each one should produce a new requirement or test |
| Requirement churn per release | Stability of the specification | High churn invalidates past verification |
| Evidence completeness | Audit readiness | Check hashes and retention |

Metrics become targets that get gamed (for example, trivial tests added to raise coverage). Pair numeric metrics with sampled reviews of test quality.

### Audit and Review Readiness

An audit asks for a chain from requirement to evidence. Preparation checklist:

1. Pick random requirements and trace each to its test, run, configuration, and evidence in minutes.
2. Confirm every cited artifact is retrievable and its hash matches.
3. Confirm that results cited for the release are from the release baseline.
4. Confirm every waiver has an approver, justification, scope, and expiry.
5. Confirm that deviations from the test plan (skipped tests, changed thresholds, retried runs) are recorded with reasons.
6. Confirm that changes to requirements after baseline went through change control.
7. Confirm calibration records for instruments cited in measurements.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Traceability maintained in a standalone spreadsheet | Silent drift, no automated checks | Store links as data next to artifacts, check in CI |
| Results not bound to a configuration | Claims cannot be reproduced or defended | Capture and store configuration identity per run |
| Counting tests instead of requirements | High pass counts hide uncovered requirements | Report requirement-level status |
| Link quality never reviewed | Trivial tests inflate coverage | Periodic expert review of link adequacy |
| Reusing old results on a new baseline without analysis | Stale verification claims | Impact analysis, staleness marking, scheduled full regression |
| Rerun until green | Intermittent defects hidden | Log all attempts, define retry policy, track rates |
| Test thresholds edited to make a failing test pass | Verification no longer reflects the requirement | Change thresholds only through requirement change control |
| Evidence stored without hashes or retention plan | Evidence disputed or lost | Content-addressed storage, retention policy |
| Reports written by hand from memory | Transcription errors, missing evidence | Generate from structured data, review the narrative |
| Verdict without limitations | Overstated assurance | State untested areas, simulation-only evidence, and assumptions |
| Orphan tests accumulate | Maintenance cost without value | Orphan check in CI, requirement or deletion |
| Requirements without verification method | Gaps discovered late | Assign method at requirement authoring time |
| Mixing simulated and hardware evidence silently | Overstated real-world assurance | Label environment on each result and in the report |

### Process Checklist

1. Author requirements with unique IDs, acceptance criteria, verification methods, and classifications.
2. Define the traceability data model, link types, and storage location (repository or tool).
3. Embed requirement IDs in tests and checklists at authoring time.
4. Capture configuration identity and evidence at every test execution.
5. Run automated link-consistency checks on every change.
6. Compute the traceability matrix per baseline, including staleness.
7. Link defects to runs and requirements, and record fix verification runs.
8. Generate reports from structured data, with explicit verdicts, limitations, and waivers.
9. Perform impact analysis on every change and select regression sets accordingly.
10. Archive the baseline, report, matrix, and evidence index with hashes.
11. Feed field incidents back into requirements and tests.

**Conclusion**

Test reporting and traceability turn individual test results into defensible statements about requirement satisfaction for a specific system configuration. Their reliability comes from structured, versioned links; configuration-bound results; evidence that can be retrieved and verified; honest statistical and coverage reporting; and disciplined handling of change, defects, and waivers. Automated consistency checks and report generation keep the artifacts accurate, while expert review of link quality and stated limitations keeps the numbers meaningful.

**Related Topics**

- Requirements engineering and verifiable requirement writing
- Verification and validation planning and master test plans
- Configuration management and baselines
- Change control and impact analysis
- Defect management and root-cause analysis
- Safety cases and assurance arguments
- Functional safety standards (IEC 61508, ISO 13849-1, ISO 10218)
- Factory and site acceptance reporting
- Statistical sampling and confidence reporting for reliability demonstration
- Docs-as-code and `sphinx-needs`
- CI result aggregation and test analytics
- Evidence retention, integrity, and audit preparation
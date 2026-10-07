## Continuous testing pipelines combining simulation and hardware


### Conceptual Foundations

A continuous testing pipeline combining simulation and hardware is the automated orchestration layer that runs software-in-the-loop, hardware-in-the-loop, and (where feasible) physical-hardware testing as an integrated sequence, triggered automatically by code or model changes, so that the staged V&V progression discussed throughout this chapter — model-in-the-loop through SIL through HIL through field testing — operates as a continuously executing quality gate rather than a series of manually invoked, disconnected activities. This is the practical infrastructure layer that makes the regression testing discipline introduced earlier in this curriculum actually happen automatically and repeatedly, rather than remaining a set of test cases that exist but are run inconsistently or only before major releases.

The central engineering challenge in building such a pipeline is that its constituent stages have **radically different execution costs, hardware dependencies, and failure semantics**: SIL tests can typically execute in parallel across cheap, elastically-scalable compute infrastructure in seconds to minutes; HIL tests require access to physical real-time target hardware and I/O rigs that are inherently limited in quantity and cannot trivially scale on demand; and physical-hardware-in-the-loop or field tests require the actual robot, additional safety oversight, and often manual setup. A continuous pipeline must therefore be architected around this cost/scarcity gradient rather than treating all test stages as interchangeable, uniformly-parallelizable units of work.

### Staged Pipeline Architecture

```mermaid
flowchart TD
    A[Code / Model Change Committed] --> B[Trigger: CI Pipeline]
    B --> C[Stage 1: Unit Tests + Static Analysis]
    C --> D{Pass?}
    D -->|No| E[Fail Fast - Block Merge]
    D -->|Yes| F[Stage 2: SIL Regression Suite - Parallel]
    F --> G{Pass?}
    G -->|No| E
    G -->|Yes| H[Stage 3: SIL Extended Suite - Scenario Sweep]
    H --> I{Pass?}
    I -->|No| J[Flag for Review - Non-Blocking or Blocking per Policy]
    I -->|Yes| K[Stage 4: HIL Regression Subset]
    K --> L[HIL Rig Scheduler / Queue]
    L --> M{Pass?}
    M -->|No| N[Block Release - Safety-Relevant Gate]
    M -->|Yes| O[Stage 5: Scheduled Full HIL Suite - Nightly]
    O --> P{Pass?}
    P -->|No| Q[Triage: Defect or Rig/Infra Issue]
    P -->|Yes| R[Stage 6: Periodic Physical Hardware / Field Validation]
    R --> S[Release Candidate Approved]
    N --> T[Fix Required Before Merge/Release]
    J --> T
    Q --> T
```

### Pipeline Stage Design Principles

**Fast-feedback stages come first and are the most frequently executed.** Unit tests, static analysis, and a small, curated SIL regression subset execute on every commit or pull request, providing developers feedback within minutes; this mirrors the tiered regression-suite design discussed earlier in this chapter, applied specifically to pipeline trigger frequency rather than only to suite composition.

**Resource-scarce stages are gated and scheduled, not run unconditionally on every change.** Because HIL rig availability is a hard physical constraint (a finite number of real-time target/I-O rig setups, potentially shared across multiple projects or teams), HIL stages typically execute only after preceding SIL stages have already passed, and are frequently queued through a rig scheduler that allocates limited physical rig time across competing test requests rather than allowing unconstrained parallel execution — a resource-management concern with no equivalent at the SIL stage, where compute can typically be scaled elastically.

**Safety-relevant changes receive disproportionate pipeline priority.** Consistent with the risk-informed rigor-scaling principle introduced under model credibility assessment frameworks, changes touching safety-relevant components (motion planners, safety monitors, protective-stop logic) are frequently routed to expedited or higher-priority HIL rig queue slots, or trigger additional mandatory HIL regression subsets that would not be required for changes confined to non-safety-relevant components.

**Full-coverage stages run on a schedule independent of individual commits.** The comprehensive HIL suite and any available physical-hardware/field validation typically execute on a nightly, weekly, or pre-release cadence rather than per-commit, both because of rig/hardware scarcity and because full-suite execution time (potentially hours) would otherwise impose unacceptable latency on the developer feedback loop for every individual change.

### HIL Rig Resource Management

Because physical HIL rigs cannot be instantiated on demand the way SIL compute can, a continuous pipeline incorporating HIL testing requires explicit resource-management infrastructure not needed for SIL-only pipelines:

- **Rig scheduling and queuing** — an orchestration layer that allocates a limited pool of physical rigs across competing test requests, typically prioritizing by change risk classification, requester priority, or simple first-in-first-out ordering, with visibility into queue wait time so that pipeline latency expectations can be set realistically.
- **Rig health monitoring and self-test** — since a HIL rig's own timing/I-O fidelity (as discussed under HIL rig design and integration) is itself a potential source of invalid test results, continuous pipelines incorporating HIL testing typically run rig self-diagnostic checks (loopback tests, timing-budget validation) as a precondition before accepting a DUT for testing, so that rig-induced failures are not misattributed to the device or software under test.
- **Rig configuration/fixture automation** — automating the physical or logical reconfiguration of a shared rig between different test requests (different DUT firmware images, different plant model configurations) to minimize the manual setup time that would otherwise dominate the scarce rig's utilization.
- **Fallback to SIL-only validation when rig capacity is exhausted** — some pipeline designs explicitly define a degraded-but-still-useful mode where, if HIL rig capacity is unavailable, a change can still receive full SIL validation and be merged conditionally, with mandatory HIL validation deferred to the next available rig slot rather than blocking all development progress on rig availability — a deliberate policy trade-off between development velocity and validation completeness that should be an explicit, risk-informed decision rather than an implicit consequence of infrastructure limitations.

### Practical Example — Pipeline Stage Orchestration Structure

```python
from dataclasses import dataclass
from enum import Enum

class StageResult(Enum):
    PASS = "pass"
    FAIL = "fail"
    SKIPPED = "skipped"
    RIG_UNAVAILABLE = "rig_unavailable"

@dataclass
class PipelineStage:
    name: str
    requires_physical_rig: bool
    blocking: bool  # if False, failures are flagged but do not block merge
    risk_priority_only: bool = False  # only runs for safety-relevant changes

def classify_change_risk(changed_components: list[str],
                           safety_relevant_components: set[str]) -> str:
    if any(c in safety_relevant_components for c in changed_components):
        return "high"
    return "standard"

def run_pipeline(changed_components: list[str], safety_relevant_components: set[str],
                  rig_available: bool) -> dict:
    risk = classify_change_risk(changed_components, safety_relevant_components)

    stages = [
        PipelineStage("unit_tests_static_analysis", requires_physical_rig=False, blocking=True),
        PipelineStage("sil_regression_subset", requires_physical_rig=False, blocking=True),
        PipelineStage("sil_extended_scenario_sweep", requires_physical_rig=False, blocking=(risk == "high")),
        PipelineStage("hil_regression_subset", requires_physical_rig=True, blocking=True),
        PipelineStage("hil_full_suite_nightly", requires_physical_rig=True, blocking=False),
    ]

    results = {}
    for stage in stages:
        if stage.requires_physical_rig and not rig_available:
            results[stage.name] = StageResult.RIG_UNAVAILABLE
            if stage.blocking and risk == "high":
                # High-risk changes cannot bypass rig unavailability;
                # standard-risk changes may proceed with deferred HIL validation
                break
            continue
        # Actual stage execution would invoke the SIL/HIL harnesses
        # described under software-in-the-loop and hardware-in-the-loop
        # testing architectures; simplified to a placeholder here.
        results[stage.name] = StageResult.PASS

    return {"risk_classification": risk, "stage_results": results}
```

The explicit `risk_priority_only` and risk-based blocking-behavior distinction reflects that a continuous pipeline combining simulation and hardware should not treat every change identically — routing higher scrutiny and stricter rig-availability requirements specifically toward changes touching safety-relevant components, consistent with the risk-informed rigor scaling introduced earlier in this chapter, rather than applying uniform pipeline policy regardless of change content.

### Data and Artifact Flow Across Stages

A well-integrated pipeline maintains **traceability of test artifacts across the SIL-to-HIL-to-field progression**, since a defect identified at the HIL stage is often most efficiently diagnosed by first reproducing it (if possible) at the cheaper, faster SIL stage:

- **Shared scenario/test-case definitions** — the same logical test case (as designed under test case design for simulated robotic systems) is frequently defined once and executed across multiple pipeline stages with stage-appropriate fidelity, rather than maintaining entirely separate SIL and HIL test case sets, reducing the risk that a defect caught at HIL has no corresponding SIL reproduction to enable faster iteration.
- **Common logging and metrics schema** — using a consistent data format for logged results across SIL and HIL stages allows the same downstream analysis, regression-comparison (per regression testing practices), and dashboarding infrastructure to operate uniformly regardless of which stage produced a given result.
- **Baseline and golden-reference propagation** — where a SIL stage establishes a validated baseline behavior for a given scenario, that baseline can inform expected-behavior bounds for the corresponding HIL execution of the same scenario, though genuine behavioral differences between SIL and HIL execution of the same nominal scenario (arising precisely from the hardware/timing effects HIL is designed to surface) must be distinguished from genuine regressions rather than automatically flagged as failures.
- **Field/physical-hardware feedback loop** — where periodic physical hardware or field validation is included in the pipeline, discrepancies discovered there ideally feed back into refining the SIL/HIL plant models and fault-injection scenario library, directly connecting to the statistical validation and sim-to-real gap measurement practices discussed earlier in this chapter, so that the simulation stages' fidelity improves over time rather than remaining static.

### Pipeline Observability and Reporting

- **Stage-level dashboards** distinguishing pass/fail/blocked/rig-unavailable outcomes across the pipeline, with drill-down into which specific test cases failed and at which fidelity stage, supporting rapid triage of whether a failure reflects a genuine software defect, a plant-model fidelity gap, or rig infrastructure issue.
- **Trend tracking across pipeline runs** — monitoring not just individual run pass/fail status but trends in metrics such as HIL rig queue wait time, SIL-to-HIL behavioral discrepancy rates, and flaky-test frequency (per the flaky-test identification concerns raised under regression testing), since degrading trends in these infrastructure-level metrics can silently erode overall pipeline trustworthiness even while individual test pass/fail results appear stable.
- **Credibility and audit traceability** — for systems where the credibility assessment frameworks introduced earlier in this chapter apply formally, the pipeline's execution history itself becomes part of the credibility evidence trail, since it demonstrates ongoing, systematic re-validation of the system across its development history rather than a one-time validation snapshot.

[Inference] The consistent architectural pattern across mature continuous testing pipelines for robotics — fast/cheap stages first, resource-scarce stages gated and risk-prioritized, and explicit traceability linking SIL and HIL results for the same logical scenario — reflects that these pipelines are best understood as an operationalization of the staged V&V and risk-informed credibility principles established earlier in this chapter, rather than as an independent infrastructure concern; the pipeline's structure is essentially those principles made executable and automatically enforced.

[Unverified] Specific pipeline staging choices, rig-scheduling policies, and risk-classification schemes shown here are illustrative of general practice patterns; the appropriate pipeline architecture for a given organization depends heavily on its specific hardware/rig availability, safety criticality, and development velocity requirements, and should be treated as a deliberate engineering and risk-management decision rather than adopted as a fixed template.

**Related Topics:**

- Software-in-the-loop and hardware-in-the-loop testing architectures as the pipeline's constituent stages
- Regression testing strategies as the methodology underlying continuous pipeline test suites
- Model credibility assessment frameworks informing risk-based pipeline stage gating
- Fault injection and edge-case testing as scenario content executed within pipeline stages
- Sim-to-real gap measurement as the feedback mechanism connecting field results back to simulation fidelity
- CI/CD infrastructure design for hardware-resource-constrained testing environments
## Mock Loads and Dress Rehearsals


Mock loads and dress rehearsals are the **iterative, timed, full-scale practice runs** of a data migration. They convert a migration design (extract, transform, load, validate) into a proven, repeatable, time-boxed procedure before the production cutover. Each cycle exposes defects in source data, mapping logic, load programs, target configuration, performance, and human coordination, so that the final production load is an execution of a rehearsed runbook rather than a first attempt.

In an MRP/ERP context, the stakes are concentrated in master data (item masters, BOMs, routings, work centers), inventory balances, open purchase/sales/work orders, and financial opening balances. A failed or incomplete load can halt planning, block shipments, misstate inventory valuation, or delay financial close.

### Core Concepts

**Key Points**

- A **mock load** is a complete or partial execution of the migration process into a non-production target environment to test logic, data quality, and performance.
- A **dress rehearsal** is the final mock (or final two) executed as a *full simulation of cutover*: production-like infrastructure, production-like data volumes, the actual cutover runbook, actual team members, and a business-run validation, all under a realistic clock.
- Mocks are **progressive**: early cycles favor defect discovery; later cycles favor timing, stability, and sign-off evidence.
- The goal is not zero defects in mock 1; it is **measurable convergence** toward defined exit criteria across cycles.
- Each cycle produces artifacts: timing log, defect log, reconciliation report, runbook revisions, and a lessons-learned register.

### Terminology

| Term | Definition | Typical Scope |
| --- | --- | --- |
| **Unit/Object test load** | Load of a single data object (e.g., item master) using a small sample | One object, hundreds to thousands of records |
| **Mock load (Mock 1, 2, 3...)** | Multi-object load using extracts of real legacy data | Multiple objects in dependency order |
| **Integrated mock** | Mock load followed by cross-object and process testing (MRP run, costing run, transactions) | All in-scope objects plus functional scenarios |
| **Performance/volume mock** | Load with full production volumes to measure throughput and window fit | All objects, production-scale |
| **Dress rehearsal** | Full simulation of cutover including freeze, extract, load, validation, and go/no-go | Complete cutover scope and runbook |
| **Cutover** | The real production execution | Production |

### Position in the Migration Lifecycle

```mermaid
flowchart LR
    A[Migration Design and Mapping] --> B[Unit Object Test Loads]
    B --> C[Mock Load 1: Defect Discovery]
    C --> D[Mock Load 2: Stabilization]
    D --> E[Mock Load 3: Integrated and Volume Test]
    E --> F[Dress Rehearsal: Full Cutover Simulation]
    F --> G{Exit Criteria Met?}
    G -- No --> H[Remediate and Additional Rehearsal]
    H --> F
    G -- Yes --> I[Go/No-Go Decision]
    I --> J[Production Cutover]
    J --> K[Hypercare]
```

### Objectives of Each Cycle

| Cycle | Primary Objective | Data Volume | Validation Depth | Typical Outcome |
| --- | --- | --- | --- | --- |
| **Unit tests** | Prove mapping and load program mechanics for one object | Sample | Field-level on samples | Corrected mapping rules |
| **Mock 1** | Discover data quality, dependency, and configuration issues | Full or large subset | Counts, totals, rejection analysis | Large defect backlog; baseline timings |
| **Mock 2** | Verify fixes, refine transformation, first business review | Full | Counts, totals, field-level, business spot checks | Reduced defect rate; refined sequence |
| **Mock 3 (Integrated)** | Prove data works in processes (MRP, costing, transactions) | Full, production-like | Full reconciliation plus functional simulation | Functional acceptance evidence |
| **Dress Rehearsal** | Prove the runbook, timing, roles, and go/no-go process | Full, production-like | Full reconciliation and business sign-off simulation | Confidence and final adjustments |

[Inference: the number of mock cycles varies by project complexity; three to four cycles including the dress rehearsal is common, but risk, data volume, and system landscape may require more.]

### Environment Strategy

Environment fidelity determines how much rehearsal results predict production behavior.

| Attribute | Early Mocks | Dress Rehearsal |
| --- | --- | --- |
| **Target system** | Test/QA client or sandbox | Production-like (same sizing, same configuration transport level) |
| **Configuration** | May lag behind | Frozen at the intended go-live version |
| **Hardware/database sizing** | May be scaled down | Equivalent to production, or a documented scaling factor |
| **Network/interfaces** | Mocked or stubbed | Real or realistic connectivity, including file transfer paths |
| **Source data** | Recent copy or extract | Fresh extract mirroring cutover freeze semantics |
| **Security/authorizations** | Relaxed | Production-equivalent roles for migration and validation users |
| **Batch/scheduling tools** | Manual | The same scheduling tool and job chains used at cutover |

**Key Points**

- Refresh or reset the target environment to a **known baseline** before each mock so results are comparable and repeatable.
- Ensure configuration and customizing changes are **transported** (not manually recreated) so the mock validates the same objects that reach production.
- Record the **exact versions** of mapping specifications, ETL jobs, load programs, and configuration used for each cycle for traceability.

### The Mock Load Cycle

Each mock follows the same disciplined cycle, which is what makes results comparable.

```mermaid
flowchart TD
    A[1. Plan and Scope Cycle] --> B[2. Prepare Environment Baseline]
    B --> C[3. Extract from Legacy]
    C --> D[4. Transform and Stage]
    D --> E[5. Pre-Load Validation]
    E --> F[6. Load in Dependency Order]
    F --> G[7. Post-Load Reconciliation]
    G --> H[8. Functional and Business Validation]
    H --> I[9. Triage and Root Cause Analysis]
    I --> J[10. Fix and Update Runbook]
    J --> K[11. Lessons Learned and Cycle Report]
    K --> A
```

#### Step Details

1. **Plan and scope:** define objects, data cut-off date, success criteria, participants, and timeline.
2. **Prepare environment baseline:** restore/reset the target, apply configuration, clear prior loaded data, verify sequences/number ranges and prerequisite master data.
3. **Extract:** run extraction jobs against the legacy source using the same method planned for cutover (direct DB, API, flat files).
4. **Transform and stage:** apply cleansing, mapping, value conversion, and enrichment; persist results in a staging area.
5. **Pre-load validation:** structural, domain, referential, and business-rule checks (see the validation and reconciliation topic for depth).
6. **Load in dependency order:** honor object dependencies (below).
7. **Post-load reconciliation:** counts, control totals, hashes, and business tie-outs.
8. **Functional and business validation:** MRP runs, costing runs, and transaction scenarios; business data owners review.
9. **Triage and root cause:** classify each defect (source data, mapping, load program, configuration, process).
10. **Fix and update runbook:** correct root causes and revise the cutover runbook and timing estimates.
11. **Lessons learned:** capture what to repeat, change, or automate.

### Load Sequence and Dependencies

Objects must be loaded in an order that satisfies referential dependencies. A typical MRP/ERP sequence:

```mermaid
flowchart TD
    A[Organizational Structure: Company, Plant, Storage Locations] --> B[Reference Data: UoM, Currencies, Calendars, Material Types]
    B --> C[Business Partners: Vendors and Customers]
    B --> D[Item / Material Master]
    D --> E[Work Centers and Resources]
    D --> F[Bill of Materials]
    E --> G[Routings / Operations]
    F --> G
    C --> H[Purchasing Info Records and Source Lists]
    D --> H
    D --> I[Inventory Balances: On-hand, Batch, Serial]
    I --> J[Open Purchase Orders]
    H --> J
    D --> K[Open Sales Orders]
    C --> K
    G --> L[Open Production / Work Orders]
    F --> L
    I --> M[Financial Opening Balances and Inventory Valuation]
    J --> M
```

**Key Points**

- Dependency order is validated during mocks; sequence defects (e.g., BOMs loaded before component items) are common Mock 1 findings.
- Where possible, identify **parallelizable** load streams (independent objects) to reduce the cutover window, but test the concurrency explicitly because locking and number-range contention can appear only under parallel execution.
- Financial opening balances are typically loaded last and reconciled against the sum of operational sub-ledgers.

### Timing and Window Analysis

The cutover window (often a weekend or planned shutdown) is fixed by business tolerance. Mock loads produce the empirical timings needed to prove the plan fits.

#### Timing Log Structure

| Task ID | Task | Owner | Planned Start | Planned Duration | Actual Start | Actual Duration | Variance | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C-010 | Freeze legacy transactions | Ops Lead | Fri 18:00 | 0:30 | Fri 18:05 | 0:35 | +0:05 | Late user logoff |
| C-020 | Extract item master | ETL Dev | Fri 18:30 | 1:00 | Fri 18:40 | 0:52 | -0:08 |  |
| C-030 | Load item master | ETL Dev | Fri 19:30 | 2:00 | Fri 19:35 | 2:40 | +0:40 | Lock contention |

#### Critical Path and Window Fit

The total elapsed time is governed by the **critical path** through dependent tasks, not by the sum of all task durations:

$$T_{cutover} = \sum_{t \in CriticalPath} d_t + \sum_{t \in CriticalPath} w_t$$

where $d_t$ is task duration and $w_t$ is wait/handoff time between tasks on the critical path.

For tasks that scale with data volume, throughput is a useful planning metric:

$$Throughput = \frac{N_{records}}{T_{load}}$$

and the projected duration at production scale, assuming approximately linear scaling:

$$T_{prod} \approx \frac{N_{prod}}{Throughput_{mock}}$$

[Inference: linear scaling rarely holds exactly; index maintenance, buffer/cache effects, lock contention, and batch sizes can make throughput non-linear, so volume tests at full scale are needed to validate projections.]

A contingency reserve should be planned explicitly. One common planning form:

$$T_{plan} = T_{critical} \times (1 + r_{buffer})$$

where $r_{buffer}$ is a project-chosen contingency ratio (for example, 0.15 to 0.30 depending on risk) [Inference: appropriate buffers depend on historical variance across mock cycles].

**Key Points**

- Track **timing variance across cycles**; shrinking variance indicates a stabilizing procedure.
- Identify the **long-pole tasks** (often inventory load, open order load, and reconciliation) and optimize them: bulk APIs, batch sizing, index management, parallelization, pre-staging of static data.
- Consider **delta/incremental strategies**: load static master data ahead of the cutover window and only load changes (deltas) during the freeze, reducing the critical path.

### Data Snapshot and Freeze Strategy

Mocks must simulate how data is captured at cutover.

| Strategy | Description | Rehearsal Concern |
| --- | --- | --- |
| **Big bang freeze** | Legacy is frozen; full extract and load during downtime | Full-volume timing and window fit |
| **Pre-load plus delta** | Static objects loaded in advance; changes since snapshot loaded during freeze | Delta identification logic; change capture accuracy |
| **Phased/waved migration** | Plants, business units, or product lines migrate in waves | Cross-wave dependencies and coexistence |
| **Parallel run** | Legacy and new run concurrently for a period | Ongoing synchronization and reconciliation |

For rehearsal, define an explicit **data cut-off timestamp** for each mock so reconciliation compares like with like; transactions posted after the cut-off in legacy will otherwise appear as false variances.

### Runbook Development and Rehearsal

The **cutover runbook** is a minute-by-minute (or task-by-task) procedure. Mocks are the mechanism for turning a draft into an executable, validated script.

#### Runbook Contents

| Section | Description |
| --- | --- |
| **Pre-cutover checklist** | Environment readiness, backups, access verified, communications sent |
| **Task list** | Ordered tasks with ID, owner, dependencies, duration, tooling, and command/procedure |
| **Decision gates** | Explicit go/no-go checkpoints with criteria and decision authority |
| **Validation steps** | Reconciliation queries, reports, and sign-offs tied to each object |
| **Rollback/fallback plan** | Triggers, steps, and time required to revert to legacy |
| **Communication plan** | Who is notified, when, and through what channel |
| **Contact/escalation list** | Roles, alternates, and 24x7 contact details |
| **Contingency procedures** | Known failure modes and predefined responses |

#### Example Runbook Task Entry (YAML)

```yaml
task_id: C-030
name: Load Item Master
phase: Load
owner: etl-lead
backup_owner: etl-developer-2
depends_on: [C-020, V-010]
tool: migration-scheduler
job_chain: JOB_LOAD_ITEM_MASTER
expected_duration_min: 120
timeout_min: 180
pre_conditions:
  - staging table stg_item_master validated (V-010 passed)
  - target number ranges verified
success_criteria:
  - rejected_records == 0 OR rejected_records <= approved_threshold
  - reconciliation report R-ITEM generated
on_failure:
  action: pause_and_escalate
  escalate_to: migration-lead
  rollback_ref: RB-ITEM-01
sign_off_required: data-owner-materials
```

**Key Points**

- Every task should have a **named owner and a named backup**; rehearsals reveal single points of failure in staffing.
- The runbook should be executable by someone other than its author; the dress rehearsal should test this by rotating operators where practical.
- Version and **freeze the runbook** before the dress rehearsal; changes after the rehearsal require a documented, reviewed decision.

### Dress Rehearsal Specifics

A dress rehearsal differs from a mock by treating the exercise as the real event.

| Dimension | Mock Load | Dress Rehearsal |
| --- | --- | --- |
| **Goal** | Find and fix defects | Prove readiness and rehearse decision-making |
| **Runbook** | Draft, evolving | Frozen candidate |
| **Timing** | Observed | Enforced against the real window |
| **Participants** | Core migration team | Full cutover team including business, IT operations, support, and decision makers |
| **Communications** | Informal | Real notification channels and escalation paths |
| **Validation** | Technical plus sampled business | Full business validation and formal sign-off simulation |
| **Go/No-Go** | Not exercised | Formally convened using the real criteria |
| **Defect handling** | Fix-and-continue permitted | Defects recorded; only pre-approved workarounds applied to preserve timing realism |

**Key Points**

- Run the dress rehearsal on **the same days/times pattern** as the real cutover where feasible (e.g., a weekend) to test staffing, access, and operational conditions.
- Involve **business users** in executing validation, not just observing; they own the acceptance decision at go-live.
- Include a **rollback drill** or at minimum a tabletop walkthrough of rollback triggers and steps, because rollback feasibility often shrinks rapidly once production transactions begin.

### Exit Criteria and Go/No-Go Framework

Define measurable criteria before the first mock; evaluate them after each cycle.

| Category | Example Criterion | Example Threshold |
| --- | --- | --- |
| **Completeness** | All in-scope records accounted for (loaded, rejected, or documented exclusion) | Unexplained delta = 0 |
| **Accuracy** | Field-level mismatches in critical fields | 0 for critical fields |
| **Financial tie-out** | Inventory valuation matches GL and legacy within tolerance | Variance within agreed tolerance |
| **Defects** | Open critical (S1) defects | 0 |
| **Defects** | Open high (S2) defects | 0, or approved waivers with workarounds |
| **Functional** | MRP, costing, and end-to-end transaction scenarios pass | 100% of critical scenarios |
| **Timing** | Total cutover duration fits window with contingency | Actual ≤ planned window minus buffer |
| **Repeatability** | Consecutive cycles produce consistent results | Variance in timing and counts within tolerance |
| **Readiness** | Team trained, runbook approved, support model in place | Sign-offs obtained |

[Inference: specific thresholds are project- and risk-dependent and are not universal standards.]

The completeness identity from reconciliation applies to every mock:

$$N_{source} = N_{loaded} + N_{rejected} + N_{excluded}$$

with unexplained delta $\Delta = 0$ required for acceptance.

#### Cycle Convergence Tracking

Track defect trends to show readiness objectively:

$$DefectDensity_k = \frac{N_{defects,k}}{N_{records,k}}$$

where $k$ indexes the mock cycle. A healthy trajectory shows $DefectDensity_k$ decreasing across cycles, with S1/S2 counts reaching zero by the dress rehearsal.

```mermaid
flowchart LR
    A[Mock 1: many defects, long timings] --> B[Mock 2: fewer defects, timings improving]
    B --> C[Mock 3: functional pass, timings near target]
    C --> D[Dress Rehearsal: zero S1, stable timings]
    D --> E{Go/No-Go Criteria Met?}
    E -- Yes --> F[Proceed to Cutover]
    E -- No --> G[Root Cause and Extra Cycle]
    G --> D
```

### Practical Examples

#### Example 1: Timing and Variance Analysis Across Mocks (Python)

```python
import pandas as pd

timings = pd.DataFrame([
    # cycle, task, minutes
    ("Mock1", "Extract Items",     75),
    ("Mock1", "Load Items",       190),
    ("Mock1", "Load Inventory",   310),
    ("Mock2", "Extract Items",     60),
    ("Mock2", "Load Items",       150),
    ("Mock2", "Load Inventory",   250),
    ("Mock3", "Extract Items",     58),
    ("Mock3", "Load Items",       132),
    ("Mock3", "Load Inventory",   205),
], columns=["cycle", "task", "minutes"])

pivot = timings.pivot(index="task", columns="cycle", values="minutes")
pivot["improvement_pct"] = ((pivot["Mock1"] - pivot["Mock3"]) / pivot["Mock1"] * 100).round(1)
print(pivot)

window_minutes = 24 * 60          # available cutover window
critical_minutes = pivot["Mock3"].sum()  # simplification: sequential critical path
buffer_ratio = 0.25
planned = critical_minutes * (1 + buffer_ratio)
print(f"Critical path (min): {critical_minutes}")
print(f"Planned with buffer (min): {planned:.0f}")
print(f"Fits window: {planned <= window_minutes}")
```

**Output**

```text
cycle           Mock1  Mock2  Mock3  improvement_pct
task
Extract Items      75     60     58             22.7
Load Inventory    310    250    205             33.9
Load Items        190    150    132             30.5
Critical path (min): 395
Planned with buffer (min): 494
Fits window: True
```

**Key Points**

- This simplified example treats tasks as sequential; real critical paths include parallel branches and handoff waits.
- Consistent improvement across cycles indicates tuning is working; plateaus indicate remaining bottlenecks needing architectural change (e.g., bulk load APIs).

#### Example 2: Automated Mock Load Orchestration (Shell Sketch)

A repeatable, logged orchestration script makes each mock comparable and reduces manual variance.

```bash
#!/usr/bin/env bash
set -euo pipefail

CYCLE_ID="${1:?usage: run_mock.sh <cycle_id>}"
LOG_DIR="/var/migration/logs/${CYCLE_ID}"
mkdir -p "${LOG_DIR}"

log() { echo "$(date -u +%FT%TZ) | $*" | tee -a "${LOG_DIR}/run.log"; }

run_step() {
  local step_name="$1"; shift
  local start end
  start=$(date +%s)
  log "START ${step_name}"
  if "$@" >> "${LOG_DIR}/${step_name}.out" 2>&1; then
    end=$(date +%s)
    log "OK    ${step_name} duration_s=$((end-start))"
    echo "${CYCLE_ID},${step_name},$((end-start)),OK"   >> "${LOG_DIR}/timings.csv"
  else
    end=$(date +%s)
    log "FAIL  ${step_name} duration_s=$((end-start))"
    echo "${CYCLE_ID},${step_name},$((end-start)),FAIL" >> "${LOG_DIR}/timings.csv"
    exit 1
  fi
}

run_step reset_target        ./scripts/reset_target_baseline.sh
run_step extract_items       ./etl/extract_items.sh
run_step transform_items     ./etl/transform_items.sh
run_step validate_items_pre  python validate/pre_load_items.py
run_step load_items          ./etl/load_items.sh
run_step recon_items         python recon/reconcile_items.py
run_step extract_boms        ./etl/extract_boms.sh
run_step load_boms           ./etl/load_boms.sh
run_step recon_boms          python recon/reconcile_boms.py

log "Cycle ${CYCLE_ID} complete"
```

**Key Points**

- The timings file feeds directly into cycle-over-cycle comparison and runbook estimates.
- `set -e` style fail-fast behavior is appropriate for rehearsal; the production runbook may instead require controlled pause-and-decide behavior at defined gates.
- Behavior of scheduling and load tools varies by platform; adapt to your ETL/migration tooling.

#### Example 3: Defect Triage Log and Root Cause Classification

```sql
-- Defect register
CREATE TABLE migration_defect (
    defect_id        INTEGER PRIMARY KEY,
    cycle_id         VARCHAR(20),
    object_name      VARCHAR(50),
    severity         VARCHAR(2),      -- S1..S4
    root_cause_class VARCHAR(30),     -- SOURCE_DATA | MAPPING | LOAD_PROGRAM | CONFIG | PROCESS
    description      VARCHAR(500),
    status           VARCHAR(20),     -- OPEN | FIXED | RETEST | CLOSED | WAIVED
    owner            VARCHAR(50),
    found_date       DATE,
    closed_date      DATE
);

-- Convergence view: defects per object per cycle, by severity
SELECT cycle_id, object_name, severity, COUNT(*) AS defect_count
FROM migration_defect
GROUP BY cycle_id, object_name, severity
ORDER BY cycle_id, object_name, severity;

-- Where do defects originate? (drives remediation focus)
SELECT root_cause_class, COUNT(*) AS defect_count
FROM migration_defect
WHERE cycle_id = 'MOCK2'
GROUP BY root_cause_class
ORDER BY defect_count DESC;
```

**Output**

```text
root_cause_class   defect_count
-----------------  ------------
SOURCE_DATA        142
MAPPING             57
CONFIG              31
LOAD_PROGRAM        12
PROCESS              8
```

**Key Points**

- A high proportion of `SOURCE_DATA` defects signals that cleansing effort, not tooling, is the bottleneck; escalate to data owners early.
- `CONFIG` defects often indicate the target environment differs from what will exist at cutover, a rehearsal fidelity issue.

### Functional Validation During Mocks

Later mocks must prove that loaded data supports business processes, not just that it exists.

| Scenario | Purpose | Example Checks |
| --- | --- | --- |
| **MRP run** | Confirm planning parameters, BOMs, and inventory produce sensible planned orders | Planned orders, pegging, exception messages vs. legacy baseline |
| **Costing/roll-up** | Confirm BOM, routing, and cost data produce reasonable standard costs | Multi-level cost roll-up vs. legacy costs within tolerance |
| **Procure-to-pay** | Confirm open POs and vendor data work | Goods receipt against migrated PO; invoice verification |
| **Order-to-cash** | Confirm open sales orders and customer data work | Delivery and invoicing on migrated order |
| **Production execution** | Confirm open work orders, routings, components | Confirm operation, goods issue, goods receipt |
| **Inventory movements** | Confirm balances are transactable | Transfer postings, adjustments, negative-stock checks |
| **Financial close simulation** | Confirm opening balances and sub-ledger tie-out | Trial balance and inventory control account reconciliation |

Inventory valuation used in the financial tie-out:

$$TotalValue = \sum_{i=1}^{n} Qty_{i} \times UnitCost_{i}$$

**Key Points**

- Exact equality between legacy and target MRP output is often unrealistic because algorithms, rounding, and calendar handling differ; the objective is that differences are **explained and accepted**.
- Behavior may vary by ERP product, version, and configuration.

### Roles and Responsibilities

| Role | Responsibility in Mocks and Rehearsals |
| --- | --- |
| **Cutover Manager** | Owns runbook, schedule, decision gates, and communications |
| **Migration Lead** | Owns technical execution, timing, and defect triage |
| **ETL/Load Developers** | Run extraction/load jobs, fix mapping and load defects |
| **Data Owners (Business)** | Define acceptance criteria, review data, sign off |
| **Data Stewards** | Cleanse source data, resolve rejects |
| **Functional Consultants** | Validate configuration, execute functional scenarios |
| **Finance/Controller** | Reconcile valuation and GL balances |
| **Basis/Infrastructure/DBA** | Environment reset, sizing, performance tuning, backup/restore |
| **Interface/Integration Team** | Coordinate interface cutover and connectivity |
| **Support/Hypercare Team** | Rehearse issue intake and triage procedures |
| **Steering Committee/Sponsor** | Decision authority for go/no-go and waivers |

A RACI-style view for key rehearsal activities:

| Activity | Cutover Mgr | Migration Lead | Data Owner | Finance | Sponsor |
| --- | --- | --- | --- | --- | --- |
| Approve mock scope | A | R | C | C | I |
| Execute load | I | A/R | I | I | I |
| Validate business data | I | C | A/R | C | I |
| Financial tie-out | I | C | C | A/R | I |
| Go/No-Go decision | R | C | C | C | A |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating mocks as optional or compressing them | Late discovery of defects and timing failures | Fix mock schedule early; treat as milestones with entry/exit criteria |
| Non-representative target environment | Timings and behaviors do not predict production | Size and configure the rehearsal environment like production; document deviations |
| Rehearsing with sampled rather than full data | Volume-related failures (locks, storage, throughput) surface at cutover | Use full-volume loads for at least the final two cycles |
| Manual, undocumented steps | Non-repeatable results; knowledge concentrated in individuals | Automate and codify in the runbook; rotate operators |
| Ignoring business validation until late | Data passes technical checks but fails business use | Involve data owners from Mock 2 onward with defined review tasks |
| Configuration drift between mocks | Results not comparable; surprises at go-live | Transport-based configuration; version control; baselines |
| Runbook changed after dress rehearsal without review | Untested procedure in production | Change control with impact assessment and, if material, additional rehearsal |
| No rollback rehearsal | Rollback fails or exceeds window when needed | Drill or tabletop the fallback with timings |
| Underestimating reconciliation time | Validation overruns the window | Time reconciliation in mocks; automate queries and reports |
| Not logging lessons learned | Repeated mistakes across cycles | Formal retrospective and action tracking after each mock |
| Cut-off timestamp inconsistencies | False variances in reconciliation | Define and record an explicit data cut-off for each cycle |
| Key-person dependency | Cutover fails if one person is unavailable | Named backups; cross-training validated during rehearsal |

### Metrics Scorecard for Readiness

| Metric | Definition | Desired Trend |
| --- | --- | --- |
| **Load success rate** | $\frac{N_{loaded}}{N_{source} - N_{excluded}} \times 100\%$ | Rising toward 100% |
| **Rejection rate** | $\frac{N_{rejected}}{N_{source}} \times 100\%$ | Falling |
| **Defect density** | $\frac{N_{defects}}{N_{records}}$ | Falling |
| **Open S1/S2 defects** | Count at cycle end | Reaching 0 for S1 |
| **Timing variance** | $\frac{\lvert T_{actual} - T_{plan} \rvert}{T_{plan}}$ | Falling |
| **Window utilization** | $\frac{T_{critical}}{T_{window}}$ | Below agreed threshold with buffer |
| **Functional pass rate** | Passed scenarios / total critical scenarios | Rising to 100% |
| **Reconciliation variance** | $\lvert V \rvert$ vs. tolerance | Within tolerance |

### Cutover Readiness Checklist (Dress Rehearsal Exit)

- Runbook version approved and frozen.
- All S1 defects closed; S2 defects closed or formally waived with workarounds.
- Full-volume load timings fit the window with agreed contingency.
- Reconciliation reports for all in-scope objects show zero unexplained delta.
- Financial tie-out (inventory valuation, open commitments, opening balances) accepted by finance.
- MRP, costing, and critical end-to-end scenarios passed.
- Rollback plan reviewed and drilled or walked through with timings.
- Communication and escalation channels tested.
- Users trained; support/hypercare model staffed and rehearsed.
- Access, credentials, and authorizations for production cutover verified.
- Legacy backup/restore verified before freeze.
- Formal go/no-go meeting held (or simulated) with documented criteria and decision authority.

### Conclusion

Mock loads and dress rehearsals transform data migration from a design exercise into a proven, measured, and repeatable operation. Early mocks expose data and mapping defects, middle cycles stabilize and optimize performance, and the dress rehearsal validates the complete cutover procedure, staffing, decision gates, and business acceptance under realistic conditions. Objective exit criteria, disciplined defect triage, environment fidelity, and an evolving runbook provide the evidence required for a confident go/no-go decision. Specific cycle counts, thresholds, tooling, and behaviors vary by ERP platform, project scale, and organizational risk tolerance.

### Related Topics

- Cutover Planning and Runbook Design
- Go/No-Go Decision Frameworks
- Rollback and Fallback Strategies
- Data Freeze and Delta Load Strategies
- Migration Performance Tuning and Parallel Loading
- Hypercare and Post-Go-Live Stabilization
- Migration Defect Management and Root Cause Analysis
- Business User Acceptance Testing for Migrated Data
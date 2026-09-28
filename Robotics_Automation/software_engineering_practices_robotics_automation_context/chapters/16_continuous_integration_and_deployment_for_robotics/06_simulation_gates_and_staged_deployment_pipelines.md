## Simulation Gates and Staged Deployment Pipelines


### Overview

Simulation gates and staged deployment pipelines describe the practice of using simulation-based validation as a formal, automated checkpoint within a deployment pipeline — a "gate" that a candidate software or firmware version must pass before it is permitted to advance to the next stage of increasingly realistic (and increasingly risky) deployment, culminating in fleet-wide field release. This topic synthesizes several previously covered practices — simulation-based regression testing, HIL regression, staged/canary OTA rollout — into a single, coherent pipeline structure, framing simulation not merely as a pre-release testing activity but as an integrated, gating mechanism within continuous deployment itself.

### Key Points

- A **simulation gate** is an automated pass/fail checkpoint in the deployment pipeline where a candidate version must achieve a defined outcome against a simulation-based test corpus before automated promotion to the next stage is permitted — distinct from simulation testing conducted informally or only as manual pre-release verification.
- Staged deployment pipelines apply **progressively increasing fidelity and risk** at each stage: SIL simulation gates first (fast, no hardware, broad scenario coverage), then HIL gates (real hardware, curated scenario subset), then staged field/fleet rollout (real environment, real risk, canary-first).
- Each gate's **pass criteria should be quantitatively defined and automatically evaluated** (as covered under simulation-based regression testing's metric-based evaluation), so pipeline promotion decisions are objective and reproducible rather than requiring manual judgment at every stage.
- A well-designed pipeline treats **gate failure as a normal, expected outcome** that halts promotion and provides diagnostic information, not an exceptional pipeline malfunction — the gates exist specifically to catch the candidates that should not proceed further.

### Full Staged Pipeline Architecture

```mermaid
flowchart TB
    COMMIT["Code Commit"] --> BUILD["Build & Unit Tests
(as covered under CI pipelines
for mixed hardware-software repos)"]
    BUILD --> GATE1{"Gate 1: SIL
Simulation Regression
(full scenario corpus,
fast, parallelized)"}
    GATE1 -- "Fail" --> REJECT1["Reject candidate,
report failing scenarios"]
    GATE1 -- "Pass" --> GATE2{"Gate 2: HIL
Regression Subset
(curated critical scenarios,
real hardware timing)"}
    GATE2 -- "Fail" --> REJECT2["Reject candidate,
report failing scenarios"]
    GATE2 -- "Pass" --> GATE3{"Gate 3: Coordinated
Compatibility Check
(firmware/software
pairing regression)"}
    GATE3 -- "Fail" --> REJECT3["Reject candidate,
update compatibility matrix"]
    GATE3 -- "Pass" --> CANARY["Stage 4: Canary
Field Deployment
(1-5% of fleet)"]
    CANARY --> GATE4{"Gate 4: Canary
Health Monitoring
(field metrics vs.
baseline thresholds)"}
    GATE4 -- "Fail" --> ROLLBACK_CANARY["Automatic rollback
on canary units,
halt rollout"]
    GATE4 -- "Pass" --> EXPANDED["Stage 5: Expanded
Rollout (~25% of fleet)"]
    EXPANDED --> GATE5{"Gate 5: Expanded
Health Monitoring"}
    GATE5 -- "Fail" --> ROLLBACK_EXPANDED["Rollback expanded group"]
    GATE5 -- "Pass" --> FULL["Stage 6: Full
Fleet Rollout"]
```

Each gate corresponds to a validation practice covered elsewhere in this curriculum, but the pipeline framing emphasizes their sequencing and automation as a connected whole: a candidate cannot skip from Gate 1 directly to full fleet rollout, and failure at any gate halts further promotion rather than being treated as an isolated finding to review later.

### Gate Definition Structure

**Example** — a simulation gate definition expressing both the scenario corpus to run and the quantitative promotion criteria, integrated into pipeline configuration:

```yaml
# pipeline_gates.yaml
gates:
  - name: sil_regression_gate
    stage: 1
    type: simulation
    scenario_corpus: "corpus/sil_full/"        # full corpus, as covered under
                                                  # simulation-based regression testing
    execution_environment: containerized_sil_runners
    parallelism: 32
    promotion_criteria:
      required_pass_rate: 1.0                  # ALL scenarios in this corpus must pass
      max_execution_time_minutes: 20

  - name: hil_regression_gate
    stage: 2
    type: hardware_in_the_loop
    scenario_corpus: "corpus/hil_critical_subset/"
    execution_environment: hil_rig_pool
    resource_group: hil_rig_01                 # serialized, as covered under
                                                  # CI pipelines for mixed hardware-software repos
    promotion_criteria:
      required_pass_rate: 1.0
      max_execution_time_minutes: 90

  - name: compatibility_gate
    stage: 3
    type: coordinated_regression
    promotion_criteria:
      compatibility_matrix_status: certified   # as covered under coordinated
                                                  # firmware/software regression testing

  - name: canary_field_gate
    stage: 4
    type: field_monitoring
    fleet_percentage: 3
    monitoring_duration_hours: 72
    promotion_criteria:
      max_crash_rate_delta_pct: 0.5             # relative to established fleet baseline
      max_safe_state_trigger_rate_delta_pct: 1.0
      min_health_check_pass_rate: 0.99
```

Expressing each gate's promotion criteria explicitly and numerically — rather than as an informal "looks okay" judgment — is what allows the pipeline to make automated promotion decisions, and is the same principle underlying metric-based pass/fail evaluation covered under simulation-based regression testing, applied consistently across every stage of the pipeline rather than only at the simulation stage.

### Progressive Fidelity and Risk Trade-off

```mermaid
flowchart LR
    subgraph Fidelity["Fidelity increases left to right"]
        direction LR
        SIL2["SIL:
low fidelity,
very fast, cheap,
broad coverage"]
        HIL2["HIL:
higher fidelity,
slower, resource-
constrained, curated coverage"]
        CANARY2["Canary Field:
highest fidelity,
real risk, small
blast radius"]
        FULL2["Full Fleet:
highest fidelity,
full risk exposure,
full deployment"]
    end
    SIL2 --> HIL2 --> CANARY2 --> FULL2
```

The staged structure exists precisely because fidelity and cost/risk move together: a SIL gate can afford to run an exhaustive scenario corpus because failures are cheap (no hardware, no field risk), while a canary field stage exposes real hardware and a real (if limited) subset of the fleet to genuine operational risk, which is why the canary stage is deliberately positioned last among the automated gates and constrained to a small fleet percentage rather than run first or at full scale.

### Automatic vs. Human-Gated Promotion

| Gate Stage | Typical Promotion Mode | Rationale |
| --- | --- | --- |
| SIL regression | Fully automatic | Low cost of a false promotion; fast iteration is prioritized |
| HIL regression | Fully automatic, or automatic-with-notification | Higher cost of failure, but still contained to test infrastructure |
| Compatibility check | Fully automatic | Objective matrix lookup/update, well-suited to automation |
| Canary field deployment | Often requires human approval to *initiate*, automatic rollback on failure | Initiating real-world risk exposure often warrants a deliberate human decision point, even when the subsequent monitoring and rollback response is automated |
| Full fleet rollout | Often requires explicit human approval | Represents full risk exposure; commonly retained as a final deliberate go/no-go decision |

[Inference] A common pattern is to fully automate promotion through the earlier, lower-risk gates (SIL, HIL, compatibility) to keep engineering iteration fast, while introducing an explicit human approval checkpoint at the transition into real-world field risk (canary initiation) and again before full fleet exposure — treating automated rollback as the safety mechanism *during* field stages, while treating the decision to *begin* field risk exposure as one warranting human judgment, though the exact balance between automation and human gating varies by organization's risk tolerance and regulatory context.

### Handling Gate Failures

```mermaid
flowchart LR
    FAIL["Gate Failure Detected"] --> DIAG["Automated Diagnostic
Report Generated:
which scenario(s) failed,
what metric was violated"]
    DIAG --> TRIAGE["Engineering Triage:
root cause investigation"]
    TRIAGE --> FIXTYPE{"Root cause?"}
    FIXTYPE -- "Genuine defect" --> FIX["Fix defect,
resubmit as new candidate,
restart from Gate 1"]
    FIXTYPE -- "Flaky/incorrect
gate criteria" --> ADJUST["Adjust gate threshold
or scenario
(with review),
resubmit"]
    FIXTYPE -- "Field incident
(canary/expanded stage)" --> INCIDENT["Convert to regression
scenario for future
Gate 1/2 coverage
(as covered under
simulation-based regression testing)"]
```

A gate failure at any stage should produce enough diagnostic detail (which specific scenario failed, which metric was violated, and by how much) for engineers to triage without needing to manually re-run and inspect the failure from scratch — this diagnostic quality is what makes the gate genuinely useful as an engineering tool rather than merely a pass/fail obstacle. Distinguishing a genuine defect from a flaky or miscalibrated gate criterion matters because the corrective action differs substantially: a genuine defect requires a code fix and full re-run from the earliest gate, while a miscalibrated threshold requires a deliberate, reviewed adjustment to the gate itself — treating every failure as automatically indicating a code defect risks inappropriately loosening gates to work around them, while treating every failure as a gate miscalibration risks allowing genuine regressions through.

### Metrics and Observability Across the Pipeline

| Metric Category | Purpose | Example |
| --- | --- | --- |
| Gate pass/fail rate over time | Detect whether a gate is becoming a bottleneck or losing discriminating power | "SIL gate pass rate dropped from 95% to 60% this month" may indicate a code quality regression trend, or an overly strict recent scenario addition |
| Time-to-promotion per stage | Track pipeline velocity and identify bottleneck stages | "Median time in HIL gate: 4 hours" — informs rig capacity planning |
| Field incident rate post-full-rollout, correlated to which gates a version passed | Validates whether the gate structure itself is effective | If versions passing all gates still show meaningful field incident rates, it may indicate a fidelity or coverage gap in earlier gates |
| Gate corpus size and coverage growth over time | Tracks whether the scenario corpora (as covered under simulation-based regression testing) are actively maintained and growing from field feedback | Corpus size stagnating despite ongoing field incidents may indicate the field-to-corpus feedback loop has broken down |

[Unverified] The specific numeric targets appropriate for each of these metrics (an acceptable gate pass rate, an acceptable time-to-promotion) are organization- and product-specific, depending on fleet size, deployment cadence, and risk tolerance, rather than following a single industry-wide benchmark.

### Common Pitfalls

- **Gates with non-quantitative or ambiguous pass criteria**: a gate relying on informal or subjective assessment rather than explicit numeric thresholds cannot be automated and reintroduces the manual-judgment bottleneck the pipeline structure is meant to eliminate at the earlier, high-volume stages.
- **Skipping stages under schedule pressure**: promoting a candidate directly to expanded or full rollout without having genuinely passed the intermediate gates (rather than the gates being bypassed as an exception) reintroduces exactly the risk the staged structure is designed to contain, and undermines confidence in the gate structure for future releases.
- **Gate criteria that never evolve**: a gate corpus and threshold set that is defined once and never updated, even as field incidents reveal new scenarios or reveal that existing thresholds were miscalibrated, fails to benefit from the same field-to-corpus feedback loop that makes simulation-based regression testing valuable in the first place.
- **Treating a passed pipeline as a guarantee rather than a risk-reduction measure**: even a candidate that has passed every gate can still contain an undetected defect that field-scale exposure reveals — the pipeline reduces risk and catches a large share of defects earlier and more cheaply, but does not constitute an absolute guarantee, which is precisely why canary and staged field rollout with continuous monitoring remain part of the pipeline even after extensive SIL/HIL gating.
- **Insufficient diagnostic detail on gate failure**: a gate that reports only "failed" without identifying which scenario or metric triggered the failure forces engineers to manually re-run and investigate from scratch, substantially slowing the triage process the gate's automation was meant to accelerate.

### Conclusion

Simulation gates and staged deployment pipelines integrate simulation-based regression testing, HIL regression, coordinated compatibility checking, and staged field rollout into a single, coherent, progressively-escalating pipeline structure — each stage trading increasing fidelity and risk for decreasing scenario coverage and increasing cost, with automated, quantitatively-defined pass criteria at each gate enabling most promotion decisions to proceed without manual bottlenecks. The discipline's effectiveness depends on treating gate failure as valuable, expected signal rather than an obstacle to route around, and on maintaining a continuous feedback loop from field-stage incidents back into the earlier, cheaper simulation gates — ensuring the pipeline's collective ability to catch regressions compounds over time rather than remaining fixed at whatever coverage existed when the pipeline was first built.

**Related Topics**

- Simulation-based regression testing and scenario corpus management
- Hardware-in-the-loop regression subset curation and prioritization
- Coordinated regression testing and compatibility matrix automation
- Canary rollout monitoring and automated halt/rollback criteria
- Pipeline observability and gate effectiveness metrics
- Human-in-the-loop approval gates versus full pipeline automation trade-offs
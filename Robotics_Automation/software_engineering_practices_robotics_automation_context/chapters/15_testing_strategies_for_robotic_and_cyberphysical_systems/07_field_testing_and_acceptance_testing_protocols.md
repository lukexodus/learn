## Field Testing and Acceptance Testing Protocols


### Overview

Field testing and acceptance testing represent the final validation stage in the robotic/cyber-physical testing pyramid, where the complete system is evaluated in its real operating environment (or a representative facsimile of it) rather than in simulation or on a bench rig. Field testing verifies the system performs correctly under genuine environmental variability — real lighting, real terrain, real electromagnetic interference, real human interaction — that no simulation or HIL rig can fully replicate. Acceptance testing formalizes this into a contractual or organizational gate: a defined protocol, executed against agreed criteria, whose outcome determines whether a system is approved for deployment, handover to a customer, or release to production.

### Key Points

- Field testing's primary value is exposing the **simulation-to-reality gap**: defects that only manifest under real sensor noise, real actuator dynamics, real environmental variability, or real human behavior, none of which any prior testing stage can fully represent.
- Acceptance testing is distinguished from general field testing by having **formally defined, pre-agreed pass/fail criteria**, typically documented in an Acceptance Test Procedure (ATP) or Site Acceptance Test (SAT) plan agreed upon before testing begins.
- Field testing protocols must address **safety envelope management** for testing an imperfectly-validated system in a real environment, including operator training, emergency stop procedures, and staged risk exposure (e.g., progressively expanding the test envelope rather than immediately testing worst-case conditions in the field).
- A mature field testing program includes a **feedback loop back into simulation and regression test corpora** (as covered under simulation-based regression testing), converting field observations into permanent, replayable test scenarios.

### Position in the Testing Pyramid

```mermaid
flowchart TB
    UNIT["Unit Tests"]
    INTEG["Integration Tests"]
    SIL["Software-in-the-Loop"]
    HIL["Hardware-in-the-Loop"]
    FIELD["Field Testing
(real environment,
real system, controlled scope)"]
    ACCEPT["Acceptance Testing
(formal ATP/SAT,
contractual/release gate)"]
    DEPLOY["Deployment / Handover"]

    UNIT --> INTEG --> SIL --> HIL --> FIELD --> ACCEPT --> DEPLOY
    FIELD -.->|"observations feed back
into regression corpus"| SIL
```

### Field Testing vs. Acceptance Testing

| Dimension | Field Testing | Acceptance Testing |
| --- | --- | --- |
| Primary purpose | Discover defects under real-world conditions | Formally verify the system meets agreed requirements |
| Pass/fail criteria | Often exploratory or threshold-based, may evolve during the campaign | Fixed and agreed before testing begins (contractual or release-gate document) |
| Typical audience | Engineering team | Customer, certifying body, or internal release authority |
| Scope progression | Often staged, expanding envelope over multiple sessions | Typically executed as a single defined procedure against final configuration |
| Outcome | Bug reports, regression scenarios, design feedback | Formal pass/fail sign-off, often with legal/contractual weight |

Field testing is generally iterative and diagnostic in character; acceptance testing is generally a terminal, formal gate — a system frequently undergoes many field testing sessions before it is deemed ready for a single, formally documented acceptance test.

### Structuring a Field Testing Campaign

```mermaid
flowchart LR
    A["1. Define test envelope
& safety protocol"] --> B["2. Controlled/staged
environment (low risk)"]
    B --> C["3. Progressive envelope
expansion"]
    C --> D["4. Representative
operating conditions"]
    D --> E["5. Log & triage
all anomalies"]
    E --> F["6. Feed anomalies into
regression scenario corpus"]
    F --> G{"Envelope fully
covered?"}
    G -- "No" --> C
    G -- "Yes" --> H["Proceed toward
acceptance testing"]
```

**Staged envelope expansion** is a central risk-management practice: rather than immediately exposing a robot to its full designed operating envelope (maximum speed, most cluttered environment, worst-case lighting), a field campaign typically starts with a reduced-risk subset (lower speed limits, controlled/uncluttered space, supervised operation with an operator ready to intervene) and expands incrementally as confidence is established.

### Example: A Field Test Session Log Structure

**Example** — a structured log format for capturing field test observations in a form that supports later triage and conversion into regression scenarios:

```yaml
# field_test_log_2026_09_12_session_03.yaml
session_id: 2026_09_12_session_03
robot_id: AMR_unit_07
environment: "Warehouse Zone C, mixed lighting, moderate pedestrian traffic"
operator: field_test_operator_signature
envelope_config:
  max_speed_mps: 1.2         # reduced from nominal 1.8 m/s for this session
  operating_zone: "restricted to aisles 4-9"
observations:
  - timestamp: "14:32:07"
    event: "Robot slowed unexpectedly near reflective floor marking"
    severity: minor
    triage_status: "candidate for regression scenario — possible false obstacle detection"
    sensor_data_capture: "log_segment_1432_1433.bag"
  - timestamp: "15:04:21"
    event: "Near-miss: pedestrian crossed path at aisle intersection,\
            robot stopped with 0.4m clearance (below 0.5m target)"
    severity: major
    triage_status: "escalated — converted to regression scenario\
                    corridor_pedestrian_crossing_001"
    sensor_data_capture: "log_segment_1504_1505.bag"
session_outcome: "Envelope expansion to aisles 10-14 approved for next session,\
                  pending resolution of major observation"
```

This structure captures not just what happened, but the operating envelope active at the time, a severity/triage classification, and — critically — a direct link to sensor data capture, enabling the observation to be reproduced later in simulation as a permanent regression scenario (the `corridor_pedestrian_crossing_001` example referenced here corresponds to the field-derived scenario pattern covered under simulation-based regression testing).

### Acceptance Test Procedure (ATP) Structure

An ATP or SAT document formalizes acceptance criteria before testing begins, typically including:

1. **Scope and configuration under test**: the exact hardware/software version, environment, and configuration the acceptance test applies to — acceptance results are only valid for the specific configuration tested.
2. **Test case definitions**: each with a defined procedure, expected result, and measurable pass/fail threshold (analogous in structure to the scenario definitions used in simulation-based regression testing, but executed against the real physical system).
3. **Roles and responsibilities**: who executes each test, who observes/witnesses, and who has authority to approve or reject results.
4. **Non-conformance handling procedure**: the defined process when a test case fails — whether the entire campaign halts, whether a defect is logged for later resolution and retest, or whether a documented waiver process applies.
5. **Sign-off criteria and record**: a formal record (often requiring signatures) documenting which party accepted the results and under what conditions.

**Example** — an abbreviated ATP test case entry:

```yaml
# atp_test_case_007.yaml
test_case_id: ATP-007
title: "Emergency stop response time under rated maximum payload"
preconditions:
  - "Robot loaded to rated maximum payload (per datasheet spec)"
  - "Robot traveling at rated maximum speed in a straight line"
procedure:
  - "Activate physical E-stop button while robot is in motion"
  - "Measure time from E-stop activation to complete motion halt"
  - "Measure total stopping distance"
pass_criteria:
  max_stop_time_ms: 500
  max_stop_distance_m: 1.0
witnessed_by: ["customer_representative", "safety_officer"]
result: PENDING
```

Note the structural resemblance to a simulation regression scenario (preconditions, procedure, explicit numeric pass criteria) — the key distinction is that an ATP test case is executed against the real physical system, under formal witness, with a binding sign-off outcome, rather than replayed automatically in CI.

### Safety Management During Field and Acceptance Testing

- **Defined safety envelope**: explicit, documented limits (maximum speed, exclusion zones, minimum staffing) appropriate to the current stage of validation confidence, distinct from and generally more conservative than the system's final designed operating envelope.
- **Trained safety observer / operator**: a person with authority and readiness to trigger emergency stop, physically separate from the engineer focused on data collection, so safety monitoring is not competing for attention with technical observation.
- **Pre-test hazard briefing**: documented review of known risks and emergency procedures before each session, particularly important as the test envelope expands into previously untested conditions.
- **Incident/near-miss reporting discipline**: a low-friction process for logging near-misses (not just actual incidents), since near-misses are typically far more frequent and provide earlier warning of latent defects than waiting for an actual incident to occur.

[Inference] Organizations conducting field testing of robotic systems around humans commonly align their safety envelope management practices with applicable machinery safety standards (e.g., ISO 13849, ISO 3691-4 for industrial trucks/AMRs) even during pre-production field testing, since testing phase does not exempt real physical risk to bystanders or operators, though the specific applicable standard depends on the robot class and jurisdiction.

### Common Pitfalls

- **Insufficient staging**: exposing an insufficiently-validated system directly to worst-case field conditions without progressive envelope expansion increases both safety risk and the difficulty of root-causing any observed failure, since multiple untested variables change simultaneously.
- **Treating field testing as a one-time gate rather than continuous practice**: [Inference] systems deployed into evolving real-world environments generally benefit from periodic field testing beyond initial acceptance, since environmental conditions (facility layout, traffic patterns, seasonal lighting) can drift from those validated at initial acceptance, though the appropriate cadence depends on how much the deployment environment is expected to change over the system's service life.
- **Weak or missing feedback loop to regression corpus**: field and acceptance test observations that are logged but never converted into permanent, automatable regression scenarios represent lost verification value — the same defect class can recur in a future software version with no automated guard against it.
- **Ambiguous or unmeasurable acceptance criteria**: acceptance criteria stated qualitatively ("robot should navigate safely") rather than with explicit numeric thresholds and defined measurement procedures create disputes during sign-off and cannot be objectively re-verified after any subsequent change.
- **Configuration drift between tested and deployed systems**: an acceptance test executed against one hardware/software configuration provides no formal assurance for a materially different configuration subsequently deployed, making configuration identification in the ATP scope section essential rather than a formality.

### Conclusion

Field testing and acceptance testing close the validation loop that simulation, SIL, and HIL testing cannot complete on their own: field testing surfaces defects arising from genuine real-world variability through a staged, safety-managed campaign, while acceptance testing formalizes a defined subset of that validation into an auditable, criteria-based sign-off gate. The discipline's long-term value compounds when field observations are systematically fed back into the simulation-based regression corpus, converting each real-world surprise into a permanent, automatically-replayed safeguard against recurrence rather than a one-time finding that fades from institutional memory.

**Related Topics**

- Staged envelope expansion methodologies for autonomous system validation
- Acceptance Test Procedure (ATP) and Site Acceptance Test (SAT) document standards
- Near-miss reporting and safety culture in robotics field operations
- Feedback loops from field data into simulation-based regression corpora
- Machinery safety standards for human-robot shared environments (ISO 13849, ISO 3691-4)
- Configuration management and traceability between tested and deployed system versions
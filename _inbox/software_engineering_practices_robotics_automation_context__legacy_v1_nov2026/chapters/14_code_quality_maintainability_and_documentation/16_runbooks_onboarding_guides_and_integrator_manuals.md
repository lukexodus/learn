## Runbooks, Onboarding Guides, and Integrator Manuals


### Purpose and Scope

Robotics and automation systems fail in ways that involve firmware, middleware, networks, physical environments, and people. The knowledge needed to operate, extend, and integrate them is usually spread across a few senior engineers' heads. Three document families turn that tacit knowledge into durable, testable engineering artifacts:

- **Runbooks** are task-oriented procedures for operating, diagnosing, and recovering a running system, often under time pressure. They are read by on-call engineers, field technicians, and operators.
- **Onboarding guides** take a new team member from "no access" to "productive contributor," including safe interaction with hardware. They are read by new engineers, interns, and contractors.
- **Integrator manuals** are the authoritative external-facing description of how to install, connect, configure, commission, and maintain a robot or automation product inside someone else's facility or software stack. They are read by system integrators, customer engineers, and third-party developers.

All three answer the same question: what does a reader need in order to act correctly without asking the author? The answer changes with the reader's context, urgency, and risk.

### Documentation Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-labelledby="doc-map-title">
<title id="doc-map-title">Documentation Map (svg_diagram)</title>
<rect width="720" height="360" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Documentation Map (svg_diagram)</text>
<rect x="20" y="50" width="200" height="130" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="120" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f3a5a">Runbooks</text>
<text x="120" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Reader: on-call, operators</text>
<text x="120" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Mode: act fast, act safely</text>
<text x="120" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Type: how-to guide</text>
<text x="120" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Trigger: alert or fault code</text>
<rect x="260" y="50" width="200" height="130" rx="8" fill="#e9f7ec" stroke="#3f8f52" />
<text x="360" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4a2b">Onboarding Guides</text>
<text x="360" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Reader: new engineers</text>
<text x="360" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Mode: learn by doing</text>
<text x="360" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Type: tutorial + explanation</text>
<text x="360" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Trigger: first day, new role</text>
<rect x="500" y="50" width="200" height="130" rx="8" fill="#fff4e0" stroke="#c88a1d" />
<text x="600" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a3d0a">Integrator Manuals</text>
<text x="600" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Reader: integrators, customers</text>
<text x="600" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Mode: install, connect, verify</text>
<text x="600" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Type: reference + how-to</text>
<text x="600" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Trigger: project kickoff</text>
<line x1="120" y1="240" x2="120" y2="182" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="240" x2="360" y2="182" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="600" y1="240" x2="600" y2="182" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="242" width="680" height="96" rx="8" fill="#f3f3f3" stroke="#888888" />
<text x="360" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Shared Sources of Truth</text>
<text x="360" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Architecture docs · Glossary · API and message schemas · Error-code catalog</text>
<text x="360" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Safety procedures · Configuration reference · Release notes</text>
</svg>

The three document families draw from the same underlying facts. If each family restates those facts independently, they drift apart and contradict each other. Single-sourcing (generating or transcluding from one canonical location) is a core design principle.

### Documentation Types Compared

| Aspect | Runbook | Onboarding Guide | Integrator Manual |
| --- | --- | --- | --- |
| Primary reader | On-call engineer, operator, field tech | New hire, contractor | System integrator, customer engineer |
| Reader's state | Stressed, time-boxed, possibly at night | Curious, unfamiliar with context | Planning, methodical, contractually bound |
| Goal | Restore service or reach a safe state | Reach productivity and confidence | Achieve a working, safe, accepted installation |
| Style | Terse, imperative, numbered, copy-pasteable | Guided, incremental, explanatory | Precise, exhaustive, normative |
| Failure of doc means | Longer outage, safety risk, damaged hardware | Slow ramp-up, unsafe habits | Failed commissioning, warranty disputes, safety incidents |
| Verification | Game days, drills, replay of past incidents | Fresh-machine tests, buddy feedback | FAT/SAT, integration test rigs, pilot sites |
| Change cadence | Every incident and every alert change | Every toolchain or process change | Every product release |
| Typical location | Repo `runbooks/`, wiki, incident tool | Repo `docs/onboarding/`, internal portal | Versioned public/customer docs site, PDF |

**Diátaxis framing.** The Diátaxis documentation framework divides documentation into four modes: tutorials (learning-oriented), how-to guides (goal-oriented), reference (information-oriented), and explanation (understanding-oriented). Runbooks are how-to guides. Onboarding guides are mostly tutorials plus explanation. Integrator manuals combine how-to guides (installation, commissioning), reference (interfaces, parameters, error codes), and explanation (architecture, safety rationale). Keeping these modes separate within each document keeps it usable. A runbook step should not pause for a paragraph of theory. Link to an explanation page instead.

---

### Runbooks

#### Definition and Types

A runbook is a documented, repeatable procedure that lets a qualified person detect, diagnose, mitigate, and verify a specific operational situation. Common categories in robotics and automation:

- **Alert/incident runbooks** are tied to a specific alert or fault code, such as `LOCALIZATION_LOST` or `MOTOR_OVERTEMP`.
- **Routine operational runbooks** cover planned work: fleet software rollout, map deployment, battery swap, sensor cleaning, calibration refresh.
- **Recovery runbooks** cover restoring from failure: e-stop recovery, controller re-flash, bad-OTA rollback, database restore.
- **Safety-critical runbooks** involve physical hazards. They must include lockout/tagout (LOTO) references, area-clearance checks, and authorization requirements.
- **Disaster/continuity runbooks** cover site network loss, cloud fleet-manager outage, or a fallback to manual operation.

#### Anatomy of a Good Runbook

1. **Metadata:** ID, title, owner team, severity, applicable robot models and software versions, `last_reviewed` date, whether the procedure is safety-critical.
2. **Trigger:** the exact alert name, fault code, or symptom that leads here.
3. **Impact and urgency:** what is affected (one robot, a zone, the whole fleet) and how quickly action is needed.
4. **Safety notice:** hazards and preconditions, placed before any step that could cause harm.
5. **Preconditions and access:** tools, credentials, roles, and network access required.
6. **Diagnosis:** a decision tree or ordered checks, each with the command, the expected result, and what to do on deviation.
7. **Mitigation/resolution steps:** numbered, one action per step, each with an expected result.
8. **Verification:** how to confirm the system is healthy, in measurable terms.
9. **Rollback:** how to undo each change if the fix makes things worse.
10. **Escalation:** who to contact, when, and with what information.
11. **Post-incident:** what evidence to collect, tickets to file, and follow-ups.

#### Robotics-Specific Scenarios Worth a Runbook

- Localization loss or map mismatch
- Lidar/camera dropout, sensor timestamp drift, or time-sync failure (NTP/PTP)
- Emergency stop (E-stop) and protective stop recovery and reset sequence
- Motor driver faults, over-temperature, encoder mismatch
- Battery low, charger contact failure, dock alignment failure
- Wi-Fi roaming failures and fleet-manager disconnects
- Middleware discovery problems (for example, DDS discovery across subnets)
- Failed OTA update and rollback
- Calibration drift (camera extrinsics, kinematic offsets)
- Deadlocks in multi-robot traffic management
- Gripper or end-effector faults, including dropped payloads

#### Decision Flow Example

The following flow is a diagnostic decision tree for a localization-loss alert. Note that the first branch is a safety check.

```mermaid
flowchart TD
    A["Alert: LOCALIZATION_LOST"] --> B{"Robot stopped and area safe?"}
    B -- "No" --> C["Trigger safe stop per Safety Stop procedure"]
    B -- "Yes" --> D{"Lidar scan topic publishing at expected rate?"}
    D -- "No" --> E["Go to LIDAR_DROPOUT runbook"]
    D -- "Yes" --> F{"Deployed map matches current site layout?"}
    F -- "No" --> G["Escalate to Mapping team: map update needed"]
    F -- "Yes" --> H["Re-initialize pose: operator-supplied initial pose or global relocalization"]
    H --> I{"Pose covariance below threshold within 30 s?"}
    I -- "Yes" --> J["Resume mission and verify at next waypoint"]
    I -- "No" --> K["Manually move robot to dock and escalate to L2"]
```

#### Runbook Template

The following Markdown template can be committed to a repository and copied for each new runbook.

```markdown
---
id: RB-XXX-000
title: <Short imperative title>
owner: <team-name>
severity: <page | ticket | info>
safety_critical: <true | false>
applies_to:
  robot_models: [<model-a>, <model-b>]
  software: ">=<min-version>"
last_reviewed: YYYY-MM-DD
related_alerts: [<AlertName>]
---

# <Title>

## Safety Notice
<Hazards, required PPE, LOTO references, authorization needed.>

## Trigger
<Exact alert name / fault code / symptom.>

## Impact
<Scope and urgency.>

## Preconditions
- Access: <roles, VPN, SSH keys>
- Tools: <CLI tools, dashboards>

## Diagnosis
1. <Check> — Expected: `<result>`. If not, go to step <N> / runbook <ID>.

## Resolution
1. <Action> — Expected: `<result>`.

## Verification
- <Measurable health criteria.>

## Rollback
- <How to undo each change.>

## Escalation
- After <N> minutes or if <condition>: contact <role/rotation>. Provide: <robot ID, logs, timestamps>.

## Post-Incident
- Collect: <bag files, logs, screenshots>
- File: <ticket type>
```

#### Worked Example: Localization Lost

**Example**

The following runbook uses ROS 2 tooling as a concrete stack. Service names, topic names, unit names, and thresholds are illustrative. Actual behavior varies by ROS 2 distribution, navigation stack configuration, and vendor packaging, so replace them with your system's real names.

```markdown
---
id: RB-NAV-012
title: Recover from Localization Lost
owner: navigation-team
severity: page
safety_critical: true
applies_to:
  robot_models: [amr-200, amr-400]
  software: ">=4.2.0"
last_reviewed: 2026-09-15
related_alerts: [RobotLocalizationLost]
---

# Recover from Localization Lost

## Safety Notice
WARNING: Relocalization may cause the robot to rotate or move. Confirm the
area within 3 m of the robot is clear of people and obstacles before Step 4.
Only personnel with a current "Robot Operator" authorization may perform Step 4.

## Trigger
Alert `RobotLocalizationLost` for robot `<ROBOT_ID>`.

## Impact
One robot stops executing missions. Other robots are unaffected unless the
robot is blocking an aisle (check the fleet dashboard "Traffic" tab).

## Diagnosis
1. Confirm the robot is stationary (fleet dashboard shows speed 0.0 m/s).
   If it is moving, press the robot's E-stop and follow RB-SAFE-001.
2. Check that the lidar is publishing:

```bash
   ssh operator@<ROBOT_ID> "timeout 5 ros2 topic hz /scan"
```
   Expected: an average rate close to the sensor's configured rate
   (for example ~10 Hz). If no messages: go to RB-SENS-004 (Lidar Dropout).

3. Check the deployed map version against the site's current version:

```bash
   ssh operator@<ROBOT_ID> "cat /opt/robot/maps/ACTIVE_VERSION"
```
   Expected: matches the version in the site record. If it differs,
   escalate to the Mapping team; do not relocalize against a wrong map.

## Resolution
4. With the area clear, request global relocalization:

```bash
   ssh operator@<ROBOT_ID> \
     "ros2 service call /reinitialize_global_localization std_srvs/srv/Empty"
```
   Expected: `response: std_srvs.srv.Empty_Response()`.
   Note: the robot may need to rotate in place for the estimate to converge.

5. Read the pose estimate:

```bash
   ssh operator@<ROBOT_ID> "ros2 topic echo /amcl_pose --once"
```

## Verification
- Position covariance terms (x, y) are below 0.25 for 10 consecutive seconds.
- Alert `RobotLocalizationLost` resolves in the alerting system.
- The robot completes one short test mission to a known waypoint within
  tolerance (< 0.10 m).

## Rollback
- If the robot begins unexpected motion at any time: press E-stop.
- If relocalization diverges (covariance rises after Step 4), stop, then
  manually move the robot to the nearest dock and provide an initial pose
  via the fleet dashboard "Set Pose" tool.

## Escalation
- If not resolved within 15 minutes: page the navigation on-call.
  Provide robot ID, timestamps, and the output of Steps 2, 3, and 5.

## Post-Incident
- Save the last 5 minutes of the rosbag ring buffer:
  `ssh operator@<ROBOT_ID> "robot-bag-save --last 300"`
- File a ticket tagged `localization` and link the bag.
```

**Output**

A representative result for the topic-rate check in Diagnosis step 2 (formatting varies by ROS 2 version):

```text
average rate: 9.998
  min: 0.099s max: 0.101s std dev: 0.00051s window: 11
```

#### Connecting Alerts to Runbooks

Every paging alert should link directly to its runbook. In Prometheus-style alert rules, a common convention is a `runbook_url` annotation:

```yaml
groups:
  - name: navigation
    rules:
      - alert: RobotLocalizationLost
        # robot_localization_covariance_xy is a hypothetical custom metric
        expr: robot_localization_covariance_xy > 0.5
        for: 10s
        labels:
          severity: page
          team: navigation
        annotations:
          summary: "Robot {{ $labels.robot_id }} localization uncertainty is high"
          runbook_url: "https://docs.example.com/runbooks/RB-NAV-012"
```

A CI check can verify that every rule with `severity: page` has a `runbook_url` and that the URL resolves.

#### Executable Runbooks and Automation Maturity

Runbooks typically mature through four levels:

1. **Manual:** prose steps executed by a human.
2. **Assisted:** the same steps wrapped in scripts, with human confirmation.
3. **Automated:** triggered automatically, with human notification (self-healing).
4. **Eliminated:** the failure mode is engineered away and the runbook is retired.

Physical-world actions are the reason robotics runbooks often stop at level 2. Automation that moves a robot needs interlocks and explicit authorization. A safe assisted script defaults to a dry run and requires explicit confirmation:

```bash
#!/usr/bin/env bash
# rb-nav-012-relocalize.sh: guided relocalization (dry-run by default)
set -euo pipefail

ROBOT_ID="${1:?usage: $0 <robot_id> [--apply]}"
APPLY="${2:-}"

run() {
  if [[ "$APPLY" == "--apply" ]]; then
    echo "+ $*"
    "$@"
  else
    echo "[dry-run] $*"
  fi
}

echo "Robot: ${ROBOT_ID}"
read -r -p "Robot stopped and area within 3 m clear? Type YES to continue: " ok
[[ "$ok" == "YES" ]] || { echo "Aborting."; exit 1; }

run ssh "operator@${ROBOT_ID}" \
  "ros2 service call /reinitialize_global_localization std_srvs/srv/Empty"
run ssh "operator@${ROBOT_ID}" \
  "timeout 30 ros2 topic echo /amcl_pose --once"
```

**Output**

```text
Robot: amr-0421
Robot stopped and area within 3 m clear? Type YES to continue: YES
[dry-run] ssh operator@amr-0421 ros2 service call /reinitialize_global_localization std_srvs/srv/Empty
[dry-run] ssh operator@amr-0421 timeout 30 ros2 topic echo /amcl_pose --once
```

Tools such as Rundeck or vendor runbook-automation features can host these scripts with access control and audit logs. This is an implementation choice, not a requirement.

#### Testing and Maintaining Runbooks

- **Game days and drills:** deliberately inject a fault in simulation or on a test robot and have someone who did not write the runbook follow it literally.
- **Incident replay:** after every real incident, compare what responders did with what the runbook said. Fix every divergence.
- **Staleness detection:** require `last_reviewed` in front matter and fail scheduled CI when it exceeds a policy limit.
- **Ownership:** each runbook has one owning team, enforced via `CODEOWNERS`.
- **Versioning:** state which software and hardware revisions the procedure applies to. A runbook for firmware 3.x can be dangerous on 4.x.

#### Runbook Metrics

Mean time to restore across $N$ incidents:

$$\text{MTTR} = \frac{1}{N}\sum_{i=1}^{N}\left(t_{\text{restore},i} - t_{\text{detect},i}\right)$$

Runbook coverage for paging alerts:

$$\text{Coverage} = \frac{A_{\text{with runbook}}}{A_{\text{total paging}}}$$

Track MTTR per runbook, the fraction of incidents where responders deviated from the runbook, and the number of escalations that were avoidable with better documentation.

---

### Onboarding Guides

#### Goals

An onboarding guide compresses the time to competence and instills safe habits. Useful outcome-based milestones:

- **Time to first successful build**
- **Time to first simulated robot motion**
- **Time to first merged change**
- **Time to first supervised hardware session**
- **Time to first on-call shadow shift**

Targets such as "first build on day 1" and "first merged change in week 1" are reasonable starting points [Inference], and each team should calibrate them by measuring actual new-hire experience.

#### Recommended Structure

1. **Welcome and orientation:** what the product does, who uses it, how the team is organized, and where to ask questions.
2. **Access checklist:** accounts, VPN, source control, artifact registry, CI, chat, ticketing, simulation licenses, lab badge.
3. **Environment setup:** reproducible, ideally containerized, with a verification command.
4. **Architecture tour:** a high-level diagram, the repository map, the glossary, and the data flow from sensor to actuator.
5. **Guided first tasks:** build, run tests, launch simulation, make a small change, open a pull request.
6. **Hardware safety and lab access:** required training, E-stop locations, PPE, restricted zones, LOTO policy, and the rule that new engineers do not power or move hardware unsupervised.
7. **Team practices:** branching, code review, testing pyramid, release process, documentation expectations.
8. **Operations introduction:** dashboards, alert routing, shadowing on-call, reading runbooks.
9. **30/60/90-day plan:** expectations and learning goals with a named buddy.

#### Reproducible Environment

A development container captures the toolchain so that "works on my machine" problems disappear. The image name below is a placeholder:

```json
{
  "name": "robot-dev",
  "image": "registry.example.com/robotics/robot-dev:jazzy-2026.09",
  "runArgs": ["--net=host"],
  "remoteUser": "dev",
  "postCreateCommand": "make bootstrap",
  "customizations": {
    "vscode": {
      "extensions": [
        "ms-python.python",
        "ms-vscode.cpptools",
        "ms-iot.vscode-ros"
      ]
    }
  }
}
```

Give new hires a single entry point for verification. A `doctor` script checks prerequisites and prints actionable failures:

```bash
#!/usr/bin/env bash
# tools/doctor.sh: verify the developer environment
set -u
fail=0

check() {  # usage: check "<description>" <command...>
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then
    printf 'PASS  %s\n' "$desc"
  else
    printf 'FAIL  %s\n' "$desc"
    fail=1
  fi
}

check "git installed"               command -v git
check "git-lfs installed"           command -v git-lfs
check "docker daemon reachable"     docker info
check "ROS 2 CLI available"         command -v ros2
check "at least 20 GB free disk"    bash -c '[ "$(df --output=avail -BG . | tail -1 | tr -dc 0-9)" -ge 20 ]'
check "artifact registry reachable" curl -fsS --max-time 5 https://registry.example.com/v2/

exit "$fail"
```

```makefile
.PHONY: bootstrap doctor sim-hello test

bootstrap:
	./tools/bootstrap.sh

doctor:
	./tools/doctor.sh

sim-hello:
	./tools/sim_hello.sh   # launches simulation, drives 1 m forward, asserts pose

test:
	./tools/run_tests.sh
```

**Output**

```text
$ make doctor
PASS  git installed
PASS  git-lfs installed
PASS  docker daemon reachable
PASS  ROS 2 CLI available
FAIL  at least 20 GB free disk
PASS  artifact registry reachable
```

A failing check tells the new hire exactly where to look, so nobody stalls without knowing why.

#### "Hello Robot" First Task

A strong onboarding guide ends the first day with an end-to-end success, even a trivial one. A simulated robot drives forward 1 m, and the guide tells the reader how to verify it:

```bash
make sim-hello
# Expected final line:
# PASS: robot reached x=1.00 m (tolerance 0.05 m)
```

Then let the reader change something small, such as a speed limit parameter. Have them re-run and see the effect, and open a pull request. This builds confidence in the toolchain, the review process, and the simulation-first workflow.

#### Onboarding Checklist Format

| Day/Week | Outcome | Verification |
| --- | --- | --- |
| Day 0 | Accounts and VPN working | `make doctor` passes |
| Day 1 | Simulation running | `make sim-hello` prints PASS |
| Day 2 | First pull request opened | PR visible with CI green |
| Week 1 | Safety training complete | Record in training system |
| Week 2 | Supervised hardware session | Buddy sign-off |
| Week 4 | On-call shadow shift | Shadow log entry |
| Day 30 | First feature or fix merged | Merge commit |
| Day 90 | Independent on-call readiness review | Team lead sign-off |

#### Keeping Onboarding Honest

- **Test the guide on a clean machine or fresh container in CI.** Any step that cannot run unattended is a candidate for scripting.
- **Assign a buddy** who follows the guide with the new hire and records every point of friction.
- **Make fixing the guide part of onboarding.** The newest person sees the gaps best. Require each new hire to submit at least one documentation improvement.
- **Measure:** collect time-to-milestone and a short survey at day 5 and day 30.
- **Separate durable content from volatile content:** put tool versions and URLs in one place, generated where possible, so the narrative stays stable.

---

### Integrator Manuals

#### Audience and Contract

An integrator manual is often a contractual and safety-relevant document. Its readers may never speak to the developers, and they carry legal and operational responsibility for the installation. It must therefore be complete, precise, versioned, and normative. Wherever the manual says "must," the product's behavior must match.

#### Recommended Structure

1. **Introduction and scope:** intended use, foreseeable misuse, limits of the product, target audience, required qualifications.
2. **Safety:** hazard analysis summary, safety functions, residual risks, and applicable standards. Examples include ISO 10218-1/-2 for industrial robots, ISO 3691-4 for driverless industrial trucks, and ISO 13849-1 for safety-related control functions. Newer editions may have reorganized content (for example, collaborative-operation guidance previously in ISO/TS 15066), so verify current editions against your certification scope [Unverified for any given product].
3. **Product and system overview:** architecture, components, interfaces, and data flows.
4. **Specifications:** mechanical, electrical, environmental, performance, and payload limits, with units and tolerances.
5. **Installation:** mechanical mounting, power, grounding, cabling, safety-circuit wiring, network topology.
6. **Interfaces:** digital I/O, fieldbus, network protocols, APIs, message definitions, and timing.
7. **Configuration reference:** every parameter with type, unit, range, default, and effect.
8. **Commissioning:** procedures and acceptance tests (FAT/SAT).
9. **Operation:** states, modes, normal use, and how to interact with the system.
10. **Maintenance:** schedules, consumables, calibrations, and firmware update procedures.
11. **Troubleshooting:** symptom tables and error-code catalog.
12. **Appendices:** wiring diagrams, dimension drawings, compatibility matrix, glossary, revision history, support contacts.

#### System States as a Normative Contract

Integrators need an unambiguous state machine so their PLC, MES, or fleet software can react correctly. Publish it, and make sure every state and transition has documented triggers and observable signals.

```mermaid
stateDiagram-v2
    [*] --> Booting
    Booting --> Idle: self_test_pass
    Booting --> Fault: self_test_fail
    Idle --> Executing: mission_accepted
    Executing --> Idle: mission_complete
    Executing --> Paused: pause_cmd
    Paused --> Executing: resume_cmd
    Executing --> Fault: fault_detected
    Idle --> EStopped: estop_pressed
    Executing --> EStopped: estop_pressed
    Fault --> Idle: fault_cleared
    EStopped --> Idle: estop_released_and_reset_ack
```

Accompany the diagram with a table listing, for each state, the exposed status value, what the robot does physically, which commands are accepted, and which are rejected (with the error returned).

#### Network and Middleware Requirements

Robotics products often depend on discovery-based middleware whose network behavior surprises IT teams. Document ports, protocols, multicast requirements, bandwidth, latency, and firewall rules explicitly. Illustrative port table:

| Purpose | Protocol/Port | Direction | Notes |
| --- | --- | --- | --- |
| Fleet API | HTTPS / TCP 8443 | Client to fleet manager | TLS 1.2+ required |
| Telemetry | MQTT over TLS / TCP 8883 | Robot to broker | Client certificate auth |
| Robot middleware discovery | UDP multicast (see formula) | Robot ↔ site gateway | Multicast must be allowed on the robot VLAN |
| Time sync | NTP UDP 123 or PTP | Robot ↔ time server | Max offset 5 ms (example requirement) |

For DDS-based middleware using the standard RTPS default port mapping, the multicast discovery port for domain ID $d$ and the unicast user-data port for participant ID $p$ are:

$$P_{\text{disc}} = PB + DG \cdot d + d_0 \qquad P_{\text{user}} = PB + DG \cdot d + d_3 + PG \cdot p$$

With defaults $PB=7400$, $DG=250$, $PG=2$, $d_0=0$, $d_3=11$. For domain $d=5$, $P_{\text{disc}} = 7400 + 1250 = 8650$, and for $p=0$, $P_{\text{user}} = 8661$. The actual ports depend on the RMW implementation and its configuration, so state which one your product uses. ROS 2 documentation recommends domain IDs 0–101 for portability across platforms.

#### Electrical Interface Tables

Wiring tables must be exhaustive and unambiguous. This example is illustrative, not a real product:

| Terminal | Signal | Type | Electrical | Description |
| --- | --- | --- | --- | --- |
| X1:1 | ESTOP_CH1 | Input | 24 VDC, dual-channel | Safety channel 1, opens to trigger stop |
| X1:2 | ESTOP_CH2 | Input | 24 VDC, dual-channel | Safety channel 2, opens to trigger stop |
| X1:3 | RESET | Input | 24 VDC, pulse ≥ 200 ms | Manual reset after E-stop release |
| X2:1 | READY | Output | 24 VDC, max 0.5 A | High when robot can accept missions |
| X2:2 | FAULT | Output | 24 VDC, max 0.5 A | High when a fault is active |

Always state units, tolerances, polarity, redundancy requirements, and cable specifications. Do not leave them implied.

#### API and Message Reference

Generate reference from the source of truth (OpenAPI, Protocol Buffers, ROS 2 `.msg`/`.srv`/`.action` definitions, JSON Schema) so it cannot drift. Illustrative OpenAPI fragment:

```yaml
openapi: 3.0.3
info:
  title: Fleet Mission API
  version: 2.3.0
paths:
  /v1/missions:
    post:
      summary: Create a transport mission
      operationId: createMission
      security:
        - bearerAuth: []
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: "#/components/schemas/MissionRequest"
            example:
              pickup_station: "DOCK-A3"
              dropoff_station: "LINE-07"
              payload_kg: 120.5
              priority: 5
      responses:
        "201":
          description: Mission accepted
        "409":
          description: Pickup station occupied
        "422":
          description: Validation error (for example, payload above robot capacity)
components:
  securitySchemes:
    bearerAuth:
      type: http
      scheme: bearer
      bearerFormat: JWT
  schemas:
    MissionRequest:
      type: object
      required: [pickup_station, dropoff_station]
      properties:
        pickup_station:
          type: string
        dropoff_station:
          type: string
        payload_kg:
          type: number
          minimum: 0
          maximum: 500
          description: Payload mass in kilograms
        priority:
          type: integer
          minimum: 1
          maximum: 10
          default: 5
```

Pair every endpoint or message with a runnable example and the exact expected response:

```bash
curl -sS -X POST https://fleet.example.com:8443/v1/missions \
  -H "Authorization: Bearer <TOKEN>" \
  -H "Content-Type: application/json" \
  -d '{"pickup_station":"DOCK-A3","dropoff_station":"LINE-07","payload_kg":120.5}'
```

**Output**

```json
{"mission_id": "m-000481", "state": "QUEUED", "assigned_robot": null}
```

Also document timing and semantics: idempotency, retry policy, rate limits, ordering guarantees, timeouts, heartbeats, and what happens on communication loss. Integrators most often get these wrong when they are left implicit. Specify the QoS settings (reliability, durability, deadline) for each topic in ROS 2-based interfaces.

#### Error-Code Catalog

| Code | Name | Severity | Typical Cause | Operator Action | Integrator Action | Auto-Recovers |
| --- | --- | --- | --- | --- | --- | --- |
| E1001 | LOCALIZATION_LOST | Major | Map mismatch, sensor obstruction | Follow the relocalization procedure | Verify map version deployed to site | No |
| E2003 | DOCK_ALIGN_FAIL | Minor | Reflector dirty or displaced | Clean and inspect dock markers | Check dock installation tolerances | Yes (retry ×3) |
| E3010 | ESTOP_ACTIVE | Safety | E-stop pressed or safety circuit open | Clear area, release E-stop, reset | Verify safety-circuit wiring | No |
| E4102 | COMM_TIMEOUT | Major | Wi-Fi loss, broker unreachable | Move robot to coverage area | Inspect AP coverage and QoS | Yes |

Error codes are part of the public API. Once released, changing their meaning is a breaking change.

#### Commissioning and Acceptance

Give a structured checklist with pass/fail criteria that both parties can sign:

| Step | Test | Acceptance Criterion | Result |
| --- | --- | --- | --- |
| 1 | Power-on self-test | Robot reaches `Idle` within 90 s | ☐ |
| 2 | E-stop function (each channel separately) | Robot stops; state becomes `EStopped` | ☐ |
| 3 | Network connectivity | Round-trip latency to fleet manager < 50 ms (example requirement) | ☐ |
| 4 | Mission execution | 10 consecutive missions completed within positional tolerance | ☐ |
| 5 | Loss-of-communication behavior | Robot stops safely and reports `COMM_TIMEOUT` | ☐ |
| 6 | Fault reporting to PLC/MES | Fault appears within specified time on integrator system | ☐ |

Distinguish Factory Acceptance Testing (FAT, at the vendor) from Site Acceptance Testing (SAT, at the customer), and state which tests belong to which.

#### Compatibility Matrix

| Robot Firmware | Fleet Manager | API Version | Maps Format | Status |
| --- | --- | --- | --- | --- |
| 4.2.x | 3.1–3.4 | v1, v2 | 2 | Supported |
| 4.1.x | 3.0–3.3 | v1 | 2 | Supported (security fixes only) |
| 3.9.x | ≤ 2.9 | v1 | 1 | End of life |

Publish a deprecation policy (notice period, migration guides) alongside this table.

#### Safety-Message Conventions

Use a consistent hierarchy of signal words in manuals. ANSI Z535.6 and ISO 3864-related conventions commonly use these categories:

- **DANGER:** imminent hazard that will result in death or serious injury if not avoided.
- **WARNING:** hazard that could result in death or serious injury.
- **CAUTION:** hazard that could result in minor or moderate injury.
- **NOTICE:** risk of property damage or important information without personal injury.

Place the warning before the step it applies to, state the hazard, its consequence, and how to avoid it. Never bury it in a paragraph after the step.

---

### Documentation as Code

All three document families benefit from the same engineering practices as source code.

```mermaid
flowchart LR
    A["Draft in pull request"] --> B["Automated checks: lint, links, code samples, staleness"]
    B --> C["Peer and subject-matter-expert review"]
    C --> D["Publish versioned docs"]
    D --> E["Use in incidents, onboarding, integration"]
    E --> F["Feedback, drills, incident replay"]
    F --> G{"Stale or wrong?"}
    G -- "Yes" --> A
    G -- "No" --> E
```

#### Repository Layout

```text
docs/
  onboarding/
    index.md
    environment.md
    safety-and-lab-access.md
  integrator/
    index.md
    safety.md
    installation.md
    interfaces/
      openapi.yaml        # source of truth for the REST reference
      messages/           # .msg/.srv/.action or .proto sources
    commissioning.md
    error-codes.yaml      # source of truth for the error-code catalog
runbooks/
  navigation/RB-NAV-012.md
  safety/RB-SAFE-001.md
tools/
  check_staleness.py
  gen_error_table.py
.github/
  workflows/docs.yml
  CODEOWNERS
```

#### CI Checks

```yaml
name: docs
on:
  pull_request:
    paths: ["docs/**", "runbooks/**"]
  schedule:
    - cron: "0 6 * * 1"   # weekly staleness sweep

jobs:
  checks:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: DavidAnson/markdownlint-cli2-action@v16
        with:
          globs: "docs/**/*.md,runbooks/**/*.md"
      - uses: lycheeverse/lychee-action@v1
        with:
          args: --no-progress "docs/**/*.md" "runbooks/**/*.md"
      - run: pip install pyyaml
      - run: python tools/check_staleness.py --root runbooks --max-age-days 180
```

Pin action versions to ones you have validated. The specific versions above are examples.

```python
#!/usr/bin/env python3
"""Fail if any runbook's `last_reviewed` front-matter date is too old."""
import argparse
import datetime as dt
import pathlib
import sys

import yaml


def front_matter(text: str) -> dict:
    if not text.startswith("---"):
        return {}
    _, fm, _ = text.split("---", 2)
    return yaml.safe_load(fm) or {}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default="runbooks")
    ap.add_argument("--max-age-days", type=int, default=180)
    args = ap.parse_args()

    today = dt.date.today()
    stale = []
    for path in pathlib.Path(args.root).rglob("*.md"):
        meta = front_matter(path.read_text(encoding="utf-8"))
        reviewed = meta.get("last_reviewed")
        if not isinstance(reviewed, dt.date):  # YAML parses ISO dates to date
            stale.append((path, "missing or invalid last_reviewed"))
            continue
        age = (today - reviewed).days
        if age > args.max_age_days:
            stale.append((path, f"{age} days since review"))

    for path, why in stale:
        print(f"STALE: {path}: {why}")
    return 1 if stale else 0


if __name__ == "__main__":
    sys.exit(main())
```

Other useful automation includes:

- Generating the error-code table and API reference from machine-readable sources
- Compiling or executing code samples in documentation
- Vale or similar prose linters for terminology and style
- Checking that each paging alert has a live `runbook_url`
- Building a versioned site per release (for example, with MkDocs, Sphinx, Docusaurus, or Antora) and a PDF export for customers who require offline or controlled copies

#### Definition of Done

Add documentation gates to the team's Definition of Done. A change that alters behavior, parameters, fault codes, or interfaces cannot merge without updating the affected runbook, onboarding step, or integrator manual page. A pull-request template with checkboxes makes this routine.

---

### Writing Standards

- **Use imperative voice and one action per step:** "Run `make doctor`," not "You might want to check the environment."
- **State expected results for every command,** including what a failure looks like.
- **Put warnings before the step,** not after.
- **Use exact identifiers:** real alert names, topic names, parameter names, and fault codes, copy-pasteable and in code formatting.
- **Always give units and ranges:** "0.10 m," not "small"; "within 30 s," not "quickly."
- **Define terms once in a glossary** and use them consistently. Avoid synonyms for the same concept.
- **Make steps skimmable and safe to resume:** number the steps, keep them independent where possible, and make destructive steps stand out.
- **Write for the 3 a.m. reader:** short sentences, no assumed context, no reliance on memory or on reading a long explanation first.
- **Explain "why" separately,** in an explanation page linked from the procedure.
- **Avoid time-relative language** such as "recently" or "the new firmware." Use versions and dates.

---

### Common Pitfalls

- **Stale documentation that looks authoritative,** which is worse than none. Mitigate with ownership, review dates, and CI sweeps.
- **Runbooks that say "investigate"** rather than giving concrete checks. Investigation is the responder's job, so the runbook should give it structure.
- **Hidden safety assumptions:** a recovery script that moves the robot without a clear-area check.
- **Copy-paste drift:** the same parameter table in three places, edited in one.
- **Undocumented implicit behavior:** message ordering, retry semantics, default values, and timing that integrators discover the hard way.
- **Onboarding guides that only work for the author,** because of undocumented local state.
- **Untested procedures:** the first time anyone runs the steps is during an incident.
- **Documentation as a final phase:** writing manuals at the end of the project, after knowledge has decayed.
- **Overlong runbooks:** a document that requires reading a chapter before acting. Split diagnosis from explanation.
- **Ignoring versions:** one manual for all firmware releases, with no applicability markers.

**Key Points**

- Runbooks, onboarding guides, and integrator manuals serve different readers under different pressures. Design each for its reader's context, not for the author's convenience.
- Runbooks must be trigger-linked, step-by-step, safety-gated, and verified with expected outputs, rollback, and escalation paths.
- Onboarding guides should deliver an end-to-end success on day one via a reproducible environment and a verification command, then progress through safety training, supervised hardware access, and operational shadowing.
- Integrator manuals are normative and often safety-relevant. They must specify interfaces, timing, electrical details, state machines, error codes, and acceptance tests precisely, with explicit versions and units.
- Treat documentation as code: single-source facts, generate references from schemas, lint and test in CI, assign owners, and make doc updates part of the Definition of Done.
- Validate documentation the way you validate software: drills, incident replay, fresh-machine onboarding tests, and FAT/SAT for commissioning procedures.
- Measure documentation with MTTR, runbook coverage, time-to-milestone for new hires, and integration/commissioning defect rates.

**Conclusion**

In robotics and automation, documentation is part of the system's safety and reliability design. A runbook shortens outages and prevents unsafe improvisation, an onboarding guide turns new engineers into safe contributors quickly, and an integrator manual makes third-party deployments repeatable and defensible. All three succeed when they are written for a specific reader and action, backed by shared sources of truth, and maintained with the same discipline as code. Their value shows up when they are used under real conditions, so test them there.

**Related Topics**

- Diátaxis documentation framework (tutorials, how-to guides, reference, explanation)
- Architecture Decision Records (ADRs) and design documentation
- Incident management, on-call practices, and blameless postmortems
- Service Level Objectives (SLOs) and alert design for fleets
- Docs-as-code toolchains (MkDocs, Sphinx, Docusaurus, Antora, Backstage TechDocs)
- API documentation generation (OpenAPI, Protocol Buffers, `rosdoc2`, Doxygen)
- Interoperability standards for AMRs/AGVs (VDA 5050, MassRobotics interoperability standard, OPC UA Robotics companion specification)
- Functional safety documentation (ISO 13849, IEC 61508, safety cases)
- Factory and Site Acceptance Testing (FAT/SAT) procedures
- Simulation-based and hardware-in-the-loop test environments for drills
- Dev containers and reproducible robotics development environments
- Release notes, changelogs, and deprecation policies
- Controlled document management and traceability in regulated industries
## Field Testing Methodology


### Overview

**Field testing** evaluates a robotic or automation system in its real operating environment, with real terrain, weather, lighting, radio conditions, payloads, people, and operators. It complements simulation and laboratory testing, which are repeatable but necessarily simplified. Field tests reveal what models and benches miss: sensor degradation in rain or glare, wheel slip on wet grass, GNSS multipath near buildings, wireless dropouts, thermal soak, vibration-induced connector faults, and operator behavior that no requirement anticipated.

A **methodology** turns field testing from ad hoc "drive it around and see" sessions into a disciplined activity with defined objectives, controlled risk, structured data capture, and decisions traceable to evidence.

**Key Points**

- Field tests are **expensive, slow, and uncontrolled**, so use them to answer questions that cheaper levels cannot.
- Every test needs an **objective, a hypothesis or acceptance criterion, a safety plan, and a data plan** before the system leaves the workshop.
- **Safety comes first**: independent emergency stops, geofencing, trained safety personnel, and defined abort criteria.
- Record **the environment and the configuration** alongside results. Without them, results cannot be interpreted or reproduced.
- Treat field data as an asset: log everything, version it, and feed failures back into simulation and regression suites.
- Separate **exploratory** testing (find unknown problems) from **verification** testing (demonstrate requirements with statistical confidence).

### Role in the Test Pyramid

| Level | Environment | Strength | Limitation |
| --- | --- | --- | --- |
| Unit / SIL | Host PC | Fast, deterministic | No physical effects |
| HIL / bench | Lab with simulated plant | Timing, fault injection | Model fidelity limits |
| Test track / controlled site | Instrumented, restricted area | Repeatable physical scenarios | Limited variety |
| **Field / operational site** | Real environment | Realism, unknown unknowns | Low repeatability, high cost, safety exposure |
| Pilot deployment / fleet | Customer sites | Real usage, long durations | Limited control, support burden |

Run field tests after the system passes lower levels. [Inference] Field time is typically the scarcest and most expensive test resource, so using it to find defects that a bench could have found is usually a waste.

### Field Test Lifecycle

```mermaid
flowchart TD
    A["Define objectives and acceptance criteria"] --> B["Risk assessment and safety plan"]
    B --> C["Test plan: scenarios, sites, roles, data plan"]
    C --> D["Pre-field readiness review"]
    D -->|not ready| C
    D -->|ready| E["Site preparation and pre-test checks"]
    E --> F["Execute test runs with live monitoring"]
    F --> G{"Abort criteria hit?"}
    G -->|yes| H["Safe stop and incident log"]
    G -->|no| I["Capture data and observations"]
    H --> J["Debrief"]
    I --> J
    J --> K["Analyze data and classify findings"]
    K --> L["Fix, update models and regression tests"]
    L --> M["Retest and update test plan"]
    M --> A
```

### Planning

#### Objectives and Questions

Write each test objective as a question that evidence can answer:

- **Verification:** "Does the mobile base stop within 1.5 m from 1.5 m/s on wet asphalt in 95% of trials?"
- **Validation:** "Can a trained operator complete the inspection route in one battery charge?"
- **Characterization:** "How does localization error vary with distance from the nearest building?"
- **Exploration:** "What failure modes appear during unscripted operation over three days?"

Each objective maps to requirement IDs where possible, to a **pass/fail criterion** (verification) or a **measured quantity with a reporting format** (characterization), and to an **expected duration or sample size**.

#### Operational Design Domain

Define the **Operational Design Domain (ODD)**: the explicit set of conditions within which the system is designed to operate (terrain types, slopes, weather limits, lighting ranges, speeds, payloads, presence of people, network availability). The ODD determines which conditions the field campaign must cover and which are out of scope, and it provides the language for stating limits in the safety case.

#### Scenario Design

Build scenarios from a structured **coverage matrix** across ODD dimensions. A full factorial design grows quickly, so choose combinations deliberately.

| Dimension | Example levels |
| --- | --- |
| Surface | Asphalt, gravel, grass, wet concrete |
| Lighting | Day, dusk, night, low sun angle |
| Weather | Dry, light rain, high wind |
| Payload | None, nominal, maximum |
| Dynamic actors | None, pedestrian crossing, other vehicle |
| Connectivity | Full, degraded, lost |

For $k$ dimensions with $n_i$ levels each, the full factorial has $\prod_{i=1}^{k} n_i$ combinations. Six dimensions with four levels each gives $4^6 = 4096$, which is impractical in the field. Practical approaches include:

- **Risk-based selection:** Prioritize combinations by hazard severity and likelihood.
- **Pairwise (all-pairs) coverage:** Ensure every pair of levels appears at least once, which grows far more slowly than the full factorial. This rests on the assumption that most defects are triggered by one or two factors, an assumption that should be treated as unverified for any particular system.
- **Boundary and edge cases:** Include the extremes of each ODD dimension and the transitions between them (indoor to outdoor, shade to sun).
- **Replay of past failures:** Reproduce conditions from earlier field incidents.

#### Roles and Staffing

| Role | Responsibility |
| --- | --- |
| Test lead | Owns the plan, go/no-go decisions, and abort authority |
| Safety officer | Enforces the safety plan, controls access to the test area |
| Safety operator / spotter | Holds the independent e-stop and a direct line of sight to the system |
| System operator | Runs the system via the operator interface |
| Data lead | Verifies logging, tags runs, and secures data |
| Observer / scribe | Records qualitative observations and timestamps |

Keep the **safety operator separate from the person operating the software**, so the person watching the robot is not distracted by a screen.

### Safety and Risk Management

Risk assessment must precede any field activity. Typical elements:

- **Hazard identification:** Collisions, entrapment, crushing, tip-over, battery fire, unexpected motion on startup, loss of communication, and uncontrolled behavior after a software fault.
- **Risk estimation:** Rate severity and likelihood, then define controls until residual risk is acceptable. Applicable standards and regulatory requirements depend on the machine type and jurisdiction, so consult those relevant to the specific system.
- **Layered controls**, ordered by effectiveness:
  1. **Eliminate or reduce** the hazard (limit speed, payload, and force during early tests).
  2. **Engineering controls:** Hardware e-stop independent of software, wireless e-stop with a verified link-loss stop, bumpers, speed and separation limits, geofence with a hard-stop boundary.
  3. **Administrative controls:** Exclusion zones, signage, briefings, checklists, and permits.
  4. **Personal protective equipment** where applicable.

**Test envelope expansion.** Start in a conservative envelope and widen it only after the previous stage passes:

| Stage | Example envelope |
| --- | --- |
| 1 | Low speed, empty payload, cleared area, tethered or remote e-stop in hand |
| 2 | Nominal speed, nominal payload, cleared area |
| 3 | Full ODD, including edge conditions, cleared area |
| 4 | Operation near people or other equipment under controlled conditions |
| 5 | Extended unsupervised or semi-supervised operation |

**Abort criteria** must be written before the test, for example:

- Any contact with a person or unplanned object
- Loss of localization or communication beyond a defined duration
- Any controller behavior not matching the plan, such as unexpected acceleration or oscillation
- Battery temperature or state of charge outside limits
- Weather or site conditions leaving the ODD

**Verify the e-stop at the start of every session**, including the wireless link-loss behavior, and record the result.

### Pre-Field Readiness

A **readiness review** gates departure. Passing lower levels is a prerequisite.

**Pre-departure checklist (example)**

- [ ] Firmware and software build identified and tagged; the same artifacts will run in the field
- [ ] Lower-level test suites (SIL, HIL, bench) passed for this build
- [ ] Test plan, risk assessment, and abort criteria approved
- [ ] Site permissions obtained; local rules and weather forecast reviewed
- [ ] Batteries charged, spares and charger packed, with a power budget for the planned duration
- [ ] Spare parts and tools for common failures (connectors, fuses, wheels, sensor mounts)
- [ ] Data logging verified end-to-end on the bench, with storage capacity sufficient for the planned duration
- [ ] Communication equipment (radios, network, base station) tested
- [ ] First-aid kit, fire extinguisher suited to the battery chemistry, and emergency contacts
- [ ] Roles assigned and briefing scheduled

### On-Site Execution

#### Site Setup and Pre-Test Checks

1. **Survey the site:** Identify hazards, boundaries, and personnel access points. Mark exclusion zones.
2. **Record environmental conditions:** Temperature, humidity, wind, precipitation, surface condition, sun angle, and time.
3. **Run the system health check:** Sensor sanity, actuator range checks, calibration verification, battery state, time synchronization, and logger functionality.
4. **Perform the safety checks:** E-stop trigger test, geofence test, communication-loss test.
5. **Hold the briefing:** Review the plan, roles, abort criteria, and communication protocol.

#### Running Tests

- Follow the **scripted scenario**, and annotate deviations with timestamps.
- Use a **run identifier** for every trial and read it aloud at start and end so that audio, video, and logs can be aligned.
- Change **one variable at a time** when characterizing, so effects are attributable.
- Keep **repetitions** where statistics matter, and randomize the order of conditions when feasible so drift (battery, temperature, daylight) does not align with one condition.
- Do **not tune parameters mid-campaign** without recording the change, because results before and after are not directly comparable.
- Pause and rerun a **baseline scenario** periodically to detect system or environmental drift.

#### Live Monitoring

Provide the test team with a telemetry view: position, speed, battery, estimator health, fault flags, and communication quality. Alert on abort-criteria thresholds. A designated person watches the data while another watches the system.

### Instrumentation and Data Capture

**Capture more than you think you need.** A failure may only become interpretable weeks later, and the field session cannot be repeated cheaply.

| Data class | Examples |
| --- | --- |
| System logs | Timestamped state machine transitions, errors, parameter values |
| Raw sensor data | LiDAR, camera, IMU, wheel odometry, GNSS observations |
| Control and estimator signals | Setpoints, commands, state estimates, covariance |
| Reference ground truth | RTK-GNSS, total station, motion capture, surveyed markers |
| Environment | Weather station, surface condition notes |
| Video and audio | External cameras, operator audio notes |
| Human observations | Notes, incident reports, operator feedback |
| Configuration | Software versions, parameter files, calibration files, hardware serial numbers |

**Practices**

- **Time synchronization:** Use a common clock (GNSS time, PTP, or NTP at minimum) across computers and loggers so data streams can be aligned. Measure and record residual offsets.
- **Ground truth:** Where accuracy is evaluated, use a reference system substantially more accurate than the system under test. A rule of thumb [Inference] is a reference at least several times more accurate than the quantity being verified.
- **Logging format:** Use a replayable format. In ROS 2, rosbag2 records topics for replay, but check QoS compatibility, storage format, and compression settings for your distribution and workload.
- **Storage and bandwidth budgeting:** Estimate data rate and size before the trip:

$$S = R \cdot T \cdot N_{runs}$$

where $R$ is the aggregate data rate, $T$ is the run duration, and $N_{runs}$ is the number of runs. For example, $R = 200\ \text{MB/s}$ and a 30-minute run ($T = 1800\ \text{s}$) gives $S = 360\ \text{GB}$ per run. Add margin for overhead and failed runs.

- **Integrity:** Checksum files after offload, keep two copies before clearing the vehicle, and log which runs are valid, invalid, or aborted.
- **Metadata:** Attach site, date, build ID, parameter set, operator, conditions, and run purpose to every dataset. Untagged data is difficult to reuse.

**Example**

A minimal run-metadata record, written automatically at the start of each run:

```python
import json
import socket
import subprocess
import time
import uuid
from pathlib import Path


def git_hash() -> str:
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "--short", "HEAD"], text=True
        ).strip()
    except Exception:
        return "unknown"


def start_run(scenario_id: str, operator: str, site: str, conditions: dict,
              out_dir: str = "field_runs") -> Path:
    run_id = f"{time.strftime('%Y%m%d-%H%M%S')}-{uuid.uuid4().hex[:6]}"
    run_dir = Path(out_dir) / run_id
    run_dir.mkdir(parents=True, exist_ok=True)

    metadata = {
        "run_id": run_id,
        "scenario_id": scenario_id,
        "operator": operator,
        "site": site,
        "host": socket.gethostname(),
        "software_version": git_hash(),
        "start_time_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "conditions": conditions,       # e.g. {"temp_c": 14, "surface": "wet", "wind": "light"}
        "status": "in_progress",         # updated to completed / aborted / invalid at the end
        "notes": [],
    }
    (run_dir / "metadata.json").write_text(json.dumps(metadata, indent=2))
    return run_dir
```

### Experimental Design and Statistical Confidence

Field results are noisy. A single successful run demonstrates little.

**Demonstrating a success rate.** If $n$ independent trials produce zero failures, an approximate one-sided 95% upper confidence bound on the failure probability is:

$$p_{upper} \approx \frac{3}{n}$$

To claim a failure probability below $p$ with about 95% confidence after zero failures, the required number of trials is approximately:

$$n \approx \frac{3}{p}$$

Demonstrating failure below 1% requires roughly 300 clean trials; below 0.1% requires roughly 3000. These figures assume independent, identically distributed trials, which field conditions often violate (for example, consecutive runs share weather and battery state). Treat them as lower bounds on effort.

For $k$ failures in $n$ trials, use an exact binomial interval (Clopper-Pearson) or a Wilson interval instead of reporting $k/n$ alone.

**Wilson score interval** for observed proportion $\hat{p}=k/n$ with $z = 1.96$ for about 95% confidence:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

**Rate-based metrics for long-duration tests.** For reliability, report events per unit exposure, such as interventions per operating hour or per kilometer. Under a constant-rate (Poisson) assumption, with $f$ failures in exposure $T$, the point estimate is:

$$\hat{\lambda} = \frac{f}{T}$$

and the mean time between failures is $\widehat{MTBF} = T/f$. The constant-rate assumption often fails for new systems, where infant-mortality and wear-out regions exist, so state it explicitly.

**Accuracy and repeatability.** For error samples $e_i$ relative to ground truth:

$$\text{RMSE} = \sqrt{\frac{1}{n}\sum_{i=1}^{n} e_i^2}$$

Report the mean, standard deviation, RMSE, and high percentiles (such as the 95th and 99th) of error, because the tail often matters more than the mean for safety.

**Experimental hygiene**

- **Randomize** condition order and **block** by day or site where possible to separate effects from drift.
- **Define pass/fail before looking at data.**
- **Pre-register analysis** for acceptance campaigns: metrics, exclusions, and handling of invalid runs.
- **Report exclusions** (invalid or aborted runs) and their reasons. Silently dropping inconvenient runs invalidates the statistics.

### Test Types in the Field

| Test type | Purpose | Example (mobile manipulator) |
| --- | --- | --- |
| Smoke / sanity | Confirm the system functions at the site | Boot, localize, drive 10 m, stop |
| Functional | Verify features under real conditions | Navigate a route, pick and place an item |
| Performance | Measure accuracy, speed, throughput | Pick success rate, cycle time, localization RMSE |
| Robustness / stress | Probe limits and degradation | Wet surface, partial sensor occlusion, low battery |
| Fault and recovery | Check behavior after faults | Comms loss, sensor unplug, e-stop and restart |
| Endurance / soak | Find time-dependent failures | Continuous multi-hour or multi-day operation |
| Human-interaction | Verify behavior around people and usability | Pedestrian crossing, operator workflow trial |
| Regression | Confirm fixes did not break other behavior | Replay of scenarios that previously failed |
| Acceptance | Demonstrate requirements to a stakeholder | Witnessed trial against agreed criteria |

**Fault injection in the field.** Controlled field fault injection (pulling a sensor connector, disabling the radio, covering a camera) checks real-world detection and recovery. Do it only under the safety plan with the system in a conservative envelope.

### Failure Handling and Triage

Each anomaly gets a record the same day, while memory and data are fresh.

**Incident record fields**

- Run ID, timestamp, and software version
- What was expected, what happened, and what the operator did
- Conditions at the time
- Links to logs, video, and screenshots
- Severity and whether safety was affected
- Preliminary hypothesis (clearly marked as a hypothesis)

**Classification** helps the team decide what to do next:

| Category | Meaning | Typical action |
| --- | --- | --- |
| Product defect | The system violated a requirement | Fix, add a regression test, retest |
| Requirement gap | The system behaved as specified, but the specification was inadequate | Revise the requirement, then re-derive tests |
| Environmental / ODD exceedance | Conditions were outside the declared domain | Document, decide whether to extend the ODD |
| Test infrastructure issue | Logger, ground truth, or comms failed | Fix the infrastructure and rerun, since the result is inconclusive |
| Operator or procedure error | Process not followed | Improve procedures, training, or the interface |
| Unreproducible | No cause found | Keep monitoring with more logging, and do not close silently |

**Root cause analysis.** Use structured methods such as timeline reconstruction and "five whys", and check hypotheses against logs. Replaying recorded sensor data through the software offline often reproduces a field failure deterministically, though non-deterministic scheduling and timing effects may prevent exact reproduction.

### Closing the Loop

Field testing earns its cost when findings improve the lower test levels.

1. **Convert field failures into regression tests:** Replay logged data in SIL, build a simulation scenario from the conditions, or add a bench fault-injection case.
2. **Update models:** Recalibrate simulation parameters (friction, sensor noise, latency) with measured field values to improve fidelity.
3. **Update the ODD and requirements** with what was learned.
4. **Update checklists and procedures** where the process contributed to the problem.
5. **Retest the fix in the field** if the failure was environment-dependent, since a simulation pass may not reflect the real condition.

### Metrics and Reporting

| Metric | Definition | Use |
| --- | --- | --- |
| Success rate | Successful runs / valid runs, with confidence interval | Task effectiveness |
| Interventions per hour or km | Operator takeovers or manual resets per exposure | Autonomy and reliability |
| MTBF / MTBI | Exposure per failure or per intervention | Reliability trend |
| Mean time to recover | Time from fault to normal operation | Resilience |
| Localization / tracking error (RMSE, P95) | Error against ground truth | Accuracy |
| Availability | Uptime / (uptime + downtime) | Operational readiness |
| Defect discovery rate | New defects found per field hour | Test campaign value and maturity |
| Test coverage of ODD matrix | Covered cells / planned cells | Campaign completeness |

**Test report contents**

- Objectives, scope, and the build tested
- Site, dates, conditions, and ODD coverage achieved versus planned
- Results against each criterion with confidence intervals
- Deviations, aborted and invalid runs, and their reasons
- Incident summary and classification
- Open issues, residual risks, and recommendations
- Data location and access

### Special Considerations

- **Weather and seasons:** Plan for seasonal variation. A system validated in summer has not been validated for winter. [Inference] Conditions at the edges of the ODD usually produce a disproportionate share of failures.
- **Regulatory and site permissions:** Outdoor and public-area operation often requires permits, insurance, and notification. Requirements vary by country, locality, and application, so confirm them in advance.
- **Cybersecurity and connectivity:** Field networks may be untrusted. Use authenticated links and avoid exposing control interfaces publicly.
- **Privacy and data protection:** Cameras and microphones may capture people. Follow applicable data-protection rules, and minimize and secure personal data.
- **Battery and thermal management:** Plan charging logistics, monitor cell temperatures, and store and transport batteries per their safety guidance.
- **Remote and harsh sites:** Plan satellite or offline communications, spare capacity, and rescue procedures.
- **Human factors:** Fatigue degrades operator and safety-observer performance. Limit session length and rotate roles.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Field used to find bench-level bugs | Wasted time and money | Gate departure on lower-level test passes |
| No written abort criteria | Unsafe or indecisive responses | Define and brief them before testing |
| Single operator watching screen and robot | Missed hazards | Separate safety operator with e-stop |
| Changing software mid-campaign without records | Results not comparable | Freeze the build, log every change |
| Untagged or lost data | Findings cannot be analyzed or reproduced | Automatic run metadata, checksums, duplicate copies |
| Unsynchronized clocks | Streams cannot be aligned | Common time source, recorded offsets |
| Too few trials | Overconfident claims | Compute required sample size, report intervals |
| Silently dropping failed runs | Biased success statistics | Predefined exclusion rules, report all exclusions |
| Only sunny-day testing | Failure in real conditions | Coverage matrix across ODD dimensions |
| Ignoring "unreproducible" failures | Latent defects remain | Track, add logging, revisit |
| No ground truth | Accuracy claims unverified | Use a reference system, record its uncertainty |
| Fatigue and long days | Mistakes and accidents | Session limits and role rotation |

**Conclusion**

Field testing methodology makes real-world evaluation systematic: scope the ODD, plan scenarios that cover it deliberately, control risk through layered safety measures and staged envelope expansion, capture synchronized and well-labeled data with trustworthy ground truth, and analyze results with statistics that respect small sample sizes and dependence between runs. The value of each trip is realized only when findings flow back into requirements, simulation models, and automated regression suites.

**Related Topics**

- Operational Design Domain definition and scenario coverage
- Hazard analysis and risk assessment for robotic systems
- Ground truth systems (RTK-GNSS, motion capture, total stations)
- Data logging and replay with rosbag2
- Statistical methods for reliability and success-rate estimation
- Combinatorial and pairwise test design
- Simulation-based replay of field failures
- Safety standards and safety cases for autonomous machines
- Pilot deployments, fleet monitoring, and remote diagnostics
- Incident management and root cause analysis
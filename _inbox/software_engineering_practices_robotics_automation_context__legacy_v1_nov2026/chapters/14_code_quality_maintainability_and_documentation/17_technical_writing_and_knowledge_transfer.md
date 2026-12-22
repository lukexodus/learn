## Technical Writing and Knowledge Transfer


### Overview

**Technical writing** is the practice of producing precise, usable written communication about technical systems for a defined audience and purpose. **Knowledge transfer** is the broader set of practices (written, spoken, and hands-on) that move what one person or team knows to another person or team, so the organization does not depend on individuals' memory.

In robotics and automation the two are tightly coupled. A robot system spans mechanical, electrical, firmware, middleware, perception, planning, cloud, and safety domains. Each domain accumulates knowledge that is hard to rediscover: why a gain was tuned to a particular value, why a connector was rotated 180°, which calibration must be redone after a sensor swap, why a timeout is 250 ms rather than 100 ms. When that knowledge lives only in one engineer's head, staff turnover, vacation, or shift changes turn it into an operational and safety risk.

**Why it matters in robotics and automation**

- **Safety:** ambiguous instructions near moving machinery can injure people. Warnings, preconditions, and interlock behavior must be unambiguous.
- **Physical and digital coupling:** the answer to "why does it behave this way?" may be in a wiring harness, a firmware quirk, or a site layout, not in the repository.
- **Long lifecycles:** robots and cells often run for many years, much longer than the team that built them.
- **Distributed teams and sites:** field technicians, integrators, and remote engineers cannot walk over and ask the author.
- **Reproducibility:** experiments, calibrations, and datasets must be documented well enough to be repeated and audited.
- **Regulatory and contractual expectations:** machinery and safety standards expect instructions for use and technical files. Requirements differ by jurisdiction and product, so verify the obligations that apply to yours [Unverified for any specific product].

---

### The Documentation Landscape

#### Audience and Purpose Analysis

Every document starts with two questions: **who reads this, and what should they be able to do afterward?** A document without a clear reader and a clear outcome tends to be written for the author.

| Audience | Typical Need | Prior Knowledge | Best Form |
| --- | --- | --- | --- |
| New engineer | Learn the system, become productive | Software skills, little domain context | Tutorials, architecture overviews, glossary |
| Peer developer | Modify or extend a module | Deep coding knowledge, limited module knowledge | Design docs, API reference, code comments |
| On-call responder | Restore service quickly | System familiarity, stressed | Terse procedures with expected outputs |
| Field technician | Service hardware safely | Mechanical/electrical skill, limited software | Illustrated step-by-step guides with warnings |
| Integrator/customer | Install and connect the product | Domain expertise in their own stack | Reference manuals, interface specifications |
| Safety assessor/auditor | Verify claims and traceability | Standards knowledge | Structured, traceable, versioned documents |
| Future maintainer | Understand why decisions were made | Unknown | Decision records, rationale, history |
| Management/stakeholders | Decide and prioritize | Limited technical depth | Summaries, risk statements, options |

#### Document Types and the Diátaxis Framework

The **Diátaxis** framework divides documentation into four modes based on what the reader needs:

- **Tutorials** are learning-oriented. They guide a beginner through a complete, successful experience.
- **How-to guides** are goal-oriented. They give steps to solve a specific problem.
- **Reference** is information-oriented. It provides accurate, complete, neutral facts (parameters, APIs, error codes).
- **Explanation** is understanding-oriented. It provides context, rationale, and trade-offs.

Mixing modes is the most common cause of confusing documents. A reference table that pauses for a long rationale becomes hard to scan, and a how-to that includes a design essay becomes hard to follow under pressure.

| Mode | Robotics Example |
| --- | --- |
| Tutorial | "Drive a simulated robot 1 m and verify the pose" |
| How-to | "Recalibrate the camera-to-base extrinsics after a sensor swap" |
| Reference | Parameter tables, message definitions, fault-code catalog, pin-outs |
| Explanation | "Why the planner uses a costmap layer for dynamic obstacles" |

---

### The Writing Process

Treat writing like engineering work: plan, draft, review, test, publish, and maintain.

```mermaid
flowchart TD
    A["Define audience and outcome"] --> B["Choose document type: tutorial, how-to, reference, explanation"]
    B --> C["Gather facts from source of truth: code, schemas, hardware, SMEs"]
    C --> D["Outline: headings, order, diagrams needed"]
    D --> E["Draft: purpose first, details after"]
    E --> F["Self-edit: cut, clarify, verify commands and values"]
    F --> G["Peer and SME review"]
    G --> H["Usability test: someone unfamiliar follows it"]
    H --> I{"Reader succeeded?"}
    I -- "No" --> E
    I -- "Yes" --> J["Publish versioned, with owner and review date"]
    J --> K["Maintain: update on change, sweep for staleness"]
    K --> C
```

**Key practices in the process**

1. **Write the outcome sentence first.** "After this guide, the reader can replace a drive motor and confirm encoder alignment."
2. **Draw from sources of truth,** not from memory. Copy commands from terminals that actually ran them, and generate tables from schemas.
3. **Draft fast, edit hard.** Separate creating from cutting.
4. **Test with a real reader.** A five-minute "follow it literally" session exposes missing steps that reading never will.
5. **Attach ownership and dates.** A document with no owner decays.

---

### Structure and Information Design

#### Inverted Pyramid and Progressive Disclosure

Put the most important information first: what this is, who it is for, and what to do. Follow with details, edge cases, and background. Readers of technical documents scan for the piece they need, so a predictable structure lets them find it quickly.

- A **summary or purpose statement** goes in the first two or three lines.
- **Prerequisites** appear before steps, not in the middle of them.
- **Headings** describe content ("Replace the drive motor"), not vague topics ("Motors").
- **Lists** work for sequences and parallel items, **tables** for comparisons and reference data, and **prose** for reasoning.
- **Links** carry background and rationale, so procedures stay short.

#### Recommended Section Patterns

| Document | Suggested Skeleton |
| --- | --- |
| README | Purpose, quick start, prerequisites, build/test, structure, contact/owner |
| How-to guide | Goal, prerequisites, safety notice, numbered steps with expected results, verification, troubleshooting |
| Reference page | Overview, entries in a consistent schema (name, type, unit, range, default, effect), examples |
| Design document | Context, goals/non-goals, options, decision, risks, testing, rollout, open questions |
| Postmortem | Summary, impact, timeline, root cause, contributing factors, what went well, action items |

---

### Style Rules for Technical Prose

#### Core Principles

- **Prefer short, concrete sentences.** One idea per sentence.
- **Use active voice and imperative mood for procedures:** "Disconnect the battery," not "The battery should be disconnected."
- **One action per step.** If a step contains "and then," split it.
- **Use consistent terminology.** Pick one term per concept and keep it. Do not alternate "AMR," "robot," "vehicle," and "unit" for the same thing unless the glossary defines them as distinct.
- **Define acronyms at first use** and keep a glossary.
- **Put conditions before actions:** "If the lidar rate is below 8 Hz, restart the driver."
- **Avoid vague quantifiers:** replace "quickly," "small," "high," and "soon" with numbers and units.
- **Avoid time-relative language** such as "recently" or "the new firmware." Use versions and dates.
- **Prefer parallel structure** in lists and headings.
- **Use plain words** where they do the job: "use" instead of "utilize," "start" instead of "initiate."
- **Keep instructions and commentary separate.** State an instruction, then optionally a short note.

#### Requirement Keywords

For specifications and integrator-facing contracts, use the requirement keywords from **RFC 2119** (as clarified by RFC 8174) consistently, in capitals:

| Keyword | Meaning |
| --- | --- |
| MUST / MUST NOT | Absolute requirement or prohibition |
| SHOULD / SHOULD NOT | Recommended, with valid reasons to deviate |
| MAY | Optional |

State at the top of the document that these keywords are used with this meaning. Do not use them casually elsewhere.

#### Simplified and Controlled Language

Some industries use controlled languages to reduce ambiguity for multilingual and non-native readers. **ASD-STE100 Simplified Technical English** is a controlled vocabulary and rule set originating in aerospace maintenance documentation. Even without adopting a formal standard, its ideas transfer well: limit sentence length, use one meaning per word, and avoid idioms. Idioms and metaphors translate poorly and confuse readers in global deployments.

#### Before and After

**Example**

Illustrative rewrite of a vague procedure fragment. Topic names, service names, and thresholds are placeholders.

Before:

```text
The robot might sometimes have issues with the lidar, so you should probably
check it and restart things if needed. It should come back after a bit.
```

After:

```text
1. Check the lidar publish rate:
       ros2 topic hz /scan
   Expected: about 10 Hz.
2. If the rate is below 8 Hz for more than 5 s, restart the driver:
       sudo systemctl restart lidar-driver
3. Wait 10 s and repeat step 1.
   Expected: the rate returns to about 10 Hz.
   If it does not, escalate to the perception on-call.
```

The revision names the observable, the threshold, the action, the expected result, and the escalation path. Actual command names and service names vary by system.

#### Numbers, Units, and Precision

- Always attach **units**, and use SI units unless the domain demands otherwise. State the convention if you use non-SI units.
- Specify **frames and conventions** for robotics quantities: coordinate frame, axis direction, rotation representation (quaternion order, Euler convention), sign of angles, and whether a value is absolute or relative.
- Give **ranges, tolerances, and defaults**, not just nominal values.
- Show **worked calculations** for derived numbers.

A worked example of a derived quantity that integrators must get right is the worst-case stopping distance for a mobile robot:

$$d_{\text{stop}} = v \, t_{\text{latency}} + \frac{v^{2}}{2a}$$

where $v$ is speed in m/s, $t_{\text{latency}}$ is the total sensing-to-braking delay in seconds, and $a$ is the guaranteed deceleration in m/s². For $v = 1.5$ m/s, $t_{\text{latency}} = 0.2$ s, and $a = 0.5$ m/s²:

$$d_{\text{stop}} = 1.5 \times 0.2 + \frac{1.5^{2}}{2 \times 0.5} = 0.3 + 2.25 = 2.55 \text{ m}$$

Documenting the formula, symbols, units, and an example lets readers verify their own configuration. Real safety distance calculations should follow the applicable standards and the product's certified safety analysis, not a simplified formula.

#### Readability Metrics (With Caution)

Automated readability scores can flag overly dense text. The Flesch Reading Ease score is:

$$\text{FRE} = 206.835 - 1.015 \, \frac{\text{words}}{\text{sentences}} - 84.6 \, \frac{\text{syllables}}{\text{words}}$$

Technical vocabulary (for example "odometry," "extrinsics") inflates syllable counts, so treat the score as a rough signal for sentence length and structure and not as a target to optimize.

---

### Visual Communication

Diagrams carry structure that prose describes badly: data flow, state, sequence, deployment, and spatial layout.

| Diagram Type | Use For | Robotics Example |
| --- | --- | --- |
| Block/component diagram | Architecture overview | Sensors, perception, planning, control, actuators |
| Sequence diagram | Interaction over time | Mission request through fleet manager to robot |
| State machine | Modes and transitions | Idle, Executing, Paused, Fault, E-stopped |
| Data-flow diagram | Message and topic routing | Publishers, subscribers, QoS |
| Deployment diagram | Where software runs | Robot compute, edge gateway, cloud |
| Wiring/pin-out diagram | Electrical connections | Safety circuit, power distribution |
| Coordinate-frame diagram | Spatial conventions | `map`, `odom`, `base_link`, `camera_link` |

**Diagram rules**

1. **One diagram, one message.** Split crowded diagrams.
2. **Label everything,** including arrows, with units or message names where relevant.
3. **Keep diagrams as text** (Mermaid, PlantUML, Graphviz, SVG) in version control so they diff and review like code.
4. **Add a caption and a legend** if notation is not obvious.
5. **Never rely on color alone,** so the diagram remains readable in print and for color-blind readers.
6. **State the abstraction level.** The C4 model (context, containers, components, code) is a widely used way to keep diagrams at consistent levels.

A minimal sequence diagram for a mission request:

```mermaid
sequenceDiagram
    participant C as Client
    participant F as Fleet Manager
    participant R as Robot
    C->>F: POST /v1/missions
    F-->>C: 201 Created (QUEUED)
    F->>R: assign_mission(m-000481)
    R-->>F: accepted
    R->>F: state=EXECUTING (heartbeat)
    R->>F: state=IDLE, mission_complete
    F-->>C: webhook: mission COMPLETED
```

---

### Writing Artifacts in the Engineering Workflow

#### Code-Level Documentation

Comments and docstrings should explain **why** and **contract**, not restate the code. The code shows what it does; the comment should capture intent, units, assumptions, and hazards.

**Example**

```python
def stopping_distance(speed_mps: float, decel_mps2: float, latency_s: float) -> float:
    """Return the worst-case stopping distance in meters.

    Model: distance covered during the latency period at constant speed,
    plus constant-deceleration braking distance:

        d = v * t_latency + v**2 / (2 * a)

    Args:
        speed_mps: Current speed in m/s. Must be >= 0.
        decel_mps2: Guaranteed deceleration in m/s^2. Must be > 0.
        latency_s: Sensing-to-brake-command delay in seconds. Must be >= 0.

    Returns:
        Stopping distance in meters.

    Raises:
        ValueError: If an argument is outside its valid range.

    Note:
        This is a simplified planning model. It does not replace the certified
        safety-function calculation for the product.
    """
    if speed_mps < 0 or latency_s < 0 or decel_mps2 <= 0:
        raise ValueError("speed and latency must be >= 0; deceleration must be > 0")
    return speed_mps * latency_s + speed_mps**2 / (2.0 * decel_mps2)


if __name__ == "__main__":
    print(f"{stopping_distance(1.5, 0.5, 0.2):.2f} m")
```

**Output**

```text
2.55 m
```

Comments are most valuable for non-obvious decisions:

```cpp
// The 250 ms timeout is intentionally longer than the 100 ms heartbeat period:
// the wireless bridge occasionally drops two consecutive packets during AP
// roaming, and a shorter timeout caused spurious safe-stops on the test floor.
// See ADR-0007 before changing this value.
constexpr auto kHeartbeatTimeout = std::chrono::milliseconds(250);
```

Rationale comments like this one prevent a future maintainer from "fixing" a value that was tuned deliberately. The values here are illustrative.

#### Parameter and Interface Documentation

Parameters are a major source of undocumented knowledge in robotics. Document each with type, unit, range, default, and effect, and put that description **in the code** so tools can surface it. In ROS 2 (Python), a parameter descriptor carries this metadata:

```python
from rcl_interfaces.msg import ParameterDescriptor, FloatingPointRange
import rclpy
from rclpy.node import Node


class SpeedLimiter(Node):
    def __init__(self):
        super().__init__("speed_limiter")
        descriptor = ParameterDescriptor(
            description=(
                "Maximum forward speed in m/s. Raising this increases stopping "
                "distance; re-validate protective field sizes after any change."
            ),
            floating_point_range=[FloatingPointRange(from_value=0.0, to_value=1.5, step=0.0)],
        )
        self.declare_parameter("max_linear_speed", 0.8, descriptor)


def main():
    rclpy.init()
    node = SpeedLimiter()
    rclpy.spin_once(node, timeout_sec=0.1)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Behavior of range enforcement and description display depends on the ROS 2 distribution and tooling. Generate the parameter reference table from these descriptors (or from YAML schemas) so documentation cannot drift from code.

#### READMEs

A README answers, in order: what is this, how do I run it, how do I test it, where do things live, and who owns it. A minimal skeleton:

```markdown
# lidar-filter

Removes self-hits and dust returns from 2D lidar scans before localization.

## Quick start
    make build && make test
    ros2 launch lidar_filter demo.launch.py

## Inputs and outputs
| Topic | Direction | Type | Notes |
|---|---|---|---|
| /scan_raw | in | sensor_msgs/LaserScan | ~10 Hz |
| /scan | out | sensor_msgs/LaserScan | filtered |

## Configuration
See `config/params.yaml`. Every parameter is documented inline.

## Owner
perception-team (#perception-support)
```

#### Commit Messages and Pull Requests

Commit history is a knowledge base. A useful commit message has a short imperative summary and a body that explains the reason for the change. The Conventional Commits format (`type(scope): summary`) is one common convention.

```text
fix(nav): reset pose covariance to 0.25 after global relocalization

A reset to 1.0 let the filter converge to a wrong corridor after a lidar
dropout in the long-aisle test map. A tighter initial covariance combined
with the existing rotation sweep converged correctly in all 20 replayed
bag files.

Refs: NAV-412
```

A pull-request template turns review into knowledge transfer:

```markdown
## What and why
<Problem, and why this approach>

## How it was tested
<Unit tests, simulation, replayed bag files, hardware session>

## Risk and rollback
<Safety impact, parameters changed, how to revert>

## Docs updated
- [ ] Runbook / onboarding / integrator manual
- [ ] Parameter reference
- [ ] Changelog
```

#### Design Documents

A design document forces a decision to be articulated before code is written. It also records alternatives that were rejected, which is the knowledge most likely to be lost.

```markdown
# Design: <Title>

**Status:** Draft | In review | Accepted | Superseded
**Authors / Reviewers:**
**Last updated:** YYYY-MM-DD

## Context
<Problem, constraints, who is affected>

## Goals and non-goals
- Goals: ...
- Non-goals: ...

## Options considered
| Option | Pros | Cons | Cost/Risk |
|---|---|---|---|

## Decision
<Chosen option and the reasoning>

## Design
<Architecture, interfaces, data flow, failure modes, safety considerations>

## Testing and validation
<Unit, integration, simulation, hardware-in-the-loop, field trial>

## Rollout and rollback
<Staging, feature flags, fallback plan>

## Open questions
<Unresolved items with owners>
```

#### Architecture Decision Records (ADRs)

An ADR is a short, immutable record of one significant decision. The format popularized by Michael Nygard has Title, Status, Context, Decision, and Consequences. New decisions supersede old ones and are linked, not edited away.

```markdown
# ADR-0007: Heartbeat timeout of 250 ms

**Status:** Accepted (2026-05-12)

## Context
Wireless roaming between access points drops up to two consecutive
100 ms heartbeats. A 200 ms timeout caused spurious safe-stops in the
test facility.

## Decision
Set the heartbeat timeout to 250 ms. Keep the heartbeat period at 100 ms.

## Consequences
- Fewer spurious stops during roaming.
- Detection of true link loss is delayed by up to 50 ms compared with the
  earlier setting. The stopping-distance analysis was updated accordingly.
- Revisit if the site moves to a wired or 5G backhaul.
```

The specific numbers are illustrative.

#### Postmortems and Incident Write-Ups

A blameless postmortem records what happened, why the system allowed it, and what will change. The purpose is learning and prevention, not fault assignment. Include a timeline, impact, root and contributing causes, what worked, and tracked action items with owners and dates. Postmortems are one of the highest-value forms of knowledge transfer because they capture real failure modes, including the physical ones.

#### Changelogs and Release Notes

Write for the consumer of the release, not the developer. Group by impact (breaking, feature, fix, deprecation), state affected versions and migration steps, and highlight anything that changes safety behavior, parameters, message definitions, or fault codes.

#### Experiment and Calibration Logs

Robotics work is empirical. An experiment record should make the result reproducible:

```yaml
experiment_id: EXP-2026-0931
date: 2026-09-14
author: <name>
objective: Compare two costmap inflation radii in narrow aisles
hardware:
  robot: amr-200 serial <SN>
  sensor_firmware: <version>
software:
  git_commit: <hash>
  container_image: <tag>
  parameters_file: config/nav_params.yaml@<hash>
environment:
  site: test-lab-B, aisle width 1.2 m
method: 30 runs per setting, same start and goal poses
data:
  bag_files: s3://<bucket>/exp-2026-0931/   # placeholder
results_summary: <metrics, plots, anomalies>
conclusion_and_follow_up: <decision, next steps>
```

Capture "negative results" too. Recording that an approach failed, and why, saves others from repeating it.

---

### Knowledge Transfer

#### Tacit and Explicit Knowledge

- **Explicit knowledge** can be written down: procedures, parameter tables, APIs, specifications.
- **Tacit knowledge** is gained through experience and is hard to articulate: how a healthy motor sounds, which cable tends to loosen, what "normal" looks like in a point cloud, how to nudge a robot out of a tight dock.

Nonaka and Takeuchi's **SECI model** describes four conversions between the two forms, which serve as a practical checklist of transfer channels.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-labelledby="seci-title">
<title id="seci-title">Knowledge Conversion Cycle (svg_diagram)</title>
<rect width="720" height="360" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Knowledge Conversion Cycle (svg_diagram)</text>
<rect x="40" y="60" width="220" height="90" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="150" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f3a5a">Socialization</text>
<text x="150" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">tacit to tacit</text>
<text x="150" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pairing, shadowing, lab sessions</text>
<rect x="460" y="60" width="220" height="90" rx="8" fill="#fff4e0" stroke="#c88a1d" />
<text x="570" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a3d0a">Externalization</text>
<text x="570" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">tacit to explicit</text>
<text x="570" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Runbooks, ADRs, diagrams</text>
<rect x="460" y="240" width="220" height="90" rx="8" fill="#e9f7ec" stroke="#3f8f52" />
<text x="570" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4a2b">Combination</text>
<text x="570" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">explicit to explicit</text>
<text x="570" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Curated docs, indexes, search</text>
<rect x="40" y="240" width="220" height="90" rx="8" fill="#f3e8fb" stroke="#7a4fa3" />
<text x="150" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#3d2359">Internalization</text>
<text x="150" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">explicit to tacit</text>
<text x="150" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Practice, drills, guided tasks</text>
<line x1="262" y1="105" x2="458" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#seci-arr)" />
<line x1="570" y1="152" x2="570" y2="238" stroke="#555555" stroke-width="2" marker-end="url(#seci-arr)" />
<line x1="458" y1="285" x2="262" y2="285" stroke="#555555" stroke-width="2" marker-end="url(#seci-arr)" />
<line x1="150" y1="238" x2="150" y2="152" stroke="#555555" stroke-width="2" marker-end="url(#seci-arr)" />

<text x="360" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#222222`">Team knowledge</text>

<text x="360" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">grows with each loop</text>

</svg>

Documentation alone covers only externalization and combination. Effective transfer needs all four: people must watch and work with experts (socialization), and learners must practice with the written material (internalization).

#### Transfer Methods Compared

| Method | Transfers | Strengths | Limitations |
| --- | --- | --- | --- |
| Written docs (guides, references) | Explicit knowledge | Scalable, searchable, asynchronous | Decays, misses tacit detail |
| Runbooks and checklists | Procedures | Reliable under stress | Needs drills to stay valid |
| Design docs and ADRs | Rationale, alternatives | Preserve "why" | Only as good as the discipline to write them |
| Code review | Conventions, design reasoning | Continuous, in context | Depends on reviewer time and clarity |
| Pair/mob programming | Tacit skills, debugging habits | Fast, high fidelity | Costly in synchronous time |
| Shadowing (on-call, field service) | Operational judgment | Realistic | Requires a willing expert and safe setting |
| Reverse shadowing | Validates learner readiness | Learner leads, expert observes | Expert time |
| Recorded demos and screencasts | Tool use, physical procedures | Shows, not tells | Hard to search and update |
| Brown-bag talks, tech talks | Broad awareness | Efficient for many listeners | Shallow, easily forgotten |
| Rotations and cross-training | Deep cross-domain skill | Builds resilience | Ramp-up cost |
| Game days and drills | Incident response skill | Exercises tacit and explicit together | Needs preparation and safe environment |
| Communities of practice | Shared standards and lessons | Cross-team learning | Needs facilitation |
| Apprenticeship/mentoring | Judgment, career growth | Deep and personal | Slow, depends on pairing quality |

#### Measuring Concentration of Knowledge

A **bus factor** (or truck factor) is the minimum number of people who would have to leave before a project or component stalls. A common proxy uses commit authorship, which is a rough indicator only [Inference]: it misses design work, review knowledge, and hardware expertise, and it can overstate ownership when one person merely reformatted files.

A simple concentration measure uses the Herfindahl-Hirschman Index (HHI) over authorship shares $p_i$:

$$\text{HHI} = \sum_{i=1}^{n} p_i^{2} \qquad N_{\text{eff}} = \frac{1}{\text{HHI}}$$

$N_{\text{eff}}$ is the "effective number" of contributors. A module where one person wrote 90% of the changes has $N_{\text{eff}}$ close to 1.2, while an evenly shared module among four people has $N_{\text{eff}} = 4$.

**Example**

```python
#!/usr/bin/env python3
"""Estimate effective number of contributors per directory from git history."""
import subprocess
import sys
from collections import Counter


def author_counts(path: str) -> Counter:
    out = subprocess.run(
        ["git", "log", "--no-merges", "--format=%ae", "--", path],
        capture_output=True, text=True, check=True,
    ).stdout.split()
    return Counter(out)


def effective_contributors(counts: Counter) -> float:
    total = sum(counts.values())
    if total == 0:
        return 0.0
    hhi = sum((c / total) ** 2 for c in counts.values())
    return 1.0 / hhi


if __name__ == "__main__":
    for path in sys.argv[1:]:
        counts = author_counts(path)
        print(f"{path}: commits={sum(counts.values())} "
              f"authors={len(counts)} N_eff={effective_contributors(counts):.2f}")
```

**Output**

Illustrative results for a hypothetical repository:

```text
src/navigation: commits=412 authors=7 N_eff=3.85
src/safety_supervisor: commits=96 authors=2 N_eff=1.12
firmware/motor_driver: commits=58 authors=1 N_eff=1.00
```

A module with $N_{\text{eff}}$ near 1 is a knowledge-transfer priority. Pair a second engineer with the owner, require them to write or update the design doc, and have them perform the next change with the owner reviewing. Pair this metric with qualitative checks, because authorship does not capture hardware or domain knowledge.

#### Handoffs, Rotations, and Offboarding

Planned transitions (leaving the team, changing roles, shift changes, project transfers) are the moments where knowledge is most at risk. A structured handoff makes them routine.

| Handoff Item | What to Capture |
| --- | --- |
| Ownership map | Components, repositories, robots, labs, and vendor relationships |
| Current state | In-flight work, known bugs, workarounds, pending decisions |
| Operational duties | On-call rotations, scheduled maintenance, licenses and renewals |
| Access and secrets | Accounts, keys, and credentials, transferred through approved systems and never through chat or documents |
| Tacit knowledge sessions | Recorded walkthroughs, a "things that surprised me" list, the "if this breaks, first check..." list |
| Hardware specifics | Calibration state, spare parts, quirks of individual units, test fixtures |
| Contacts | Vendors, customers, internal experts, and escalation paths |
| Verification | Successor performs a task unaided while the predecessor observes |

For shift-based operations, use a consistent shift handoff note:

```markdown
## Shift handoff: <date>, <site>, <from> to <to>
- Fleet status: <robots online/offline, robots under maintenance>
- Open incidents: <ID, state, next action, owner>
- Changes made this shift: <software, parameters, maps, hardware>
- Watch items: <symptoms to monitor and thresholds>
- Blockers/waiting on: <parts, approvals, vendors>
```

#### Capturing Knowledge From Experts

Experts often cannot list what they know because it feels obvious. Elicitation techniques help:

- **Structured interviews and think-aloud sessions:** ask the expert to perform a task while narrating decisions.
- **"Ask the naive question" reviews:** a newcomer asks why each step exists.
- **Critical decision method:** review a past incident and ask what cues the expert noticed and what options they considered.
- **Annotated recordings:** record a hardware procedure, then add timestamps, captions, and a written summary so it is searchable.
- **Failure catalogs:** list past failures with symptoms, causes, and fixes. Pattern libraries of real failures are among the most valuable artifacts a robotics team can keep.

#### Reviews as a Knowledge-Transfer Mechanism

Code review, design review, and safety review spread knowledge when they are done well:

- Reviewers explain **why**, not only what to change.
- Authors summarize context so reviewers do not need to reconstruct it.
- Rotating reviewers spreads familiarity across the team.
- Review comments that reveal a recurring lesson become documentation, lint rules, or tests.

#### Hardware and Field Knowledge

Software-only documentation practices miss much of what a robotics team knows. Capture:

- Wiring diagrams, connector pin-outs, torque values, and assembly photographs with annotations
- Calibration procedures, including when they must be repeated and how to validate the result
- Serial-number-level records: firmware versions, replaced parts, known quirks
- Site-specific data: floor conditions, Wi-Fi coverage maps, reflective surfaces, charging station layout
- Lockout/tagout and other safety procedures, owned by the people responsible for safety

Photographs and short videos are often more useful than prose for physical steps. Store them with the document version they belong to, and label them with what to notice.

#### Dataset and Model Documentation

Machine-learning components in perception and control need their own documentation to be transferable. Lightweight patterns include:

- **Datasheets for datasets:** how the data was collected, sensors and conditions, labeling process, known gaps, and intended and unintended uses.
- **Model cards:** training data, evaluation conditions, metrics, known failure modes, and usage limits.
- **Experiment tracking:** links from models to data versions, code commits, and hyperparameters.

Record the conditions under which a model was validated, such as lighting, floor types, and sensor mounting. Deployment outside those conditions is a documented risk.

---

### Documentation as Code and Tooling

Treat docs like source: store in version control, review through pull requests, lint automatically, build in CI, and publish per release.

```yaml
# .vale.ini
StylesPath = .vale/styles
MinAlertLevel = warning
Packages = Google

[*.md]
BasedOnStyles = Vale, Google, Project
```

A custom terminology rule (illustrative):

```yaml
# .vale/styles/Project/Terms.yml
extends: substitution
message: "Use '%s' instead of '%s'."
level: error
ignorecase: true
swap:
  estop: E-stop
  "laser scanner": lidar
  "emergency stop button": E-stop button
```

```yaml
name: docs
on:
  pull_request:
    paths: ["docs/**", "**/*.md"]
jobs:
  lint-and-build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Prose lint
        uses: errata-ai/vale-action@reviewdog
        with:
          files: docs
      - name: Link check
        uses: lycheeverse/lychee-action@v1
        with:
          args: --no-progress "docs/**/*.md"
      - name: Build site
        run: |
          pip install mkdocs
          mkdocs build --strict
```

Action versions and tool configurations are examples. Pin the versions you have validated. Common site generators include MkDocs, Sphinx, Docusaurus, and Antora, and API references can be generated with Doxygen, Sphinx autodoc, or OpenAPI tooling.

**Practices that keep documentation alive**

1. **Single-source facts.** Generate tables from schemas, code, or configuration so there is one place to edit.
2. **Docs in the Definition of Done.** A change that alters behavior, parameters, or interfaces updates the relevant document in the same pull request.
3. **Ownership.** Use `CODEOWNERS` so docs have accountable reviewers.
4. **Review dates and staleness sweeps.** Flag pages whose `last_reviewed` date exceeds a policy limit.
5. **Executable examples.** Test code samples and commands in CI where feasible.
6. **Templates.** Provide starter templates for READMEs, design docs, ADRs, runbooks, and postmortems.
7. **Discoverability.** Good search, a documentation index, and consistent naming matter as much as content quality.
8. **Versioning.** State which software, firmware, and hardware revisions a page applies to.

---

### Writing Safety-Relevant Content

Warnings and safety-related instructions require extra discipline.

- Use a consistent signal-word hierarchy. ANSI Z535.6 and ISO 3864-related conventions commonly use DANGER, WARNING, CAUTION, and NOTICE for decreasing severity. Follow the convention your standards and organization require.
- Put the warning **before** the step it applies to.
- State the **hazard**, the **consequence**, and **how to avoid it**.
- Never rely on a warning to compensate for a hazard that could be designed out.
- Route safety-critical text through the people responsible for the safety case, and keep it traceable to the hazard analysis.
- Ensure translations of safety text are reviewed by qualified speakers, because errors in translation can change the meaning of an instruction.

Illustrative warning format:

```text
WARNING: Crush hazard.
The lift mast can move when power is applied. Contact with moving parts can
cause serious injury.
Before working under the mast, engage the mast lock pin and lock out the
main power supply according to your site's lockout/tagout procedure.
```

---

### Measuring Effectiveness

| Metric | What It Indicates | Notes |
| --- | --- | --- |
| Time to first build / first merged change | Onboarding friction | Measure per new hire and track trends |
| Time to independent on-call readiness | Operational knowledge transfer | Combine with sign-off |
| Bus factor / $N_{\text{eff}}$ per component | Knowledge concentration | Proxy only; supplement with interviews |
| Runbook coverage of paging alerts | Operational readiness | $\text{Coverage} = A_{\text{with runbook}} / A_{\text{total paging}}$ |
| MTTR and deviation from runbook | Runbook quality | Analyze deviations after incidents |
| Documentation freshness | Decay risk | Share of pages reviewed within policy window |
| Search success and page feedback | Findability and usefulness | "Was this helpful?" signals and zero-result searches |
| Repeat questions in chat | Documentation gaps | Turn frequent answers into pages |
| Support tickets from integrators | Manual quality | Categorize by missing or unclear information |

Prefer trends and qualitative feedback over single numbers. Metrics can be gamed, so use them to find problems and not to rank people.

---

### Common Pitfalls

- **Writing for yourself.** The author's context is invisible to the reader. Test with someone new.
- **Documentation as a final phase.** Knowledge decays quickly after the work is done, so write while the reasoning is fresh.
- **Stale but authoritative-looking pages.** Wrong documentation is worse than none. Use owners, dates, and sweeps.
- **Duplicate sources of truth.** The same table in three places diverges. Generate or transclude.
- **Documenting what, not why.** Rationale is what maintainers need most and lose first.
- **Over-documentation.** Exhaustive, unread prose is a maintenance burden. Document what readers need to act on.
- **Wall-of-text procedures.** Split diagnosis from explanation and use numbered steps.
- **Ambiguous terminology.** Different words for one thing cause wrong actions.
- **Missing units, frames, and conventions.** These cause real robot errors.
- **Hero dependency.** One person answers all questions. Convert their answers into documents and rotate responsibilities.
- **No feedback loop.** Without drills, incident replay, or reader feedback, gaps stay hidden.
- **Sensitive data in documents.** Keep credentials, keys, and customer confidential information out of wikis, chats, and repositories. Use approved secret stores.
- **Ignoring the tacit layer.** Documentation without mentoring, shadowing, and practice produces readers who can quote the procedure but cannot perform it.

---

**Key Points**

- Technical writing starts with **audience and outcome**. Choose a document type (tutorial, how-to, reference, explanation) and keep modes separate.
- Write **short, imperative, unambiguous** text with consistent terminology, exact identifiers, explicit units, coordinate frames, ranges, and expected results.
- Use RFC 2119 keywords consistently in specifications, and warnings before hazardous steps in procedures.
- Capture **rationale**, not just facts, in design documents, ADRs, code comments, commit messages, and postmortems.
- Diagrams (kept as text in version control) convey structure better than prose. One diagram should carry one message.
- Knowledge transfer requires all four conversions: socialization (shadowing, pairing), externalization (writing), combination (curation), and internalization (practice and drills).
- Measure knowledge concentration (for example bus factor or $N_{\text{eff}}$) and act on the hot spots, understanding that authorship is only a proxy.
- Treat documentation as code: single-source facts, lint and build in CI, assign owners, review regularly, and include doc updates in the Definition of Done.
- Robotics adds hardware, site, calibration, dataset, and safety knowledge that requires photos, logs, serial-number-level records, and structured handoffs.
- Validate documents with real readers, drills, and incident replays. An untested document is a hypothesis.

**Conclusion**

Technical writing and knowledge transfer are engineering disciplines that reduce operational risk, shorten onboarding, and preserve the reasoning behind a system. In robotics and automation, where knowledge is spread across code, hardware, sites, and people, written artifacts carry the explicit layer and human practices (pairing, shadowing, reviews, drills, handoffs) carry the tacit layer. Teams that write for specific readers, keep facts in one source of truth, capture the reasons behind decisions, and test their documentation the way they test software keep their systems maintainable as people, products, and sites change.

**Related Topics**

- Diátaxis documentation framework
- Runbooks, onboarding guides, and integrator manuals
- Architecture Decision Records and design review processes
- Blameless postmortems and incident learning
- Docs-as-code toolchains (MkDocs, Sphinx, Docusaurus, Antora, Vale)
- API and interface documentation (OpenAPI, Protocol Buffers, ROS 2 interface definitions, Doxygen)
- C4 model and architecture diagramming
- Controlled languages (ASD-STE100) and localization of technical documentation
- Instructions-for-use standards (IEC/IEEE 82079-1) and machinery documentation requirements
- Safety case documentation and hazard-analysis traceability
- Datasheets for datasets and model cards
- Experiment tracking and reproducible research practices
- Mentoring, pairing, mob programming, and communities of practice
- Bus factor analysis and knowledge-risk management
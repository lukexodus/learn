## Defect Lifecycle, Triage, and Root Cause Analysis


A **defect** is a flaw in a work product (code, configuration, requirement, design, hardware interface, or documentation) that can cause the system to deviate from its intended behavior. Defect management is the discipline of recording, classifying, prioritizing, fixing, verifying, and learning from defects. In robotics and automation the stakes are higher than in purely digital systems. A defect can damage equipment, spoil product, or injure people, and it is often **intermittent**, **timing-dependent**, and entangled with hardware, sensors, and the physical environment. This section covers the lifecycle a defect follows, how teams triage incoming reports, and how root cause analysis (RCA) turns individual defects into systemic improvements.

---

### Terminology and Standards Context

| Term | Meaning | Robotics example |
| --- | --- | --- |
| **Error** | A human mistake (misunderstanding, slip, wrong assumption) | An engineer assumes a velocity is in m/s when the driver expects mm/s |
| **Fault / defect / bug** | The flaw in the artifact caused by the error | The unit conversion is missing in the motor command node |
| **Failure** | Observable deviation from required behavior at runtime | The arm moves 1000 times faster than commanded and trips a protective stop |
| **Anomaly / incident** | Any observed deviation, before it is classified as a defect | An unexplained pause in the conveyor handover |

The chain is **error → fault → failure**. A fault can stay dormant until a specific input, timing, or environment activates it, which is why many robotics defects appear only on certain hardware revisions or under certain loads.

**Key Points**

- IEEE 1044 provides a standard classification for software anomalies, and ISO/IEC/IEEE 12207 defines a problem resolution process within the software life cycle. Regulated domains (functional safety, medical, aviation) typically require a documented problem-reporting and resolution process, and the exact obligations depend on the standard and integrity level.
- Not every report is a defect. Reports can also reflect a missing feature, a misunderstanding, a configuration mistake, or a hardware fault, and triage exists partly to sort these apart.

---

### Defect Lifecycle

The lifecycle is the set of states a defect passes through from discovery to closure, with defined transitions and ownership. Teams customize it, but the structure below is common across trackers such as Jira, GitHub Issues, GitLab, Bugzilla, and Azure DevOps.

```mermaid
stateDiagram-v2
    [*] --> New
    New --> NeedsInfo: Insufficient detail
    NeedsInfo --> New: Reporter supplies data
    NeedsInfo --> Closed: No response before timeout
    New --> Duplicate: Matches existing report
    New --> Rejected: Not a defect
    New --> Triaged: Reproduced and accepted
    Triaged --> Assigned: Owner and target release set
    Triaged --> Deferred: Lower priority
    Triaged --> WontFix: Risk accepted with approval
    Deferred --> Triaged: Re-prioritized
    Assigned --> InProgress: Work started
    InProgress --> Fixed: Fix merged
    Fixed --> InVerification: Build delivered to test
    InVerification --> Verified: Retest and regression pass
    InVerification --> Reopened: Retest fails
    Reopened --> Assigned: Re-investigate
    Verified --> Closed: Released
    Duplicate --> Closed
    Rejected --> Closed
    WontFix --> Closed
    Closed --> [*]
```

#### State Definitions and Gates

| State | Meaning | Gate to leave the state |
| --- | --- | --- |
| **New** | Reported, not yet examined | Triage decision recorded |
| **Needs Info** | Waiting for logs, steps, or environment details | Reporter responds, or a timeout closes the report |
| **Triaged** | Accepted as a real defect with severity and priority set | Owner and target release assigned |
| **Assigned / In Progress** | Owner is investigating or fixing | Fix merged through normal review and CI |
| **Fixed** | Change merged but not yet confirmed | Build containing the fix is delivered to verification |
| **In Verification** | Tester or automated suite confirms the fix | Retest passes in the environment where the defect appeared |
| **Verified** | Fix confirmed, no regression found | Release or deployment completed |
| **Closed** | Terminal state | Reopen only through a recorded reason |
| **Deferred** | Valid defect scheduled for a later release | Review date reached or priority changes |
| **Won't Fix** | Valid defect, risk consciously accepted | Documented rationale and an authorized approver |
| **Duplicate / Rejected** | Not a separate defect, or not a defect | Link to the original or explanation recorded |

**Key Points**

- Verification must occur **where the defect was observed**. A fix that passes in simulation may still fail on hardware because of timing, sensor noise, or wear.
- **Won't Fix** and **Deferred** on safety-related defects need a named approver and a recorded risk rationale, never a silent status change.
- Track **reopened** transitions, since a high reopen rate indicates weak root cause analysis or weak verification.

---

### Anatomy of a Defect Report

A report is useful only if another engineer can reproduce and diagnose the defect without asking basic questions.

| Field | Purpose |
| --- | --- |
| Title | One-line symptom, not a guessed cause |
| Environment | Software version or commit, firmware, hardware revision, robot serial, OS, middleware distribution, configuration profile |
| Steps to reproduce | Numbered, minimal, with inputs and preconditions |
| Expected vs. actual behavior | Makes the deviation explicit |
| Reproducibility | Always, intermittent (with observed rate such as 3 of 20 runs), or once |
| Evidence | Logs, recorded sensor and message data, screenshots, core dumps, video, timestamps |
| Impact | Who or what is affected, safety relevance, workaround available |
| Severity and priority | Set at triage (see below) |
| Links | Requirement, test case, related defects, change request |

```markdown
**Title:** Gripper releases part during fast approach above 0.8 m/s

**Environment:** app v2.4.1 (commit abc1234), gripper firmware 1.9, controller rev C,
cell 3, vendor-supplied calibration file dated 2026-09-12

**Steps:**
1. Load pick profile "fast_approach".
2. Run 50 consecutive pick cycles with the 1.2 kg payload.
3. Observe the part-present sensor during the approach segment.

**Expected:** Part-present stays TRUE until the place position.
**Actual:** Part-present drops to FALSE mid-approach in 7 of 50 cycles.

**Reproducibility:** Intermittent, 14%.
**Evidence:** recorded message log (attached), force-sensor trace, video clip,
timestamps 14:02:11 to 14:09:47.
**Impact:** Dropped parts; no personnel exposure observed; workaround is the
"standard_approach" profile at lower throughput.
```

**Key Points**

- Capture **volatile evidence immediately** (ring-buffer logs, recorded message data, core dumps) before restarting a robot, because a reboot often destroys the state needed for diagnosis.
- Record the **exact configuration and calibration** in use. Many robotics defects are configuration or calibration defects that cannot be reproduced on a different setup.

---

### Severity, Priority, and Safety Impact

**Severity** measures the *impact of the failure*. **Priority** measures the *order of work*. They are related but independent: a typo on a safety label can be low severity in function but high priority for compliance, while a rare crash in a non-production tool can be high severity but low priority.

| Severity | Typical definition (illustrative) | Robotics example |
| --- | --- | --- |
| **S4 Critical** | Potential harm to people, major equipment damage, or complete loss of function | Protective stop fails to engage within its required time |
| **S3 Major** | Major function degraded, no safe workaround | Planner crashes on a valid map |
| **S2 Minor** | Function degraded with a workaround | Map server leaks memory slowly |
| **S1 Trivial** | Cosmetic or documentation | Label typo on the teach pendant |

| Priority | Meaning |
| --- | --- |
| **P0** | Immediate action; stop-ship or stop-operation for safety-related defects |
| **P1** | Fix in current iteration or hotfix |
| **P2** | Fix in next planned release |
| **P3 / P4** | Backlog, fix opportunistically |

**Key Points**

- Add an explicit **safety-related flag** independent of severity. Any defect that could affect a safety function or hazard control goes to the safety owner and follows the safety change process.
- Definitions above are illustrative. Each organization should align severity definitions with its hazard analysis and risk matrix.

---

### Triage

**Triage** is the structured decision step that turns a raw report into an actionable work item. It answers: Is it valid? Is it a duplicate? How bad is it? Who owns it? When will it be fixed?

```mermaid
flowchart TD
    A["New defect report"] --> B{"Complete and reproducible?"}
    B -->|"No"| C["Request information or reproduction data"]
    C --> B
    B -->|"Yes"| D{"Duplicate or known issue?"}
    D -->|"Yes"| E["Link to original and close"]
    D -->|"No"| F{"Safety related?"}
    F -->|"Yes"| G["Escalate as P0 and notify safety owner"]
    F -->|"No"| H["Assess severity, frequency, workaround"]
    G --> I["Assign owner and target release"]
    H --> J{"Fix now, defer, or accept risk?"}
    J -->|"Fix now"| I
    J -->|"Defer"| K["Schedule with a review date"]
    J -->|"Accept risk"| L["Document rationale and approval"]
    I --> M["Track to verified closure"]
```

#### Roles and Cadence

| Role | Responsibility |
| --- | --- |
| Triage lead | Runs the meeting, enforces decisions and time limits |
| Developer representative | Estimates cause, effort, and fix risk |
| Test or QA representative | Confirms reproducibility and verification approach |
| Safety or system engineer | Judges hazard relevance, approves risk acceptance |
| Product or operations representative | Provides business and field impact |

- **Cadence:** daily or several times weekly for new reports near a release, weekly otherwise. Time-box each item to a few minutes, and push deep investigation to the owner.
- **Entry criteria for discussion:** a complete report. Incomplete reports go to Needs Info first.
- **Outputs per item:** severity, priority, owner, target release, and next action, all recorded in the tracker.

#### Illustrative Response Targets

| Priority | Acknowledge | Mitigation or fix target |
| --- | --- | --- |
| P0 | Immediately | Containment same day; fix before further operation |
| P1 | Within one working day | Current iteration or hotfix |
| P2 | Within a few days | Next planned release |
| P3 / P4 | At next triage | Backlog |

These targets are organization-specific. Treat them as starting points, not standards.

#### A Transparent Scoring Heuristic

When many items compete, a simple score helps, provided it never replaces judgment. The heuristic below (inspired by the risk-priority-number idea used in failure mode analysis) multiplies severity $S$ (1 to 4), frequency $F$ (1 to 4), and workaround difficulty $W$ (1 to 3):

$$P = S \times F \times W$$

Bands (illustrative): $P \ge 24$ is P1, $12 \le P < 24$ is P2, $6 \le P < 12$ is P3, and $P < 6$ is P4. A **safety flag overrides the score** and forces P0. Calibrate bands against your own history.

```python
"""Defect triage scoring, Pareto analysis, and quality metrics (illustrative heuristic)."""
from collections import Counter
from math import ceil, log

# id, title, severity(1-4), frequency(1-4), workaround difficulty(1-3), safety_related, category
defects = [
    ("D-101", "Gripper drops part on fast approach",  3, 2, 3, False, "Control"),
    ("D-102", "E-stop latency spike under CPU load",  4, 1, 3, True,  "Timing"),
    ("D-103", "Map server leaks memory",              2, 3, 2, False, "Resource"),
    ("D-104", "Teach pendant label typo",             1, 4, 1, False, "UI"),
    ("D-105", "Wrong TF frame in calibration export", 3, 3, 2, False, "Calibration"),
    ("D-106", "Planner crash on empty costmap",       3, 2, 3, False, "Planning"),
    ("D-107", "Intermittent CAN timeout",             3, 2, 2, False, "Timing"),
    ("D-108", "Config reload ignores speed limit",    4, 2, 3, True,  "Config"),
    ("D-109", "Log rotation fills disk",              2, 2, 2, False, "Resource"),
    ("D-110", "Planner oscillation near narrow door", 2, 3, 2, False, "Planning"),
]

def band(score, safety):
    if safety:      return "P0 (safety override)"
    if score >= 24: return "P1"
    if score >= 12: return "P2"
    if score >= 6:  return "P3"
    return "P4"

rows = []
for did, title, s, f, w, safety, cat in defects:
    score = s * f * w
    rows.append((score, did, title, band(score, safety)))

print("Triage queue (score = severity x frequency x workaround difficulty)")
for score, did, title, b in sorted(rows, key=lambda r: (-r[0], r[1])):
    print(f"{did}  score={score:>2}  {b:<20} {title}")

print("\nPareto by category")
counts = Counter(d[6] for d in defects)
total = sum(counts.values())
cum = 0
for cat, n in counts.most_common():
    cum += n
    print(f"{cat:<12} {n}  cumulative {100*cum/total:5.1f}%")

# Quality metrics
found_pre, found_post, kloc = 180, 20, 50
dre = found_pre / (found_pre + found_post)
density = found_post / kloc
print(f"\nDRE = {dre:.2f}   post-release density = {density:.2f} defects/KLOC")

# Clean runs needed to claim an intermittent defect is fixed
def runs_needed(p, conf):
    return ceil(log(1 - conf) / log(1 - p))

for p, c in [(0.10, 0.95), (0.02, 0.99)]:
    print(f"p={p:.2f}, confidence={c:.2f} -> {runs_needed(p, c)} consecutive clean runs")
```

**Output**



```
Triage queue (score = severity x frequency x workaround difficulty)
D-108  score=24  P0 (safety override) Config reload ignores speed limit
D-101  score=18  P2                   Gripper drops part on fast approach
D-105  score=18  P2                   Wrong TF frame in calibration export
D-106  score=18  P2                   Planner crash on empty costmap
D-102  score=12  P0 (safety override) E-stop latency spike under CPU load
D-103  score=12  P2                   Map server leaks memory
D-107  score=12  P2                   Intermittent CAN timeout
D-110  score=12  P2                   Planner oscillation near narrow door
D-109  score= 8  P3                   Log rotation fills disk
D-104  score= 4  P4                   Teach pendant label typo

Pareto by category
Timing       2  cumulative  20.0%
Resource     2  cumulative  40.0%
Planning     2  cumulative  60.0%
Control      1  cumulative  70.0%
UI           1  cumulative  80.0%
Calibration  1  cumulative  90.0%
Config       1  cumulative 100.0%

DRE = 0.90   post-release density = 0.40 defects/KLOC
p=0.10, confidence=0.95 -> 29 consecutive clean runs
p=0.02, confidence=0.99 -> 228 consecutive clean runs
```

**Interpretation**

- D-102 has a low raw score (12) but is promoted to P0 by the safety override. In practice both P0 items are handled before any P1 or P2 item, regardless of the order the score alone would give.
- The Pareto table is flat because the sample is only ten defects. With a real backlog of hundreds of defects, categories usually concentrate, and the often-cited "80/20" pattern is an empirical tendency, not a law [Unverified for any specific project].

---

### Classification and Pattern Analysis

Classifying defects makes aggregate analysis possible. Without consistent categories, a backlog is a list of anecdotes.

#### Orthogonal Defect Classification (ODC)

ODC, developed at IBM, records several independent attributes per defect so that distributions can be analyzed statistically. The attributes include defect type, trigger, activity (when it was found), impact, source, and age. Common **defect types** are:

| ODC defect type | Meaning |
| --- | --- |
| Assignment | Wrong or missing initialization or value |
| Checking | Missing or wrong validation of parameters or conditions |
| Algorithm | Wrong logic or efficiency problem fixable by reimplementing |
| Function | Missing or incorrect capability requiring design change |
| Timing / Serialization | Shared resource, ordering, or synchronization error |
| Interface | Wrong interaction between modules, components, or drivers |
| Relationship | Wrong association between data or modules |
| Build / Package / Merge | Packaging, versioning, or integration error |
| Documentation | Incorrect or missing documentation |

#### Robotics-Specific Cause Categories (Suggested Extension)

| Category | Typical symptoms |
| --- | --- |
| Coordinate frames and units | Wrong transform, radians vs. degrees, mm vs. m |
| Timing and scheduling | Missed deadlines, jitter, stale data, clock skew between nodes |
| Concurrency | Races in callbacks, shared state, message ordering |
| Perception | False positives and negatives, lighting sensitivity, calibration drift |
| Planning and control | Oscillation, local minima, unstable gains, unhandled edge geometry |
| Hardware interface | Bus timeouts, driver faults, noise, wiring or connector issues |
| Configuration and parameters | Unreloaded parameters, wrong profile, unversioned calibration |
| State machine and mode logic | Missing transitions, unhandled error states |
| Resource exhaustion | Memory leaks, disk full, thread starvation |
| Process | Missing test, skipped review, ambiguous requirement |

#### Pareto Analysis

Sort categories by count (or by cost or severity-weighted count) and examine the cumulative share. If a few categories account for most defects or most cost, focus prevention effort there.

$$\text{Cumulative share}_k = \dfrac{\sum_{i=1}^{k} n_i}{\sum_{i=1}^{m} n_i} \quad (n_1 \ge n_2 \ge \dots \ge n_m)$$



---

### Root Cause Analysis

**Root cause analysis** is the systematic search for the underlying cause or causes of a defect so that the fix addresses the cause and not only the symptom. A *symptom fix* removes this occurrence. A *root cause fix* removes the reason a whole class of occurrences can happen.

#### When to Perform RCA

RCA effort should be proportionate. Typical triggers:

- Any safety-related defect or near miss.
- Any defect that escaped to the field or to a customer site.
- Any S3 or S4 defect.
- Recurrence of a previously closed defect (reopened or re-reported).
- A cluster of similar defects (a pattern from classification).

#### General RCA Process

1. **Contain** the problem (stop operation, disable the feature, apply a workaround) so no further harm occurs.
2. **Preserve evidence** (logs, recorded data, hardware state, configuration snapshot).
3. **Describe the problem precisely** (what, where, when, how much; and what it is *not*, which narrows the search).
4. **Build a timeline** of events and changes leading up to the failure.
5. **Generate hypotheses** about causes from several angles (software, hardware, configuration, environment, process).
6. **Test hypotheses** with experiments, not opinions: reproduce, vary one factor at a time, and look for disconfirming evidence.
7. **Identify the root and contributing causes**, including the process conditions that allowed the defect to be introduced and to escape detection.
8. **Define corrective and preventive actions**, assign owners, and set dates.
9. **Verify effectiveness** after implementation, then close the analysis.

#### Technique Comparison

| Technique | Idea | Best for | Limitation |
| --- | --- | --- | --- |
| **5 Whys** | Ask "why" repeatedly until a process-level cause appears | Quick analysis of simple causal chains | Linear; can stop early or follow one branch; sensitive to analyst bias |
| **Fishbone (Ishikawa)** | Group candidate causes by category around the effect | Structured brainstorming across many factors | Lists possibilities; does not prove which are true |
| **Fault tree analysis (FTA)** | Top-down logic tree of events combined with AND and OR gates | Safety-relevant failures, combinations of faults | Needs good knowledge of the system; effort grows with size |
| **Change analysis** | Compare "working" and "failing" conditions and list differences | Regressions, "it worked yesterday" | Needs a known-good baseline |
| **Bisection** | Binary search over commits, configuration, or data to find the first bad change | Regressions in version-controlled artifacts | Requires a reliable pass/fail test |
| **Timeline and event-chain analysis** | Reconstruct ordered events from logs | Timing, concurrency, multi-component failures | Needs synchronized, trustworthy timestamps |
| **Causal factor or systems analysis (for example STAMP-based CAST)** | Examine control structures and interactions, not only component failures | Complex socio-technical accidents | More effort; needs trained facilitators |
| **Blameless postmortem** | Structured review focused on system and process conditions | Incidents with human involvement | Depends on organizational culture |

#### Fishbone (Ishikawa) Diagram

The diagram groups candidate causes for the dropped-part defect from the sample report. Each branch is a **hypothesis to test**, not a finding.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 460" width="960" height="460" role="img">
<title>Fishbone (Ishikawa) Diagram of a Gripper Drop Defect (svg_diagram)</title>
<rect x="0" y="0" width="960" height="460" fill="#ffffff" />
<text x="480" y="22" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">Fishbone (Ishikawa) Diagram of a Gripper Drop Defect (svg_diagram)</text>
<line x1="30" y1="240" x2="770" y2="240" stroke="#111111" stroke-width="3" />
<polygon points="770,232 786,240 770,248" fill="#111111" />
<rect x="788" y="200" width="160" height="80" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="868" y="228" font-family="sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#7f1d1d">Gripper drops part</text>
<text x="868" y="244" font-family="sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#7f1d1d">during fast approach</text>
<text x="868" y="260" font-family="sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#7f1d1d">(observed failure)</text>
<rect x="90" y="44" width="120" height="26" rx="6" fill="#4f46e5" />
<text x="150" y="61" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Software</text>
<line x1="150" y1="72" x2="240" y2="240" stroke="#4f46e5" stroke-width="2" />
<line x1="138.5" y1="114.0" x2="172.5" y2="114.0" stroke="#6b7280" stroke-width="1" />
<text x="134.5" y="118.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Velocity not clamped</text>
<line x1="161.0" y1="156.0" x2="195.0" y2="156.0" stroke="#6b7280" stroke-width="1" />
<text x="157.0" y="160.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Race in grip state machine</text>
<line x1="183.5" y1="198.0" x2="217.5" y2="198.0" stroke="#6b7280" stroke-width="1" />
<text x="179.5" y="202.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Timeout units mismatch</text>
<rect x="300" y="44" width="120" height="26" rx="6" fill="#4f46e5" />
<text x="360" y="61" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Sensing</text>
<line x1="360" y1="72" x2="450" y2="240" stroke="#4f46e5" stroke-width="2" />
<line x1="348.5" y1="114.0" x2="382.5" y2="114.0" stroke="#6b7280" stroke-width="1" />
<text x="344.5" y="118.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Force sensor drift</text>
<line x1="371.0" y1="156.0" x2="405.0" y2="156.0" stroke="#6b7280" stroke-width="1" />
<text x="367.0" y="160.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Stale camera pose</text>
<line x1="393.5" y1="198.0" x2="427.5" y2="198.0" stroke="#6b7280" stroke-width="1" />
<text x="389.5" y="202.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Frame mismatch</text>
<rect x="510" y="44" width="120" height="26" rx="6" fill="#4f46e5" />
<text x="570" y="61" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Mechanics</text>
<line x1="570" y1="72" x2="660" y2="240" stroke="#4f46e5" stroke-width="2" />
<line x1="558.5" y1="114.0" x2="592.5" y2="114.0" stroke="#6b7280" stroke-width="1" />
<text x="554.5" y="118.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Pad wear</text>
<line x1="581.0" y1="156.0" x2="615.0" y2="156.0" stroke="#6b7280" stroke-width="1" />
<text x="577.0" y="160.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Air pressure sag</text>
<line x1="603.5" y1="198.0" x2="637.5" y2="198.0" stroke="#6b7280" stroke-width="1" />
<text x="599.5" y="202.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Payload variation</text>
<rect x="90" y="400" width="120" height="26" rx="6" fill="#4f46e5" />
<text x="150" y="417" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Configuration</text>
<line x1="150" y1="396" x2="240" y2="240" stroke="#4f46e5" stroke-width="2" />
<line x1="138.5" y1="357.0" x2="172.5" y2="357.0" stroke="#6b7280" stroke-width="1" />
<text x="134.5" y="361.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Wrong approach speed</text>
<line x1="161.0" y1="318.0" x2="195.0" y2="318.0" stroke="#6b7280" stroke-width="1" />
<text x="157.0" y="322.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Params not reloaded</text>
<line x1="183.5" y1="279.0" x2="217.5" y2="279.0" stroke="#6b7280" stroke-width="1" />
<text x="179.5" y="283.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Unversioned calibration</text>
<rect x="300" y="400" width="120" height="26" rx="6" fill="#4f46e5" />
<text x="360" y="417" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Environment</text>
<line x1="360" y1="396" x2="450" y2="240" stroke="#4f46e5" stroke-width="2" />
<line x1="348.5" y1="357.0" x2="382.5" y2="357.0" stroke="#6b7280" stroke-width="1" />
<text x="344.5" y="361.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Line vibration</text>
<line x1="371.0" y1="318.0" x2="405.0" y2="318.0" stroke="#6b7280" stroke-width="1" />
<text x="367.0" y="322.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Temperature change</text>
<line x1="393.5" y1="279.0" x2="427.5" y2="279.0" stroke="#6b7280" stroke-width="1" />
<text x="389.5" y="283.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Oil on parts</text>
<rect x="510" y="400" width="120" height="26" rx="6" fill="#4f46e5" />
<text x="570" y="417" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#ffffff">Process</text>
<line x1="570" y1="396" x2="660" y2="240" stroke="#4f46e5" stroke-width="2" />
<line x1="558.5" y1="357.0" x2="592.5" y2="357.0" stroke="#6b7280" stroke-width="1" />
<text x="554.5" y="361.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Missing payload test</text>
<line x1="581.0" y1="318.0" x2="615.0" y2="318.0" stroke="#6b7280" stroke-width="1" />
<text x="577.0" y="322.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">HIL run skipped</text>
<line x1="603.5" y1="279.0" x2="637.5" y2="279.0" stroke="#6b7280" stroke-width="1" />
<text x="599.5" y="283.0" font-family="sans-serif" font-size="11" text-anchor="end" fill="#222222">Hotfix review skipped</text>
</svg>

#### Example: 5 Whys (Illustrative)

Problem: gripper drops the part in 14% of fast-approach cycles.

1. **Why did the part drop?** Grip force fell below the holding threshold during deceleration.
2. **Why did grip force fall?** The controller released the force hold when a timeout expired mid-motion.
3. **Why did the timeout expire mid-motion?** The timeout was configured in milliseconds, but the new fast-approach profile interprets the value in control cycles, so it is 10 times shorter than intended.
4. **Why was the mismatch not caught?** The parameter has no unit in its name or schema, and no automated check validates parameter ranges against the profile.
5. **Why was there no such check?** The team's change process has no requirement for payload and profile regression tests on parameter changes.

The *root cause* is at step 5 (a process and design gap). The code fix at step 3 alone would leave the whole class of unit-mismatch defects open.

**Key Points**

- Stop at a cause the team can **act on** (a process, design, or tooling gap), not at "engineer made an error". Human error is a starting point for asking what made the error easy to make and hard to detect.
- A single defect usually has **multiple contributing causes** (the fault, the missing detection, the missing safeguard). Record all of them.

#### Fault Tree Analysis: Quantitative Core

For independent basic events with probabilities $p_i$:

$$P_{\text{AND}} = \prod_{i=1}^{n} p_i \qquad P_{\text{OR}} = 1 - \prod_{i=1}^{n} (1 - p_i)$$

Example: an unwanted release occurs if the force sensor reads high (probability $0.01$) **and** the over-force check is bypassed (probability $0.05$). The AND gate gives $P = 0.01 \times 0.05 = 5 \times 10^{-4}$. The independence assumption is often optimistic in practice, because common-cause failures (shared power, shared software defect) raise the true probability [Speculation, depends on the system].

#### Bisection: Finding the Change That Introduced a Regression

For $N$ candidate commits, a binary search needs at most $\lceil \log_2 N \rceil$ tests. With `git bisect run` the search is automated by a script whose exit code classifies each commit (0 good, 1 to 127 except 125 bad, 125 skip).

```bash
git bisect start HEAD v1.0     # HEAD is bad, v1.0 is known good
git bisect run ./repro.sh      # script exits 0 (good), 1 (bad), or 125 (cannot test)
git bisect reset               # return to the original checkout
```

```sh
#!/bin/sh
# repro.sh: exit 0 = good, 1 = bad, 125 = cannot test this commit
[ -f limiter.py ] || exit 125
python3 test_limiter.py >/dev/null 2>&1
```

**Output** (trimmed; commit hash and date vary per run)



```
[1b4ad7d7814ca5b0b9b46cefec578d24d1dbcc9f] c5: simplify clamp_speed
running './repro.sh'
1b4ad7d7814ca5b0b9b46cefec578d24d1dbcc9f is the first bad commit
commit 1b4ad7d7814ca5b0b9b46cefec578d24d1dbcc9f
Author: Dev <dev@example.com>

    c5: simplify clamp_speed

 limiter.py | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)
bisect found first bad commit
```

In this demonstration the history had eight commits, and the search isolated the commit that removed the lower speed bound (`max(-limit, ...)`) from a speed limiter. The same approach works over configuration versions, calibration files, or recorded input data if each can be tested by a script.

#### Diagnostic Tools by Problem Type

| Problem type | Useful tools and techniques |
| --- | --- |
| Memory errors | AddressSanitizer, UndefinedBehaviorSanitizer, Valgrind |
| Data races | ThreadSanitizer, Helgrind, careful review of callback and shared-state design |
| Crashes | Core dumps with gdb, symbolized stack traces, crash-reporting services |
| Non-deterministic bugs | Record-and-replay debuggers (for example rr), deterministic simulation, message replay from recorded data |
| Timing and latency | Tracing (LTTng, ros2_tracing), timestamped logs, cyclic latency measurement |
| Regressions | Bisection, change analysis, diffing configuration and calibration |
| Hardware vs. software | Replay recorded input on a simulator, swap hardware units, compare behavior across robots |
| Fleet-wide patterns | Telemetry aggregation, crash-signature grouping, version and hardware-revision breakdowns |

#### Working With Intermittent Defects

If a defect reproduces with probability $p$ per run, the number of consecutive clean runs $n$ needed to claim, with confidence $c$, that it no longer reproduces is derived from $(1-p)^n \le 1 - c$:

$$n \ge \dfrac{\ln(1 - c)}{\ln(1 - p)}$$

The script above computed that a 10% defect needs **29** clean runs for 95% confidence, and a 2% defect needs **228** clean runs for 99% confidence. This assumes independent runs with a constant reproduction probability. Real defects may depend on conditions (temperature, load), so vary conditions across the runs.

**Tactics:** increase logging at the suspected location, add assertions that capture state at violation, stress the system (CPU load, network jitter, fast cycle rates), lengthen soak tests, and make the failure deterministic by controlling or recording nondeterministic inputs.

---

### Corrective and Preventive Action (CAPA)

RCA is complete only when it produces actions that change the system or process.

| Action type | Purpose | Example |
| --- | --- | --- |
| **Containment** | Limit harm now | Disable the fast-approach profile on affected cells |
| **Corrective** | Fix this defect and its direct cause | Correct the timeout units; add the missing bound |
| **Preventive** | Stop the *class* of defect | Add units to parameter names and schema validation; reject out-of-range values at load |
| **Detection** | Catch it earlier next time | Add a payload regression test to CI and a hardware-in-the-loop check before release |
| **Process** | Remove the enabling condition | Require a regression test for every fixed defect; require review for hotfixes |

**Effectiveness check:** after the actions are in place, confirm they work (the recurrence rate of that class drops, the new test fails on the old code, and the new check triggers on an injected fault).

---

### Metrics and Quality Indicators

| Metric | Definition | Use |
| --- | --- | --- |
| **Defect density** | $\dfrac{\text{defects}}{\text{size (KLOC or function points)}}$ | Compare modules and releases (size measures vary in meaning) |
| **Defect removal efficiency (DRE)** | $\dfrac{E}{E + D}$, with $E$ found before release and $D$ found after | Effectiveness of the verification activities |
| **Phase containment effectiveness** | $\dfrac{\text{defects found in the phase that introduced them}}{\text{all defects introduced in that phase}}$ | Whether early reviews catch requirement and design defects |
| **Escape rate** | $\dfrac{D}{E + D}$ (equals $1 - \text{DRE}$) | Field quality |
| **Mean time to resolve** | $\dfrac{\sum (t_{\text{closed}} - t_{\text{opened}})}{\text{number of defects}}$ | Responsiveness, by severity |
| **Reopen rate** | $\dfrac{\text{reopened}}{\text{fixed}}$ | Fix and verification quality |
| **Defect age** | Time since opening for open defects | Backlog health |
| **Backlog trend** | Opened minus closed per period | Whether the team is keeping up |

Using the figures from the script, 180 defects found before release and 20 after give $\text{DRE} = \dfrac{180}{180 + 20} = 0.90$ and a post-release density of $\dfrac{20}{50} = 0.40$ defects per KLOC.

#### Reliability Growth Models

As testing proceeds and defects are removed, the failure intensity typically falls. A commonly used non-homogeneous Poisson process model, the Goel–Okumoto model, gives the expected cumulative number of detected defects by time $t$ as

$$m(t) = a\left(1 - e^{-bt}\right), \qquad \lambda(t) = \dfrac{dm}{dt} = a\,b\,e^{-bt}$$

where $a$ is the expected total number of defects and $b$ is the detection rate. Fitting the curve to the observed arrival data helps estimate remaining defects and decide release readiness. The model rests on assumptions (perfect repair, a stable test profile) that are often violated, so treat predictions as indicative [Speculation as to accuracy on any given project].

**Key Points**

- Metrics describe the **process and product**; they do not judge individuals. Using counts to rank developers distorts reporting behavior.
- A falling defect-arrival rate can mean better quality, or it can mean reduced testing. Always read arrival rate together with test effort and coverage.
- Segment metrics by severity, hardware revision, and component before drawing conclusions.

---

### Tooling and Workflow Integration

- **Traceability:** link each defect to the requirement it violates, the commit and pull request that fixes it, the test that verifies it, and the release that ships it.
- **Fix policy:** every fixed defect should add or strengthen an automated test that fails without the fix, which converts the defect into permanent regression protection.
- **Commit and branch conventions:** reference the defect identifier in commit messages and pull requests so the tracker and version history can be joined.
- **Duplicate detection:** group crash reports by a stable signature (for example a hash of the top stack frames after symbolization) to count occurrences rather than file many tickets.
- **Field data:** include version, hardware revision, and environment in telemetry so reports can be segmented, and obtain consent and apply privacy controls for any data leaving a customer site.
- **Workflow enforcement:** configure the tracker so that required fields (severity, owner, target release, verification evidence) are mandatory at the relevant transitions, and so safety-flagged items require an approver role.

---

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Severity inflation or deflation | Distorts priorities and trust in the process | Written definitions with examples; periodic calibration reviews |
| Fixing symptoms only | Defect class recurs | RCA with preventive actions for high-severity and recurring defects |
| Closing without verification | Defects return as reopens or field failures | Verification gate in the environment where the defect appeared |
| "Cannot reproduce" as a dead end | Intermittent defects linger and resurface | Evidence capture, stress and soak tests, statistical reasoning, targeted instrumentation |
| Blame-oriented RCA | People hide problems and evidence | Blameless postmortems that focus on system conditions |
| Stopping at "human error" | No systemic improvement | Ask what made the error likely and why checks did not catch it |
| Zombie backlog | Hundreds of stale items obscure real risk | Regular grooming; explicit Deferred and Won't Fix decisions with review dates |
| Unreviewed risk acceptance | Safety-relevant defects shipped silently | Named approver and documented rationale |
| Ping-pong between teams | Defects bounce between software, hardware, and operations | A single accountable owner and joint diagnosis sessions |
| Over-reliance on a scoring formula | Score hides context | Use the score as input to human judgment, with safety overrides |

---

### Best Practices

- Define the **lifecycle, severity scale, and entry criteria** in writing, and keep them short.
- Make the **first report as complete as possible** with templates, automatic environment capture, and attached logs.
- Triage **frequently and briefly**; keep deep investigation outside the meeting.
- Treat **safety-related** defects with a separate, stricter path.
- Perform RCA **in proportion to risk**, and always follow it with verified preventive actions.
- Convert every serious defect into **an automated test and a process improvement**.
- Review defect data periodically (classification, Pareto, DRE) to guide where to invest in prevention.
- Keep a **blameless culture** so that evidence and near misses are reported early.

**Conclusion**

Defect management works best as a closed loop: report, triage, fix, verify, analyze, and prevent. A clear lifecycle gives every defect an owner and a verifiable end state, disciplined triage directs scarce effort by severity, frequency, and safety impact, and root cause analysis converts individual failures into improvements in design, tests, and process. In robotics and automation, the physical context makes evidence capture, hardware-aware verification, and safety escalation especially important. Metrics such as DRE and defect density help steer the process, but their value depends on consistent classification and honest reporting.

**Related Topics**

- Test Strategy and Regression Test Design
- Hazard Analysis and Safety Change Management (FMEA, STPA, HARA)
- Fault Tree Analysis and Failure Mode and Effects Analysis
- Orthogonal Defect Classification in Practice
- Debugging Techniques for Concurrent and Real-Time Systems
- Record-and-Replay and Simulation-Based Reproduction
- Blameless Postmortems and Incident Management
- Software Reliability Growth Modeling
- Static Analysis and Sanitizers for Defect Prevention
- Corrective and Preventive Action (CAPA) Processes
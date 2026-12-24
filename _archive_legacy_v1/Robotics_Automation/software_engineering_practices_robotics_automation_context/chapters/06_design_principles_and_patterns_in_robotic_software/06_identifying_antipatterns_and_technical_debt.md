## Identifying Anti-Patterns and Technical Debt


### Overview

Technical debt and anti-patterns accumulate in any long-lived software system, but in robotics they carry an added dimension of risk: a design shortcut that would merely slow future development in pure software can, in a hardware-coupled or safety-relevant system, silently erode the margins that hazard analyses assumed were in place. This topic surveys the categories of technical debt and anti-patterns specific to robotic software, techniques for identifying them systematically, and prioritization approaches that account for safety and hardware-coupling risk rather than treating all debt as equally deferrable.

### What Makes Robotics Technical Debt Distinct

**Key Points**

- In pure software, technical debt is generally understood as a velocity/maintainability cost—messy code slows future feature work but rarely threatens correctness of already-shipped behavior.
- In robotics, certain classes of technical debt directly threaten previously-established safety margins or certification validity—a shortcut that quietly increases a control loop's worst-case execution time, for example, can erode the margin a hazard analysis assumed existed for a safety-rated stop response, without any test failing until the margin is fully consumed.
- This means technical debt triage in robotics needs an additional axis beyond "maintainability cost": does this debt item touch safety-relevant, hardware-coupled, or real-time-critical code, and if so, does it risk silently eroding a margin that was formally verified at some earlier point.

### Categories of Robotics-Specific Anti-Patterns

**1. Architectural Anti-Patterns (recap and consolidation)**

Anti-patterns already discussed in isolation throughout this curriculum recur as a category worth actively scanning for during debt review:

- Blurred layer boundaries (deliberative logic embedded in reactive control loops)
- Hardware-coupled branch divergence (per-hardware-revision branches that never merge back)
- Monolithic hardware interfaces violating Interface Segregation
- Safety monitoring embedded as "just another observer" rather than architecturally independent

**2. Timing and Real-Time Debt**

- **Undocumented worst-case execution time (WCET) growth**: incremental code changes to a control loop that each individually seem minor but cumulatively erode timing margin, without WCET being re-measured after each change.
- **Blocking calls introduced into real-time paths**: a logging call, a dynamic memory allocation, or a mutex acquisition added to a control loop "just this once" for debugging convenience, and never removed—each is a well-known source of non-deterministic timing behavior in real-time systems.
- **Priority inversion risks**: shared resources accessed by both high- and low-priority tasks without proper priority inheritance protocols, a classic real-time systems hazard that can silently exist in a codebase until a specific timing coincidence triggers it in the field.

**3. Hardware Coupling Debt**

- **HAL erosion**: hardware-specific conditionals (`if (hardware_rev == "RevB")`) creeping into high-level logic over time, undermining a Hardware Abstraction Layer that was cleanly designed at project start—a gradual erosion rather than a single bad decision.
- **Calibration/configuration drift**: per-device configuration files diverging from the schema-versioned structure originally established, accumulating undocumented one-off overrides that make fleet-wide configuration auditing increasingly difficult.

**4. Safety and Verification Debt**

- **Stale hazard analysis**: hazard log entries and their linked requirements not revisited after architecture or requirement changes that plausibly affect them—the traceability exists on paper but no longer reflects the system's actual current state.
- **Skipped or superficial re-verification after "small" changes**: a change classified as low-risk and absorbed into standard sprint velocity without the safety-impact triage that changing-requirements management practices call for, gradually normalizing under-verification of changes that do, in fact, touch safety-relevant paths.
- **Deviation/waiver accumulation without re-review**: MISRA or coding-standard deviations approved once, never revisited even as surrounding code changes in ways that could invalidate the original deviation's justification.

**5. Testing and Verification Infrastructure Debt**

- **Simulation/reality gap growth**: simulation environments not kept in sync with actual hardware behavior changes (updated actuator dynamics, sensor noise characteristics), causing simulation-based test results to silently diverge from real-world validity over time.
- **Flaky or skipped HIL tests**: intermittently failing hardware-in-the-loop tests disabled or ignored "temporarily" rather than root-caused, accumulating an increasing set of untrusted or bypassed safety-relevant test coverage.

### Techniques for Identifying Technical Debt Systematically

```mermaid
flowchart TD
    A[Technical Debt Identification] --> B[Automated Static Analysis:<br/>MISRA compliance drift, complexity metrics]
    A --> C[WCET/timing regression tracking<br/>across releases]
    A --> D[Traceability audit:<br/>hazard-to-requirement-to-verification gaps]
    A --> E[Code review pattern mining:<br/>recurring reviewer comments, deviation frequency]
    A --> F[Incident/near-miss postmortem themes]
    B --> G[Debt Register with<br/>Safety/Hardware Risk Tagging]
    C --> G
    D --> G
    E --> G
    F --> G
```

**1. Automated Static Analysis Trend Tracking**

Rather than treating a single static-analysis pass as pass/fail, tracking metrics *over time* (cyclomatic complexity trends, MISRA deviation counts, coupling metrics) surfaces gradual architectural erosion that a single snapshot analysis misses—a HAL conditional creeping in doesn't fail any single build, but a rising trend of hardware-specific conditionals in high-level modules is a detectable signal.

**2. WCET and Timing Regression Tracking**

Recording worst-case execution time measurements for safety-relevant control loops at each release (not just verifying against a threshold pass/fail) allows detecting a slow, cumulative margin erosion trend before it crosses the actual safety-derived threshold—catching the debt while there's still time to address it deliberately rather than as an emergency fix after a near-miss.

**3. Traceability Audits**

Periodically (not just at major milestones) auditing the hazard-to-requirement-to-verification traceability matrix for gaps—unlinked requirements, stale verification dates relative to subsequent code changes, deviations without recent re-review—surfaces safety-relevant documentation debt before it's discovered during an actual certification audit or incident investigation, when the cost of discovery is much higher.

**4. Code Review Pattern Mining**

Recurring reviewer comments across many pull requests (e.g., repeatedly flagging the same kind of HAL violation, or repeatedly noting missing fault-transition handling in FSM changes) indicate a systemic pattern worth addressing structurally, rather than each instance being fixed ad hoc without ever addressing the root design or process gap generating the recurring comment.

**5. Incident and Near-Miss Postmortem Themes**

Field incidents and near-misses, when postmortemed properly, frequently reveal technical debt that had been silently accumulating (a timing margin that had eroded, a HAL abstraction that had been bypassed)—treating postmortems as a debt-discovery input, not just an incident-closure formality, connects real-world evidence back into the debt register.

### Prioritizing Robotics Technical Debt

A practical prioritization framework weighs debt items on two axes distinctly from typical software debt prioritization:

| Debt Item | Maintainability Cost | Safety/Hardware Risk | Priority |
| --- | --- | --- | --- |
| HAL conditional creep in navigation module | Medium | Medium (branch divergence risk) | Address in next planned refactor cycle |
| Blocking logging call in control loop | Low | High (timing margin erosion) | Address immediately, treat as safety-relevant fix |
| Stale hazard log entries post-architecture change | Low (doesn't slow feature work) | High (undermines audit/certification validity) | Address before next certification milestone |
| Verbose but functionally correct legacy module | High | Low | Defer, standard backlog prioritization |

**Key Points**

- The key departure from typical software debt prioritization: **maintainability cost and safety/hardware risk are independent axes**, and a debt item can be low-maintainability-cost but high-safety-risk (the blocking logging call example)—prioritization frameworks that only weigh "how much does this slow us down" will systematically under-prioritize exactly the debt items that matter most in this domain.
- Debt items flagged as high safety/hardware risk should generally be routed through the same change-control rigor as any other safety-relevant change (see managing changing requirements iteratively), not absorbed into standard technical-debt-backlog grooming.

### Maintaining a Debt Register with Risk Tagging

**Key Points**

- A useful practice is maintaining an explicit, living technical debt register (not just scattered code comments or informal team knowledge) with each item tagged for safety/hardware-coupling risk, similarly to how requirements and hazards are formally tracked—this makes the debt visible to planning and safety review processes rather than existing only in individual engineers' awareness, which is lost as team membership changes over time.
- Items tagged high safety/hardware risk should be reviewed at a defined cadence (e.g., each release or safety review cycle) explicitly, rather than left to compete unprioritized against low-risk maintainability debt in a generic backlog.

### Common Anti-Patterns in Debt Management Itself

- **Treating all technical debt as equally deferrable**, missing that some debt items directly threaten previously-verified safety margins and cannot simply wait for "when there's time."
- **No systematic tracking mechanism**, relying on tribal knowledge of "that part of the codebase is bad" that is lost as engineers leave the team.
- **Static, one-time debt assessment** rather than trend-tracked metrics (WCET, complexity, deviation counts) that reveal gradual erosion before it becomes acute.
- **Fixing debt items ad hoc as individually encountered** without recognizing recurring patterns that indicate a systemic root cause (a HAL that's structurally too easy to bypass, a review process that isn't catching a particular class of issue) warranting a structural fix rather than repeated point fixes.
- **Postmortems that stop at the immediate incident cause** without tracing back to the underlying technical debt that enabled it, missing the opportunity to feed real-world evidence into debt prioritization.

**Conclusion**

Identifying and managing technical debt in robotics requires recognizing that some debt categories—timing margin erosion, HAL abstraction erosion, stale hazard/traceability documentation—carry safety and certification risk independent of their maintainability cost, and therefore need risk-tagged tracking and prioritization distinct from typical software debt management. Systematic identification techniques (trend-tracked static analysis, WCET regression tracking, traceability audits, code review pattern mining, and incident postmortem analysis) surface debt before it silently erodes previously-verified margins, and a living, risk-tagged debt register keeps this visibility persistent across team changes rather than relying on informal tribal knowledge that inevitably degrades over time.

**Related Topics**

- Code Review Practices for Safety-Relevant Code
- Managing Changing Requirements in Iterative Development
- SOLID Principles Applied to Robotic Codebases
- Design Patterns for Hardware Abstraction Layers
- Real-time scheduling and worst-case execution time analysis
- Requirements Traceability Across Hardware and Software
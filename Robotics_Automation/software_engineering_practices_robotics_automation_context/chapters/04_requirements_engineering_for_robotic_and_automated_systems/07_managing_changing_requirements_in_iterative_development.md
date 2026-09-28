## Managing Changing Requirements in Iterative Development

### Overview

Iterative development practices (agile sprints, incremental prototyping, continuous stakeholder feedback loops) are widely used in robotics and automation, but they interact with a domain-specific constraint that pure software agile methodologies don't face: requirement changes in a hardware-coupled, safety-relevant system can invalidate prior verification evidence, hazard analyses, and certification artifacts—not just require new code. Managing changing requirements iteratively means balancing development agility against the need to preserve auditable rigor whenever a change touches safety-relevant or hardware-coupled territory.

### Why Requirement Change Is Harder in Robotics Than Pure Software

**Key Points**

- A software-only requirement change typically invalidates a bounded set of unit/integration tests, re-run automatically in CI within minutes.
- A robotics requirement change can invalidate: prior hazard analysis conclusions, physical test rig configurations, HIL test suites requiring hours-to-days to re-run, certification evidence already submitted to a regulatory body, and hardware selections (actuators, sensors) that assumed the prior requirement.
- The cost asymmetry means "just iterate and see" is a riskier default posture in this domain than in pure software—change absorption needs a deliberate process, not just fast re-testing.

### Classifying Requirement Changes by Impact

Not all requirement changes carry the same weight. A practical first step in managing iterative change is classifying each proposed change by its blast radius before deciding how to process it.

```mermaid
flowchart TD
    A[Proposed Requirement Change] --> B{Affects safety-relevant<br/>or hazard-derived requirement?}
    B -- Yes --> C[Full change control process:<br/>re-run hazard analysis impact,<br/>safety review, re-verification]
    B -- No --> D{Affects hardware selection<br/>or physical interface?}
    D -- Yes --> E[Cross-domain impact review:<br/>hardware + software re-verification]
    D -- No --> F{Affects only software behavior,<br/>no hardware/safety coupling?}
    F -- Yes --> G[Standard iterative process:<br/>update, re-test, merge]
```

**Key Points**

- This triage should happen *before* implementation begins, not after—starting work on a change and discovering mid-sprint that it touches a hazard-derived requirement wastes iteration cycles and risks incomplete safety re-assessment under time pressure.
- Changes in category C (safety-relevant) generally cannot be absorbed at normal sprint velocity; teams should explicitly account for this by not committing to sprint timelines for such changes until the safety impact assessment itself is complete.

### Requirement Change Control Workflow

For changes touching safety-relevant or hazard-derived requirements, a structured change control process—distinct from a normal backlog-grooming iteration—is typically warranted:



```
Change Request: CR-0142
Requirement Affected: REQ-SAF-041 (velocity limit near operator)
Proposed Change: Reduce required detection-to-stop response time
                 from 150ms to 100ms to support higher approach speeds

Impact Assessment:
  - Hazard Analysis: Re-assess H-014 risk calculation with new
    timing assumption — requires safety engineer review
  - Hardware: Confirm safety-rated scanner sampling rate supports
    100ms detection latency (may require sensor spec re-verification)
  - Software: Control loop and stop-triggering logic re-verification
    against new timing bound (REQ-SW re-test)
  - Certification: If already submitted for certification, assess
    whether this constitutes a "significant change" requiring
    re-submission (per applicable regulatory guidance)

Disposition: Approved for implementation, scheduled as a
             dedicated safety-impact sprint (not absorbed into
             standard sprint capacity), safety engineer assigned
             as required reviewer
```

**Key Points**

- The impact assessment step should be completed and reviewed *before* the change is approved for implementation, not discovered as a surprise during the sprint that implements it.
- Explicitly flagging whether a change constitutes a "significant change" for certification purposes is critical—many certification regimes require re-notification or re-assessment for changes above a defined significance threshold, and missing this can invalidate existing certification standing.

### Preserving Traceability Through Iteration

Iterative development, by nature, produces many small requirement adjustments over time. Without deliberate practice, this erodes the traceability structures established earlier (hazard-to-requirement links, hardware/software cross-domain traces).

**Key Points**

- Each requirement change should update its associated traceability matrix entries in the same iteration the change is made, not as a deferred "documentation cleanup" task—deferred documentation updates reliably fall behind and become inaccurate.
- Version the requirements baseline itself (not just the code): a tagged requirements baseline corresponding to each released/deployed software+hardware bundle allows later investigation of "what requirements were in effect for the version currently running on robot X."

### Techniques for Managing Change Velocity Without Losing Rigor

**1. Two-Track Iteration Cadence**

Rather than forcing all requirement changes through the same sprint cadence, some robotics teams adopt separate cadences: a fast track for non-safety-relevant software behavior changes (standard sprint velocity) and a slower, gated track for safety/hardware-coupled changes (explicitly scheduled with safety review built into the timeline, not squeezed into a standard sprint).

**2. Requirements Baselines and Change Batching**

Rather than continuously re-verifying against every incremental change, teams often batch a set of lower-risk changes into a periodic requirements baseline update, undergoing a single consolidated re-verification pass—balancing iteration speed against re-verification overhead, particularly for HIL/hardware tests that are slow to execute.

**3. Impact-Scoped Regression Testing**

Using the cross-domain traceability structure (see hardware/software traceability practices) to scope regression testing to only the requirements/tests actually impacted by a change, rather than either re-running the entire (often slow) HIL suite on every change or, worse, skipping re-verification to save time.

**4. Living Hazard Log as an Iteration Artifact**

Treating the hazard log/risk register as a continuously-updated artifact reviewed at defined intervals (e.g., each sprint or release boundary) rather than a one-time document—new hazards introduced by iterative changes are captured as they arise rather than accumulating undetected until a late-stage safety review.

### Stakeholder Communication During Iterative Change

**Key Points**

- Because a robotics requirement change can carry hardware/certification cost implications invisible to a non-technical stakeholder ("just move the deadline earlier" sounds simple but may require re-verifying a safety-rated sensor's response time), requirement change proposals should be communicated back to stakeholders with the impact assessment attached, not just accepted and quietly absorbed into the backlog.
- Product/project stakeholders benefit from an explicit "cost of change" categorization (the triage classification above) presented in terms they can reason about (e.g., "this change requires a 3-week safety re-assessment cycle, versus this other change which fits in the next sprint") rather than technical jargon alone.

### Common Anti-Patterns

- **Absorbing all requirement changes into standard sprint velocity regardless of safety/hardware impact**, leading to rushed or skipped hazard re-assessment under sprint deadline pressure.
- **Deferring traceability matrix updates** as a "later cleanup" task, resulting in traceability that no longer reflects the actual current requirement set by the time it's needed for an audit or incident investigation.
- **Treating certification submissions as a one-time event** disconnected from the ongoing iterative process, discovering only much later that an iterative change constituted a "significant change" requiring re-notification that was never filed.
- **Full HIL re-verification on every minor change** (over-conservative), consuming so much cycle time that teams are incentivized to bypass the process for "small" changes—undermining the very rigor the process exists to protect.
- **No hazard log review cadence**, allowing new hazards introduced by incremental changes to accumulate unnoticed until a late, expensive discovery.

**Conclusion**

Managing changing requirements iteratively in robotics requires an explicit triage step—classifying each change by whether it touches safety-relevant, hazard-derived, or hardware-coupled territory—before committing to a development cadence for that change. Safety/hardware-relevant changes generally warrant a distinct, slower-gated process with explicit impact assessment and updated traceability, while non-safety software-only changes can proceed at standard iterative velocity. The core discipline is keeping traceability and hazard analysis artifacts continuously current *within* the iteration cycle itself, rather than treating them as periodic catch-up documentation exercises. [Inference] The specific cadence split (two-track vs. single unified process with per-change gating) generally depends on organizational scale and the proportion of safety-relevant work, rather than one model being universally preferable.

**Related Topics**

- Safety and Hazard-Derived Requirements
- Requirements Traceability Across Hardware and Software
- Trunk-Based Development for Continuously Deployed Robots
- Versioning Firmware, Software, and Configuration Together
- Change impact analysis for certified/frozen software baselines
- Writing Verifiable Acceptance Criteria for Robotic Behaviors
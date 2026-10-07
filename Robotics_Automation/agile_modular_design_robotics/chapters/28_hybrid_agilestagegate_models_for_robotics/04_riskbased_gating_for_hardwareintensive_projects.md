## Risk-Based Gating for Hardware-Intensive Projects

### Overview

Risk-based gating adapts Stage-Gate's uniform, criteria-based gate reviews (established under stage-gate process fundamentals) so that gate rigor, frequency, and evidence requirements scale with a project's actual risk profile rather than applying a fixed, one-size-fits-all gate structure to every project regardless of its risk characteristics. For hardware-intensive robotics programs, where risk sources include technical uncertainty, long-lead procurement (managing long-lead-time components), cross-discipline integration (coordinating multiple agile teams), and capital commitment, calibrating gate intensity to risk is what keeps the hybrid model from imposing Stage-Gate's heaviest governance overhead uniformly, even on low-risk work.

```plaintext
===MERMAID_DIAGRAM">
flowchart TD
    A[Project/Work Item] --> B{Assess Risk Profile}
    B -->|Low technical + low capital risk| C[Lightweight Gate:<br/>async review, minimal criteria]
    B -->|Moderate risk| D[Standard Gate:<br/>as in stage-gate fundamentals]
    B -->|High technical or capital risk| E[Intensive Gate:<br/>full committee, TRL evidence, contingency review]
```

### Why Uniform Gating Is a Poor Fit for Mixed-Risk Robotics Programs

**Key Points**

- A robotics program simultaneously contains low-risk work (a UI refinement, a well-understood firmware refactor) and high-risk work (a novel actuator design, a long-lead custom sensor, a first-of-its-kind mechanical assembly) — applying identical gate rigor to both wastes governance effort on the low-risk work (a form of Lean's "extra processing" waste) while potentially under-scrutinizing the genuinely high-risk work if gate criteria were calibrated to an average rather than to actual risk.
- This is the direct governance-layer analog of Lean's "eliminate waste" principle applied to Stage-Gate itself: fixed, maximal gate rigor applied uniformly is itself a waste category when much of a program's work does not carry the risk profile that rigor was designed to manage.
- [Inference: the appropriate calibration threshold between "lightweight" and "intensive" gating is program- and organization-specific, generally informed by the same risk dimensions discussed below, but no universal numeric threshold applies across all hardware-intensive programs.]

### Core Risk Dimensions for Calibrating Gate Intensity

| Risk Dimension | Low Risk Indicator | High Risk Indicator |
| --- | --- | --- |
| Technical novelty | Well-understood, previously validated design pattern | Novel mechanism, unproven at this scale/context |
| Reversibility | Software-dominant, cheap to change (per the applicability of XP practices to hardware) | Physical, fabrication-committed, expensive to reverse |
| Lead time | Short, internally-controlled iteration | Long-lead procurement (per managing long-lead-time components) |
| Cross-discipline dependency | Self-contained within one discipline | Spans multiple disciplines via interface contracts (per coordinating multiple agile teams) |
| Capital/resource commitment | Low incremental cost to proceed | Significant tooling, fabrication, or certification cost |
| Safety/regulatory exposure | No safety-critical function | Safety-critical or regulated function |

**Key Points**

- These dimensions are largely the same structural properties already established as driving the fundamental challenges of agile in physical product development — risk-based gating essentially operationalizes those challenge dimensions directly into a governance calibration tool, rather than introducing a separate risk taxonomy.
- A work item scoring high on multiple dimensions simultaneously (e.g., a novel, long-lead, safety-critical actuator) warrants the most intensive gate treatment; a work item scoring low across dimensions (e.g., a well-understood firmware feature with no physical dependency) may warrant a substantially lighter gate, or in some implementations, no formal Stage-Gate-style gate at all, relying instead on the item's own Sprint Review and ordinary backlog flow.

### Three Tiers of Gate Intensity

```mermaid
flowchart LR
    A[Lightweight Gate] --> B[Standard Gate]
    B --> C[Intensive Gate]
    A -.->|Async sign-off,<br/>Sprint Review suffices| A1[Low-risk, software-dominant<br/>or well-understood work]
    B -.->|Scheduled review,<br/>pre-defined criteria| B1[Moderate risk,<br/>standard stage-gate fundamentals]
    C -.->|Full committee,<br/>TRL evidence, contingency plan| C1[Novel, long-lead,<br/>safety-critical, capital-intensive]
```

**Key Points**

- **Lightweight gate**: for low-risk items, the standard Sprint Review — already part of ordinary agile cadence — combined with an asynchronous sign-off from a single accountable owner (rather than a full gatekeeper committee) is sufficient, avoiding the overhead of a formal Stage-Gate review for work that doesn't carry commensurate risk.
- **Standard gate**: matches the classic Stage-Gate model detailed under stage-gate process fundamentals — a scheduled review against pre-defined criteria, informed by accumulated Sprint evidence as discussed under integrating agile sprints within stage-gate milestones — appropriate for moderate-risk work where some formal go/kill authority is warranted but extensive additional evidence isn't required.
- **Intensive gate**: reserved for the highest-risk items, adding requirements beyond the standard gate — explicit Technical Readiness Level evidence (as introduced under integrating agile sprints within stage-gate milestones), a documented contingency/dual-sourcing plan (per managing long-lead-time components), and full cross-functional committee review rather than a single accountable owner's sign-off — concentrating the heaviest governance specifically where the fundamental challenges of physical development (high cost of reversal, long verification latency) are most acute.

### Applying Risk-Based Gating to Cross-Discipline Interface Contracts

Interface contracts, established as the primary coordination artifact under coordinating multiple agile teams, are a natural focal point for risk-based gate calibration, since their risk profile varies significantly by what they govern.

**Key Points**

- An interface contract governing a well-understood, previously-used connector standard between two disciplines is comparatively low risk and can proceed through a lightweight gate (a documented sign-off from both discipline leads) rather than requiring full committee review.
- An interface contract governing a novel mechanism — for instance, a new sensor-mounting geometry with tight tolerance requirements affecting both mechanical fabrication and firmware timing assumptions — carries materially higher risk given how costly a post-fabrication interface mismatch would be, and warrants the intensive gate tier, potentially including the cross-discipline pairing review discussed under XP practices' extension to hardware contexts as part of the gate evidence itself.
- This risk-based differentiation prevents the interface-contract-as-backlog-item practice established under managing shared backlogs from becoming uniformly heavyweight — most interface contracts in a mature program are incremental refinements of established patterns and don't need the same rigor as a genuinely novel one.

### Risk-Based Gating and the Design-Freeze Principle

The design-freeze mechanism central to MAHD (discussed under Agile Hardware Development framework principles) is itself a form of risk-based gating applied at the component/subsystem level: the decision of *when* to freeze a given design is properly calibrated to that component's own risk profile rather than a fixed program-wide freeze date.

**Key Points**

- A low-risk, well-understood component can reasonably freeze later, closer to the point of actual need, consistent with Lean's "decide as late as possible" principle holding with full force for that component; a high-risk, long-lead, or safety-critical component needs to freeze earlier specifically because the cost of a late-discovered defect or the schedule impact of a late-placed order is disproportionately severe for that component relative to a low-risk one.
- This produces a program where different components freeze on different, risk-calibrated schedules rather than all components freezing simultaneously at a single program-wide "design freeze" milestone — a more granular application of Stage-Gate's staged-commitment philosophy than the classic, coarser stage-level freeze implies.

### Dynamic Re-Assessment of Risk Tier

**Key Points**

- A work item's risk tier is not necessarily fixed for its entire lifecycle — an item that begins as high-risk (a novel mechanism) can be downgraded to standard or lightweight gating once early Sprints and prototyping have resolved the initial technical uncertainty that justified intensive treatment, consistent with agile's empirical, inspect-and-adapt philosophy applied to the governance layer itself.
- Conversely, an item initially assessed as low-risk can be escalated to a higher gate tier if early Sprint work surfaces unexpected complexity or cross-discipline dependency not apparent at initial risk assessment — the aging-backlog-item and blocked-state-tracking practices discussed under managing shared backlogs provide one practical signal for triggering this kind of re-assessment.
- [Inference: establishing a lightweight, low-ceremony mechanism for re-assessing and adjusting a work item's risk tier mid-stream — rather than only assessing risk once at initial backlog entry — is important for risk-based gating to remain accurate over a program's life, though the specific triggering mechanism (a Sprint Retrospective flag, an RTE escalation, a Product Owner review) is an implementation choice rather than a fixed prescription.]

### Practical Risk-Based Gating Workflow

**Key Points**

1. At backlog entry (or early Scoping/Build Business Case stage, per stage-gate process fundamentals), assess each significant work item or interface contract against the core risk dimensions above.
2. Assign an initial gate tier (lightweight, standard, or intensive) based on that assessment, and route the item's downstream Sprint planning and gate-evidence requirements accordingly.
3. For intensive-tier items, ensure long-lead and TRL-evidence practices are engaged early, consistent with managing long-lead-time components.
4. Re-assess risk tier at natural checkpoints (Sprint Reviews, stage transitions) rather than treating the initial assessment as permanent.
5. Reserve full gatekeeper committee time specifically for intensive-tier gate reviews, allowing lightweight- and standard-tier items to flow through less resource-intensive review paths — directly reducing the governance-overhead waste that motivated risk-based gating in the first place.

**Next Steps**

- Technical Readiness Level (TRL) frameworks adapted for robotics-specific risk assessment
- Contingency and dual-sourcing planning as intensive-gate evidence requirements
- Dynamic risk re-assessment triggers and lightweight escalation mechanisms
- Component-level design-freeze scheduling calibrated to individual risk profiles
- Governance committee structuring: differentiating single-owner sign-off from full committee review
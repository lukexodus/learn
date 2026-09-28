## Sequencing Change Activities with Project and Program Delivery

### Definition and Purpose

Sequencing change activities with project and program delivery is the discipline of determining the precise timing relationship between change management activities (communication, training, sponsorship engagement, resistance management, reinforcement) and the underlying technical or operational delivery milestones they support. Where the integrated change management plan establishes the overall consolidated schedule, sequencing addresses the more granular question of *dependency logic*: which change activities must follow which delivery milestones, which can run in parallel, and which carry risk if their relative order is inverted. This distinction matters because a plan can appear well-integrated at the schedule level while still containing sequencing errors that only become visible when dependencies are examined activity by activity.

### Sequencing at the Project Level vs. the Program Level

- **Project-level sequencing** concerns the internal dependency logic within a single change initiative — for example, ensuring training does not begin before a system reaches functional stability.
- **Program-level sequencing** concerns the relative timing of multiple related or concurrent initiatives within a broader program or portfolio — for example, ensuring two initiatives affecting the same population are not both requiring significant behavior change in the same quarter.

Program-level sequencing connects directly to change saturation considerations identified during readiness assessment; a change initiative that is well-sequenced internally can still fail if poorly sequenced relative to other concurrent initiatives competing for the same organizational attention.

### Core Dependency Types

Effective sequencing requires identifying the specific type of dependency linking a change activity to a delivery milestone, since different dependency types carry different risk profiles if inverted:

| Dependency Type | Description | Example |
| --- | --- | --- |
| Readiness dependency | A change activity cannot begin until a technical/operational threshold is met | Training cannot start until the system reaches defined stability |
| Sequencing dependency | One change activity must precede another, independent of technical milestones | Sponsor briefing must precede coalition briefing, which must precede broad communication |
| Timing-sensitivity dependency | An activity loses effectiveness if delivered too early or too late relative to a milestone | Go-live reassurance messaging is most effective delivered immediately before cutover, not weeks prior |
| Capacity dependency | An activity cannot be resourced simultaneously with a competing demand | Manager coaching capacity is constrained during a concurrent performance review cycle |
| Confirmation dependency | Communication should not promise a capability until it has been technically validated | Go-live communication should not describe features not yet confirmed as functional in testing |

### Standard Sequencing Logic Across a Delivery Lifecycle

```mermaid
flowchart TD
    A[Requirements/Design Phase] --> B[Sponsor briefed on business case]
    B --> C[Build/Development Phase]
    C --> D[Coalition briefed; early awareness communication]
    D --> E[Test/Stabilization Phase]
    E --> F{System reaches stability threshold?}
    F -->|No| G[Hold training and detailed communication]
    G --> E
    F -->|Yes| H[Training delivery begins]
    H --> I[Detailed 'what changes for you' communication]
    I --> J[Go-live]
    J --> K[Sponsor delivers direct go-live message]
    K --> L[Post-launch stabilization]
    L --> M[Reinforcement, recognition, refresher training]
```

This sequence illustrates the general principle that detailed, specific communication and hands-on training should typically follow technical stability, while awareness-building and sponsor engagement can and should begin considerably earlier, since they do not carry the same confirmation-dependency risk.

### Consequences of Common Sequencing Inversions

| Inversion | Typical Consequence |

<br>| Training precedes system stability | Employees trained on a version that changes before go-live; training investment partially wasted, confidence undermined |

| Detailed communication precedes technical confirmation | Communication promises capabilities that are later delayed or altered, damaging credibility |

| Broad communication precedes coalition briefing | Coalition members learn about the change from their own employees rather than from the sponsor structure, undermining their credibility as a sponsor |

| Go-live reassurance delivered too early | Message impact fades by the time employees actually need reassurance, at the point of cutover |

| Reinforcement planning begun only after go-live | Adoption gains from initial launch attention are not sustained, since no reinforcement mechanism was ready in time |

### Sequencing Change Activities Relative to Program Portfolios

At the program level, sequencing requires visibility across multiple initiatives, not just the one being planned. Typical program-level sequencing practices include:

**Key Points**

- Maintaining a shared change inventory across all initiatives affecting a given population, updated regularly rather than assembled once at the start of a single project.
- Identifying periods of concentrated behavior-change demand across multiple initiatives, and deliberately staggering major go-live events rather than allowing them to cluster.
- Prioritizing sequencing decisions based on business criticality and readiness findings when true concurrency cannot be avoided, rather than defaulting to whichever project's technical timeline happens to be ready first.
- Establishing a program-level governance forum with visibility across initiatives, distinct from any single project's own steering committee, specifically to catch sequencing conflicts that no individual project team would have visibility into on their own.

### Building a Dependency Map

A practical technique for sequencing is to explicitly map each planned change activity against its dependency type and the specific milestone or activity it depends on, rather than relying on a generic calendar-based schedule alone.

| Change Activity | Dependency Type | Depends On | Sequencing Rule |
| --- | --- | --- | --- |
| Sponsor business-case briefing | None (can begin early) | Strategy finalized | Begin as early as strategy allows |
| Coalition briefing | Sequencing | Sponsor briefing complete | Must follow sponsor briefing |
| Broad awareness communication | Sequencing | Coalition briefing complete | Must follow coalition briefing |
| Detailed role-specific communication | Confirmation | Feature/process finalized in testing | Must follow technical confirmation |
| Hands-on training | Readiness | System stability threshold met | Must follow stability threshold |
| Go-live reassurance messaging | Timing-sensitivity | Immediately pre-cutover | Optimal window, not merely "before go-live" |
| Reinforcement/recognition program | Sequencing | Adoption metrics defined and baseline captured | Must be designed before go-live, executed after |

This table format — making dependency type explicit rather than only listing target dates — is what distinguishes deliberate sequencing from a calendar schedule that happens to place activities in a plausible-looking order without verifying the underlying logic holds.

### Common Failure Modes

- **Calendar-driven rather than dependency-driven scheduling**: activities are placed on a timeline based on convenient dates or team availability, without explicitly verifying the dependency logic each placement assumes.
- **Single-project sequencing blindness**: a project team sequences its own activities correctly in isolation but has no visibility into concurrent initiatives affecting the same population, recreating the saturation risk that readiness assessment is meant to surface.
- **Static sequencing in a shifting timeline**: sequencing logic is established once, but when the underlying technical timeline shifts (a common occurrence), the dependent change activities are not systematically re-sequenced, silently reintroducing the inversions the original sequencing was designed to prevent.
- **Treating all dependencies as equivalent**: applying the same buffer or sequencing rule uniformly, rather than distinguishing readiness dependencies (hard technical gates) from timing-sensitivity dependencies (optimal windows), which require different planning responses.
- **No program-level sequencing authority**: multiple project teams each sequence their own initiative correctly, but no governance body has authority to resequence across projects when conflicts are identified, leaving the conflict unresolved despite being visible.

### Example: Sequencing Correction Across a Two-Phase System Migration

A healthcare organization plans a two-phase clinical systems migration, with Phase 1 (data migration) and Phase 2 (workflow changes for clinical staff) initially scheduled with independently developed change activities. The original schedule places clinical staff training for Phase 2 workflow changes two weeks before the Phase 1 technical cutover, based on training team calendar availability rather than a reviewed dependency relationship between the two phases. A dependency review reveals that several Phase 2 workflow changes are technically contingent on Phase 1's data migration completing successfully — meaning staff would be trained on workflows that could not actually be used until Phase 1 concludes, creating a gap between training and applicability that risks skill decay and confusion by the time Phase 2 workflows go live. Resequencing shifts Phase 2 training to begin only after Phase 1 cutover is confirmed stable, compressing the previously planned buffer between training and Phase 2 go-live but eliminating the skill-decay gap. The correction was identified specifically through dependency mapping rather than through calendar review, illustrating why sequencing analysis requires examining the logical relationship between activities and milestones, not only their placement on a timeline.

**Related Topics**

- Building an Integrated Change Management Plan
- Organizational Change Readiness Assessment
- Change Saturation and Fatigue Management
- Program-Level Change Governance
- Training Needs Analysis for Organizational Change
- Sustaining Adoption: Reinforcement and Institutionalization
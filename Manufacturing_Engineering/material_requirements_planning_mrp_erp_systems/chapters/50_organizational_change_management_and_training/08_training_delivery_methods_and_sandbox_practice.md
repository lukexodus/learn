## Training Delivery Methods and Sandbox Practice

### Overview

Training delivery and sandbox practice form the operational core of ERP/MRP end-user enablement. Delivery method selection determines knowledge retention, time-to-competency, and post-go-live support burden, while sandbox environments provide the risk-free practice space where procedural knowledge becomes muscle memory before users touch production data.

### Training Delivery Methods

#### Instructor-Led Training (ILT)

**Key Points**

- Synchronous, facilitator-driven sessions (in-person or virtual)
- Best suited for complex transactional processes (e.g., MRP exception handling, master scheduling adjustments) requiring real-time Q&A
- Enables immediate correction of misconceptions before they propagate into production errors
- Higher cost per learner-hour due to facilitator scheduling and room/platform logistics
- Scales poorly across multi-site or multi-shift manufacturing operations without repeated sessions

#### eLearning / Computer-Based Training (CBT)

**Key Points**

- Self-paced, asynchronous modules (SCORM/xAPI packages hosted on an LMS)
- Effective for standardized, low-complexity tasks: navigation, basic transaction entry, report generation
- Low marginal cost once developed; scales across shifts and geographies
- Weak at building judgment for exception scenarios (e.g., interpreting a pegging exception or a planned order firming decision) since it lacks interactive troubleshooting
- Completion rates and quiz scores are proxy metrics only — they do not confirm task proficiency

#### Train-the-Trainer (TTT)

**Key Points**

- Core project team or "super users" are trained first, then cascade training to their departments
- Preserves institutional knowledge inside the business rather than solely with external consultants
- Reduces per-site training cost for multi-plant rollouts
- Risk: message drift — each trainer may interpret procedures slightly differently, requiring standardized trainer guides and periodic re-calibration sessions

#### On-the-Job Training (OJT) / Shadowing

**Key Points**

- New or transitioning users perform live tasks under supervision of a proficient peer
- High contextual relevance since training occurs on the user's actual workflow and data
- Risk of reinforcing bad habits if the shadowed employee has informal workarounds that deviate from the designed process
- Best used as a reinforcement layer after formal training, not as the primary method for critical planning transactions

#### Blended / Hybrid Delivery

**Key Points**

- Combines eLearning for foundational concepts with ILT for hands-on application and sandbox practice for reinforcement
- Widely regarded as the most effective model for ERP rollouts because it matches delivery intensity to task complexity
- Typical sequence: eLearning (navigation/terminology) → ILT (process walkthrough) → sandbox practice (independent repetition) → OJT (production reinforcement)

### Sandbox Environment Design

A training sandbox is a non-production instance (or isolated environment/client) of the ERP/MRP system, seeded with realistic but non-sensitive data, where users can execute transactions without affecting live inventory, planning, or financial records.

#### Core Requirements

- **Data Realism**: Item masters, BOMs, routings, and open orders should mirror production complexity (multi-level BOMs, lead times, lot sizing rules) so that exercises expose learners to real system behavior, including MRP exception messages
- **Isolation**: No integration to live interfaces (EDI, financial postings, warehouse automation) to prevent accidental external transmission during practice
- **Reset Capability**: Ability to refresh the sandbox to a known baseline state between training cohorts or sessions, typically via a scheduled copy-back from a curated "gold" dataset
- **Role-Based Scenarios**: Sandbox exercises should be scoped to the learner's assigned security role (planner, buyer, shop floor operator) to build familiarity with the exact screens and transactions they will use

#### Common Sandbox Exercise Types for MRP

| Exercise Type | Purpose |
| --- | --- |
| Guided transaction walkthrough | Step-by-step replication of a documented procedure (e.g., firming a planned order) |
| Exception-message triage | Present a queue of MRP action messages (reschedule in/out, cancel) and require correct disposition |
| Scenario-based simulation | Inject a demand spike or supply disruption and have learners run MRP and interpret the regenerated plan |
| Error-recovery drill | Intentionally introduce a data error (e.g., incorrect lead time) and have learners diagnose the downstream planning impact |

**Example**

A planner-track sandbox exercise: learners are given a work order with a component shortage. They must (1) run the MRP regeneration, (2) locate the resulting exception message, (3) evaluate whether to expedite the purchase order or substitute an alternate component per policy, and (4) document the action taken in the system notes field.

### Delivery Method Selection Framework

```mermaid
flowchart TD
    A[Assess Task Complexity] --> B{Is task high-frequency<br/>and standardized?}
    B -->|Yes| C[eLearning/CBT]
    B -->|No| D{Does task require<br/>judgment or exception handling?}
    D -->|Yes| E[Instructor-Led Training]
    D -->|No| F[Job Aid + OJT]
    E --> G[Sandbox Practice]
    C --> G
    G --> H{Competency Demonstrated?}
    H -->|No| E
    H -->|Yes| I[OJT Reinforcement in Production]
```

### Measuring Training Effectiveness

- **Knowledge checks**: quizzes embedded in eLearning confirm conceptual understanding only
- **Task-based assessment**: observed or logged sandbox transaction completion (correct steps, correct sequence, correct outcome) is the more reliable proficiency signal for MRP-critical roles
- **Time-to-proficiency**: measured as elapsed time from training completion to independent, error-free execution of core transactions in production
- **Post-go-live error rate**: transaction errors or help-desk tickets per user in the first 30/60/90 days, segmented by training cohort, can retroactively validate which delivery method produced better outcomes [Inference — this requires deliberate cohort tagging during rollout, which is not universal practice]

**Next Steps**

- Training Needs Assessment and Role-Based Curriculum Mapping
- Super User Program Design and Governance
- Change Impact Assessment and Stakeholder Readiness
- Post-Go-Live Support Model and Help Desk Tiering
- Training Content Maintenance and Version Control for System Upgrades
## Architecture Decision Records


### Overview

An **Architecture Decision Record (ADR)** is a short, durable document that captures a single architecturally significant decision together with its context, the alternatives considered, and the consequences of the choice. A collection of ADRs forms a **decision log**: a chronological, append-mostly history of *why* the architecture looks the way it does.

The practice was popularized by Michael Nygard in his 2011 article "Documenting Architecture Decisions." It has since become a common lightweight technique in software and systems engineering. It is notation-independent and tool-independent: an ADR is prose, usually in Markdown or AsciiDoc, stored beside the code it describes.

Diagrams and models describe the **what** of an architecture. ADRs record the **why**. Without them, teams lose the rationale behind constraints, rejected options, and trade-offs, and later engineers either blindly preserve decisions they do not understand or reverse them without knowing the forces that shaped them.

**Key Points**

- One ADR records **one decision**. Related decisions are separate ADRs that link to each other.
- ADRs are **immutable once accepted**, apart from status changes and links. A changed decision is recorded as a *new* ADR that supersedes the old one, which preserves history.
- The most valuable content is usually the **context** and the **rejected alternatives**, not the decision statement itself.
- ADRs complement, and do not replace, structure and behavior views such as C4, UML, SysML, AADL, or Arcadia/Capella models. They are also commonly used as the content of the "Architecture Decisions" section of the arc42 template.
- *[Unverified: the precise publication details of the original article and the current state of any community tooling. Verify against the original sources and each tool's repository.]*

---

### What Counts as Architecturally Significant

An **Architecturally Significant Decision** is one that affects the structure, key quality attributes, dependencies, interfaces, or construction techniques of the system, and is costly to reverse. A useful test is to ask whether the decision meets any of these criteria:

| Criterion | Question | Robotics/automation example |
| --- | --- | --- |
| Structural impact | Does it change the decomposition or the allocation of responsibilities? | Separate safety controller from motion controller |
| Quality-attribute impact | Does it strongly affect safety, timing, availability, security, or maintainability? | Fixed-priority scheduling on the MCU |
| Cost of reversal | Would reversing it later require major rework, recertification, or hardware changes? | Choice of field bus (CAN vs. EtherCAT) |
| Interface or dependency impact | Does it fix an interface or a critical external dependency? | Adopt ROS 2 as on-robot middleware |
| Cross-team impact | Does it constrain several teams or suppliers? | Message schema and versioning policy |
| Regulatory or certification impact | Does it affect compliance evidence? | Use of a pre-certified RTOS *(applicable standards are project- and jurisdiction-specific)* |

Decisions that are cheap to reverse, purely local to one module, or fully dictated by team convention normally do not need an ADR.

---

### Anatomy of an ADR

#### The Nygard Template

The original lightweight format has five parts:

| Field | Purpose |
| --- | --- |
| **Title** | A short noun phrase naming the decision, prefixed with a sequence number (for example `ADR-007: Use CAN for motion commands`) |
| **Status** | Where the decision stands: `Proposed`, `Accepted`, `Deprecated`, or `Superseded by ADR-NNN` |
| **Context** | The forces at play: requirements, constraints, quality goals, technical and organizational circumstances. Written in neutral, factual language |
| **Decision** | The response to those forces, written in full sentences in the active voice ("We will ...") |
| **Consequences** | The resulting context after applying the decision, including positive, negative, and neutral effects |

#### Extended Fields

Many teams add fields when the extra structure earns its keep:

| Field | Purpose |
| --- | --- |
| Date | When the decision was made or last changed |
| Deciders / participants | Who was involved, useful for follow-up questions |
| Options considered | The alternatives, each with pros and cons |
| Decision drivers | The ranked criteria used to choose |
| Related decisions / links | Superseded, superseding, and dependent ADRs, requirements, or issues |
| Validation | How and when the decision will be checked (tests, measurements, reviews) |
| Confirmation | Evidence that the implementation follows the decision |

#### Example ADR (Robotics)

*[Inference: this is a pedagogical example. All technical claims and values are illustrative and must be replaced by project-specific analysis.]*

```markdown
# ADR-004: Separate safety controller from motion controller

- Status: Accepted
- Date: 2025-03-14
- Deciders: Architecture team, Safety engineer, Firmware lead

## Context

The AMR must stop safely when a person enters the protective field.
Motion control software changes frequently (tuning, new features), while
the safety function must remain stable and independently verifiable.
Running both on one processor would place the safety function inside the
scope of every motion software change.

Quality goals (ranked): 1. Safety, 2. Availability, 3. Maintainability.

## Options considered

1. **Single MCU hosting motion control and safety logic**
   - Pro: lower hardware cost, fewer interfaces
   - Con: every motion change may affect safety evidence scope
2. **Dedicated safety controller with hardwired stop path to the MCU**
   - Pro: independent verification scope, motion software can evolve freely
   - Con: added hardware cost and integration effort
3. **Software partitioning on a single processor (hypervisor/partitions)**
   - Pro: fewer physical devices
   - Con: added platform complexity; independence argument harder to make

## Decision

We will implement the Safety Supervisor on a dedicated safety controller
with a hardwired stop path to the motion controller.

## Consequences

- Positive: reduced and stable safety evidence scope; motion software can
  change without re-assessing safety logic (assessment scope depends on
  the applicable certification process).
- Negative: higher unit cost; new hardware interface to specify and test.
- Follow-ups: define the heartbeat timing (see ADR-005); update the
  deployment view.
```

---

### ADR Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Proposed
    Proposed --> Accepted: Decision approved
    Proposed --> Rejected: Not adopted (keep record)
    Accepted --> Deprecated: No longer relevant
    Accepted --> Superseded: New ADR replaces it
    Superseded --> [*]
    Deprecated --> [*]
    Rejected --> [*]
```

| Status | Meaning |
| --- | --- |
| Proposed | Under discussion; not yet binding |
| Accepted | Agreed and in force |
| Rejected | Considered and explicitly not adopted; retained so the discussion is not repeated |
| Deprecated | No longer applicable, but not replaced by a specific successor |
| Superseded | Replaced by a newer ADR, which is linked in both directions |

**Rule of thumb:** never edit the substance of an accepted ADR. Change its status and add a link to the new ADR. The historical record is the point.

---

### Decision Log and Repository Layout

A decision log is the ordered set of ADRs. Typical practices:

- Store ADRs in the **same repository** as the code or models they govern, so changes to a decision and to the implementation can be reviewed together.
- Use **sequential, zero-padded numbers** and slug-style filenames.
- Keep an **index** (a table of contents) that lists number, title, status, and date.
- For multi-repository systems, either keep a central architecture repository for cross-cutting decisions or keep repository-local ADRs and link them from a shared index.

**Illustrative layout:**

```text
docs/adr/
├── README.md                          # index and process description
├── template.md
├── 0001-record-architecture-decisions.md
├── 0002-use-ros2-as-onboard-middleware.md
├── 0003-use-can-for-motion-commands.md
├── 0004-separate-safety-controller.md
└── 0005-heartbeat-based-failsafe.md
```

**Illustrative index:**

| # | Title | Status | Date |
| --- | --- | --- | --- |
| 0001 | Record architecture decisions | Accepted | 2025-01-10 |
| 0002 | Use ROS 2 as on-board middleware | Accepted | 2025-01-24 |
| 0003 | Use CAN for motion commands | Superseded by 0006 | 2025-02-05 |
| 0004 | Separate safety controller | Accepted | 2025-03-14 |
| 0005 | Heartbeat-based fail-safe | Accepted | 2025-03-21 |
| 0006 | Use EtherCAT for motion commands | Accepted | 2025-08-02 |

The first ADR conventionally records the decision **to use ADRs** and the chosen template.

---

### Common Templates and Formats

| Template | Character | Notes |
| --- | --- | --- |
| **Nygard** | Minimal: title, status, context, decision, consequences | Best default for small teams |
| **MADR** (Markdown Architectural/Any Decision Records) | Adds decision drivers, considered options with pros and cons, and confirmation | Widely used, has minimal and full variants *(verify the current version and fields)* |
| **Y-Statement** | One structured sentence: "In the context of *X*, facing *Y*, we decided for *Z* and neglected *W*, to achieve *Q*, accepting *D*" | Useful for compact log entries or summaries |
| **Business Case / Tyree-Akerman style** | Adds issue, assumptions, constraints, positions, argument, implications, related requirements | Heavier; suits regulated or high-ceremony environments |
| **Decision table in arc42 section 9** | A table with one row per decision | Lightweight overview, with details linked |

**Y-Statement example:**

> In the context of *safety-critical obstacle response on the AMR*, facing *frequent changes to motion software*, we decided for *a dedicated safety controller with a hardwired stop path* and neglected *a single-MCU design and software partitioning*, to achieve *an independent and stable safety verification scope*, accepting *higher hardware cost and integration effort*.

---

### Writing Good ADRs

| Guideline | Rationale |
| --- | --- |
| **One decision per record** | Keeps status, links, and supersession clear |
| **Write the context neutrally and completely** | Future readers must reconstruct the forces without insider knowledge |
| **State the decision in active voice** | "We will use X" is unambiguous |
| **Record real alternatives, including why they lost** | Prevents repeated debate and shows the reasoning was considered |
| **Be honest about negative consequences** | Trade-offs are the substance of architecture |
| **Make drivers explicit and ranked** | Links the choice to quality goals |
| **Keep records short** | Roughly one to two pages is common. Link to detailed analyses instead of embedding them |
| **Include evidence where available** | Measurements, prototypes, benchmarks, or analysis results *(mark estimates as estimates)* |
| **Date the record and name the deciders** | Provides provenance |
| **Write at decision time, not months later** | Rationale is forgotten quickly |

**Quality checklist ("is this ADR ready?")**

1. Is the problem or need clear without reading anything else?
2. Are the decision drivers and constraints listed?
3. Were at least two genuine options considered?
4. Is the decision unambiguous and actionable?
5. Are consequences, including downsides, stated?
6. Are links to related ADRs, requirements, or issues present?
7. Is the status correct?

---

### The ADR Process

```mermaid
flowchart TD
    A["1. Identify an architecturally significant question"] --> B["2. Draft ADR as Proposed<br/>(context, drivers, options)"]
    B --> C["3. Gather evidence<br/>(prototype, analysis, measurement)"]
    C --> D["4. Review with stakeholders<br/>(pull request or design review)"]
    D --> E{"5. Consensus or decision authority?"}
    E -->|"Revise"| B
    E -->|"Reject"| F["Mark Rejected, keep record"]
    E -->|"Accept"| G["6. Mark Accepted, merge"]
    G --> H["7. Implement and update models/diagrams"]
    H --> I["8. Validate and monitor"]
    I --> J{"9. Assumptions still valid?"}
    J -->|"Yes"| I
    J -->|"No"| K["10. New ADR supersedes the old one"]
    K --> B
```

**Practical points**

- **Use pull requests for review.** The discussion, approvals, and history are captured alongside the change.
- **Define decision authority.** Consensus is ideal, but the team should state who decides when consensus fails (for example the lead architect or an architecture board), to avoid stalled decisions.
- **Timebox.** Decisions delayed too long become decisions made by default. A commonly cited heuristic is to decide at the *last responsible moment*, when the cost of deferring exceeds the benefit of waiting for more information.
- **Trigger conditions.** Record under which circumstances a decision should be revisited (for example a supplier change or a measured timing violation).

---

### ADRs in Robotics and Automation

Robotics and cyber-physical projects have decision categories where ADRs are especially valuable, because hardware commitments and certification effects make reversal expensive. *[Inference: the categories below are common practice, not a standard taxonomy.]*

| Decision category | Example ADR topics |
| --- | --- |
| Compute platform and allocation | Edge computer selection; MCU vs. SoC for control; GPU use for perception |
| Real-time strategy | RTOS vs. Linux with real-time patches; scheduling policy; time synchronization approach |
| Middleware and communication | ROS 2 vs. custom messaging; DDS vendor and QoS profile; CAN vs. EtherCAT vs. Ethernet/TSN |
| Safety architecture | Independent safety controller; heartbeat design; safe-state definition; diagnostic strategy |
| Autonomy stack | Planner algorithm and plugin architecture; localization approach; map representation |
| Fault tolerance | Redundancy scheme; degraded-mode behavior; watchdog design |
| Security | Authentication method; secure boot; update signing |
| Update and deployment | OTA update strategy; rollback; versioning of firmware and interfaces |
| Simulation and testing | Simulator selection; hardware-in-the-loop setup |
| Data and interfaces | Message schema versioning; time-series storage; map storage |
| Third-party dependencies | Sensor SDK adoption; open-source component licensing and lifecycle |

**Robotics-specific content worth including in the ADR body:**

- **Timing evidence**: measured or analyzed latency and execution-time figures, labeled as measured, estimated, or assumed.
- **Safety impact**: which safety functions or hazard-analysis items are affected, and whether the safety case needs updating *(the required process depends on the applicable standards)*.
- **Hardware lead time and cost**: since these often drive the decision.
- **Verification plan**: how the decision will be validated on hardware or in simulation.

For decisions that alter safety-related components, reference the **safety documentation** from the ADR instead of duplicating safety arguments in it. An ADR is not a safety case.

---

### Relating ADRs to Other Architecture Artifacts

| Artifact | Relationship to ADRs |
| --- | --- |
| **arc42** | Section 9 (Architecture Decisions) holds or links the decision log; section 4 (Solution Strategy) summarizes the most influential ones |
| **C4 model** | Diagrams show the result of decisions; ADRs explain them. Reference ADR numbers in diagram notes or element descriptions |
| **UML / SysML** | Model elements can link to ADRs via comments, tags, or traceability relations |
| **AADL** | Analysis results (schedulability, latency, error propagation) supply the evidence cited in the ADR context and consequences |
| **Arcadia / Capella** | Viewpoint analyses and trade-off studies feed ADRs; model elements can reference ADR identifiers |
| **Requirements** | The context cites the requirements and quality goals that drive the decision |
| **ATAM and quality scenarios** | Provide structured trade-off analysis whose outcome is recorded as ADRs |
| **Risk register** | Consequences that introduce risk or technical debt appear in the risks list |
| **Issue tracker / pull requests** | Implementation work links back to the ADR |

```mermaid
flowchart LR
    REQ["Requirements and quality goals"] --> ADR["ADR<br/>(decision + rationale)"]
    ANA["Analysis and prototypes<br/>(AADL, benchmarks)"] --> ADR
    ADR --> MOD["Models and diagrams<br/>(C4, UML, SysML, Capella)"]
    ADR --> DOC["arc42 sections 4, 8, 9"]
    ADR --> IMPL["Implementation<br/>(code, firmware, hardware)"]
    ADR --> RISK["Risks and technical debt"]
    IMPL --> VER["Verification results"]
    VER -.->|"assumptions invalidated"| ADR
```

---

### Tooling and Automation

| Tool / approach | Purpose *(verify current status before adopting)* |
| --- | --- |
| **adr-tools** (shell scripts) | Create, number, link, and supersede ADRs from the command line |
| **log4brains** | Publishes ADRs as a browsable static site and provides a CLI *(verify maintenance status)* |
| **MADR templates** | Ready-to-use Markdown templates |
| **Structurizr** | Can attach decision records to C4 model elements *(verify current feature set)* |
| **docs-as-code toolchains** | Render ADRs together with the rest of the documentation |
| **Wikis / Confluence** | Usable, but harder to review and version alongside code |

**Simple automation ideas** *(illustrative; adapt to your CI system)*:

- A CI check that every ADR file has a valid status and a unique number.
- A check that superseded ADRs link to their successors, and vice versa.
- Automatic generation of the index table from file front matter.
- A pull request template that asks "Does this change require an ADR?"

**Illustrative front matter for machine-readable ADRs:**

```yaml
---
id: ADR-0004
title: Separate safety controller from motion controller
status: accepted
date: 2025-03-14
supersedes: []
superseded_by: null
related: [ADR-0005]
tags: [safety, hardware, deployment]
---
```

---

### Governance and Review

- **Ownership.** Assign an owner (individual or architecture group) for the decision log. Owners keep the index accurate and ensure ADRs are written.
- **Lightweight by default.** Avoid heavy approval boards for routine decisions. Use escalation only for decisions with broad, costly, or safety-relevant impact.
- **Periodic review.** Revisit decisions on a cadence (for example at milestone boundaries) and whenever a trigger condition occurs. Mark obsolete ones as deprecated or superseded.
- **Onboarding.** New team members can read the log chronologically to understand the evolution of the system.
- **Traceability for audits.** In regulated domains, a consistent decision log supports design-review evidence. It does not replace process-mandated documentation *(requirements vary by standard and organization)*.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Writing ADRs after the fact from memory | Lost rationale, revisionist history | Write during the decision, and start as `Proposed` |
| Recording only the decision, not the alternatives | Debates repeat; reasoning is invisible | Always list options and why they were rejected |
| Editing accepted ADRs in place | Broken history | Supersede with a new ADR |
| Decisions bundled into one large record | Unclear status and links | One decision per ADR |
| Too many trivial ADRs | Noise; the log is ignored | Apply the significance test |
| ADRs stored apart from the code | Drift and low visibility | Keep them in the repository and review through pull requests |
| No index or discoverability | Records exist but nobody reads them | Maintain an index and link from architecture docs |
| Vague consequences | Trade-offs hidden | Explicitly list positive and negative effects |
| Unverified numbers presented as facts | False confidence, especially for timing and safety | Label values as measured, estimated, or assumed, and link evidence |
| No re-evaluation triggers | Stale decisions persist unchallenged | Note assumptions and revisit conditions |
| Treating the ADR as a safety case or certification artifact | False assurance | Reference formal safety documentation separately |
| Rejected proposals not recorded | The same idea returns repeatedly | Keep rejected ADRs with their rationale |

---

### Conclusion

Architecture Decision Records capture the reasoning that diagrams and code cannot: the forces, alternatives, and trade-offs behind each architecturally significant choice. Their strength is their simplicity. One short, dated, immutable-once-accepted document per decision, stored with the code, reviewed like code, and linked to the models, requirements, and analyses that support it. In robotics and automation, where compute platforms, real-time strategy, field buses, and safety architecture are costly to reverse, a disciplined decision log preserves rationale across team changes, supports design reviews, and makes it clear when changing circumstances justify revisiting a choice. ADRs work best as part of a broader documentation set, for example as the decision section of an arc42 document alongside C4 views and analysis models.

**Related Topics**

- arc42 section 9 and section 4 (decision documentation and solution strategy)
- MADR and Y-Statement templates in depth
- Architecture Tradeoff Analysis Method (ATAM) and quality attribute scenarios
- Last responsible moment and decision-making under uncertainty
- Trade-off studies in Arcadia/Capella viewpoints
- Evidence-based decisions: prototyping, benchmarking, and timing analysis
- Safety case structure and referencing decisions from safety arguments
- Docs-as-code pipelines for architecture documentation
- Technical debt and risk registers linked to decisions
- Architecture governance and architecture review boards
- Traceability between requirements, decisions, models, and code
## Knowledge Management and Documentation


### Prerequisites

Knowledge management and documentation build on seven foundations. Each is refreshed briefly here.

1. **Data, information, knowledge**: *Data* is raw facts (a log entry, a number). *Information* is data given context and meaning (a report showing error rates by week). *Knowledge* is information combined with experience, judgment, and understanding that enables action (knowing why the error rate spiked and what to do about it).
2. **Explicit versus tacit knowledge**: *Explicit knowledge* can be written down and transferred as documents, code, or procedures. *Tacit knowledge* lives in people's heads and habits (intuition, craft skill, "how things really work here") and is hard to articulate. Michael Polanyi's phrase "we know more than we can tell" is the classic statement of tacit knowledge.
3. **Institutionalization**: The process by which a practice becomes embedded in funding, ownership, roles, processes, and culture so that it persists without depending on specific individuals. Knowledge practices that are not institutionalized decay once their champions leave.
4. **Key-person dependency (bus factor)**: The degree to which a capability depends on one or a few individuals. The "bus factor" is the number of people who would have to be lost before a project stalls. A low number signals knowledge concentration risk.
5. **Technical debt**: The future cost created by expedient shortcuts and decay. *Knowledge debt* is a form of it: missing, outdated, or undiscoverable documentation and understanding that slows every later change.
6. **Digital maturity**: A measure of how effectively an organization uses digital capabilities, usually scored per dimension on a scale such as 1 (ad hoc) to 5 (optimized).
7. **Lifecycle of an asset**: Assets move from planning through operation and evolution to retirement. Knowledge about an asset has its own lifecycle and must be created, maintained, and retired alongside it.

**Why these come first:** Most knowledge-management failures come from treating all knowledge as if it were a document. Without the explicit/tacit distinction, teams write documents for knowledge that cannot be captured that way, and then wonder why nothing changes.

**Checkpoint:** An engineer who has run a critical system for eight years retires. Her runbook is complete, yet the team struggles with a new type of failure. Which kind of knowledge was lost, and why did the runbook not prevent it?

*Answer:* Tacit knowledge: judgment about unusual situations, built from experience. A runbook captures explicit procedures for known cases but not the reasoning used for novel ones.

### Core Definitions

**Knowledge management (KM)** is the set of practices, roles, tools, and governance through which an organization creates, captures, organizes, shares, applies, and renews knowledge so that it can be found and used when needed.

**Documentation** is the deliberate recording of knowledge in a durable, shareable form: text, diagrams, code comments, recorded walkthroughs, templates, and structured data. It is the most common way of making explicit knowledge persist.

#### How They Relate

| Aspect | Knowledge Management | Documentation |
| --- | --- | --- |
| Scope | All knowledge, including tacit knowledge and social learning | Explicit, recorded knowledge |
| Main question | "How does the right knowledge reach the right person at the right time?" | "What should be written down, where, and in what form?" |
| Typical mechanisms | Communities of practice, mentoring, reviews, search, taxonomies | Runbooks, architecture records, guides, templates, API references |
| Failure if absent | Repeated mistakes, lost expertise, slow onboarding | Undiscoverable or inconsistent understanding |
| Failure if overdone | Bureaucracy and unused repositories | Stale, voluminous, untrusted content |

**Key Points**

- Documentation is one tool within KM, not a synonym for it.
- A document that is not found, trusted, and used has not transferred knowledge.
- The goal is *use of knowledge*, not volume of content.

### Why It Matters for Digital Maturity and Sustainability

- **Persistence of transformation**: Capabilities survive staff turnover and program closure only when their knowledge is captured and transferable. This is a core requirement of institutionalization.
- **Speed**: Findable, trusted knowledge shortens onboarding, troubleshooting, and change. [Unverified] Often-quoted figures about time workers spend searching for information vary widely by study and definition, so treat them as directional only.
- **Resilience and security**: Incident response, recovery, and compliance depend on current, accessible procedures. Outdated runbooks can turn an incident into an outage.
- **Quality and consistency**: Shared standards and decision records reduce rework and contradictory practice.
- **Debt control**: Undocumented systems carry hidden knowledge debt, which compounds technical debt.
- **Regulatory and audit readiness**: Many regimes require documented procedures, evidence, and traceability.
- **Sustainability**: Knowledge about energy use, emissions methodologies, hardware lifecycle, and decommissioning procedures must persist for sustainability work to continue beyond campaigns. Good knowledge management also reduces waste, such as duplicated work and redundant systems nobody remembers owning. A well-governed repository also avoids its own footprint: stale duplicate content and unbounded storage consume resources. [Inference]

### Theoretical Foundations

#### The SECI Model

Nonaka and Takeuchi described knowledge creation as a spiral through four conversions between tacit and explicit knowledge:

| Mode | Conversion | Digital Example |
| --- | --- | --- |
| Socialization | Tacit to tacit | Pairing, shadowing, mentoring, apprenticeship |
| Externalization | Tacit to explicit | Writing a decision record, recording an incident review, drawing an architecture diagram |
| Combination | Explicit to explicit | Merging guides into a curated handbook, building a searchable catalog |
| Internalization | Explicit to tacit | Practicing a runbook in a game day until it becomes habit |

**Key Points**

- Programs often over-invest in combination (building repositories) and under-invest in socialization and externalization, where the most valuable knowledge moves.
- The model is descriptive and widely used as a lens. Treat it as a framework for thinking, not a validated prescription. [Inference]

#### Explicit and Tacit Knowledge in Practice

| Knowledge Type | Best Capture or Transfer Mechanism |
| --- | --- |
| Procedures and standards | Written documentation, templates, automation |
| Reasoning behind decisions | Decision records, design reviews |
| Judgment in novel situations | Pairing, shadowing, case-based learning, simulations |
| Context and relationships | Communities of practice, rotations, mentoring |
| Lessons from events | Blameless post-incident reviews, retrospectives |

#### Organizational Memory

Walsh and Ungson described **organizational memory** as the stored information from an organization's history that can inform present decisions. They identified several "retention bins": individuals, culture, transformations (processes), structures, ecology (physical setting), and external archives. [Inference] The implication for practice is that knowledge sits in many places besides documents, so a documentation-only strategy captures only part of it.

#### Learning Organization and Double-Loop Learning

Argyris and Schön's distinction applies directly: *single-loop* learning corrects an action ("fix this procedure"), while *double-loop* learning questions the underlying assumptions ("should we be doing this at all?"). Knowledge systems should capture not just what was done but why, so later teams can challenge the reasoning when conditions change.

#### Communities of Practice

Wenger's concept of **communities of practice** describes groups of people who share a concern or craft and learn by interacting regularly. They are a primary mechanism for socialization and for keeping documentation honest, since practitioners notice when it no longer matches reality.

#### Knowledge Decay and Half-Life

Documented knowledge becomes stale as systems change. [Inference] A useful working idea is that different content types have different effective lifetimes: high-level principles last longer than step-by-step instructions tied to specific tool versions. Review frequency should reflect this.

### The Knowledge Lifecycle

```mermaid
flowchart LR
    A["Create or discover"] --> B["Capture and codify"]
    B --> C["Organize and tag"]
    C --> D["Share and make findable"]
    D --> E["Apply and use"]
    E --> F["Review and validate"]
    F -->|"Still accurate"| D
    F -->|"Needs change"| G["Update"]
    G --> C
    F -->|"No longer relevant"| H["Archive or retire"]
    E -.->|"New lessons"| A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="Arial, Helvetica, sans-serif">
<title>SECI Knowledge Spiral (svg_diagram)</title>
<rect x="0" y="0" width="900" height="330" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#333333">SECI Knowledge Spiral (svg_diagram)</text>
<text x="300" y="62" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">To tacit</text>
<text x="600" y="62" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">To explicit</text>
<text x="70" y="127" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">From tacit</text>
<text x="70" y="227" text-anchor="middle" font-size="12" font-weight="bold" fill="#333333">From explicit</text>
<rect x="150" y="75" width="300" height="100" rx="8" fill="#fde9c9" stroke="#c78a2c" />
<text x="300" y="105" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Socialization</text>
<text x="300" y="127" text-anchor="middle" font-size="11" fill="#1a1a1a">Pairing, shadowing, mentoring</text>
<text x="300" y="145" text-anchor="middle" font-size="11" fill="#1a1a1a">Shared experience</text>
<rect x="470" y="75" width="300" height="100" rx="8" fill="#dbe9f7" stroke="#4a7ab0" />
<text x="620" y="105" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Externalization</text>
<text x="620" y="127" text-anchor="middle" font-size="11" fill="#1a1a1a">Decision records, diagrams</text>
<text x="620" y="145" text-anchor="middle" font-size="11" fill="#1a1a1a">Post-incident reviews</text>
<rect x="150" y="185" width="300" height="100" rx="8" fill="#d9f0d9" stroke="#4b9a4b" />
<text x="300" y="215" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Internalization</text>
<text x="300" y="237" text-anchor="middle" font-size="11" fill="#1a1a1a">Practice runbooks, game days</text>
<text x="300" y="255" text-anchor="middle" font-size="11" fill="#1a1a1a">Learning by doing</text>
<rect x="470" y="185" width="300" height="100" rx="8" fill="#eadcf5" stroke="#8a5fb0" />
<text x="620" y="215" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Combination</text>
<text x="620" y="237" text-anchor="middle" font-size="11" fill="#1a1a1a">Curate handbooks, catalogs</text>
<text x="620" y="255" text-anchor="middle" font-size="11" fill="#1a1a1a">Searchable knowledge base</text>
<text x="450" y="312" text-anchor="middle" font-size="11" fill="#555555">Conceptual model after Nonaka and Takeuchi. Conversions repeat as a spiral.</text>
</svg>

### Types of Documentation

#### Documentation Taxonomy

| Type | Purpose | Typical Audience | Example |
| --- | --- | --- | --- |
| Tutorials | Teach newcomers by guided practice | New users, new hires | "Build your first service" walkthrough |
| How-to guides | Solve a specific task | Practitioners | "Rotate a database credential" |
| Reference | Describe facts precisely | Practitioners | API specification, configuration options, data dictionary |
| Explanation | Provide understanding and context | Anyone seeking the "why" | Architecture overview, design rationale |
| Runbooks and playbooks | Operate and recover systems | Operations, on-call staff | "Restore service after database failover" |
| Architecture documentation | Describe structure and decisions | Engineers, architects | Context and container diagrams, decision records |
| Policies and standards | Set mandatory rules | Everyone in scope | Security baseline, data classification standard |
| Onboarding materials | Accelerate new joiners | New staff | First-week guide, access checklist |
| Post-incident and retrospective records | Capture lessons | Teams, leadership | Blameless review with actions |
| Data documentation | Describe sources and meaning | Analysts, data engineers | Data catalog entry, lineage record |
| Sustainability documentation | Record measurement methods and procedures | Sustainability and operations teams | Emissions calculation method, hardware disposal procedure |

#### The Diátaxis Framework

The Diátaxis framework (created by Daniele Procida) separates documentation into four distinct types based on user need: **tutorials** (learning-oriented), **how-to guides** (task-oriented), **reference** (information-oriented), and **explanation** (understanding-oriented). Mixing the types in one document tends to make each less useful, for example, a tutorial cluttered with reference detail. [Inference] The framework is a widely adopted practitioner approach rather than an empirically validated standard.

#### Architecture Decision Records

An **architecture decision record (ADR)** is a short document capturing one significant decision and its context. A common structure (popularized by Michael Nygard):

| Section | Content |
| --- | --- |
| Title | Short noun phrase naming the decision |
| Status | Proposed, accepted, deprecated, or superseded |
| Context | Forces and constraints at the time |
| Decision | What was chosen |
| Consequences | Results, tradeoffs, and debt knowingly accepted |

**Example**

```markdown
# ADR-014: Use event streaming for order status updates

## Status
Accepted (supersedes ADR-009)

## Context
Order status is read by five services. Polling the order database
adds load and delays updates. The team has operated a message broker
for two years.

## Decision
Publish order status changes as events to the shared broker.
Consumers subscribe instead of polling.

## Consequences
- Lower database load and faster updates.
- Consumers must handle duplicate and out-of-order events.
- A broker outage now affects status visibility (mitigation: replay
  from the order service on recovery).
```

ADRs preserve the *reasoning*, which is the knowledge most often lost and most useful when conditions change.

#### Documentation as Code (Docs-as-Code)

**Docs-as-code** treats documentation like source code: written in plain-text formats (such as Markdown), stored in version control beside the system it describes, reviewed through pull requests, and published through automated pipelines.

| Benefit | Mechanism |
| --- | --- |
| Stays close to the change | Updating docs is part of the same change as the code |
| Reviewable and traceable | Version history and review comments |
| Automatable | Link checks, spell checks, style linters, build and publish |
| Lower friction | Engineers work in familiar tools |

Limits: non-technical contributors may find the workflow harder, so offer easier editing paths for them. [Inference]

#### Living Documentation and Generated Documentation

Some documentation can be generated from authoritative sources so it cannot drift: API references from specifications, infrastructure diagrams from code, data lineage from pipeline metadata, and configuration documentation from schemas. Generated content should be clearly marked as such, and humans should write the explanation and context that generators cannot supply.

#### Diagrams

Architecture diagrams are most useful when they follow a consistent notation and are maintained in text-based, versionable form where practical. The **C4 model** (by Simon Brown) describes software architecture at four zoom levels: context, containers, components, and code. Choose a notation, define it, and apply it consistently so readers do not need to relearn conventions.

### Knowledge Management Practices

#### Capturing Tacit Knowledge

| Practice | Description | Best For |
| --- | --- | --- |
| Pairing and mob programming | Two or more people work on the same task | Spreading judgment and context |
| Shadowing and reverse shadowing | The learner watches, then performs while the expert watches | Handover and succession |
| Structured interviews and "knowledge harvesting" | Guided conversations with experts, recorded and summarized | Retiring or rotating experts |
| Recorded walkthroughs | Short videos explaining a system or decision | Complex systems, remote teams |
| Blameless post-incident reviews | Analysis of events focused on system conditions | Learning from failure |
| After-action reviews | "What was expected, what happened, why, what next" | Projects and releases |
| Case libraries | Curated stories of past situations and responses | Judgment-heavy work |
| Rotations and secondments | People spend time in other teams | Cross-boundary context |

#### Communities of Practice and Expert Networks

- Form communities around enduring topics (data engineering, security, accessibility, green software).
- Give each community a convener, a regular rhythm, and a link to formal standards.
- Provide an expert directory so people can find who knows what.

#### Onboarding as a Knowledge Test

Onboarding exposes weaknesses in knowledge systems. If new joiners cannot become productive using the available material, the documentation is failing. A recurring practice is to ask each new joiner to fix or add to the documentation they found lacking, which keeps content current and builds contribution habits.

#### Knowledge Handover

When a person leaves a role, a structured handover reduces loss:

1. Identify critical knowledge and decisions the person holds.
2. Record decision rationale and known pitfalls.
3. Have the successor perform tasks under observation (reverse shadowing).
4. Verify access, contacts, and escalation paths.
5. Retain a defined period of availability for questions where practical.

### Information Architecture and Findability

Knowledge that cannot be found does not exist for practical purposes.

#### Core Design Elements

| Element | Description | Guidance |
| --- | --- | --- |
| Single source of truth | One authoritative location per topic | Link to it rather than copying |
| Taxonomy | Hierarchical categories | Keep shallow and based on user vocabulary |
| Metadata and tags | Owner, audience, status, last reviewed, related assets | Mandatory fields for key document types |
| Search | Full-text and filtered search | Test with real queries; review failed searches |
| Cross-linking | Links between related items | Reduces duplication and aids navigation |
| Naming conventions | Consistent, descriptive titles | Include the system or domain name |
| Content templates | Standard structure per document type | Lower effort and raise consistency |
| Access control | Permissions based on sensitivity | Avoid over-restriction that hides useful content |

#### Knowledge Graphs and Semantic Search

Organizations increasingly use *knowledge graphs* (structured networks of entities and relationships) and *semantic or vector search* to improve retrieval. These can help connect assets, owners, decisions, and documents. They also introduce maintenance cost and data-quality requirements. [Inference] Benefits depend on the quality of the underlying content and metadata, since poor sources produce poor retrieval regardless of the technology.

#### Artificial Intelligence and Knowledge Management

Retrieval-augmented generation (RAG) systems and AI assistants can answer questions over internal documentation. Key considerations:

- **Quality in, quality out**: Stale or contradictory documents lead to stale or contradictory answers.
- **Source attribution**: Answers should link to the underlying documents so users can verify them.
- **Access control**: The system must respect the same permissions as the source documents.
- **Hallucination risk**: Generated answers can be wrong or invented, so high-stakes procedures should be verified against the authoritative source. [Inference] This is a commonly observed pattern in generative systems, and its frequency varies by system and configuration.
- **Privacy and confidentiality**: Review what content is sent to external services and what data protection obligations apply. [Unverified] Provider terms and legal requirements change, so verify current policies with qualified advisers.
- **Energy**: Large-scale indexing and inference consume resources. Consider scope, efficiency, and necessity as part of sustainability governance.

### Governance of Knowledge and Documentation

#### Roles and Accountability

| Role | Responsibility |
| --- | --- |
| Knowledge owner (per asset or domain) | Accountable for the accuracy and currency of that content |
| Contributors | Create and update content as part of their normal work |
| Editors or curators | Maintain structure, quality, and consistency across a domain |
| Community conveners | Run communities of practice |
| Platform owner | Operates the repository, search, and access controls |
| Information security and records management | Set classification, retention, and disposal rules |
| Knowledge champion or sponsor | Keeps knowledge practices on leadership agendas |

#### Policies and Standards

- **What must be documented**: Define minimum documentation per asset class (for example, every production service has an owner, a runbook, an architecture overview, and a recovery procedure).
- **Where it lives**: Specify the system of record for each content type.
- **Quality standards**: Writing guidelines, templates, accessibility requirements, and review criteria.
- **Classification and retention**: Mark sensitivity levels, and define how long content is kept and when it is archived or deleted.
- **Review cadence**: Set review intervals by content type and risk.

#### Embedding Documentation in the Delivery Process

| Control | Description |
| --- | --- |
| Definition of Done includes documentation | A change is not finished until affected documents are updated |
| Pull request checklists | Reviewers confirm documentation changes accompany code changes |
| Handover acceptance gate | A capability moves to operations only when runbooks and records are verified by someone other than the author |
| Production readiness review | Check ownership, runbook, monitoring, and recovery documentation before launch |
| Incident process | Every significant incident produces a review and updates to affected documents |
| Retirement checklist | Decommissioning includes archiving or deleting knowledge and data |

#### Funding and Incentives

- Allocate explicit time for documentation and knowledge work, rather than treating it as spare-time activity.
- Recognize contributions to shared knowledge in performance reviews.
- Avoid rewarding only individual output, which discourages sharing. [Inference]

#### Records Management and Compliance

Some documents are formal **records** with legal retention requirements. Distinguish records from working documents, and apply retention and disposal schedules accordingly. Requirements vary by industry and jurisdiction, so confirm obligations with qualified advisers.

### Quality and Currency of Documentation

#### Qualities of Good Documentation

| Quality | Meaning |
| --- | --- |
| Accurate | Matches the current system and practice |
| Findable | Easy to locate through search and navigation |
| Usable | Structured for the reader's task |
| Concise | No more than needed; avoids duplication |
| Owned | A named person or team is accountable |
| Dated and versioned | Readers can judge currency |
| Tested | Procedures have been executed by someone other than the author |
| Accessible | Readable by people with different needs and tools |

#### Staleness Detection

- Show "last reviewed" dates and owners prominently.
- Automate reminders when review dates pass.
- Mark content as "unverified" or "deprecated" rather than silently leaving it.
- Run link checkers and automated checks that compare documentation against code or configuration where possible.
- Test runbooks regularly through game days or disaster recovery exercises.

#### Retirement of Content

Stale content is worse than missing content because it misleads. Archive or delete outdated pages, redirect to current versions, and avoid keeping near-duplicates. Smaller, well-pruned repositories are easier to search and also use fewer storage resources.

### Measuring Knowledge Management

Measure both *activity* and *outcomes*. Activity metrics alone invite gaming.

| Category | Example Indicators | Caution |
| --- | --- | --- |
| Coverage | Share of critical assets with an owner, runbook, and architecture record | Presence does not equal quality |
| Currency | Share of documents reviewed within their review interval | Reviews can be perfunctory |
| Findability | Search success rate, share of searches with no results or no clicks | Needs analytics and interpretation |
| Usage | Page views, unique readers, links from tickets and incident records | Views may reflect confusion |
| Quality | User ratings, "was this helpful" feedback, error reports | Low response rates |
| Resilience | Bus factor per critical system, time for a new on-call engineer to resolve a standard incident | Requires careful definition |
| Onboarding | Time to first meaningful contribution | Affected by many factors |
| Learning | Share of incidents with completed review and closed actions | Quantity does not equal learning |
| Sustainability | Repository size, share of duplicate or stale content archived | Indirect proxy |

[Inference] Goodhart's law applies: when a measure becomes a target, it can stop reflecting the underlying goal. Pair metrics and review them with qualitative feedback.

#### Bus Factor Assessment

One simple approach: for each critical system, list the individuals who can operate and change it independently. The bus factor is the smallest number of people whose absence would leave no one able to do so. Systems with a bus factor of 1 are highest priority for knowledge transfer.

**Worked example:**

| System | People Able to Operate and Change It | Bus Factor |
| --- | --- | --- |
| Pricing engine | Alice | 1 |
| Payment gateway | Bao, Carla, Dmitri | 3 |
| Reporting platform | Carla, Emeka | 2 |

The pricing engine is the priority for pairing, documentation, and cross-training.

#### Documentation Health Index

A transparent scorecard can combine several indicators. Rate each of five dimensions from 0 to 3 for a given asset: ownership, coverage, currency, findability, and tested procedures (0 absent, 1 informal, 2 defined, 3 defined and regularly exercised).

$$DHI = \frac{\sum_{i=1}^{5} s_i}{15}$$

**Worked example:** Scores of ownership 3, coverage 2, currency 1, findability 2, tested procedures 1 sum to 9.

$$DHI = \frac{9}{15} = 0.60$$

**Interpretation:** Ownership is strong, but currency and tested procedures are weak, which suggests procedures exist but may not work. Prioritize runbook testing and review cadence. The scale, equal weights, and any threshold are heuristics that must be calibrated locally. [Speculation] No universal threshold for a "healthy" index has been validated.

**Checkpoint:** Two assets both score 0.60. Why might they need different interventions?

*Answer:* The average hides the profile. One may lack ownership while the other has stale procedures. The weakest dimensions should drive action.

#### Cost of Knowledge Loss

A rough way to reason about the value of knowledge transfer is expected loss:

$$EL = P_{departure} \times C_{loss}$$

where $P_{departure}$ is the probability that a key person becomes unavailable in a period and $C_{loss}$ is the estimated cost of the resulting disruption (delays, errors, rework, and recovery effort).

**Worked example (illustrative values):** The pricing engine has $P_{departure} = 0.10$ per year and $C_{loss} = 400{,}000$ in disruption cost.

$$EL = 0.10 \times 400{,}000 = 40{,}000 \text{ per year}$$

If structured knowledge transfer costs 15,000, it is justified by expected loss reduction even if it only halves the loss. The probabilities and costs are estimates that must come from local data. [Inference]

### Worked Code Example: Documentation Staleness Audit

This script scans a documentation folder for Markdown files containing front matter with an owner and a last-reviewed date, then flags missing metadata and stale pages. It uses only the Python standard library.

**Example**

```python
import re
from datetime import date, datetime
from pathlib import Path

REVIEW_INTERVAL_DAYS = 180   # illustrative; set per content type and risk
TODAY = date(2026, 10, 5)

FRONT_MATTER = re.compile(r"^---\s*\n(.*?)\n---\s*\n", re.DOTALL)

def parse_front_matter(text: str) -> dict:
    match = FRONT_MATTER.match(text)
    if not match:
        return {}
    fields = {}
    for line in match.group(1).splitlines():
        if ":" in line:
            key, value = line.split(":", 1)
            fields[key.strip().lower()] = value.strip()
    return fields

def audit(path: Path) -> list:
    problems = []
    meta = parse_front_matter(path.read_text(encoding="utf-8"))
    if not meta.get("owner"):
        problems.append("missing owner")
    reviewed = meta.get("last_reviewed")
    if not reviewed:
        problems.append("missing last_reviewed")
    else:
        try:
            age = (TODAY - datetime.strptime(reviewed, "%Y-%m-%d").date()).days
            if age > REVIEW_INTERVAL_DAYS:
                problems.append(f"stale ({age} days since review)")
        except ValueError:
            problems.append("invalid last_reviewed format (expected YYYY-MM-DD)")
    return problems

def main(root: str = "docs") -> None:
    flagged = 0
    for path in sorted(Path(root).rglob("*.md")):
        problems = audit(path)
        if problems:
            flagged += 1
            print(f"{path}: {', '.join(problems)}")
    print(f"Pages flagged: {flagged}")

if __name__ == "__main__":
    main()
```

**Example input** (`docs/runbooks/db-failover.md`, front matter only):

```text
---
owner: data-platform-team
last_reviewed: 2026-01-10
---
```

**Output** (illustrative; the exact result depends on the files present in your `docs` folder):

```text
docs/runbooks/db-failover.md: stale (268 days since review)
Pages flagged: 1
```

**Explanation**

- The date arithmetic is verifiable: from 2026-01-10 to 2026-10-05 is 268 days, which exceeds the 180-day interval, so the page is flagged as stale.
- `TODAY` is fixed in the script for reproducibility. In production, replace it with `date.today()`.
- `parse_front_matter` reads simple `key: value` lines and does not support nested YAML. For complex metadata, use a YAML parsing library.
- The script flags problems but does not fix them. Route results to owners as tickets or reminders, and treat the report as a trigger for review, not proof that content is wrong.
- Review intervals should differ by content type: a security procedure may need more frequent review than a conceptual overview.

### Sustainability and Knowledge Management

Sustainability work is particularly exposed to knowledge loss because it is often run as a campaign and relies on specialized, evolving methods.

| Knowledge Area | What to Document and Keep Current |
| --- | --- |
| Measurement methods | Boundaries, data sources, emission factors, calculation approaches, assumptions |
| Data lineage | Where energy and emissions data come from and how they are transformed |
| Hardware lifecycle procedures | Reuse, resale, repair, certified recycling, and disposal records |
| Architecture decisions | Energy and efficiency tradeoffs recorded in ADRs |
| Decommissioning | Procedures for retiring systems, including data deletion and evidence |
| Targets and commitments | Current targets, owners, and reporting obligations |
| Lessons learned | Optimization experiments, including those that failed or caused rebound |

**Key Points**

- **Reproducibility**: Emissions figures must be explainable and repeatable. Without documented methods, numbers cannot be audited or compared across years.
- **Methodology change control**: When methods or emission factors change, record the change and its effect on comparability. Standards such as the GHG Protocol and applicable regulations evolve. [Unverified] Specific regulatory timelines and scope may have changed, so confirm current requirements with qualified advisers.
- **Rebound awareness**: Record whether efficiency gains were offset by increased use, so later teams do not repeat optimistic assumptions. Net savings can be approximated as

$$S_{net} = S_{gross}(1 - R)$$

where $S_{gross}$ is the expected saving and $R$ is the rebound fraction (0 to 1).

**Worked example (illustrative values):** An optimization is expected to save 20% of energy ($S_{gross} = 0.20$). Cheaper capacity leads to extra workloads that consume 30% of the saving ($R = 0.30$).

$$S_{net} = 0.20 \times (1 - 0.30) = 0.14$$

The net saving is 14%, not 20%.

- **Footprint of the knowledge estate**: Prune duplicate and stale content, set retention rules, and be selective about large media files and always-on indexing services.
- **Decommissioning knowledge**: When retiring an asset, archive what has lasting value (decisions, lessons, compliance evidence) and delete what does not, following retention rules.

### Illustrative Scenario

**Scenario (fictional):** "Larkspur Health Services," a mid-sized healthcare administrator, completed a digital transformation and now faces turnover.

**Situation:**

- Two engineers hold most knowledge of the claims platform (bus factor of 2, and 1 for the pricing rules engine).
- Documentation lives in four tools with duplicated, conflicting pages.
- Runbooks exist but were never tested by anyone other than their authors.
- Sustainability reporting depends on a spreadsheet maintained by one analyst.

**Actions:**

1. **Inventory and ownership**: The team lists critical systems, assigns a knowledge owner to each, and records bus factors.
2. **Single source of truth**: Operational and architectural content moves to a docs-as-code repository, with one system of record per content type. Duplicates are archived with redirects.
3. **Taxonomy and templates**: The Diátaxis types and ADR templates are adopted. Mandatory metadata (owner, status, last reviewed) is enforced by an automated check like the audit script above.
4. **Tacit knowledge transfer**: Pairing sessions and reverse shadowing begin on the pricing rules engine. Recorded walkthroughs cover the claims platform architecture.
5. **Runbook testing**: A quarterly game day has an engineer who did not write each runbook execute it. Failures produce documentation fixes.
6. **Delivery integration**: The Definition of Done now requires documentation updates, and the production readiness review checks ownership and recovery documents.
7. **Sustainability knowledge**: The analyst's spreadsheet logic is documented as a method note with data lineage and assumptions, and the emissions method is placed under change control.
8. **Retention and pruning**: A review cadence archives stale pages, and retention rules cover records.
9. **Measurement**: The team tracks coverage, currency, bus factor, search success, and onboarding time on a quarterly dashboard.

**Expected effect:** [Inference] Lower key-person risk, faster onboarding, more reliable incident response, and auditable sustainability reporting. Verification would require tracking bus factor, runbook test pass rate, currency, onboarding time, and the DHI over several quarters.

### Practical Implementation Roadmap

| Step | Activity | Output |
| --- | --- | --- |
| 1 | Inventory critical assets and identify current knowledge holders | Asset list with bus factors |
| 2 | Assign knowledge owners and define minimum documentation per asset class | Ownership matrix, documentation standard |
| 3 | Choose systems of record and consolidate duplicate content | Repository map, migration plan |
| 4 | Adopt a content taxonomy, templates, and metadata rules | Templates and style guide |
| 5 | Introduce docs-as-code workflows and automated checks | Pipeline with link, metadata, and staleness checks |
| 6 | Embed documentation into the Definition of Done and readiness reviews | Updated delivery controls |
| 7 | Run tacit-knowledge transfer for the highest-risk systems | Pairing schedule, recorded walkthroughs, handover records |
| 8 | Test runbooks with people other than the authors | Test log and fixes |
| 9 | Establish communities of practice and an expert directory | Community charter, directory |
| 10 | Set retention, archival, and review rules | Retention schedule, review calendar |
| 11 | Define metrics and report on a fixed cadence | Dashboard and review forum |
| 12 | Review taxonomy, tools, and practices periodically | Updated knowledge management plan |

### Pitfalls and Misconceptions

| Pitfall | Reality | Counter-Measure |
| --- | --- | --- |
| "Knowledge management means a wiki." | A repository is one tool and captures mostly explicit knowledge | Combine documents with mentoring, communities, and reviews |
| "Document everything." | Excess content buries what matters and goes stale | Document what is needed for decisions, operations, and onboarding |
| Writing documents nobody reads | Content not matched to user tasks goes unused | Organize by reader need; use Diátaxis types |
| No owner | Unowned content decays | Assign accountability and show owners |
| Stale content left in place | Outdated guidance misleads | Review cadence, deprecation labels, archival |
| Untested runbooks | Procedures fail when needed | Have non-authors execute them regularly |
| Capturing "what" but not "why" | Later teams cannot judge whether decisions still hold | Use decision records |
| Copies instead of links | Duplicates drift apart | Single source of truth with links |
| Documentation as an afterthought | Unfunded work is skipped under pressure | Include in Definition of Done and capacity planning |
| Over-trusting AI answers | Generated answers can be wrong or built on stale sources | Require source links and verify high-stakes procedures |
| Metrics gaming | Page counts rise while usefulness falls | Pair activity metrics with outcome and qualitative measures |
| One-time cleanup | Knowledge decays again without routine | Embed in cadence, ownership, and delivery controls |
| Ignoring tacit knowledge | The most valuable judgment is not in documents | Plan pairing, shadowing, and structured handover |
| Ignoring the footprint | Redundant content and indexes consume resources | Prune, set retention, and monitor storage |

**Conclusion**

Knowledge management and documentation protect the capabilities a transformation builds by making sure the understanding behind them survives people, projects, and time. Effective practice distinguishes explicit from tacit knowledge, using written records, decision logs, and automation for the former and pairing, shadowing, communities, and structured handover for the latter. Documentation stays trustworthy when it is owned, close to the work it describes (docs-as-code), findable through sound information architecture, tested by people other than the authors, and retired when obsolete. Governance embeds these habits into the Definition of Done, readiness reviews, incident processes, funding, and recognition. Measurement should combine coverage, currency, findability, and resilience indicators such as bus factor, interpreted with care. For sustainability, documented methods, data lineage, change control for methodologies, and lessons about rebound make results auditable and repeatable, while pruning keeps the knowledge estate itself lean.

**Related Topics**

- SECI model and organizational learning
- Diátaxis and technical writing standards
- Architecture decision records and the C4 model
- Docs-as-code toolchains and continuous documentation
- Communities of practice and expert networks
- Blameless post-incident reviews and after-action reviews
- Information architecture, taxonomy, and enterprise search
- Retrieval-augmented generation and AI-assisted knowledge systems
- Records management, retention, and archival
- Handover, succession planning, and bus factor reduction
- Data catalogs, data lineage, and metadata management
- Technical debt and lifecycle management
## Documentation Types and Audiences


### Definition and Scope

**Documentation** is any durable, human-readable artifact that explains what a system is, why it is built the way it is, how to use it, and how to keep it running. It includes written text, diagrams, code comments, generated API references, decision records, runbooks, and training materials.

No single document serves everyone. A new developer, a commissioning technician, a safety assessor, and an on-call engineer at 3 a.m. need different information at different depth, in different formats. Effective documentation starts by identifying *who is reading* and *what they are trying to do*, then choosing the document type that fits.

Robotics and automation software raises the stakes for documentation:

- **Multiple disciplines read the same system:** software, mechanical, electrical, controls, safety, and operations staff all need to understand interfaces.
- **Physical consequences:** an ambiguous unit, frame convention, or limit can cause damage or injury, not just a wrong result.
- **Long lifecycles and staff turnover:** cells and fleets outlive the teams that built them, so tribal knowledge becomes a liability.
- **Field service:** technicians work at customer sites, often offline, under time pressure, with limited access to developers.
- **Hardware coupling:** documentation must cover wiring, calibration, firmware versions, and network topology alongside code.
- **Compliance and traceability:** machinery-safety and quality processes commonly expect controlled, versioned documentation such as instructions for use and design records. Exact requirements depend on the standards and jurisdiction that apply.

### Audience Analysis

Before writing, define the reader. A useful audience profile answers four questions: *What do they already know? What are they trying to accomplish? What is their situation (time pressure, environment, tools)? What decision or action follows from reading?*

| Audience | Primary Goal | Typical Situation | Preferred Format | Robotics Example |
| --- | --- | --- | --- | --- |
| **New developer** | Become productive quickly | Onboarding, unfamiliar codebase | README, tutorial, architecture overview, glossary | Build the workspace and run the simulation |
| **Feature developer / maintainer** | Change code safely | Working inside a module | Design docs, ADRs, code comments, API reference | Understand why a planner uses a particular cost function |
| **Integrator** | Combine components or connect to the system | Reading specs, not source | Interface specs, message and parameter reference, examples | Connect a fleet manager to a mission API |
| **Operator** | Run the machine correctly and safely | On the shop floor, task-focused | Operator manual, quick-reference cards, on-screen help | Start a shift, recover from a stopped cycle |
| **Field technician** | Install, calibrate, diagnose, repair | On site, possibly offline, with tools in hand | Commissioning guide, troubleshooting tree, maintenance manual | Replace a gripper and recalibrate the tool center point |
| **On-call / support engineer** | Restore service fast | Incident, incomplete information | Runbooks, playbooks, dashboards linked to alerts | A fleet stops accepting missions |
| **Safety engineer / assessor** | Judge whether hazards are controlled | Reviewing evidence | Hazard analysis, safety requirements, traceability matrix, safety manual | Verify that the speed-limit function is specified and tested |
| **QA / test engineer** | Verify behavior | Planning and executing tests | Requirements, test plans, acceptance criteria, test reports | Derive test cases for timeout behavior |
| **Security / compliance auditor** | Check controls and evidence | Periodic review | Policies, SBOMs, data-flow diagrams, change records | Review remote-access design |
| **Product / project manager** | Plan and communicate | Decisions, roadmaps | Roadmaps, release notes, capability summaries | Decide whether a customer request fits the next release |
| **External contributor** | Contribute to an open-source component | Reading public docs | CONTRIBUTING guide, code of conduct, issue templates | Submit a driver patch |
| **End customer** | Understand capabilities and limits | Evaluation or procurement | Datasheet, user guide, FAQ | Confirm payload and cycle-time specifications |

**Key Points**

- One document rarely serves two audiences well. Separate the operator manual from the developer architecture guide, even if they share source material.
- Write for the *least-informed* legitimate reader of a given document, and link outward for those who need depth.
- Identify the **reading context**: a technician reading on a tablet in a noisy cell needs short steps and photos, not narrative.
- Audiences overlap. An on-call engineer is a maintainer with less time, so runbooks should link into deeper design documents.

### A Framework for Organizing Content: The Four Documentation Modes

A widely used organizing framework, known as **Diátaxis**, observes that documentation serves four distinct reader needs that should not be mixed in one document:

| Mode | Reader Need | Orientation | Character |
| --- | --- | --- | --- |
| **Tutorial** | "Teach me" | Learning | A guided lesson that leads a beginner to a successful first result |
| **How-to guide** | "Help me achieve X" | Task or goal | Steps for a competent user solving a specific real-world problem |
| **Reference** | "Tell me the facts" | Information | Complete, accurate, neutral description of interfaces, parameters, and behavior |
| **Explanation** | "Help me understand" | Understanding | Background, rationale, trade-offs, and design context |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img">
<title>Four Documentation Modes (svg_diagram)</title>
<rect width="700" height="420" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Four Documentation Modes (svg_diagram)</text>
<rect x="100" y="60" width="250" height="140" fill="#dbe9fb" stroke="#444444" />
<rect x="350" y="60" width="250" height="140" fill="#d9f2d9" stroke="#444444" />
<rect x="100" y="200" width="250" height="140" fill="#fde9c9" stroke="#444444" />
<rect x="350" y="200" width="250" height="140" fill="#eeeeee" stroke="#444444" />
<text x="225" y="115" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Tutorials</text>
<text x="225" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Learning-oriented</text>
<text x="225" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">"Build and run your first node"</text>
<text x="475" y="115" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">How-to guides</text>
<text x="475" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Goal-oriented</text>
<text x="475" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">"Recalibrate the tool center point"</text>
<text x="225" y="255" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Explanation</text>
<text x="225" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Understanding-oriented</text>
<text x="225" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">"Why the planner is layered"</text>
<text x="475" y="255" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Reference</text>
<text x="475" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Information-oriented</text>
<text x="475" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">"Parameter and message tables"</text>
<text x="225" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Study (acquiring skill)</text>
<text x="475" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Work (applying skill)</text>
<text transform="rotate(-90 70 130)" x="70" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Practical steps</text>
<text transform="rotate(-90 70 270)" x="70" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Theoretical knowledge</text>
<text x="350" y="375" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Keep each document in one mode; link between modes instead of blending them.</text>
</svg>

**Why separation matters:** a tutorial that stops to explain design rationale loses the beginner, and a reference page padded with narrative slows the expert. Mixed documents tend to fail all their audiences a little.

### Catalog of Documentation Types

| Type | Purpose | Primary Audience | Typical Location | Lifespan / Update Trigger |
| --- | --- | --- | --- | --- |
| **README** | Entry point: what this is, how to start | Everyone arriving at a repo | Repository root | Update when setup or scope changes |
| **Tutorial / getting started** | Guided first success | New developers, new users | `docs/` | Update when the happy path changes |
| **How-to guide / cookbook** | Solve a specific task | Developers, integrators, technicians | `docs/` | Update when the procedure changes |
| **API / code reference** | Precise interface description | Developers, integrators | Generated from source | Regenerate on every build |
| **Configuration and parameter reference** | Meaning, units, ranges, defaults | Integrators, operators | Generated or `docs/` | Update with every parameter change |
| **Interface control document (ICD)** | Contract between components or teams | Integrators, cross-discipline teams | `docs/interfaces/` | Update under change control |
| **Architecture overview** | Structure and key decisions | Developers, assessors | `docs/architecture/` | Review each release |
| **Architecture Decision Record (ADR)** | Capture one decision and its context | Maintainers, future team members | `docs/adr/` | Immutable once accepted; superseded by new ADRs |
| **Design doc / RFC** | Propose and debate a significant change | Reviewers, stakeholders | Repository or wiki | Before implementation; archived after |
| **Explanation / concept guide** | Build mental models | Developers, integrators | `docs/concepts/` | Review when architecture shifts |
| **Runbook / playbook** | Step-by-step incident and operations response | On-call, support | Ops wiki or `docs/ops/` | Update after every incident and drill |
| **Troubleshooting guide** | Symptom-to-cause-to-fix mapping | Technicians, support | `docs/` | Update as new failure modes appear |
| **Installation and commissioning guide** | Deploy and verify a system | Field technicians, integrators | Controlled document store | Update per release |
| **Operator manual / quick reference** | Safe, correct operation | Operators | Controlled document store, on-device help | Update per release; controlled |
| **Maintenance manual** | Scheduled service, spare parts, calibration | Technicians | Controlled document store | Update per hardware or software revision |
| **Safety documentation** | Hazards, safety functions, limits, verification evidence | Safety engineers, assessors, operators | Controlled document store | Update under formal change control |
| **Release notes / changelog** | What changed, what breaks | Everyone upgrading | `CHANGELOG.md`, release page | Each release |
| **Migration / upgrade guide** | Move between versions | Integrators, operators | `docs/` | Each breaking release |
| **Test plan and report** | Describe and record verification | QA, assessors | Repository or test system | Per release or campaign |
| **Postmortem / incident report** | Learn from failures | Team, management | Ops wiki | After each incident |
| **Contributing guide** | How to submit changes | Contributors | `CONTRIBUTING.md` | Update when process changes |
| **Glossary** | Shared vocabulary | Everyone, especially cross-discipline | `docs/glossary.md` | Update as terms arise |
| **FAQ** | Answer recurring questions | Users, customers | `docs/` | Prune and refresh regularly |
| **Datasheet / specification summary** | Capabilities and limits at a glance | Customers, procurement | Product site | Per product revision |

### Audience-to-Document Map

```mermaid
flowchart LR
    subgraph Audiences
        A1[New developer]
        A2[Maintainer]
        A3[Integrator]
        A4[Operator]
        A5[Field technician]
        A6[On-call engineer]
        A7[Safety assessor]
    end
    subgraph Documents
        D1[README and tutorial]
        D2[Architecture, ADRs, design docs]
        D3[API and parameter reference, ICDs]
        D4[Operator manual]
        D5[Commissioning and maintenance manuals]
        D6[Runbooks and troubleshooting]
        D7[Safety documentation and traceability]
    end
    A1 --> D1
    A1 --> D2
    A2 --> D2
    A2 --> D3
    A3 --> D3
    A3 --> D1
    A4 --> D4
    A5 --> D5
    A5 --> D6
    A6 --> D6
    A6 --> D2
    A7 --> D7
    A7 --> D2
```

### Code-Level Documentation

Code-level documentation lives next to the code, so it is the most likely to stay current and the most convenient for maintainers.

#### Comments: Explain Why, Not What

Well-written code shows *what* it does. Comments should capture what the code cannot: rationale, constraints, assumptions, units, references, and hazards.

**Weak comment (restates the code):**

```python
# increment counter
counter += 1
```

**Useful comment (records rationale and a constraint):**

```python
# The drive rejects commands faster than 100 Hz and silently drops them,
# so throttle here rather than in the planner.
if now - last_sent >= MIN_COMMAND_PERIOD_S:
    send(cmd)
```

Comments that deserve to exist include: the reason for a non-obvious algorithm choice, a link to the derivation or vendor document, a warning about a hardware quirk, the meaning of a magic number, and the assumption behind a safety margin. Stale comments are worse than none, so keep them close to the code they describe and review them when the code changes.

#### API Documentation: Contracts, Units, and Frames

Every public function, class, message, and parameter should state its **contract**: what it expects, what it returns, what can go wrong, and what units and coordinate frames apply.

```cpp
/**
 * @brief Compute a time-parameterized trajectory between two joint configurations.
 *
 * @param start   Start joint positions [rad], one entry per joint.
 * @param goal    Goal joint positions [rad]; must have the same size as @p start.
 * @param limits  Per-joint velocity [rad/s] and acceleration [rad/s^2] limits.
 * @return A trajectory whose waypoints are monotonic in time, or std::nullopt if
 *         no feasible trajectory exists within @p limits.
 *
 * @pre  start.size() == goal.size() and all values are finite.
 * @post Every waypoint respects @p limits within numerical tolerance.
 *
 * @note Not real-time safe: this function allocates memory. Call it from a
 *       planning thread, not from the control loop.
 * @warning Joint positions are not wrapped; pass angles in the joint's
 *          physical range, not modulo 2*pi.
 */
[[nodiscard]] std::optional<Trajectory> plan_joint_move(
    const JointVector& start, const JointVector& goal, const JointLimits& limits);
```

```python
def plan_joint_move(start, goal, limits):
    """Compute a time-parameterized trajectory between two joint configurations.

    Args:
        start: Start joint positions in radians, one entry per joint.
        goal: Goal joint positions in radians; same length as ``start``.
        limits: Per-joint velocity (rad/s) and acceleration (rad/s^2) limits.

    Returns:
        A ``Trajectory`` with monotonic timestamps, or ``None`` if no feasible
        trajectory exists within ``limits``.

    Raises:
        ValueError: If ``start`` and ``goal`` differ in length or contain
            non-finite values.

    Note:
        Allocates memory; do not call from a hard real-time loop.

    Example:
        >>> traj = plan_joint_move([0.0, 0.0], [1.0, -0.5], limits)  # doctest: +SKIP
        >>> traj.duration_s > 0
        True
    """
```

**Key Points**

- State **units** and **frames** for every physical quantity. This is the single most valuable habit in robotics documentation.
- Document **preconditions, postconditions, error behavior, thread-safety, and real-time suitability**.
- Include a short, runnable **example** where practical. Examples that run as tests (for example, Python doctests) cannot silently rot.
- Generate reference pages from source (Doxygen for C and C++, Sphinx autodoc or mkdocstrings for Python) so the reference and code cannot diverge. The generator needs the docstrings to exist, so coverage still matters.

#### Interface Control Documents

An **ICD** is a precise contract for an interface between components, teams, or organizations. It is the reference for integrators who will not read your source.

| Field | Content |
| --- | --- |
| **Name and version** | `mission_status` v2.1 |
| **Purpose** | Reports mission execution state from the executor to the fleet manager |
| **Transport** | ROS 2 topic `/mission/status`, QoS: reliable, transient local, depth 1 |
| **Rate** | On change, plus a 1 Hz heartbeat |
| **Fields** | Name, type, unit, range, meaning |
| **Frames** | Reference frame for any pose field |
| **Timing** | Maximum tolerated staleness; consumer must treat silence beyond 3 s as a fault |
| **Error behavior** | Values used for invalid or unknown states |
| **Compatibility** | Rules for adding fields; migration notes from v1 |
| **Owner** | Team responsible for changes |

Interface definitions that are already machine-readable (message files, protobuf schemas, OpenAPI documents) should be the **single source of truth**, with human-readable pages generated from them, so the narrative and the schema cannot disagree.

### Architecture Documentation

Architecture documents explain structure and rationale to developers, integrators, and assessors. Two commonly used aids are:

- **The C4 model:** describes a system at four zoom levels: *Context* (the system among users and external systems), *Containers* (deployable units such as processes, services, and databases), *Components* (major building blocks inside a container), and *Code* (classes, rarely drawn by hand).
- **arc42:** a template with sections covering goals and constraints, context, solution strategy, building blocks, runtime views, deployment, cross-cutting concepts, decisions, quality requirements, risks, and glossary.

Each diagram should have a **title, a legend, a stated scope, and a stated audience**. A diagram that mixes abstraction levels, or shows every class, confuses more than it explains.

```mermaid
flowchart TD
    OP[Operator] --> UI[Operator UI]
    FM[Fleet manager] --> API[Mission API]
    subgraph Robot System
        UI --> EX[Mission executor]
        API --> EX
        EX --> PL[Motion planner]
        PL --> CT[Controller]
        CT --> DRV[Drive and gripper drivers]
        SEN[Sensor drivers] --> PER[Perception]
        PER --> PL
    end
    DRV --> HW[Actuators and safety hardware]
    HW --> SEN
```

**Runtime views** are often more useful than static structure. A sequence or state diagram of startup, mission execution, and fault recovery answers "what happens when" for assessors and on-call engineers.

### Architecture Decision Records

An **ADR** captures one significant decision: the context, the options considered, the choice, and its consequences. ADRs are short, dated, and numbered. Once accepted they are not edited. A later decision *supersedes* them, preserving history.

```markdown
# ADR-0007: Use a separate process for the vendor gripper SDK

Status: Accepted (2026-03-14). Supersedes: none.

## Context
The vendor SDK blocks for up to 200 ms on reconnect and spawns its own threads.
Running it inside the control process risks missed control deadlines.

## Options considered
1. Link the SDK into the control process.
2. Run the SDK in a separate process and communicate over shared memory.
3. Replace the vendor with a different gripper.

## Decision
Option 2. The gripper adapter runs in its own process behind the project's
Gripper interface.

## Consequences
- Control loop is isolated from SDK blocking behavior.
- Adds interprocess latency (to be measured on target hardware).
- Requires supervision and restart logic for the adapter process.
- Revisit if the vendor ships a non-blocking API.
```

ADRs directly serve maintainers, assessors, and future team members asking "why is it like this?" Rationale is the information most often lost when people leave.

### Operational Documentation

#### Runbooks

A **runbook** guides an engineer through a known situation under time pressure. It should be linkable from the alert that triggers it, scannable, and testable. Effective runbooks contain:

- **Trigger:** the alert or symptom that leads here
- **Impact and severity:** what is affected, and who to notify
- **Immediate safety actions:** listed first
- **Diagnosis steps:** ordered, with exact commands and expected outputs
- **Resolution and rollback options**
- **Escalation path:** who to contact and when
- **Verification:** how to confirm recovery
- **Last reviewed date and owner**

```markdown
# Runbook: Robot stops accepting missions

**Trigger:** Alert `mission_executor_unresponsive` (no heartbeat for 10 s).
**Severity:** High if a robot is stationary in an aisle, otherwise medium.
**Owner:** Operations team. **Last reviewed:** 2026-09-01.

## 1. Immediate safety
1. Confirm the robot is stationary and the area around it is clear.
2. If the robot is moving unexpectedly, use the emergency stop. Do not diagnose first.

## 2. Diagnose
1. Check the executor process: `systemctl status mission-executor`
   Expected: `active (running)`.
2. Check the last heartbeat: `ros2 topic echo /mission/status --once`
   Expected: a message within 2 s. No output means the executor is not publishing.
3. Inspect recent logs: `journalctl -u mission-executor -n 100 --no-pager`
   Look for: `sensor timeout`, `planner failure`, `license error`.

## 3. Resolve
- Planner failure: follow "Clear planner state" (link).
- Process crashed: `sudo systemctl restart mission-executor`, then verify with step 2.
- Repeated crashes (3 within 15 min): stop restarting and escalate.

## 4. Verify
Submit a test mission of 1 m. Confirm completion and a normal status heartbeat.

## Escalation
Page the on-call motion engineer if unresolved after 20 minutes.
```

**Test runbooks in drills.** An untested runbook often fails when it matters. Update it after every incident that revealed a gap.

#### Troubleshooting Guides

Organize troubleshooting by **symptom**, not by internal component, because the reader knows what they observe, not what is broken.

| Symptom | Likely Causes | Check | Fix |
| --- | --- | --- | --- |
| Arm moves but stops mid-trajectory | Command timeout; joint limit reached | Log line `command timeout`; joint state near limit | Restore command stream; adjust limits within approved range |
| Gripper reports no fault but does not grip | Wrong force parameter; stale command | Parameter `grip_force_n`; command timestamps | Correct parameter; check message rate |
| Robot localizes incorrectly after restart | Stale map; wrong initial pose | Map version; initial pose parameter | Load the correct map; set initial pose |

### Safety-Related Documentation

Documentation for safety-related systems is part of the safety case, not an afterthought. Typical artifacts include hazard and risk assessments, safety requirements, safety-function descriptions (limits, stopping behavior, reaction times), verification and validation evidence, traceability from hazards to requirements to tests, and user-facing instructions and warnings.

Guidelines:

- **Version consistency:** every controlled document should state the software, hardware, and firmware versions it applies to. A manual that does not match the deployed version is a hazard.
- **Controlled change:** changes to safety documents should pass through the same review and approval process as the code they describe.
- **Warnings in a consistent format:** use standardized signal words with defined meanings and place warnings *before* the step they apply to. A widely used convention distinguishes *Danger* (imminent hazard likely to cause death or serious injury), *Warning* (potential for death or serious injury), *Caution* (potential for minor or moderate injury), and *Notice* (property damage or important information). The exact definitions and layout come from standards such as ANSI Z535 and ISO 3864-family standards, and requirements vary by region.
- **Instructions for use:** machinery-safety frameworks generally expect the manufacturer to provide information for use covering installation, operation, maintenance, and residual risks. Verify the specific obligations for your product with your safety engineers.
- **Traceability:** link each safety requirement to its implementation and verification evidence so an assessor can follow the chain.

**Example warning format:**

```markdown
> **WARNING: Crushing hazard.**
> The arm can move without audible warning when the cell is in Automatic mode.
> Switch the cell to Manual mode and confirm the status light is blue
> **before** entering the guarded area.
```

Documentation cannot substitute for engineering controls. Instructions and warnings address residual risk after design measures and safeguards, and should not be the sole protection against a hazard.

### Change Communication Documents

| Document | Content | Audience |
| --- | --- | --- |
| **Changelog** | Chronological list of notable changes grouped by type (Added, Changed, Deprecated, Removed, Fixed, Security) | Everyone upgrading |
| **Release notes** | Human-oriented summary: highlights, known issues, compatibility, upgrade steps | Operators, integrators, customers |
| **Migration guide** | Step-by-step path across a breaking change, with before/after examples | Integrators, developers |
| **Deprecation notice** | What is being retired, why, replacement, and timeline | Everyone depending on the feature |

Follow **semantic versioning** conventions (`MAJOR.MINOR.PATCH`) so version numbers communicate the kind of change, and state explicitly whether hardware, firmware, message definitions, or parameter files are affected. Release notes should flag anything that changes **physical behavior** (speeds, stopping distances, calibration procedures), because operators may need retraining.

```markdown
## [2.4.0] - 2026-09-20
### Added
- `max_accel_mps2` parameter on the base controller (default 1.0 m/s^2).
### Changed
- Gripper adapter now reports width in metres (was millimetres in the debug topic).
### Deprecated
- Topic `/gripper/width_mm`; use `/gripper/status`. Removal planned for 3.0.
### Fixed
- Mission executor no longer restarts motion after a fault clear without operator confirmation.
### Upgrade notes
- Recalibrate the tool center point after updating gripper firmware to 1.8.
```

### Docs-as-Code

**Docs-as-code** treats documentation like software: plain-text sources in version control, reviewed in pull requests, built and tested in CI, and released together with the code.

**Benefits**

- Documentation changes travel with the code change that requires them, in the same pull request.
- Review, history, and blame work for docs as they do for code.
- Automated checks catch broken links, missing sections, and undocumented public APIs.
- Docs are versioned per release, so users of an older version read matching documentation.

#### Toolchain

| Need | Representative Tools |
| --- | --- |
| Site generation (Markdown) | MkDocs (with Material theme), Docusaurus, mdBook |
| Python API reference | Sphinx (autodoc, napoleon), mkdocstrings |
| C and C++ API reference | Doxygen (optionally with Breathe and Sphinx) |
| ROS 2 package documentation | rosdoc2, or Sphinx and Doxygen directly |
| Diagrams as code | Mermaid, PlantUML, Graphviz, Structurizr (C4) |
| Prose linting | Vale, markdownlint |
| Link checking | lychee, linkchecker |
| Docstring coverage | interrogate (Python) |
| Executable examples | doctest, pytest with doc collection |
| API specs | OpenAPI, protobuf, JSON Schema |

```yaml
# mkdocs.yml (illustrative)
site_name: Palletizer Cell
nav:
  - Home: index.md
  - Tutorials:
      - Getting started: tutorials/getting-started.md
  - How-to guides:
      - Recalibrate the tool center point: howto/recalibrate-tcp.md
  - Reference:
      - Parameters: reference/parameters.md
      - Interfaces: reference/interfaces.md
  - Explanation:
      - Architecture: explanation/architecture.md
      - Decisions: adr/index.md
  - Operations:
      - Runbooks: ops/runbooks.md
theme:
  name: material
plugins:
  - search
  - mkdocstrings
strict: true
```

The navigation mirrors the four documentation modes plus operations, so readers find content by intent. Plugin names and options vary between tool versions, so verify against current documentation.

#### CI for Documentation

```yaml
# .github/workflows/docs.yml (illustrative)
name: docs
on:
  pull_request:
    paths: ["docs/**", "src/**", "mkdocs.yml", "README.md"]

jobs:
  docs:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - name: Install docs tooling
        run: pip install mkdocs-material "mkdocstrings[python]" interrogate
      - name: Build docs (fail on warnings)
        run: mkdocs build --strict
      - name: Docstring coverage
        run: interrogate -v --fail-under 80 src/
      - name: Repository documentation checks
        run: python tools/doc_check.py .
```

Build failures on broken references, missing pages, and undocumented public APIs make documentation quality a merge criterion, not an aspiration. Action versions and tool flags change over time, so check current documentation.

#### Documentation Lifecycle

```mermaid
flowchart TD
    A[Code or design change proposed] --> B[Author updates affected docs in the same PR]
    B --> C[Automated checks: docs build, links, docstring coverage, examples]
    C --> D{Checks pass?}
    D -->|No| B
    D -->|Yes| E[Reviewer checks docs for accuracy and audience fit]
    E --> F{Docs adequate?}
    F -->|No| B
    F -->|Yes| G[Merge]
    G --> H[Publish versioned docs with the release]
    H --> I[Collect feedback: issues, support tickets, search queries]
    I --> J[Periodic review: prune, refresh, deprecate]
    J --> A
```

### Structure and Style Guidelines

- **Lead with the purpose.** The first paragraph should tell a reader whether they are in the right place.
- **Use task-oriented headings.** "Recalibrate the tool center point" beats "Calibration module."
- **Number sequential steps** and keep one action per step, with the expected result stated.
- **Show exact commands and outputs** so readers can compare against what they see.
- **Define terms once** in a glossary and use them consistently. In robotics, the same word can mean different things to different disciplines (for example "frame," "state," "mode," or "home").
- **State units and frames** wherever a number appears.
- **Prefer plain language and short sentences,** especially for readers working in a second language. Avoid idioms and unexplained abbreviations.
- **Use diagrams where structure or flow is the message,** and add text alternatives or captions.
- **Put warnings before the step,** not after.
- **Link instead of duplicating.** Duplicated content diverges. Point to one authoritative source.
- **Date and version everything** that can go stale.
- **Include troubleshooting for the likely failures** of any procedure.

**Optional readability measure.** The Flesch Reading Ease score is a rough indicator of prose difficulty:

$$FRE = 206.835 - 1.015\,\frac{\text{words}}{\text{sentences}} - 84.6\,\frac{\text{syllables}}{\text{words}}$$

Higher scores indicate easier text. [Inference] Technical documents legitimately contain dense terminology, so treat the score as a trend signal for prose sections and not as a target for reference material or code.

### README Structure

A README is the front door. A practical skeleton for a robotics package:

```markdown
# package-name

One-sentence description of what it does and for whom.

## Status
Maturity (experimental / stable), supported platforms and middleware distribution, license.

## Quick start
Minimal commands to build and run in simulation, with expected output.

## Requirements
Hardware, OS, dependencies, and versions.

## Usage
The most common tasks, linking to how-to guides.

## Configuration
Key parameters with units and defaults, linking to the full reference.

## Architecture (brief)
A small diagram and a link to the architecture documentation.

## Testing
How to run unit, simulation, and (where applicable) hardware tests.

## Troubleshooting
Top three failure modes and fixes, linking to the troubleshooting guide.

## Contributing
Link to CONTRIBUTING.md.

## License
SPDX identifier and link.
```

### Measuring Documentation Quality

Documentation quality is partly measurable. Combine automated metrics with reader feedback.

**Docstring coverage** (public API only):

$$C_{doc} = \frac{N_{documented}}{N_{public}} \times 100$$

**Documentation freshness:** the fraction of pages reviewed within a chosen window.

$$F = \frac{N_{reviewed\ within\ T}}{N_{pages}}$$

**Staleness** of a page relative to the code it describes: days since the page was last modified minus days since the described code was last modified. Large positive gaps flag candidates for review.

**Time to first success** for a new developer: elapsed time from cloning the repository to a running simulation, $T_{fs}$. Measure it by watching a new team member follow the README.

**Onboarding value model:** documentation reduces ramp-up cost. For $N$ new engineers per year, ramp-up times $T_{without}$ and $T_{with}$ (in hours), and loaded hourly cost $r$:

$$\text{Annual saving} = N \times (T_{without} - T_{with}) \times r$$

| Signal | Healthy | Warning |
| --- | --- | --- |
| Docstring coverage on public API | High and stable | Falling with each release |
| Docs build warnings | Zero (build is strict) | Growing warning list |
| Broken links | Zero in CI | Discovered by users |
| Repeated support questions | Decreasing after docs are improved | Same questions recurring |
| Runbook use during incidents | Followed, then updated | Ignored or outdated |
| New-developer setup time | Short and improving | Requires help from a veteran |
| Pages with no owner or review date | Few | Many |

[Inference] Thresholds are team-specific. As with any metric, coverage numbers can be gamed by low-value docstrings such as "Gets the value," so pair metrics with periodic human review of content quality.

### Worked Example: Documentation Checker

**Example**

The script below checks a repository for three common documentation defects: undocumented public Python definitions, missing README sections, and broken relative Markdown links. It uses only the standard library.

```python
#!/usr/bin/env python3
"""doc_check.py - docstring coverage, README sections, relative links (illustrative)."""
import ast
import re
import sys
from pathlib import Path

REQUIRED_README_SECTIONS = ["quick start", "configuration", "troubleshooting",
                            "contributing", "license"]
MIN_DOCSTRING_COVERAGE = 0.80
HEADING_RE = re.compile(r"^#{1,6}\s+(.+?)\s*$", re.MULTILINE)
LINK_RE = re.compile(r"\[[^\]]*\]\(([^)\s#]+)(?:#[^)]*)?\)")


def docstring_coverage(src_root: Path) -> tuple[int, int, list[str]]:
    """Count public functions and classes with docstrings in .py files."""
    total, documented, missing = 0, 0, []
    for path in sorted(src_root.rglob("*.py")):
        if "test" in path.parts or path.name.startswith("test_"):
            continue
        try:
            tree = ast.parse(path.read_text(encoding="utf-8"))
        except SyntaxError:
            continue
        for node in ast.walk(tree):
            if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
                if node.name.startswith("_"):
                    continue
                total += 1
                if ast.get_docstring(node):
                    documented += 1
                else:
                    missing.append(f"{path}:{node.lineno} {node.name}")
    return total, documented, missing


def readme_missing_sections(readme: Path) -> list[str]:
    if not readme.exists():
        return ["README.md not found"]
    headings = {h.lower() for h in HEADING_RE.findall(readme.read_text(encoding="utf-8"))}
    return [s for s in REQUIRED_README_SECTIONS if not any(s in h for h in headings)]


def broken_links(root: Path) -> list[str]:
    """Report relative links in Markdown files whose targets do not exist."""
    problems = []
    for md in sorted(root.rglob("*.md")):
        for target in LINK_RE.findall(md.read_text(encoding="utf-8")):
            if re.match(r"^(https?:|mailto:)", target):
                continue
            if not (md.parent / target).resolve().exists():
                problems.append(f"{md}: broken link -> {target}")
    return problems


def main(root_arg: str) -> int:
    root = Path(root_arg)
    failures = 0

    total, documented, missing = docstring_coverage(root / "src")
    coverage = documented / total if total else 1.0
    print(f"Docstring coverage: {documented}/{total} ({coverage:.0%})")
    if coverage < MIN_DOCSTRING_COVERAGE:
        failures += 1
        print(f"  FAIL: below {MIN_DOCSTRING_COVERAGE:.0%}. Examples:")
        for m in missing[:5]:
            print(f"    {m}")

    absent = readme_missing_sections(root / "README.md")
    if absent:
        failures += 1
        print(f"README missing sections: {', '.join(absent)}")

    links = broken_links(root)
    if links:
        failures += 1
        print(f"Broken relative links ({len(links)}):")
        for p in links[:10]:
            print(f"  {p}")

    print("PASS" if failures == 0 else f"{failures} check(s) failed")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
```

**Output**

Illustrative output (values hypothetical):

```plaintext
Docstring coverage: 61/84 (73%)
  FAIL: below 80%. Examples:
    src/palletizer/controller.py:41 compute_command
    src/palletizer/controller.py:88 reset_fault
    src/perception/grasp_planner.py:17 GraspPlanner
README missing sections: troubleshooting, contributing
Broken relative links (1):
  docs/howto/recalibrate-tcp.md: broken link -> ../reference/tcp-parameters.md
3 check(s) failed
```

**Key Points**

- The script counts presence of docstrings, not their quality. A reviewer must still judge whether the text is accurate and useful.
- `ast.walk` visits nested functions and methods too, which is usually desirable for public methods but may over-count local helpers. Adjust for your conventions.
- Link checking here covers relative links only. Use a dedicated link checker for external URLs, and note that external link results can be flaky.
- Dedicated tools (interrogate, mkdocs strict mode, Vale) are more thorough. A small script is useful for project-specific rules.

### Maintaining Documentation

Documentation decays unless someone owns it.

- **Assign owners** to each document or section, and record review dates.
- **Put documentation in the Definition of Done:** a change that alters behavior, parameters, interfaces, or procedures updates the affected docs in the same pull request.
- **Review docs like code,** checking accuracy, audience fit, and consistency.
- **Update after incidents:** every incident that exposed a gap should end with a documentation fix.
- **Prune regularly:** delete or archive obsolete pages. Outdated pages that remain searchable mislead readers.
- **Mark deprecated content clearly,** with a pointer to the replacement.
- **Version the documentation** alongside the software so readers can select the version they run.
- **Collect feedback:** enable issue templates, "was this page helpful" links, or review support tickets and search logs for gaps.
- **Test procedures:** have someone unfamiliar follow a guide verbatim. Any step they cannot complete is a defect.
- **Single source of truth:** generate reference content from schemas and code. Hand-written copies drift.

### Common Pitfalls and Anti-Patterns

- **Writing for yourself:** documentation full of unexplained assumptions serves only its author.
- **One document for everyone:** a single giant page that tries to satisfy operators, developers, and assessors satisfies none of them.
- **Mixing modes:** tutorials that turn into reference dumps, or reference pages that argue design philosophy.
- **Stale documentation:** outdated instructions cause damage and destroy trust in all documentation.
- **Documenting what instead of why:** comments and pages that restate code while omitting rationale and constraints.
- **Missing units and frames:** numbers without units, or poses without a reference frame, are a common root cause of robotics defects.
- **Wall-of-text procedures:** long paragraphs where numbered steps with expected results belong.
- **Screenshots as the only source:** images go stale quickly and are not searchable. Pair them with text.
- **Documentation outside version control:** wikis and shared drives drift from the code and lack review.
- **Hidden or unfindable docs:** excellent content that nobody can locate. Invest in navigation, search, and links from error messages and alerts.
- **Duplicated content:** the same procedure in three places, with three different versions.
- **Untested runbooks:** procedures never exercised until the incident.
- **Hand-written reference for generated information:** parameter tables typed manually that diverge from the code.
- **Warnings buried or diluted:** safety warnings placed after the step, or overused until readers ignore them.
- **No owner:** documentation everyone can edit and nobody maintains.
- **Treating docs as a release-end task:** documentation written weeks after the change, from memory, is thinner and less accurate.
- **Documentation as a substitute for design:** a complicated procedure that needs three pages of warnings may indicate a design problem worth fixing in the system.

### Adoption Checklist

- [ ] Primary audiences are identified, and each major document names its intended reader
- [ ] Documentation is organized by mode (tutorial, how-to, reference, explanation) plus operations
- [ ] Every repository has a README with purpose, quick start, configuration, troubleshooting, and contribution links
- [ ] Public APIs, messages, and parameters document units, frames, ranges, defaults, and failure behavior
- [ ] Reference documentation is generated from source or schemas wherever possible
- [ ] Interfaces between components or teams have versioned, owned interface documents
- [ ] Architecture overview exists at the context and container levels, with runtime views for startup and fault handling
- [ ] Significant decisions are captured as ADRs
- [ ] Runbooks exist for common incidents, are linked from alerts, and are tested in drills
- [ ] Troubleshooting guides are organized by symptom
- [ ] Safety-related documents are version-controlled, tied to software and hardware versions, and under formal change control
- [ ] Warnings follow a consistent, standard-based format and appear before the relevant step
- [ ] Changelogs, release notes, and migration guides accompany each release, flagging physical-behavior changes
- [ ] Documentation lives in version control and builds in CI with strict warnings and link checks
- [ ] Docstring coverage and doc build results are merge criteria
- [ ] Documentation updates are part of the Definition of Done
- [ ] Each document has an owner and a review date, and stale pages are pruned
- [ ] New-developer and field-technician procedures have been validated by someone following them cold

**Conclusion**

Effective documentation begins with the reader. Different audiences (developers, integrators, operators, technicians, on-call engineers, safety assessors, and customers) need different types of documents, and each type should stay within a single mode: tutorial, how-to guide, reference, or explanation. In robotics and automation, documentation additionally carries physical and regulatory weight: units, frames, timing, and warnings must be precise, and safety-related documents need version consistency and controlled change. Sustainable practice treats documentation as code by keeping it in version control, generating reference material from source, testing examples and links in CI, assigning owners, and updating docs in the same change that alters behavior. Metrics such as docstring coverage and time to first success help track quality, but reader feedback and periodic human review remain necessary.

**Related Topics**

- Docs-as-code toolchains (Sphinx, MkDocs, Doxygen) and CI integration
- Architecture description methods (C4 model, arc42, views and viewpoints)
- Architecture Decision Records and design review processes
- API design and interface control for ROS 2 messages, services, and actions
- Runbooks, incident response, and postmortem practices
- Technical writing style, plain language, and localization
- Safety documentation, instructions for use, and warning design
- Changelog, release note, and semantic versioning practices
- Diagrams as code (Mermaid, PlantUML, Structurizr)
- Onboarding programs and knowledge management
- Executable documentation and documentation testing
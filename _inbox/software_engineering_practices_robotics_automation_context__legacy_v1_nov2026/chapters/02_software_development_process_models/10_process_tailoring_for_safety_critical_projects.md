## Process Tailoring for Safety Critical Projects


### Overview

**Process tailoring** is the disciplined activity of adapting a defined, organization-level software development process (the *standard process* or *process baseline*) to the specific needs, risks, constraints, and regulatory obligations of an individual project. Tailoring is not the same as arbitrarily skipping steps: it is a **documented, justified, reviewed, and traceable** selection, modification, addition, or removal of process elements so that the resulting *project-defined process* is fit for purpose.

In **safety-critical** robotics and automation (industrial robots, collaborative robots, autonomous mobile robots, surgical and rehabilitation robots, automated guided vehicles, automated machinery, drones), tailoring carries extra weight because:

- Safety standards **require** particular activities, work products, and levels of rigor depending on the **integrity level** of each function.
- A defect can cause injury, loss of life, environmental harm, or major asset damage.
- Regulators, certification bodies, and customers demand **evidence** that the process was appropriate and actually followed.
- Over-tailoring (too little rigor) creates hazard and certification risk; under-tailoring (too much rigor everywhere) wastes effort and slows delivery.

**Key Points**

- Tailoring answers: *"Given this project's risks, integrity levels, technology, team, and regulatory context, which process elements do we apply, at what rigor, and why?"*
- Safety-critical tailoring is **risk-driven** and **integrity-level-driven**, and every deviation from the baseline needs a documented rationale and approval.
- Standards define **minimum obligations**; tailoring may add rigor but must not remove mandated activities without an accepted alternative justification.
- Rigor is applied **per function or component**, not uniformly across the whole system, wherever the architecture supports sufficient independence.
- Details of any specific standard change between editions and domains; verify against the current edition and the assessor's expectations.

---

### Foundational Concepts

#### Tailoring Terminology

| Term | Meaning |
| --- | --- |
| **Standard process / process baseline** | Organization-approved lifecycle, methods, roles, and work products |
| **Tailoring guidelines** | Rules that state what may be tailored, how, and by whom |
| **Project-defined process** | The result of tailoring; documented in project plans |
| **Deviation / waiver** | Approved departure from a mandatory process requirement |
| **Process compliance evidence** | Records showing the tailored process was followed |
| **Integrity level** | Graded measure of required risk reduction (e.g., SIL, PL, ASIL, Software Safety Class) |
| **Safety lifecycle** | The safety-related activities spanning concept to decommissioning |
| **Confirmation measures** | Independent reviews, audits, and assessments |

#### Integrity Levels Across Domains

Different domains use different scales. The table lists commonly cited ones; mappings between them are not exact equivalences.

| Domain / Standard | Integrity Scale | Notes |
| --- | --- | --- |
| Generic functional safety (IEC 61508) | SIL 1–4 | Basis for many sector standards |
| Machinery control systems (ISO 13849-1) | Performance Level PL a–e | Architecture, diagnostics, and reliability drive PL |
| Machinery, IEC 62061 | SIL 1–3 (SIL CL) | Sector standard derived from IEC 61508 |
| Automotive (ISO 26262) | ASIL A–D (and QM) | Applies to on-road vehicle E/E systems |
| Medical device software (IEC 62304) | Software Safety Class A, B, C | Class reflects potential harm |
| Avionics software (DO-178C) | Design Assurance Level A–E | Airborne software |
| Railway (EN 50128 / EN 50716) | SIL 0–4 | Railway software |

[Inference] Because scales differ, projects with multiple applicable standards (for example, a medical robot that is also machinery) typically tailor to the **most demanding combined set** of obligations, and confirm this with their assessor.

#### Rigor as a Function of Integrity

In most safety standards, higher integrity levels demand more:

- **Techniques**: formal methods, fault injection, structural coverage at higher levels (e.g., MC/DC)
- **Independence** of reviewers, testers, and assessors
- **Documentation and traceability** depth
- **Tool qualification** effort
- **Verification coverage** and evidence strength

Standards typically express this using recommendation tables (e.g., *Highly Recommended*, *Recommended*, *Not Recommended*) per integrity level; teams choose techniques or justify alternatives.

---

### Tailoring Drivers

Tailoring decisions are shaped by project context. A structured way to capture drivers:

| Driver Category | Example Questions |
| --- | --- |
| **Safety risk** | What hazards exist? What are the severity, exposure, and controllability? What integrity levels result? |
| **Regulatory / market** | Which standards and directives apply? Which markets (EU, US, Asia)? Is a notified body or third-party assessment needed? |
| **Product type** | Is it a component, a subsystem, or a full robot system? Is it new or a modification of a proven design? |
| **Technology novelty** | Are ML-based components, novel sensors, or new hardware platforms involved? |
| **Architecture** | Can safety functions be isolated from non-safety software? Is there a separate safety controller? |
| **Organization maturity** | What is the team's certification experience and process maturity? |
| **Supply chain** | Are COTS components, open-source software (e.g., ROS 2), or supplier-developed elements used? |
| **Schedule / cost** | Are there fixed deadlines that pressure verification? |
| **Operational context** | Human-robot collaboration, public spaces, or fenced industrial cells? |
| **Legacy / reuse** | Is there a proven-in-use argument for reused components? |

---

### The Tailoring Process

```mermaid
flowchart TD
    A[Establish Organizational Process Baseline] --> B[Analyze Project Context and Drivers]
    B --> C[Identify Applicable Standards, Regulations, Contracts]
    C --> D[Hazard Analysis and Risk Assessment]
    D --> E[Allocate Integrity Levels to Functions and Components]
    E --> F[Select Process Elements and Rigor per Integrity Level]
    F --> G[Identify Gaps and Proposed Deviations]
    G --> H[Document Tailoring Rationale and Compliance Mapping]
    H --> I{Independent Review and Approval}
    I -->|Rejected or Changes Requested| F
    I -->|Approved| J[Baseline Project-Defined Process]
    J --> K[Execute, Monitor, and Audit Compliance]
    K --> L{Context Changed?}
    L -->|Yes: new hazard, scope change, audit finding| B
    L -->|No| K
    K --> M[Capture Lessons Learned into Organizational Baseline]
```

#### Step 1: Establish the Baseline

A useful baseline contains:

- Lifecycle model(s): V-model, incremental, iterative, or a hybrid
- Roles and responsibilities, including independence rules
- Mandatory and optional process elements
- Work product templates
- **Tailoring guidelines** (what can be removed, what requires approval, what is never tailorable)

#### Step 2: Analyze Project Context

Capture drivers (see previous section) in a **project characterization record**, revisited when scope or risk changes.

#### Step 3: Identify Obligations

Create a **compliance matrix** mapping each clause of applicable standards to process elements and work products.

#### Step 4: Hazard Analysis and Integrity Allocation

Tailoring cannot be finalized before the safety concept is at least provisionally defined. Typical inputs:

- Hazard and Risk Assessment (HARA), Preliminary Hazard Analysis (PHA), or risk assessment per ISO 12100 for machinery
- Safety goals or safety requirements with assigned SIL/PL/ASIL/Class
- Preliminary architecture identifying safety-related versus non-safety-related elements

#### Step 5: Select Process Elements and Rigor

For each work area (requirements, design, coding, verification, configuration management, etc.), select methods and rigor according to the highest integrity level allocated to the affected element.

#### Step 6: Justify Deviations

Any departure from baseline or from a *recommended* technique in a standard needs:

- The requirement or technique being modified
- The reason (technical, economic, inapplicable)
- **Alternative measures** providing equivalent assurance
- Residual risk assessment
- Approval by the appropriate authority (safety manager, independent assessor, or certification body as required)

#### Step 7: Review, Approve, Baseline

Include independent safety review, and where required, early agreement with the certification body on the approach (often called a *certification plan* or *safety plan agreement*).

#### Step 8: Monitor and Re-Tailor

Process tailoring is **living**. Triggers for re-tailoring include:

- New or changed hazards
- Integrity level re-allocation
- Architecture changes affecting independence
- New regulation or standard revisions
- Audit or assessment findings
- Incidents or field failures

---

### Tailoring the Lifecycle Model

#### V-Model as the Structural Backbone

Most safety standards assume or map naturally to a **V-model**: requirements and design on the left, verification and validation on the right, with each left-side artifact tied to a corresponding right-side verification activity.

```mermaid
flowchart LR
    SR[System Safety Requirements] --> SD[System Architecture and Design]
    SD --> SWR[Software Safety Requirements]
    SWR --> SWA[Software Architecture]
    SWA --> DD[Detailed Design]
    DD --> CODE[Implementation]
    CODE --> UT[Unit Verification]
    UT --> IT[Software Integration Testing]
    IT --> ST[Software Qualification Testing]
    ST --> SI[System Integration and Testing]
    SI --> SV[System Safety Validation]
    SR -.validated by.-> SV
    SD -.verified by.-> SI
    SWR -.verified by.-> ST
    SWA -.verified by.-> IT
    DD -.verified by.-> UT
```

#### Incorporating Agile Practices

Agile methods can be used in safety-critical work provided that safety evidence obligations are maintained. Common tailoring approaches:

| Aspect | Tailored Agile Practice |
| --- | --- |
| **Iteration planning** | Sprints deliver increments, but safety-related increments pass defined verification before release |
| **Requirements** | Safety requirements are **controlled, baselined, and traceable**, not casually re-prioritized |
| **Definition of Done** | Includes safety analysis update, review sign-off, traceability updates, and required test evidence |
| **Independent verification** | Scheduled at increment or release boundaries where standards require independence |
| **Documentation** | Generated from tools (requirements management, CI reports) rather than manually authored, while still satisfying content expectations |
| **Change control** | Safety-related changes trigger impact analysis before implementation |
| **Architecture** | Safety architecture is established up front, with evolutionary development inside stable boundaries |

Standards such as IEC 62304 and guidance like AAMI TIR45 (for medical software) explicitly discuss Agile use; other domains often permit Agile if the assessor accepts the evidence. Acceptance varies by assessor and standard edition.

#### Hybrid Lifecycles

A typical robotics tailoring pattern:

- **Safety-related subsystems** (safety controller, safety-rated monitoring, emergency stop logic): V-model with full rigor.
- **Non-safety application layers** (fleet dashboards, user interface, analytics): Agile with lighter controls.
- **Mixed systems**: Agile within a **safety-partitioned architecture** where interfaces are stable and controlled.

---

### Tailoring by Integrity Level: A Worked Matrix

The following illustrative matrix shows how process elements may be scaled for a robot with functions of differing integrity. Values are **examples**, not prescriptions for any specific standard.

| Process Element | Non-Safety (QM / Class A-like) | Medium Integrity (e.g., SIL 1–2 / PL c–d) | High Integrity (e.g., SIL 3 / PL e) |
| --- | --- | --- | --- |
| Requirements specification | Backlog with acceptance criteria | Formal requirements with unique IDs and reviews | Formal, reviewed, with structured or semi-formal notation |
| Hazard analysis | Lightweight risk review | HARA/FMEA at subsystem level | Detailed FMEA/FTA, common-cause analysis |
| Architecture | Modular design | Documented with defined safety partitioning | Independent redundant channels, diagnostics, freedom-from-interference argument |
| Coding standard | Team style guide | Subset standard (e.g., MISRA C/C++) with static analysis | Strict subset, static analysis with no unresolved findings, restricted language features |
| Code review | Peer review (informal) | Documented peer review | Independent review, checklists, records |
| Unit testing | Automated, coverage informal | Statement/branch coverage targets | Higher structural coverage (e.g., MC/DC where required) |
| Integration testing | CI-based | Documented plans and results | Plus fault-injection, back-to-back tests |
| Independence | Not required | Independent reviewer within organization | Independent department or external assessor |
| Configuration management | Version control | Baselines, change control board | Full baselines, controlled tool versions, audit trail |
| Tool qualification | Not required | Confidence assessment for critical tools | Qualification or validation of tools that can introduce or fail to detect errors |
| Documentation | Lightweight | Controlled documents | Controlled, reviewed, and archived with complete traceability |

---

### Key Tailoring Areas

#### 1. Requirements Management and Traceability

Bidirectional traceability is a near-universal safety expectation:

- **Hazard → Safety goal → Safety requirement → Design element → Code → Test case → Test result**

Tailoring choices: tool selection, granularity of requirements, and automation of trace links.

**Example (traceability check in Python)**

```python
#!/usr/bin/env python3
"""Verify bidirectional traceability between requirements and tests.
Fails the build if any safety requirement has no linked verification."""
import csv
import sys
from collections import defaultdict

def load_links(path: str):
    """CSV columns: requirement_id, safety_level, test_id (test_id may be empty)."""
    reqs, links = {}, defaultdict(set)
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            reqs[row["requirement_id"]] = row["safety_level"]
            if row["test_id"]:
                links[row["requirement_id"]].add(row["test_id"])
    return reqs, links

def main(path: str) -> int:
    reqs, links = load_links(path)
    violations = [
        rid for rid, level in reqs.items()
        if level != "QM" and not links.get(rid)
    ]
    for rid in violations:
        print(f"UNVERIFIED safety requirement: {rid} (level {reqs[rid]})")
    print(f"{len(reqs)} requirements checked, {len(violations)} without verification")
    return 1 if violations else 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

**Output**

```text
UNVERIFIED safety requirement: SR-0142 (level SIL2)
UNVERIFIED safety requirement: SR-0177 (level SIL3)
312 requirements checked, 2 without verification
```

The script is a simplified illustration; production workflows generally derive links from a requirements management tool and include design and code artifacts.

#### 2. Architecture and Independence

A central tailoring lever is **architectural partitioning**. If safety-related and non-safety-related software are shown to be free from interference, the high rigor can be confined to the safety partition.

Elements supporting a freedom-from-interference argument:

- Separate processors or hardware-protected memory partitions (MPU/MMU, hypervisor)
- Defined, controlled communication interfaces with plausibility and integrity checks (e.g., CRC, sequence counters, timeouts)
- Resource budgets (CPU time, memory, bandwidth)
- Independent power and clock monitoring where relevant

```mermaid
flowchart TD
    subgraph NonSafety[Non-Safety Domain: Agile, lighter rigor]
        UI[Operator UI]
        FLEET[Fleet Management]
        NAV[Navigation and Planning]
    end
    subgraph Safety[Safety Domain: V-model, high rigor]
        SC[Safety Controller]
        MON[Safety Monitors: speed, separation, torque]
        STO[Safe Torque Off Channel]
    end
    NAV -->|Checked command interface| MON
    MON --> SC
    SC --> STO
    SC -->|Status and diagnostics| UI
    ESTOP[Emergency Stop Circuit] --> STO
```

The safety-rated monitor constrains whatever the non-safety planner commands, so the planner (which may include complex or ML-based elements) does not need to be developed to the highest integrity level. [Inference] This "safety envelope / monitor" pattern is widely used, but its acceptance depends on a convincing independence and coverage argument.

#### 3. Coding Practices and Static Analysis

Tailoring choices include:

- **Language subset** (e.g., MISRA C/C++, CERT C/C++, AUTOSAR C++14, or a restricted Ada/SPARK subset)
- **Prohibited constructs**: unrestricted dynamic memory allocation after initialization, recursion, unbounded loops, unchecked pointer arithmetic
- **Static analysis** with defined severity thresholds and deviation procedures
- **Compiler and flags** fixed and controlled

**Example (CI configuration snippet enforcing a coding rule set)**

```yaml
static-analysis:
  stage: verify
  script:
    - cppcheck --addon=misra --inline-suppr --xml --xml-version=2 src/safety 2> misra-report.xml
    - python3 tools/check_deviations.py misra-report.xml safety/deviation_register.csv
  artifacts:
    paths: [misra-report.xml]
  rules:
    - changes: [src/safety/**/*]
```

Each suppression in code should link to an entry in a **deviation register** containing rationale, risk assessment, and approver, to preserve auditability.

#### 4. Verification and Validation Tailoring

| V&V Activity | Tailoring Options |
| --- | --- |
| Reviews and inspections | Depth, checklists, independence based on integrity |
| Unit testing | Coverage metric (statement, branch, MC/DC) selected per integrity level |
| Integration testing | Software-in-the-loop (SIL) and hardware-in-the-loop (HIL) balance |
| Fault injection | Applied to safety mechanisms to prove detection and reaction |
| Back-to-back testing | Model versus code comparison for model-based development |
| System validation | Field trials, worst-case scenario testing, human-robot interaction tests |
| Regression strategy | Impact-based selection versus full regression for safety releases |

Structural coverage targets, where used, are often stated in the form of a required coverage ratio:

$$\text{Coverage} = \frac{\text{Number of exercised coverage items}}{\text{Total number of coverage items}} \times 100\%$$

Unreached items must be explained (dead code, defensive code, infeasible paths) and justified; coverage alone does not demonstrate adequate testing.

#### 5. Configuration and Change Management

Safety projects generally require:

- Uniquely identified **baselines** for every release candidate
- **Change impact analysis** covering requirements, safety analyses, tests, and tool configuration
- Controlled build environments (pinned compilers, containerized toolchains) to enable reproducible builds
- Release records linking binaries to source revisions, test evidence, and safety case version

**Example (reproducible build via pinned container)**

```dockerfile
# Pinned toolchain image for safety-related builds
FROM ubuntu:22.04@sha256:<digest-recorded-in-baseline>
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc-arm-none-eabi=15:10.3-2021.07-4 \
    cmake=3.22.1-1ubuntu1.22.04.2 \
    && rm -rf /var/lib/apt/lists/*
```

Exact package versions and digests must be recorded in the baseline; the values shown are placeholders.

#### 6. Tool Qualification and Confidence

Tools that can insert errors (compilers, code generators) or fail to detect them (test tools, static analyzers) may require qualification or a documented **confidence argument**. Tailoring decisions depend on:

- **Tool impact**: could a tool malfunction introduce or mask an error?
- **Tool error detection**: are downstream checks likely to catch tool errors?
- Integrity level of the affected work products

Approaches include validation test suites, use of certified toolchains, diversification (two compilers), or extensive downstream verification.

#### 7. Reuse, COTS, and Open Source (including ROS 2)

Safety-critical robotics often builds on open-source middleware. Tailoring options:

| Approach | Description | Considerations |
| --- | --- | --- |
| **Confine to non-safety partition** | Use ROS 2 and other frameworks only outside the safety domain | Simplest and commonly used |
| **Proven-in-use argument** | Show operational history supports safe use | Requires statistically meaningful, well-documented evidence and stable configuration |
| **Software of Unknown Provenance (SOUP) analysis** | Document, risk-assess, and verify third-party components | Widely used in medical software |
| **Qualified/certified variants** | Use commercially supported, certified components | Cost and licensing implications |
| **Wrap and monitor** | Surround the component with safety monitors | Requires strong coverage argument |

#### 8. Machine Learning Components

ML-based perception or planning does not fit classical verification well. Tailoring often involves:

- Keeping ML **outside** the safety-rated decision chain, constrained by deterministic safety monitors
- Defining an **operational design domain (ODD)** and data requirements
- Dataset governance, coverage analysis, and out-of-distribution detection
- Statistical evidence and runtime monitoring

Relevant guidance is evolving (for example, ISO/PAS 8800 for road-vehicle AI safety and ISO 21448 SOTIF, and ongoing work in machinery and industrial domains). [Unverified] Consult current publications for the applicable domain, since consensus approaches and normative status continue to change.

#### 9. Safety Case and Documentation

A **safety case** is a structured argument, supported by evidence, that a system is acceptably safe in a defined context. Tailoring affects:

- Notation (structured text, Goal Structuring Notation, or Claims-Arguments-Evidence)
- Level of detail per integrity level
- Tooling for evidence linking
- Update frequency (incremental, per release)

```mermaid
flowchart TD
    G1[Goal: Robot is acceptably safe in defined operating context]
    G1 --> S1[Strategy: Argue over identified hazards]
    S1 --> G2[Goal: Hazard H1 collision with human is mitigated]
    S1 --> G3[Goal: Hazard H2 uncontrolled motion is mitigated]
    G2 --> E1[Evidence: Safety-rated speed and separation monitoring test results]
    G2 --> E2[Evidence: Risk assessment record]
    G3 --> E3[Evidence: Safe torque off verification and fault injection results]
    G1 --> C1[Context: Defined ODD, standards, assumptions]
    G1 --> A1[Assumption: Operators trained per manual]
```

#### 10. Independence and Confirmation Measures

Standards typically grade independence by integrity level:

| Independence Level | Description |
| --- | --- |
| **I0** | Same person may perform and review |
| **I1** | Different person |
| **I2** | Different team / different reporting line |
| **I3** | Different organization |

Exact definitions and requirements differ by standard (for example, ISO 26262 defines I0–I3 for confirmation reviews; IEC 61508 uses related independence concepts). Tailoring should plan **who** performs safety audits, reviews, and assessments early, since independent resources are often scarce.

---

### Documenting Tailoring: The Tailoring Record

A tailoring record makes decisions auditable. A recommended structure:

| Field | Content |
| --- | --- |
| **ID** | Unique tailoring decision identifier |
| **Process element** | Baseline requirement or standard clause affected |
| **Applicability** | Applicable, adapted, or not applicable |
| **Rationale** | Technical or regulatory justification |
| **Alternative measures** | Compensating activities providing equivalent assurance |
| **Risk assessment** | Residual risk and any added hazards |
| **Approvals** | Safety manager, quality, assessor (as needed) |
| **Date and revision** | For traceability and re-tailoring triggers |
| **Verification** | How compliance with the tailored process will be checked |

**Example (machine-readable tailoring record, YAML)**

```yaml
- id: TLR-014
  element: "Structural coverage for safety software"
  standard_reference: "Project safety plan, section 7.3"
  applicability: adapted
  baseline_requirement: "MC/DC for all safety-related units"
  tailored_requirement: "MC/DC for units allocated SIL 3; branch coverage for SIL 2"
  rationale: >
    Units with SIL 2 allocation only perform monitored, diagnosable functions;
    branch coverage plus fault-injection testing is deemed sufficient.
  alternative_measures:
    - "Independent code review of SIL 2 units"
    - "Fault-injection campaign on diagnostic paths"
  residual_risk: "Low; accepted by safety manager"
  approvals:
    - role: Safety Manager
      status: approved
    - role: Independent Assessor
      status: approved_with_conditions
  review_trigger: "Integrity allocation change or assessor finding"
```

---

### Compliance Monitoring and Auditing

Tailoring is only credible if adherence is verified.

- **Process audits**: sampling work products against the project-defined process
- **Safety audits**: independent examination of safety activities and evidence
- **Quality gates in CI/CD**: automated checks (traceability, static analysis, coverage thresholds) that block non-compliant changes
- **Metrics**: review coverage, open non-conformances, deviation counts, verification completeness, audit finding closure rate
- **Management review**: periodic evaluation of process effectiveness and safety performance

```mermaid
flowchart LR
    W[Work Products and Code Changes] --> CI[Automated Quality Gates]
    CI -->|Fail| FIX[Fix or Raise Deviation]
    FIX --> W
    CI -->|Pass| REV[Review and Approval]
    REV --> BL[Baseline]
    BL --> AUD[Process and Safety Audit]
    AUD -->|Findings| NC[Non-Conformance Handling]
    NC --> W
    AUD -->|Conforms| REL[Release Decision]
```

---

### Worked Example: Tailoring for a Collaborative Mobile Manipulator

**Context:** A mobile manipulator operates alongside warehouse staff. Functions include navigation, manipulation, safety-rated speed and separation monitoring, protective stop, and cloud-based fleet analytics.

**Step 1: Risk and integrity allocation (illustrative)**

| Function | Hazard | Allocated Integrity (Example) |
| --- | --- | --- |
| Emergency stop and safe torque off | Uncontrolled motion | PL e / SIL 3 |
| Speed and separation monitoring | Collision with person | PL d / SIL 2 |
| Navigation and path planning | Unsafe path proposed | QM (constrained by monitor) |
| Object detection (ML-based) | Missed obstacle | QM at planner; safety scanner covers human detection |
| Fleet analytics | None safety-related | QM |

**Step 2: Tailoring decisions**

| Area | Decision | Justification |
| --- | --- | --- |
| Lifecycle | V-model for safety controller and monitor; Agile for navigation, UI, analytics | Integrity differences and partitioned architecture |
| Architecture | Dedicated safety controller on separate hardware; checked command interface from planner | Freedom from interference, confinement of rigor |
| Coding | MISRA C subset and static analysis for safety firmware; team style guide plus linting for application code | Rigor proportional to integrity |
| Verification | MC/DC on SIL 3 units; branch coverage on SIL 2; fault injection on safety mechanisms; HIL regression per safety release | Standard-recommended techniques, tailored per unit |
| Independence | Independent internal team reviews SIL 2 artifacts; external assessor for SIL 3 elements | Independence scaled to integrity |
| Open source | ROS 2 used only in non-safety partition; safety controller uses no ROS 2 components | Avoids SOUP burden in safety domain |
| ML perception | No safety credit; safety scanner and monitor enforce human separation | Avoids ML verification burden for safety function |
| Change control | Safety-impact analysis required for every change touching safety partition or its interfaces | Preserves validity of safety case |
| Tools | Qualified compiler for safety firmware; confidence argument for static analyzer | Tool impact analysis |

**Step 3: Resulting effort profile**

The safety partition receives full V-model rigor and formal evidence; the application layer keeps iterative delivery with lighter (but still controlled) practices, and integration testing across the interface is planned as a formal activity.

---

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Description | Mitigation |
| --- | --- | --- |
| **Tailoring as cost-cutting** | Removing activities to save schedule without alternative assurance | Require risk-based justification and independent approval |
| **Uniform maximum rigor** | Applying the highest integrity process to everything | Use architectural partitioning to confine rigor |
| **Late tailoring** | Deciding the process after design has progressed | Tailor at project start; re-tailor at defined triggers |
| **Undocumented deviations** | Informal shortcuts discovered during audit | Central deviation register with approval workflow |
| **Paper compliance** | Documents authored after the fact to satisfy auditors | Generate evidence during work; use tooling and gates |
| **Ignoring interfaces** | Assuming non-safety code cannot affect safety functions | Formal freedom-from-interference analysis and interface testing |
| **Agile without safety guardrails** | Sprints that modify safety requirements without impact analysis | Definition of Done with safety criteria; change control |
| **Tool blind trust** | Using unqualified tools whose failures could hide defects | Tool impact and confidence analysis |
| **Independence shortcuts** | Reviewer is also the author or reports to the same manager | Plan independence resources early |
| **Static tailoring** | Never revisiting tailoring after context changes | Define re-tailoring triggers and review cadence |
| **Assessor surprise** | Approach not discussed with certification body until late | Early engagement and agreed certification plan |

---

### Illustration: Rigor Allocation by Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="Arial, sans-serif" font-size="12">
<title>Rigor Allocation by Integrity Partition (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Rigor Allocation by Integrity Partition (svg_diagram)</text>

<rect x="20" y="50" width="330" height="200" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="185" y="72" text-anchor="middle" font-weight="bold">Non-Safety Partition (QM)</text>
<rect x="40" y="90" width="130" height="40" fill="#ffffff" stroke="#1d4ed8" />
<text x="105" y="115" text-anchor="middle">Navigation / Planning</text>
<rect x="190" y="90" width="140" height="40" fill="#ffffff" stroke="#1d4ed8" />
<text x="260" y="115" text-anchor="middle">ML Perception</text>
<rect x="40" y="145" width="130" height="40" fill="#ffffff" stroke="#1d4ed8" />
<text x="105" y="170" text-anchor="middle">Operator UI</text>
<rect x="190" y="145" width="140" height="40" fill="#ffffff" stroke="#1d4ed8" />
<text x="260" y="170" text-anchor="middle">Fleet Analytics</text>
<text x="185" y="215" text-anchor="middle" font-size="11">Agile, CI, style guide, peer review</text>
<text x="185" y="232" text-anchor="middle" font-size="11">Lighter controls, still change-managed</text>

<rect x="410" y="50" width="330" height="200" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="575" y="72" text-anchor="middle" font-weight="bold">Safety Partition (SIL 2-3 / PL d-e)</text>
<rect x="430" y="90" width="130" height="40" fill="#ffffff" stroke="#b91c1c" />
<text x="495" y="115" text-anchor="middle">Safety Monitors</text>
<rect x="580" y="90" width="140" height="40" fill="#ffffff" stroke="#b91c1c" />
<text x="650" y="115" text-anchor="middle">Safety Controller</text>
<rect x="430" y="145" width="130" height="40" fill="#ffffff" stroke="#b91c1c" />
<text x="495" y="170" text-anchor="middle">Safe Torque Off</text>
<rect x="580" y="145" width="140" height="40" fill="#ffffff" stroke="#b91c1c" />
<text x="650" y="170" text-anchor="middle">E-Stop Circuit</text>
<text x="575" y="215" text-anchor="middle" font-size="11">V-model, MISRA subset, MC/DC, fault injection</text>
<text x="575" y="232" text-anchor="middle" font-size="11">Independent review, qualified tools, safety case</text>

<line x1="350" y1="120" x2="410" y2="120" stroke="#374151" stroke-width="2" />
<polygon points="410,120 400,115 400,125" fill="#374151" />
<text x="380" y="108" text-anchor="middle" font-size="10">Checked</text>
<text x="380" y="146" text-anchor="middle" font-size="10">interface</text>

<text x="380" y="285" text-anchor="middle" font-size="12">Rigor is concentrated where integrity demands it; the interface receives formal verification.</text>

<text x="380" y="303" text-anchor="middle" font-size="11">Partitioning must be justified by a freedom-from-interference argument.</text>

</svg>

---

### Practical Checklist: Tailoring for a Safety-Critical Project

1. **Baseline**: Is the organizational process and its tailoring guideline identified and current?
2. **Context**: Are project drivers (risk, regulations, technology, team, supply chain) captured?
3. **Obligations**: Is there a compliance matrix from applicable standards to process elements?
4. **Integrity allocation**: Are hazards analyzed and integrity levels assigned per function or component?
5. **Architecture**: Is partitioning defined, with a plan to demonstrate freedom from interference?
6. **Element selection**: Are methods and rigor chosen per integrity level and documented?
7. **Deviations**: Are all departures justified, risk-assessed, and approved?
8. **Independence**: Are independent reviewers, testers, and assessors identified and scheduled?
9. **Tools**: Have tool impact and confidence or qualification needs been assessed?
10. **Third-party software**: Are COTS, open-source, and supplier deliverables assessed and constrained?
11. **Evidence**: Is evidence generation automated and integrated into the workflow?
12. **Assessor alignment**: Has the approach been discussed with the certification body or assessor?
13. **Monitoring**: Are audits, quality gates, and metrics in place?
14. **Re-tailoring triggers**: Are events that require review defined and monitored?
15. **Feedback**: Are lessons learned fed back into the organizational baseline?

---

### Conclusion

Process tailoring for safety-critical projects balances two obligations: **provide enough rigor to justify confidence in safety**, and **avoid unnecessary burden that slows delivery without reducing risk**. Effective tailoring in robotics and automation rests on these principles:

- **Start from risk**: hazard analysis and integrity allocation drive every rigor decision.
- **Use architecture as a lever**: partitioning and safety monitors confine high-rigor activities to a manageable scope.
- **Document and justify** every adaptation, with compensating measures for deviations.
- **Blend lifecycle models pragmatically**: V-model for safety-related elements, Agile for non-safety layers, with formal control over interfaces and safety-impacting changes.
- **Automate evidence**: quality gates, traceability checks, and reproducible builds make compliance sustainable.
- **Engage assessors early** and plan independence resources in advance.
- **Treat tailoring as living**: revisit when hazards, scope, standards, or field experience change.

All tables, thresholds, and examples above are reference patterns. Actual obligations depend on the specific standards, editions, jurisdictions, assessor expectations, and the system's risk profile, and should be confirmed with qualified functional-safety professionals.

---

**Related Topics**

- Hazard Analysis and Risk Assessment methods (HARA, FMEA, FTA, STPA)
- Functional safety standards overview: IEC 61508, ISO 13849, IEC 62061, ISO 26262, IEC 62304
- Robot safety standards: ISO 10218, ISO/TS 15066, ISO 3691-4, ISO 13482
- Safety case construction and Goal Structuring Notation (GSN)
- Freedom from interference and mixed-criticality architectures
- Software Safety Requirements and Traceability tooling
- MISRA, CERT, and other coding standards for safety-related software
- Structural coverage criteria (statement, branch, MC/DC) and test adequacy
- Tool qualification (e.g., ISO 26262-8, IEC 61508-3, DO-330 concepts)
- Proven-in-use and SOUP evaluation
- Safety of machine learning components and SOTIF
- Agile in regulated environments (IEC 62304, AAMI TIR45)
- Process assessment and improvement models (CMMI, ISO/IEC 33000, Automotive SPICE)
- Independent safety assessment and certification planning
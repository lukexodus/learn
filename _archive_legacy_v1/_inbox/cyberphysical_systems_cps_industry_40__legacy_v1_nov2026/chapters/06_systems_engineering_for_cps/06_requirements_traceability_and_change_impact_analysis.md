## Requirements Traceability and Change Impact Analysis


### Overview

A **Cyber-Physical System (CPS)** couples computation, networking, and physical processes. In Industry 4.0 environments (smart factories, robotic cells, AGVs, predictive-maintenance platforms, digital-twin-driven lines), a single requirement typically touches mechanical, electrical, control, software, network, and human-factors artifacts, and the system lives for 10-30 years. Two disciplines keep such systems coherent over time:

- **Requirements traceability:** the ability to describe and follow the life of a requirement in both forward and backward directions, from its origin (stakeholder need, hazard, regulation) through design, implementation, and verification, and through subsequent change (Gotel and Finkelstein's classic definition).
- **Change Impact Analysis (CIA):** the activity of identifying the potential consequences of a proposed change, that is, which requirements, design elements, code, hardware, tests, documents, and certification evidence must be examined, modified, or re-verified.

Traceability is the **data structure**; impact analysis is the **query and decision process** run over it.

**Key Points**

- Traceability links artifacts across disciplines and lifecycle stages; it is a prerequisite for credible impact analysis.
- In CPS, change ripples through **physical, timing, safety, and security** dependencies that are often not visible in source code alone.
- Safety standards (e.g., IEC 61508, ISO 26262, ISO 13849 usage practice, DO-178C in avionics) require documented traceability and controlled change management for certified systems. Exact obligations vary by standard edition and domain.
- Traceability must be **maintained continuously**; stale trace links are worse than none because they give false confidence.

---

### Why Traceability Matters in CPS

| Purpose | CPS Example |
| --- | --- |
| Compliance and certification evidence | Showing each safety requirement is derived from a hazard and verified by a test |
| Coverage analysis | Confirming every stakeholder need has at least one satisfying requirement and one verifying test |
| Impact analysis | Determining what to re-test after a drive controller firmware change |
| Root-cause analysis | Tracing a field failure back to the requirement and design decision behind it |
| Reuse and product-line management | Identifying which requirements apply to a variant of a robotic cell |
| Change and cost estimation | Estimating rework when the guard-distance requirement tightens |
| Audit and accountability | Demonstrating rationale and approval history |
| Cross-domain consistency | Keeping mechanical, electrical, and software requirements aligned |

---

### Traceability Concepts and Terminology

#### Directions of Traceability

- **Forward traceability:** from source to downstream artifacts (need to requirement to design to code/hardware to test). Answers "where is this implemented and verified?"
- **Backward traceability:** from downstream artifacts to their origin. Answers "why does this exist?"
- **Bidirectional traceability:** both directions maintained.
- **Horizontal traceability:** between artifacts at the same abstraction level (e.g., software requirement to interface requirement in a neighboring subsystem, or mechanical to electrical requirements).
- **Vertical traceability:** between levels of abstraction (stakeholder need to system requirement to subsystem requirement).

#### Pre-RS and Post-RS Traceability

- **Pre-requirements-specification traceability:** links from a requirement back to its sources (interviews, standards, hazards, threats, operational scenarios).
- **Post-requirements-specification traceability:** links from a requirement forward to design, implementation, and verification.

#### Common Link Types

| Link Type | Meaning | Example |
| --- | --- | --- |
| derives / derivedFrom | A requirement is decomposed from a higher-level one | Subsystem requirement derived from a system requirement |
| refines | Adds detail to another requirement | Timing budget refines an end-to-end latency requirement |
| satisfies | A design element realizes a requirement | Safety relay block satisfies a stop requirement |
| verifies | A test or analysis provides evidence | HIL test verifies stopping time |
| implements | Code or hardware realizes a design element | PLC function block implements interlock logic |
| allocatedTo | Requirement assigned to a subsystem or component | Latency requirement allocated to safety fieldbus |
| mitigates | Requirement addresses a hazard or threat | Speed-limiting requirement mitigates crushing hazard |
| conflictsWith | Requirements are in tension | Encryption overhead vs. latency budget |
| dependsOn | One requirement presupposes another | Remote update requires signature verification |
| duplicates / supersedes | Redundancy and version relations | New revision supersedes older requirement |
| traces / relatesTo | Generic, weakly typed association | Use sparingly; weak semantics reduce analysis value |

Typed links are strongly preferred over generic ones because impact analysis rules can then treat link types differently.

#### Granularity

Trace at a level that supports the decisions you need. Too coarse (document-to-document) hides impact; too fine (line-to-requirement everywhere) is expensive to maintain. A common compromise is requirement-level, design-element-level (block, function, component), and test-case-level.

---

### Traceability Information Model for CPS

A CPS trace model must span more than requirements and code. Typical artifact classes:

```mermaid
flowchart TD
    SN[Stakeholder Need / Regulation / Standard]
    HZ[Hazard / Threat Scenario]
    SR[System Requirement]
    SUB[Subsystem Requirement: Mech / Elec / SW / Network / HMI]
    ARCH[Architecture and Design Element]
    IF[Interface Definition]
    HW[Hardware Item / BOM]
    SWM[Software Module / PLC Program / Model]
    CFG[Configuration / Parameter Set]
    TC[Test Case / Analysis / Simulation]
    EV[Verification Evidence / Test Result]
    SC[Safety and Security Case]
    SN --> SR
    HZ --> SR
    SR --> SUB
    SUB --> ARCH
    ARCH --> IF
    ARCH --> HW
    ARCH --> SWM
    ARCH --> CFG
    SUB --> TC
    TC --> EV
    EV --> SC
    HZ --> SC
```

Notable CPS-specific artifact classes that are easy to omit:

- **Physical plant models and assumptions** (e.g., maximum robot stopping distance, thermal limits).
- **Timing budgets and WCET analyses.**
- **Hazard analysis records** (HARA, FMEA, FTA, STPA results) and **threat analysis records** (TARA, IEC 62443 risk assessments).
- **Network and protocol configurations** (OPC UA information models, fieldbus configuration, TSN schedules).
- **Calibration data, parameter sets, and recipes.**
- **ML models, training datasets, and data pipelines** in analytics-enabled systems.
- **Digital twin models** and their fidelity assumptions.
- **Operating procedures and human-factors artifacts.**

---

### Traceability Levels and the V-Model

```mermaid
flowchart LR
    A[Stakeholder Needs] --> B[System Requirements]
    B --> C[Architecture]
    C --> D[Subsystem Design]
    D --> E[Implementation]
    E --> F[Unit Verification]
    F --> G[Integration Verification]
    G --> H[System Validation]
    A -. validated by .-> H
    B -. verified by .-> G
    C -. verified by .-> F
    B -. traced to .-> D
    D -. traced to .-> E
```

Horizontal dashed arrows illustrate the pairing between left-side specification levels and right-side verification levels. Traceability makes this pairing auditable.

---

### Representing Traceability

#### Traceability Matrix (RTM)

A **Requirements Traceability Matrix** lists requirements in rows and linked artifacts in columns.

| Req ID | Source | Design Element | Implementation | Test Case | Status |
| --- | --- | --- | --- | --- | --- |
| SR-010 | HZ-004 | Safety PLC logic | `estop_chain.st` | TC-031 | Verified |
| SR-011 | SN-002 | Light curtain block | Hardware item HW-107 | TC-032 | Verified |
| SR-012 | SN-005 | OPC UA server | `opcua_srv` module | TC-040 | In test |
| SR-013 | REG-IEC62443 | Gateway firewall | Firewall ruleset v3 | TC-051 | Not started |

Matrices are simple and audit-friendly but scale poorly and go stale without tooling.

#### Trace Graph

Modeling artifacts as **nodes** and links as **typed directed edges** allows graph queries. Let $G = (V, E)$ where $V$ is the set of artifacts and $E \subseteq V \times V \times L$ with $L$ the set of link types. Forward impact of changing artifact $v$ is the set of nodes reachable from $v$ following selected link types.

#### Model-Based Traceability (SysML, Capella/Arcadia)

In MBSE, traceability is built into the model:

- SysML **requirement diagrams** with `deriveReqt`, `refine`, `satisfy`, `verify`, and `copy` relationships.
- **Allocation** relationships between functions, blocks, and hardware/software.
- **Capella (Arcadia)** traces operational analysis, system analysis, logical architecture, and physical architecture layers.
- **Parametric diagrams** tie requirement constraints to equations (e.g., timing budgets).

#### Linked Data and Open Standards

- **OSLC (Open Services for Lifecycle Collaboration)** defines REST/RDF-based linking across tools (requirements, change requests, tests, models).
- **ReqIF (Requirements Interchange Format)** exchanges requirements between tools.
- **AutomationML** and **Asset Administration Shell (AAS)** can carry engineering data and relationships in Industry 4.0 engineering chains.
- **Git-based, text-first approaches** (Markdown/YAML/reStructuredText requirements in repositories) enable diff, review, and CI checks.

---

### Example: Trace Data in Machine-Readable Form

```yaml
artifacts:
  - id: HZ-004
    type: hazard
    text: Operator crushed by robot arm during pick-zone access.
  - id: SR-010
    type: requirement
    text: >
      When the light curtain is interrupted, the system shall remove
      motor torque within 20 ms.
    derived_from: [HZ-004]
    status: approved
    version: 3
  - id: SW-REQ-031
    type: requirement
    text: Safety PLC logic shall execute with a cycle time of at most 2 ms.
    derived_from: [SR-010]
  - id: NW-REQ-007
    type: requirement
    text: Safety fieldbus latency shall not exceed 5 ms.
    derived_from: [SR-010]
  - id: DES-ESTOP-01
    type: design_element
    text: Safety PLC program block ESTOP_CHAIN
    satisfies: [SW-REQ-031]
  - id: TC-031
    type: test_case
    text: HIL measurement of light-curtain-to-torque-off latency, 10000 trials.
    verifies: [SR-010]
    result: pass
    evidence: reports/TC-031_run_2025-11.pdf
```

---

### Automating Trace Queries and Impact Propagation

The following Python example builds a trace graph and computes the transitive impact set of a changed requirement, with link-type-aware traversal.

```python
from collections import defaultdict, deque

# Edges are stored as: source -> list of (target, link_type)
# Direction convention: "A derives B" means B is derived from A (downstream).
class TraceGraph:
    def __init__(self):
        self.fwd = defaultdict(list)   # downstream links
        self.bwd = defaultdict(list)   # upstream links
        self.nodes = {}

    def add_node(self, node_id, node_type, text=""):
        self.nodes[node_id] = {"type": node_type, "text": text}

    def add_link(self, upstream, downstream, link_type):
        self.fwd[upstream].append((downstream, link_type))
        self.bwd[downstream].append((upstream, link_type))

    def impact(self, start, follow=None, max_depth=None, direction="fwd"):
        """Breadth-first traversal returning {node: depth} for impacted artifacts."""
        adj = self.fwd if direction == "fwd" else self.bwd
        seen = {start: 0}
        queue = deque([start])
        while queue:
            cur = queue.popleft()
            depth = seen[cur]
            if max_depth is not None and depth >= max_depth:
                continue
            for nxt, ltype in adj[cur]:
                if follow is not None and ltype not in follow:
                    continue
                if nxt not in seen:
                    seen[nxt] = depth + 1
                    queue.append(nxt)
        seen.pop(start)
        return seen

g = TraceGraph()
for nid, ntype in [
    ("HZ-004", "hazard"), ("SR-010", "requirement"),
    ("SW-REQ-031", "requirement"), ("NW-REQ-007", "requirement"),
    ("DES-ESTOP-01", "design"), ("TC-031", "test"),
    ("TC-045", "test"), ("SC-001", "safety_case"),
]:
    g.add_node(nid, ntype)

g.add_link("HZ-004", "SR-010", "mitigatedBy")
g.add_link("SR-010", "SW-REQ-031", "derives")
g.add_link("SR-010", "NW-REQ-007", "derives")
g.add_link("SW-REQ-031", "DES-ESTOP-01", "satisfiedBy")
g.add_link("SR-010", "TC-031", "verifiedBy")
g.add_link("NW-REQ-007", "TC-045", "verifiedBy")
g.add_link("TC-031", "SC-001", "evidenceFor")
g.add_link("TC-045", "SC-001", "evidenceFor")

# Changing SR-010: which artifacts are potentially impacted?
impacted = g.impact("SR-010")
for node, depth in sorted(impacted.items(), key=lambda kv: kv[1]):
    print(f"depth={depth}  {node:14s} ({g.nodes[node]['type']})")

# Coverage check: requirements without a verifying test in their subtree
def unverified_requirements(graph):
    missing = []
    for nid, meta in graph.nodes.items():
        if meta["type"] != "requirement":
            continue
        subtree = graph.impact(nid, follow={"derives", "verifiedBy"})
        has_test = any(graph.nodes[n]["type"] == "test" for n in subtree)
        if not has_test:
            missing.append(nid)
    return missing

print("Unverified:", unverified_requirements(g))
```

**Output**

```plaintext
depth=1  SW-REQ-031     (requirement)
depth=1  NW-REQ-007     (requirement)
depth=1  TC-031         (test)
depth=2  DES-ESTOP-01   (design)
depth=2  TC-045         (test)
depth=2  SC-001         (safety_case)
Unverified: []
```

Node ordering within the same depth can vary with insertion order. The traversal is a candidate-set generator: it reports what is **potentially** affected, not what is definitely affected.

---

### Change Impact Analysis

#### Definition and Goals

CIA determines the **scope, cost, risk, and required verification effort** of a proposed change before it is approved and implemented. Goals:

- Identify the **impact set** (artifacts to be examined or changed).
- Estimate **effort, schedule, and cost**.
- Assess **safety, security, timing, and compliance** consequences.
- Decide **approve, reject, defer, or modify** the change.
- Define the **re-verification and re-certification scope**.

#### Sources of Change in CPS

| Source | Examples |
| --- | --- |
| Stakeholder or market | New product variant, throughput increase |
| Regulatory | Updated machinery regulation, new cybersecurity mandate |
| Hazard or threat discovery | New vulnerability (CVE), field incident |
| Technology obsolescence | End-of-life PLC, discontinued sensor |
| Corrective | Defect found in control logic |
| Physical/plant change | New tooling, changed payload mass, new layout |
| Supplier change | Firmware update from a drive vendor |
| Data/model change | Retrained anomaly-detection model |
| Environmental/operational | Different operating temperature range |

#### Types of Impact

- **Direct impact:** artifacts explicitly linked to the changed requirement.
- **Indirect (ripple) impact:** artifacts reached transitively or through non-obvious dependencies.
- **Emergent impact:** system-level properties altered by the change without a recorded link (timing, emergent safety, resource contention). These are the hardest to catch.

#### Impact Dimensions Specific to CPS

| Dimension | Question to Ask |
| --- | --- |
| Functional | Which behaviors and modes change? |
| Timing | Does the change alter WCET, network load, or end-to-end latency budgets? |
| Safety | Does a safety function, SIL/PL target, or hazard mitigation change? Is the HARA still valid? |
| Security | Does the attack surface, zone/conduit design, or security level change? |
| Physical | Do mass, inertia, thermal load, stopping distance, or sensor placement change? |
| Interfaces | Are protocols, data models, electrical interfaces, or mechanical mounts affected? |
| Reliability/availability | Does the change affect MTBF/MTTR or redundancy assumptions? |
| Human factors | Are HMI, procedures, or training affected? |
| Data/ML | Is training data, model behavior, or drift monitoring affected? |
| Compliance | Does certification need to be revisited? |
| Cost/schedule | Effort, downtime, spares, retrofit of fielded units |
| Deployed base | Are fielded systems affected? Can they be updated safely (OTA vs. onsite)? |

---

### Change Impact Analysis Process

```mermaid
flowchart TD
    A[Change Request Raised] --> B[Classify: corrective / adaptive / perfective / regulatory]
    B --> C[Identify Starting Impact Set from traced artifacts]
    C --> D[Traverse trace links forward and backward]
    D --> E[Augment with expert review: timing, physical, safety, security]
    E --> F[Estimate Effort, Risk, Schedule, Verification Scope]
    F --> G{Change Control Board Decision}
    G -- Approve --> H[Implement Change]
    G -- Modify --> B
    G -- Defer or Reject --> Z[Record Rationale and Close]
    H --> I[Update Trace Links and Baselines]
    I --> J[Re-verify Affected Items]
    J --> K[Update Safety and Security Case]
    K --> L[Release and Deploy]
    L --> M[Post-change Review]
```

#### Step-by-Step Description

1. **Change request (CR) capture.** Record the reason, originator, affected product lines, urgency, and proposed solution. Assign a unique ID.
2. **Classification.** Corrective, adaptive, perfective, or preventive; safety-relevant or not; security-relevant or not; emergency vs. planned.
3. **Starting impact set (SIS).** Identify the initial artifacts directly affected by the CR.
4. **Candidate impact set (CIS).** Expand via trace-link traversal (forward for consequences, backward for origins and rationale).
5. **Expert augmentation.** Trace links do not capture everything. Engineers from each discipline review the CIS for missing items, particularly emergent timing, physical, and safety effects.
6. **Actual impact set (AIS).** The artifacts that end up genuinely modified. Comparing CIS to AIS after the fact measures the quality of the analysis.
7. **Estimation.** Effort, cost, risk, schedule, downtime, and verification scope.
8. **Decision.** A **Change Control Board (CCB)** or equivalent approves, rejects, defers, or modifies.
9. **Implementation and re-verification.** Apply the change, then re-run targeted verification.
10. **Baseline and record update.** Update trace links, version baselines, and certification documentation.
11. **Post-change review.** Confirm the impact prediction was accurate; feed lessons back.

#### Accuracy Metrics for Impact Analysis

Given the Candidate Impact Set (CIS), Actual Impact Set (AIS), and Discovered Impact Set (DIS, artifacts found affected but missed by the analysis):

$$\text{Precision} = \frac{|CIS \cap AIS|}{|CIS|}$$



$$\text{Recall} = \frac{|CIS \cap AIS|}{|AIS|}$$

In safety-relevant CPS, **recall** (not missing a truly impacted artifact) is generally weighted more heavily than precision, since a missed impact can leave an unverified safety change. High-precision, low-recall analyses give false confidence.

---

### Quantifying and Prioritizing Impact

#### Impact Scoring

A simple weighted score for a change request $c$ over impact dimensions $d$:

$$S(c) = \sum_{d} w_d \cdot s_d(c)$$

where $s_d(c)$ is the assessed severity or effort score for dimension $d$ and $w_d$ is a project-defined weight. [Inference] Weights and scales are project-specific; there is no universally validated set of weights for CPS.

#### Propagation-Based Risk Estimate

If each trace link $e$ has an estimated probability $p_e$ that a change propagates along it, the propagation probability along a path $\pi$ is $\prod_{e \in \pi} p_e$. For a node reachable by several paths, an upper-level estimate (assuming independence, which is a simplification) is:

$$P(v) = 1 - \prod_{\pi \in \Pi(v)} \left(1 - \prod_{e \in \pi} p_e\right)$$

[Inference] Independence between paths rarely holds in practice, and $p_e$ values are typically expert-estimated or calibrated from historical change data, so this is a heuristic ranking tool, not a precise probability.

#### Coupling Metrics

Structural coupling indicators can hint at ripple risk: fan-out of a requirement (number of derived items), number of allocations, number of shared interfaces, and co-change frequency mined from version-control history. Highly coupled artifacts warrant a deeper review.

---

### Change Impact on Verification Scope

Impact analysis feeds **regression test selection** and **re-certification scoping**.

| Change Type | Typical Re-verification Scope |
| --- | --- |
| Documentation-only, no behavior change | Review of affected documents |
| Parameter/calibration change | Re-run tests sensitive to that parameter; confirm limits and interlocks |
| Non-safety software change | Regression tests on affected modules and interfaces; timing check |
| Safety function change | Full re-verification of the safety function, safety case update, independent assessment as required |
| Hardware substitution (form-fit-function equivalent) | Equivalence evidence, environmental and EMC checks, interface tests |
| Network/protocol change | Latency and jitter measurement, failure-mode tests, security review |
| ML model retraining | Accuracy on held-out and edge-case data, drift baselines, performance on safety-relevant scenarios |
| Regulatory change | Gap analysis against updated requirements |

#### Regression Test Selection Using Traces

Selecting tests by trace links: for change set $\Delta$, select tests $T_\Delta = \{ t \mid t \text{ verifies } r,\ r \in \text{Impact}(\Delta) \}$, plus a **safety net** of critical baseline tests that always run. Coverage-based and history-based selection can supplement trace-based selection.

```python
def select_tests(graph, changed, safety_net=()):
    impacted = graph.impact(changed)
    impacted[changed] = 0
    tests = {n for n in impacted if graph.nodes[n]["type"] == "test"}
    # Also include tests attached to impacted requirements via verifiedBy
    for n in list(impacted):
        for tgt, ltype in graph.fwd[n]:
            if ltype == "verifiedBy":
                tests.add(tgt)
    return sorted(tests | set(safety_net))

print(select_tests(g, "SW-REQ-031", safety_net=["TC-031"]))
```

**Output**

```plaintext
['TC-031']
```

In this small graph, `SW-REQ-031` has no directly attached verifying test, so only the safety-net test is selected. This illustrates a **coverage gap**: a requirement with no verifying link should be flagged, not silently accepted.

---

### Traceability in Safety and Security Assurance

#### Safety Case Linkage

A **safety case** (e.g., in GSN, Goal Structuring Notation) argues the system is acceptably safe by connecting claims to evidence. Traceability supplies the evidence links:

```mermaid
flowchart TD
    G1[Goal: Operator is protected from robot motion]
    S1[Strategy: Argue over identified hazards]
    G2[Goal: Hazard HZ-004 mitigated]
    G3[Goal: SR-010 satisfied by design]
    E1[Evidence: TC-031 latency HIL results]
    E2[Evidence: FMEA of safety chain]
    E3[Evidence: Safety PLC review record]
    G1 --> S1
    S1 --> G2
    G2 --> G3
    G3 --> E1
    G3 --> E2
    G3 --> E3
```

When a change touches SR-010, the safety case nodes G2, G3, and E1-E3 must be reconsidered; a trace-based impact query identifies them.

#### Safety-Security Co-Traceability

A security change (e.g., adding authentication to a safety fieldbus) can alter safety timing; a safety change can alter the attack surface. Cross-links between **hazards** and **threats**, and between **safety requirements** and **security requirements**, allow impact analysis to flag such interactions. Approaches include STPA-Sec and combined analysis under IEC 62443 alongside IEC 61508 (industrial) or ISO/SAE 21434 alongside ISO 26262 (automotive).

#### Standards Perspective

| Standard / Framework | Traceability Relevance (summary) |
| --- | --- |
| IEC 61508 | Requires documentation and traceability across safety lifecycle phases and management of modifications |
| ISO 26262 | Bidirectional traceability of safety requirements and change management within the safety lifecycle |
| DO-178C / DO-254 | Strong emphasis on traceability from system requirements to code/hardware and tests in avionics |
| IEC 62443 | Secure development lifecycle and patch/change management practices for industrial systems |
| ISO/IEC/IEEE 29148 | Requirements characteristics including traceability |
| ISO/IEC/IEEE 15288 | Configuration and change management processes |
| CMMI / ASPICE | Process-assessment expectations for bidirectional traceability |

Precise clauses and rigor levels vary by standard edition, integrity level (SIL/ASIL/DAL), and jurisdiction; consult current editions.

---

### Configuration and Change Management Integration

#### Configuration Items and Baselines

- **Configuration Item (CI):** any artifact under formal control (requirement set, model, source, PLC project, parameter file, hardware revision, test procedure).
- **Baseline:** a formally reviewed and agreed snapshot; changes after baselining require a controlled process.
- **Version links:** trace links should reference **specific versions** (or baselines). A link to "latest" can silently change meaning.

#### Change Control Board (CCB)

Typical CCB roles for CPS: systems engineer (chair), safety engineer, security engineer, controls engineer, software lead, mechanical/electrical leads, test/verification lead, quality/regulatory representative, and, where relevant, customer or operations representative.

#### Suspect Links

When an upstream artifact changes, downstream links are marked **suspect** until reviewed. This mechanism, supported by tools such as DOORS Next, Polarion, Jama Connect, and Codebeamer, prevents silent inconsistency.

```mermaid
stateDiagram-v2
    [*] --> Valid
    Valid --> Suspect: upstream artifact changed
    Suspect --> Valid: reviewed and confirmed unaffected
    Suspect --> Updated: downstream artifact modified
    Updated --> Valid: link re-baselined
    Valid --> Broken: linked artifact deleted
    Broken --> Valid: link repaired or removed
```

---

### Variability, Product Lines, and Digital Twins

- **Variant management:** Industry 4.0 plants often run many product variants and configurations. Requirements carry **applicability conditions** (feature model/variation point), and traceability must resolve per-variant. A change may affect only certain variants; feature-aware traces narrow the impact set.
- **Digital twin synchronization:** a change to the physical system implies a change in the twin. Traceability between physical assets (AAS), twin models, and requirements enables impact analysis across both.
- **As-designed vs. as-built vs. as-operated:** trace between engineering data (design intent), manufacturing records (serial numbers, firmware versions), and operational data (field configuration). This supports **targeted field updates** and recalls.
- **Over-the-air (OTA) updates:** each update package should trace to the requirements and CRs it addresses and to the verification evidence that justified release.

---

### Traceability for ML-Enabled CPS Components

ML components (e.g., anomaly detectors, vision inspection, predictive-maintenance models) add non-traditional artifacts:

| Artifact | Trace Purpose |
| --- | --- |
| Training data version and provenance | Link performance claims to data used |
| Data preprocessing pipeline version | Reproducibility |
| Model version and hyperparameters | Impact of retraining |
| Evaluation dataset and metrics | Evidence for accuracy/recall requirements |
| Operational design domain (ODD) definition | Bounds for valid operation |
| Drift-monitoring configuration | Runtime assurance of assumptions |

A retrained model is a change: it should trigger CIA covering accuracy thresholds, false-alarm rates, timing/resource budgets, and any downstream decisions or alarms that depend on it. [Inference] Standards for certifying ML in safety-critical CPS are still evolving, and expectations differ by domain.

---

### Tooling Landscape

| Category | Examples |
| --- | --- |
| Requirements management | IBM DOORS / DOORS Next, Polarion, Jama Connect, Codebeamer, Helix RM, Visure |
| MBSE | Cameo Systems Modeler / MagicDraw, Capella (Arcadia), Papyrus, Enterprise Architect |
| Text-first / open source | StrictDoc, Sphinx-Needs, Doorstop, OpenFastTrace |
| ALM / issue tracking | Jira, Azure DevOps, GitLab, GitHub (issues linked to commits and pull requests) |
| Test management | TestRail, Xray, Polarion QA, HIL test framework reports |
| Interchange and integration | ReqIF, OSLC, SysML v2 API, REST connectors |
| Analysis | Graph databases (e.g., Neo4j) for trace queries, custom scripts, dashboards |

Feature sets and licensing change between releases; verify capabilities against current vendor documentation.

#### Example: Graph Query for Impact (Cypher-style)

```plaintext
MATCH (r:Requirement {id: 'SR-010'})-[:DERIVES|SATISFIED_BY|VERIFIED_BY|EVIDENCE_FOR*1..5]->(n)
RETURN DISTINCT n.id AS impacted, labels(n) AS kind
ORDER BY kind, impacted;
```

The query syntax illustrates the pattern; adapt relationship names and depth limits to your schema.

#### Example: Continuous Integration Trace Check

A CI job can enforce traceability hygiene on each commit or merge request:

```yaml
# .gitlab-ci.yml (illustrative)
trace-check:
  stage: verify
  script:
    - python tools/check_trace.py --requirements reqs/ --tests tests/ --code src/
  rules:
    - if: '$CI_PIPELINE_SOURCE == "merge_request_event"'
```

Typical checks: every requirement has at least one verifying test; every test references an existing requirement; no dangling IDs; no links to deprecated requirement versions; modified requirements are flagged with their downstream items.

---

### Worked Example: Tightening a Latency Requirement

**Situation.** After a revised risk assessment for a robotic pick cell, the guard distance is reduced due to a layout change. The end-to-end latency requirement SR-010 changes from **20 ms** to **12 ms**.

**Step 1: Starting impact set.** SR-010.

**Step 2: Trace traversal (forward).**

| Artifact | Type | Link |
| --- | --- | --- |
| SW-REQ-031 | Safety PLC cycle time (2 ms) | derived from SR-010 |
| NW-REQ-007 | Fieldbus latency (5 ms) | derived from SR-010 |
| HW-REQ-007 | Drive STO response time | derived from SR-010 |
| DES-ESTOP-01 | Safety PLC program block | satisfies SW-REQ-031 |
| TC-031 | HIL latency test | verifies SR-010 |
| TC-045 | Fieldbus latency test | verifies NW-REQ-007 |
| SC-001 | Safety case | evidence from TC-031/045 |

**Step 3: Trace traversal (backward).** SR-010 traces to HZ-004 (crushing hazard) and the HARA record; the HARA and stopping-distance calculation must be re-examined to confirm the new 12 ms figure is consistent.

**Step 4: Timing budget re-analysis.**

$$L_{total} = L_{sensor} + L_{PLC} + L_{fieldbus} + L_{drive} \le 12\ \text{ms}$$

| Stage | Old Budget (ms) | Feasible New Budget (ms) |
| --- | --- | --- |
| Light curtain response | 5 | 3 |
| Safety PLC cycle and logic | 4 | 3 |
| Safety fieldbus | 5 | 3 |
| Drive STO | 6 | 3 |
| **Total** | **20** | **12** |

[Inference] The new budget values are illustrative; actual feasibility must be confirmed with vendor datasheets and measurement. If any stage cannot meet its share, the options are a component change, an architecture change (e.g., hardwired safety chain), or reverting to the original guard distance.

**Step 5: Expert augmentation (emergent impacts).**

- Shorter PLC cycle may raise CPU load, affecting non-safety tasks sharing the controller (a timing interaction not captured by explicit links).
- Stronger authentication on the fieldbus (a pending security requirement) may conflict with the 3 ms fieldbus share. This is a **safety-security trade-off** to record as a conflictsWith link.
- A hardware substitution might be needed, triggering EMC and environmental re-checks.

**Step 6: Decision and implementation.** The CCB approves a change including a faster safety PLC and drive. Links for SR-010, SW-REQ-031, NW-REQ-007, and HW-REQ-007 are marked suspect, revised, and re-baselined.

**Step 7: Re-verification.** Re-run TC-031 with the new limit and enlarged sample; update TC-045; perform stopping-distance validation; update the safety case (SC-001); confirm parameter sets and firmware versions in the as-built records.

**Step 8: Post-change review.** Compare the candidate impact set with the actual set; record any missed items (for instance, the CPU-load interaction) to improve future analyses.

---

### Best Practices

1. **Define the trace model up front:** artifact types, link types, and required coverage rules, tailored to project risk and integrity level.
2. **Use typed, versioned links** and baseline them.
3. **Automate** link extraction, coverage checks, and suspect-link marking wherever feasible.
4. **Trace to hazards and threats**, not only to stakeholder requirements.
5. **Include physical and timing assumptions** as first-class traceable artifacts.
6. **Capture rationale** for requirements and changes (why, not just what).
7. **Require impact analysis before approval** of any change touching safety- or security-relevant items.
8. **Combine tool-derived and expert-derived impact sets**; never rely solely on link traversal.
9. **Measure analysis quality** (precision and recall of past predictions) and improve.
10. **Keep traceability lean:** trace what supports decisions, audits, and verification; avoid link sprawl.
11. **Integrate with CI/CD and configuration management** so traces are updated as part of the normal workflow.
12. **Plan for the deployed base:** know which serial numbers and firmware versions carry which requirement baseline.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Traceability treated as a documentation task done at the end | Incomplete, inaccurate links | Build links as artifacts are created |
| Only software is traced | Mechanical, electrical, network impacts missed | Extend the trace model across disciplines |
| Generic "relates to" links only | Impact rules cannot discriminate | Use typed links |
| Links to unversioned artifacts | Silent drift | Version and baseline links |
| Ignoring emergent properties | Timing, safety, or security regressions | Expert review and system-level analyses |
| Over-tracing | Maintenance burden, ignored data | Trace at decision-relevant granularity |
| No coverage checks | Orphan requirements, untested requirements | Automated coverage reports |
| Impact analysis skipped for "small" changes | Small parameter changes causing safety issues | Risk-based triage, not size-based |
| Treating ML model updates as non-changes | Unverified behavior in production | Include models and data in the trace model |
| No feedback loop | Repeated analysis blind spots | Post-change CIS vs. AIS review |

---

### Verification Checklist for a Traceability and CIA Process

- [ ] Trace information model defines artifact types, link types, and coverage rules.
- [ ] Every requirement traces up to a source (need, hazard, threat, standard) and down to design and verification.
- [ ] Every test and analysis traces to at least one requirement.
- [ ] Hazards and threats are traced to mitigating requirements and evidence.
- [ ] Trace links reference versioned or baselined artifacts.
- [ ] Suspect-link handling is defined and enforced.
- [ ] A change request template captures classification, safety/security relevance, and urgency.
- [ ] Impact analysis covers functional, timing, safety, security, physical, interface, and compliance dimensions.
- [ ] A CCB or equivalent authorizes changes, with recorded rationale.
- [ ] Regression and re-certification scope is derived from the impact set.
- [ ] Safety and security cases are updated after affected changes.
- [ ] Post-change reviews compare predicted and actual impact.
- [ ] Deployed configurations can be mapped back to requirement baselines.

---

**Key Points**

- Traceability provides the linked structure from needs, hazards, and threats through requirements, design, implementation, and verification evidence; CIA queries and extends that structure to judge a change.
- Typed, versioned, bidirectional links, with suspect-link handling, keep the trace data trustworthy over long CPS lifecycles.
- CPS change impact must consider timing, physical, safety, security, and deployed-base effects, including emergent effects that no explicit link records.
- Trace-based impact sets are candidates; expert review and post-change measurement of precision and recall make them reliable, with recall prioritized for safety-relevant changes.
- Impact analysis drives regression test selection, re-certification scope, and safety/security case updates.

**Conclusion**

Requirements traceability and change impact analysis convert a static requirements set into a controllable, auditable engineering asset. In CPS and Industry 4.0 systems, where a single change can propagate across hardware, software, networks, physical plants, ML models, and certification evidence, disciplined traceability lets teams predict consequences, scope verification, and preserve assurance arguments through years of evolution. Tooling, standards obligations, and rigor requirements differ by domain, integrity level, and edition, so tailor the approach to project risk and confirm against the applicable standards.

**Related Topics**

- Configuration Management and Baseline Control for CPS
- Safety Case Development with GSN and Assurance Cases
- Hazard Analysis and Risk Assessment (HARA, FMEA, FTA, STPA)
- Model-Based Systems Engineering with SysML and Capella
- OSLC, ReqIF, and Tool Integration for Lifecycle Data
- Regression Test Selection and Continuous Verification for CPS
- Variability Management and Product-Line Requirements
- Safety-Security Co-Engineering (STPA-Sec, IEC 62443 with IEC 61508)
- Digital Twin Synchronization and As-Built/As-Operated Records
- Assurance of ML-Enabled Components and Data Provenance
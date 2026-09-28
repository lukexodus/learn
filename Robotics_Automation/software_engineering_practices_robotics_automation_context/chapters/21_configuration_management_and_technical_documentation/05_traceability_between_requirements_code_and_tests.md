## Traceability Between Requirements, Code, and Tests


### Overview

Requirements traceability is the practice of maintaining explicit, verifiable links between stated requirements, the design and code artifacts that implement them, and the test cases that verify them. In robotic systems this practice carries elevated importance because certification bodies, safety auditors, and incident investigators frequently need to answer a precise question — "which code implements this requirement, and what evidence proves it works?" — and an inability to answer that question quickly is itself treated as a process deficiency in many functional-safety audits.

### Why Traceability Matters More in Robotics

**Key Points**

- Robotic systems often fall under functional safety standards (ISO 13849-1, IEC 61508/62061, ISO 10218, ISO/TS 15066) that mandate demonstrable traceability from hazard to mitigation to verification.
- Physical consequences of an unverified or silently-changed requirement (e.g., a torque limit, a minimum stopping distance) are more severe than in typical enterprise software, so audits scrutinize the chain of evidence more closely.
- Distributed hardware/software teams (mechanical, electrical, firmware, application software) each own different requirement subsets, making a shared traceability structure necessary to avoid gaps at team boundaries.
- Regulatory recertification after a design change is faster and cheaper when the affected requirements, code, and tests can be identified precisely rather than requiring a full system re-audit.

### The Traceability Chain

A complete traceability chain typically has four to five link types, forming a directed graph rather than a simple list:

```mermaid
flowchart LR
    A[Stakeholder Need] --> B[System Requirement]
    B --> C[Software/Hardware Requirement]
    C --> D[Design Element]
    D --> E[Code Module/Function]
    E --> F[Test Case]
    F --> G[Test Result/Evidence]
    B --> H[Hazard/Risk ID]
    H --> C
```

Each arrow in this chain should be recoverable in both directions: forward traceability (does every requirement have an implementation and a test?) and backward traceability (does every line of safety-relevant code and every test case map back to a stated requirement?). Backward traceability is what prevents "orphan code" — functionality that exists without a documented reason, which is itself flagged as a risk in many safety audits since undocumented behavior cannot be argued to be safe.

### Requirement Identifiers and Structured IDs

Traceability depends on every requirement having a stable, unique identifier that persists across document revisions. Common conventions:

- Hierarchical IDs reflecting decomposition level, e.g., `SYS-014` (system requirement) → `SW-014-02` (software requirement derived from it) → `HAZ-014` (associated hazard).
- IDs are never reused or renumbered after a requirement is deleted; deleted requirements are marked "Retired" rather than removed, to preserve historical traceability for anything that referenced them.
- Each requirement statement follows a consistent structure — typically an "actor-shall-condition" pattern — to keep it testable and unambiguous.

**Example** requirement statement:

```plaintext
ID: SW-014-02
Statement: The motion controller shall command zero velocity
  within 200 ms of losing the /cmd_vel command topic.
Source: SYS-014 (fail-safe stop on communication loss)
Verification method: Hardware-in-the-loop test
Linked hazard: HAZ-014 (uncontrolled motion on comms failure)
```

### Traceability Matrix Structure

A Requirements Traceability Matrix (RTM) is the tabular artifact that makes the chain auditable at a glance. A robotics-oriented RTM typically includes more columns than a pure software RTM, incorporating hazard linkage and verification method.

| Req ID | Requirement Summary | Hazard ID | Design Element | Code Module | Test Case | Status |
| --- | --- | --- | --- | --- | --- | --- |
| SW-014-02 | Zero velocity on comms loss within 200 ms | HAZ-014 | Watchdog timer in motion controller | `motion_ctrl/watchdog.cpp` | TC-221 | Verified |
| SW-021-01 | Joint torque shall not exceed 40 N·m | HAZ-009 | Torque limiter in control loop | `control/torque_limit.cpp` | TC-088 | Verified |
| SW-033-04 | Emergency stop shall be hardware-independent of software state | HAZ-001 | Hardwired E-stop circuit | N/A (hardware) | TC-002 | Verified |

An RTM is a living artifact maintained throughout the development lifecycle, not a document produced once at the end for audit purposes; if it is only assembled retroactively, gaps are typically discovered too late to address cheaply.

### Linking Code to Requirements

Several mechanisms are used in practice to keep code-to-requirement links current, ranging from lightweight to formal:

1. **Comment-based tagging**: Inline comments referencing requirement IDs directly in source code (e.g., `// Implements SW-014-02`), which is simple but relies on developer discipline and can drift if the comment is not updated alongside the code.
2. **Commit-message/PR linkage**: Requiring every commit or pull request that touches safety-relevant code to reference a requirement or issue-tracker ID, enforced via commit-message linting or CI checks.
3. **Issue-tracker linkage**: Using a requirements-management or issue-tracking tool (e.g., Jira, Polarion, DOORS) where each requirement item links to the code repository's commits or pull requests via integration plugins.
4. **Dedicated requirements-management tools**: Tools such as IBM DOORS, Polarion ALM, or Jama Connect that maintain the full graph natively and can auto-generate the traceability matrix, commonly used where formal certification (e.g., under IEC 61508) is required.

[Inference] Lightweight comment-based tagging is common in smaller robotics teams or research-oriented projects due to low tooling overhead, while dedicated requirements-management tools become more common as certification scope and team size grow, since manual matrix maintenance does not scale well past a moderate number of requirements.

### Linking Tests to Requirements

Test-to-requirement linkage is typically established through:

- **Test case metadata**: Each test case declares which requirement ID(s) it verifies, often in a structured header or accompanying YAML/JSON metadata file alongside the test code.
- **Coverage reporting extended to requirements**: Beyond code coverage (statement/branch coverage), some robotics teams track "requirements coverage" — the percentage of requirements with at least one passing automated or manual test.
- **Test result archival tied to configuration**: Test evidence must record the exact software/firmware version and hardware configuration under test, since a passing test against an outdated configuration does not constitute valid verification evidence for the current deployed system.

**Example** test case metadata block:

```plaintext
# TC-221
requirement_ids: [SW-014-02]
hazard_ids: [HAZ-014]
type: hardware-in-the-loop
preconditions:
  - Robot in nominal operating state
  - /cmd_vel publisher active at 20 Hz
procedure:
  - Stop publishing to /cmd_vel
  - Measure time until commanded velocity reaches zero
pass_criteria: elapsed_time <= 200 ms
last_verified_against: firmware v2.3.1, HW rev C
```

### Maintaining Traceability Under Change

Traceability is only valuable if it remains accurate as the system evolves. Practices for keeping it current include:

- Treating any change to a requirement, its implementing code, or its verifying test as requiring an update to the traceability links in the same change set (often enforced via CI checks that flag pull requests touching tagged code without a corresponding requirement or test reference).
- Re-running affected test cases automatically when a linked code module changes, using the traceability graph to determine the minimal necessary regression test scope — an approach sometimes called impact-based or requirements-based regression testing.
- Periodic traceability audits (manual or tool-assisted) to catch drift that automated checks miss, such as a requirement whose implementation changed conceptually without an ID update.

### Common Anti-Patterns

- **One-way traceability**: Maintaining forward links (requirement → code) but not backward links (code → requirement), which allows undocumented "orphan" functionality to accumulate undetected.
- **Stale traceability matrices**: Building the RTM once near a release milestone rather than maintaining it continuously, causing significant reconciliation effort and risk of missed gaps.
- **Requirement ID reuse**: Renumbering or reusing IDs after requirement changes, which silently breaks historical links in code comments, test metadata, and prior audit records.
- **Verification without configuration context**: Recording a test as "passed" without capturing which software/firmware/hardware version it was run against, making the evidence non-reproducible and often inadmissible for certification purposes.

**Related Topics**

- Requirements-management tooling (DOORS, Polarion ALM, Jama Connect)
- Hazard and Risk Assessment (HARA) methodology
- Interface Control Documents and their role in traceability
- Verification and validation planning for safety-critical robotics
- Configuration management for firmware and parameter versioning
- Impact-based regression testing strategies
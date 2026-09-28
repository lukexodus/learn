## Test Script Development and Execution Exercise


### Purpose and Scope

This capstone exercise builds and executes formal test scripts for the manufacturing planning processes configured and populated across this chapter's prior labs — translating blueprint decisions and migrated data into structured, traceable, repeatable test cases. Where the fit-gap and blueprint workshop defined *what the system should do* and the data migration exercise ensured *the system has correct data*, this exercise verifies, with documented evidence, that the configured system *actually behaves as designed* before it is trusted with production planning.

### Position in the Implementation Lifecycle

| Phase | Relationship to This Exercise |
| --- | --- |
| Blueprint | Defines expected system behavior — the source of test case requirements |
| Data Migration | Provides the test data test scripts will execute against |
| **Testing** | **Formal verification of configured functionality against blueprint requirements** |
| Go-Live | Production cutover, contingent on test exit criteria being met |

**Key Points**

- Testing in ERP implementations is typically staged across multiple levels — Unit Test (a single transaction or configuration in isolation), Integration Test (a full end-to-end process spanning multiple objects and steps), and User Acceptance Test (UAT, business users executing scripts in a near-production environment) — with increasing scope and business-user involvement at each stage. This exercise concentrates on Integration Test script design, since it is the level that most directly exercises the cross-object dependencies (BOM, Routing, Production Version, MRP) built throughout this chapter.

### The Test Script Structure

A well-formed test script contains, at minimum:

| Field | Purpose |
| --- | --- |
| Test Case ID | Unique, traceable identifier |
| Traced Requirement | Link back to the specific blueprint decision or gap resolution being verified |
| Preconditions | Required system state before execution (specific master data, specific configuration) |
| Test Steps | Numbered, specific actions with exact inputs |
| Expected Result | The precise, verifiable outcome for each step |
| Actual Result | Recorded during execution |
| Pass/Fail | Verdict, with defect reference if failed |
| Tester / Date | Execution traceability |

**Key Points**

- The critical discipline separating a usable test script from a vague one is **specificity of Expected Result**: "MRP should generate a planned order" is not testable; "MRP generates a single Planned Order for Item A-1001, quantity 30, with Planned Order Release date in Period 2 and Planned Order Receipt date in Period 4" is testable, traceable, and unambiguous — directly reusing the exact input/output values established in the end-to-end MRP cycle lab's worked example.

### Step 1: Trace Test Cases to Blueprint Requirements

**1a.** For each blueprint decision requiring verification, write at least one test case. Using the fit-gap and blueprint workshop's gap list as the traceability source:

| Blueprint Gap ID | Traced Requirement | Test Case ID |
| --- | --- | --- |
| G-01 (Fit) | Native MRP engine replaces spreadsheet netting | TC-MRP-001 |
| G-03 (Customization — lot-size extension) | Custom lot-size rounding rule applies correctly for the affected product line | TC-MRP-002 |
| G-04 (Configuration — approval workflow) | Dual sign-off triggers correctly above the defined dollar threshold | TC-WF-001 |
| G-05 (Configuration — order confirmation format) | Customer-facing document renders in the required format | TC-OUT-001 |

**Key Points**

- A **traceability matrix** mapping every blueprint requirement to at least one test case (and every test case back to a requirement) is the standard artifact used to demonstrate test coverage completeness — an untraced requirement is effectively an untested requirement, regardless of how much testing activity occurred elsewhere.

### Step 2: Build Core Test Scripts

**TC-MRP-001 — End-to-End MRP Cycle Verification**

| Field | Content |
| --- | --- |
| Test Case ID | TC-MRP-001 |
| Traced Requirement | G-01: Native MRP engine correctly nets demand, explodes BOM, and generates planned orders |
| Preconditions | Item A-1001 exists with On-Hand = 20, Safety Stock = 0, Lead Time = 2 weeks, Lot-for-Lot. Component B-2001 exists with Quantity Per = 3, Lead Time = 1 week, FOQ = 100. Valid Production Version links both items' BOM and Routing. |
| Step 1 | Enter a Sales Order for Item A-1001, quantity 50, required delivery Period 3 |
| Expected Result 1 | Sales Order saved without error; visible in demand |
| Step 2 | Execute MRP (net change) |
| Expected Result 2 | Run completes with zero errors in the run log |
| Step 3 | Open the MRP result (stock/requirements list) for Item A-1001 |
| Expected Result 3 | Net Requirement = 30 in Period 3; Planned Order Receipt = 30 in Period 3; Planned Order Release = 30 in Period 1 (lead time 2 offset) |
| Step 4 | Open the MRP result for component B-2001 |
| Expected Result 4 | Gross Requirement = 90 in Period 1 (30 × 3 quantity-per); Net Requirement = 90; Planned Order Receipt = 100 (FOQ rounding); Planned Order Release = 100 in Period 0/prior period (lead time 1 offset) |
| Step 5 | Convert Item A-1001's Planned Order to a Production Order |
| Expected Result 5 | Conversion succeeds without error; Production Order pulls component B-2001 and the correct Routing operation sequence |

This test case directly reproduces the worked numerical example established in the earlier MRP cycle lab, now executed as formal, documented verification rather than exploratory tracing.

**TC-MRP-002 — Custom Lot-Sizing Extension Verification**

| Field | Content |
| --- | --- |
| Preconditions | Item with the custom lot-size rounding extension (G-03) active; a Net Requirement quantity chosen specifically to fall between two rounding thresholds, to test boundary behavior |
| Expected Result | Planned Order Receipt reflects the custom rounding rule's output exactly, not standard FOQ/L4L behavior — verifying the extension correctly intercepts the standard MRP netting sequence at the point specified in the extension's functional specification |

**Key Points**

- **Boundary and edge-case test design** (deliberately choosing input values at rounding thresholds, zero-quantity conditions, or lead-time-zero scenarios) surfaces defects that "happy path" test cases with comfortable round numbers routinely miss — this is a standard test design discipline, not specific to ERP testing.

### Step 3: Design Negative and Exception Test Cases

Verification of correct behavior is only half of test coverage; equally important is verifying the system correctly *rejects* invalid conditions or *flags* exceptions rather than failing silently or producing incorrect output.

| Test Case ID | Scenario | Expected Result |
| --- | --- | --- |
| TC-NEG-001 | Attempt to convert a Planned Order for an item with no valid Production Version | System blocks conversion with a specific, actionable error message (not a generic failure) |
| TC-NEG-002 | BOM component assigned to a Routing operation number that does not exist in the linked Routing | System flags this as a BOM consistency error at save time, not silently at MRP run time |
| TC-EXC-001 | An open Production Order's due date falls before a newly-created higher-priority demand's need date | MRP generates a "Reschedule In" exception message, per the exception logic established in the end-to-end MRP cycle lab |
| TC-EXC-002 | Zero lead time defaulted during data migration (the specific defect scenario flagged in the data migration exercise) | Test confirms this produces a Planned Order Release date equal to the current period — and existence of this test case is itself a control verifying the migration defect was actually caught and corrected, not merely identified |

**Key Points**

- TC-EXC-002 is a deliberate structural link back to the data migration exercise: a well-designed test suite doesn't just verify blueprint requirements in isolation, it specifically re-tests the exact failure modes identified as risks in earlier implementation phases, closing the loop rather than treating each phase's findings as isolated.

### Test Execution Workflow

```mermaid
flowchart TD
    Blueprint["Blueprint Requirements (svg_diagram)"] --> Trace["Build Traceability Matrix"]
    Trace --> Design["Design Test Scripts: Positive, Negative, Exception Cases"]
    Design --> Precon["Set Up Preconditions in Test Environment"]
    Precon --> Execute["Execute Test Steps"]
    Execute --> Compare{"Actual Result Matches Expected?"}
    Compare -->|"Yes"| Pass["Mark Pass"]
    Compare -->|"No"| Fail["Mark Fail, Log Defect"]
    Fail --> Triage["Defect Triage: Config Error, Data Error, or Genuine System Defect?"]
    Triage --> Fix["Remediate"]
    Fix --> Retest["Re-execute Test Case"]
    Retest --> Compare
    Pass --> Coverage{"All Requirements Traced and Passed?"}
    Coverage -->|"No"| Design
    Coverage -->|"Yes"| ExitCriteria["Evaluate Test Exit Criteria"]
```

### Step 4: Execute and Triage Failures

**4a.** Execute each test script against the configured sandbox, recording Actual Result and Pass/Fail verdict for every step, not just the overall test case — partial failures within a multi-step test case (e.g., Steps 1–4 pass, Step 5 fails) are common and the step-level granularity is what makes the failure diagnosable.

**4b.** For each failure, triage the root cause before logging it as a system defect: is it a configuration error (a setting from the blueprint wasn't actually applied), a data error (a master data field from the migration exercise is incorrect), a genuine gap in the test script's own expected result (the expectation was wrong, not the system), or a true functional defect? This triage sequence mirrors the diagnostic logic from both the end-to-end MRP cycle lab and the data migration exercise, applied here as a formal defect management discipline.

**4c.** Log genuine defects with severity classification (e.g., Critical — blocks go-live; Major — significant functional gap with workaround; Minor — cosmetic or low-impact) and route to the appropriate remediation owner (configuration team, development team for extensions, or data team).

### Step 5: Evaluate Exit Criteria

**5a.** Define, before execution begins, the quantitative exit criteria that determine whether testing is complete enough to proceed toward go-live — commonly expressed as a required pass rate and a constraint on open defect severity (e.g., "100% of Critical-traced test cases pass; no open Critical or Major defects; ≥95% overall pass rate with all failures triaged and remediation-planned").

**5b.** Produce a test summary report against those criteria: total test cases executed, pass/fail counts, open defect list by severity, and an explicit go/no-go recommendation.

**Key Points**

- [Inference] Defining exit criteria only *after* testing begins, or adjusting them retroactively to match whatever result was actually achieved, undermines the entire purpose of having objective criteria — this is a commonly cited real-world implementation risk, and a disciplined exercise should require learners to commit to exit criteria at Step 3 (test design) before any execution occurs, treating the criteria as a fixed target rather than a negotiable outcome.

### Common Lab Errors and Diagnostics

**Key Points**

- **Writing test cases with vague, unmeasurable expected results**: as noted in the Test Script Structure section, an expected result that cannot be objectively verified as pass or fail is not a valid test case, regardless of how many steps it documents.
- **Testing only the happy path**: a test suite covering only successful, well-formed scenarios (as in TC-MRP-001 alone) without negative and exception cases (TC-NEG-001/002, TC-EXC-001/002) provides false confidence — most production defects surface at edge cases and error conditions, not standard scenarios.
- **Skipping the traceability matrix**: without an explicit link from each test case back to a blueprint requirement, it becomes impossible to demonstrate — to auditors, to leadership, or to the project team itself — that test coverage is actually complete rather than merely extensive.
- **Conflating "test executed" with "test passed"**: a test summary reporting execution counts without pass/fail breakdown, or treating a high execution count as a proxy for readiness, obscures the actual go/no-go signal the exit criteria are meant to provide.

### Related Topics

**Related Topics**

- Test Level Strategy: Unit, Integration, and User Acceptance Testing (UAT)
- Defect Management and Triage Workflows
- Regression Testing Strategy for Post-Go-Live System Changes
- Cutover Planning and Go/No-Go Decision Governance
- Traceability Matrix Design and Requirements Coverage Reporting
- Capstone: Full ERP Implementation Roadmap from Selection Through Go-Live
## Verification Versus Validation


### Definitions and Core Distinction

**Verification** is the confirmation, through objective evidence, that a work product satisfies its specified requirements. It asks: *"Did we build the system right?"*

**Validation** is the confirmation, through objective evidence, that a system fulfills its intended use and meets the real needs of its users and stakeholders in the intended operating environment. It asks: *"Did we build the right system?"*

The distinction matters because a system can be perfectly verified and still be invalid. If the requirements are wrong, incomplete, or based on a misunderstanding of the operating context, every verification activity can pass while the delivered robot or automation cell fails to solve the user's problem.

| Aspect | Verification | Validation |
| --- | --- | --- |
| Central question | Does the product conform to its specification? | Does the product satisfy the intended use and stakeholder needs? |
| Reference | Specified requirements, design documents, interface definitions | Stakeholder needs, operational concept, intended environment |
| Direction | Checks each development stage against the previous stage's output | Checks the final (or prototype) system against the real need |
| Typical timing | Throughout development, at every level | Prototype stages, integration, acceptance, and operation |
| Primary failure it catches | Implementation errors, specification deviations | Requirement errors, wrong assumptions, unfit-for-purpose design |
| Typical methods | Reviews, static analysis, unit and integration tests, inspection, analysis, simulation against spec | Operational trials, user evaluation, pilot deployment, field testing, demonstration with real users and products |
| Typical performers | Developers, independent test and QA teams | Customers, end users, operations staff, domain experts, with QA support |
| Can be done without the real environment? | Largely, yes | Only partly; fidelity of environment determines strength of evidence |

**Key Points**

- Verification checks conformance to the *specification*. Validation checks fitness for the *purpose*.
- Verification errors are deviations from requirements. Validation errors are flaws in the requirements themselves or in the understanding of the operating context.
- Both rely on objective evidence, and both are needed. Neither substitutes for the other.
- Definitions differ slightly across standards (ISO/IEC/IEEE 15288 and 12207, ISO 9000, IEEE 1012, FDA guidance, PMBOK, CMMI, and others), and some industries reverse or blur emphasis. Use the definition mandated by the governing standard or contract for the project at hand.
- Validation evidence strength depends on environmental fidelity. Validation in simulation supports a weaker claim than validation in the real operating environment.

### The Classic Illustration

A warehouse picking robot specification states: "The gripper shall pick items from tote bins with a success rate of at least 99.5% over the reference item set."

- **Verification outcome:** On the reference item set, 1,200 of 1,200 picks succeed. The requirement is verified.
- **Validation finding:** In real operation, 30% of the customer's items are soft polybags, deformable and absent from the reference set. Real-world picking success is far lower, and the customer's actual need ("reliably pick my SKU mix") is not met.

The system conforms to the specification but the specification did not capture the need. The defect lives in the requirement, so only validation activities, which test the system against real conditions and real users, reveal it.

### Position in the V-Model

```mermaid
flowchart LR
    SN["Stakeholder needs"] --> SR["System requirements"]
    SR --> AR["Architecture and design"]
    AR --> DD["Detailed design and implementation"]
    DD --> UT["Unit verification"]
    UT --> IT["Integration verification"]
    IT --> ST["System verification"]
    ST --> VAL["Validation in operational context"]
    SR -. "verified by" .-> ST
    AR -. "verified by" .-> IT
    DD -. "verified by" .-> UT
    SN -. "validated by" .-> VAL
```

Each verification step on the right checks the product against the artifact at the same level on the left. Validation closes the loop to the stakeholder need at the top. Many practitioners also apply *requirement validation* on the left side: reviewing whether the requirements themselves are correct, complete, consistent, and traceable to needs, before building anything.

### Verification Activities

Verification can be applied to every work product, not only to code.

| Work product | Verification technique | Example in robotics and automation |
| --- | --- | --- |
| Requirements | Review against quality criteria (unambiguous, atomic, testable) | Inspect each requirement for a measurable acceptance criterion |
| Architecture and design | Design review, interface analysis, model checking, simulation | Review that the safety-rated stop path matches the safety requirements specification |
| Source code | Peer review, static analysis, coding-standard checks | MISRA-style rule checks on motion-controller firmware |
| Software components | Unit tests, property-based tests | Test trajectory interpolation against known analytic results |
| Integrated software | Integration and system tests, hardware-in-the-loop (HIL) | Run controller against simulated I/O and verify state-machine sequences |
| Hardware | Inspection, measurement, electrical tests | Verify wiring against schematics, measure protective earth continuity |
| Safety functions | Fault injection, response-time measurement | Measure stopping time after light-curtain interruption |
| Documentation | Review and walkthrough | Check that operating procedures match the delivered software version |

The four classic verification methods are **test, inspection, analysis, and demonstration**. A verification plan assigns one to every requirement.

**Example: verification matrix fragment**

| Requirement | Statement | Method | Level | Evidence |
| --- | --- | --- | --- | --- |
| REQ-MOT-004 | Joint 2 position repeatability ≤ ±0.05 mm | Test | System | Laser-tracker measurement report |
| REQ-SAF-011 | Protective stop within 200 ms of interlock opening | Test | System | Oscilloscope capture and log |
| REQ-MEC-020 | Guard height ≥ 1,400 mm | Inspection | Hardware | Measured dimension record |
| REQ-SW-032 | No deadlock in the cell state machine | Analysis | Software design | Model-checking report |
| REQ-OPS-040 | Operator can complete changeover | Demonstration | System | Witnessed run, signed checklist |

### Validation Activities

Validation evaluates the system, or a representative of it, against intended use.

| Activity | Description | Example |
| --- | --- | --- |
| Stakeholder review of needs | Confirm that the recorded needs are what stakeholders actually require | Workshop with line operators on their real picking workflow |
| Prototype evaluation | Early demonstrators exposed to users | Mock cell with cardboard fixtures used to test operator reach and flow |
| Operational scenario walkthrough | Step through realistic scenarios with users | Shift handover, changeover, jam recovery with operators |
| Simulation with realistic models | Evaluate behavior against operational models | Fleet simulation of warehouse traffic with real order profiles [Inference: fidelity bounds the strength of the claim] |
| Pilot or trial deployment | Operate the system in the real environment with real product | One-week trial on a single production line |
| User acceptance testing | Formal evaluation by customer users against acceptance criteria | Operators run production batch and sign acceptance |
| Field evaluation | Long-term operation with monitoring | Fleet telemetry over months, tracking interventions and failures |
| Usability and human-factors evaluation | Assess whether people can operate and maintain the system safely and effectively | Task completion time and error observations in operator trials |
| Safety validation | Confirm that safety measures reduce risk to acceptable levels in actual use | Review of risk assessment against observed operating practice |

Validation is evidence-driven but often involves human judgment (usability, acceptability, workflow fit), so criteria should be defined in advance wherever possible, using measurable indicators such as task success rate, intervention rate, operator-reported effort scales, and throughput under real conditions.

### Independent Verification and Validation

**IV&V** assigns verification and validation to an organization or team that is technically, managerially, and financially independent from the development team. Independence reduces confirmation bias and common-cause blind spots.

| Independence level | Description |
| --- | --- |
| Self-check | Author verifies own work |
| Peer | Another developer on the same team |
| Independent person | Reviewer outside the author's reporting chain within the organization |
| Independent team or department | Separate group with its own management |
| Independent organization | External assessor or certification body |

Functional safety standards such as IEC 61508 and ISO 13849-1 tie required independence to the safety integrity level or performance level, and regulated industries tie it to risk. The exact requirements vary by standard and edition, so verify against the applicable one.

### Requirements Verification Versus Requirements Validation

The distinction applies to the requirements themselves.

| Question | Category |
| --- | --- |
| Is each requirement unambiguous, testable, atomic, and uniquely identified? | Requirements verification (quality of the statement) |
| Are requirements consistent with each other and with interface definitions? | Requirements verification |
| Does each requirement trace to a stakeholder need? | Requirements verification (traceability) |
| Do the requirements, taken together, describe what stakeholders actually need? | Requirements validation |
| Are important operating conditions missing (lighting, product variability, shift patterns)? | Requirements validation |
| Would a system meeting all requirements be accepted by users? | Requirements validation |

Techniques for requirements validation include stakeholder reviews, prototyping, use-case and scenario walkthroughs, operational concept simulations, and structured elicitation checklists.

### Where Errors Enter and Where They Are Detected

| Error origin | Example | Typically detected by | Cost trend |
| --- | --- | --- | --- |
| Misunderstood need | Customer needs multi-SKU picking; requirement written for single SKU | Validation (or requirements validation) | Very high if found late |
| Wrong requirement value | Required cycle time 6 s; actual line takt is 4 s | Validation | High |
| Missing requirement | No requirement for cleaning access | Validation | High |
| Design flaw | Interlock logic permits unsafe restart | Verification (design review, analysis, test) | Medium |
| Implementation bug | Off-by-one in a sequence counter | Verification (unit and integration tests) | Low to medium |
| Build error | Wrong connector wired | Verification (inspection, I/O check) | Low |
| Environmental mismatch | Ambient light saturates vision | Validation (site trial) | Medium to high |

The general finding in software and systems engineering is that defects found later in the lifecycle cost more to fix [Inference: the magnitude varies widely by project, domain, and process, and published ratios should not be treated as universal constants]. This is a main motivation for early requirements validation and early prototyping.

### Verification and Validation Planning

A **Verification and Validation Plan (V&V Plan)** documents:

1. **Scope:** system elements and lifecycle phases covered
2. **Objectives:** what claims verification and validation must support
3. **Requirements and needs baseline:** versions of the artifacts under test
4. **Methods:** per requirement and per need, with justification
5. **Environments:** simulation, bench, HIL, factory, site, field, and the fidelity limits of each
6. **Entry and exit criteria:** conditions to begin and conclude each activity
7. **Roles and independence:** who performs, who witnesses, who approves
8. **Resources and schedule:** tools, instruments, test materials, personnel
9. **Data and evidence handling:** configuration binding, records, retention
10. **Anomaly and deviation handling:** defect classification, waivers, retest policy
11. **Reporting:** content, frequency, and audience

**Example: V&V plan skeleton as structured data**

```yaml
vv_plan:
  system: palletizing-cell
  baseline: {requirements: SRS-rev-9, design: SDD-rev-6}
  activities:
    - id: VER-UNIT
      type: verification
      level: software-unit
      method: test
      environment: ci
      exit: "all unit tests pass; statement coverage threshold met"
    - id: VER-SYS
      type: verification
      level: system
      method: [test, inspection]
      environment: fat
      exit: "all system requirements verified or waived"
    - id: VAL-USR
      type: validation
      level: operational
      method: [demonstration, trial]
      environment: site
      participants: [operators, maintenance, ehs]
      exit: "acceptance criteria in URS met over 3-shift trial"
  independence:
    verification: independent-team
    validation: customer
```

### Tracing Verification and Validation to Their References

A common structure keeps two distinct traceability chains:

- **Verification chain:** requirement → design → implementation → test case → result
- **Validation chain:** stakeholder need → operational scenario → validation activity → result

```python
from collections import defaultdict


def chain_status(links, results):
    """links: {item_id: [activity_id,...]}, results: {activity_id: 'pass'|'fail'|'not_run'}.
    Returns per-item status; an item with no activities is flagged as uncovered."""
    status = {}
    for item, activities in links.items():
        if not activities:
            status[item] = "UNCOVERED"
            continue
        outcomes = {results.get(a, "not_run") for a in activities}
        if "fail" in outcomes:
            status[item] = "FAILING"
        elif outcomes == {"pass"}:
            status[item] = "SATISFIED"
        else:
            status[item] = "INCOMPLETE"
    return status


requirements = {"REQ-001": ["TC-101", "TC-102"], "REQ-002": ["TC-110"], "REQ-003": []}
needs = {"NEED-A": ["VAL-TRIAL-1"], "NEED-B": ["VAL-TRIAL-2", "VAL-DEMO-3"]}
results = {"TC-101": "pass", "TC-102": "pass", "TC-110": "fail",
           "VAL-TRIAL-1": "pass", "VAL-TRIAL-2": "pass", "VAL-DEMO-3": "not_run"}

print("verification:", chain_status(requirements, results))
print("validation:  ", chain_status(needs, results))
```

**Output**

```text
verification: {'REQ-001': 'SATISFIED', 'REQ-002': 'FAILING', 'REQ-003': 'UNCOVERED'}
validation:   {'NEED-A': 'SATISFIED', 'NEED-B': 'INCOMPLETE'}
```

A project can show full verification coverage with weak validation coverage (or vice versa). Report both chains separately so that a green verification dashboard is not mistaken for evidence of fitness for purpose.

### Verification Versus Validation in Robotic and Automation Contexts

| Concern | Verification focus | Validation focus |
| --- | --- | --- |
| Motion performance | Measured repeatability, accuracy, and cycle time against specified values | Whether achieved performance supports the customer's real process quality and takt |
| Perception | Detection metrics on a labeled reference dataset against the specified thresholds | Whether the model performs on the real product mix and real lighting over time |
| Safety | Each safety function stops hazardous motion within specified time and distance | Whether operators can work with the cell without defeating protective measures, and whether residual risk is acceptable in actual use |
| Software | Code reviews, tests, static analysis against software requirements | Whether behavior under real operator actions and abnormal situations supports the operational concept |
| Integration | Interface conformance to the interface specification | Whether the system works within the real plant workflow and neighboring equipment |
| Usability | Verification that specified HMI elements exist and behave as specified | Whether operators can accomplish their tasks efficiently and with few errors |
| Simulation | Simulation outputs checked against a design specification | Simulation model validated against real-world data so that conclusions from it can be trusted |
| Machine learning | Metrics, slice gates, export parity against defined thresholds | Operational performance in the deployment domain and acceptance by users |

#### Simulation: Verification and Validation of the Model Itself

Simulations used as test environments are products too, and need their own V&V:

- **Model verification:** the simulator implementation correctly implements the intended model (the code solves the equations as designed)
- **Model validation:** the model adequately represents the real system for its intended use, checked by comparing simulated and real measurements

```python
import numpy as np


def validate_sim_against_real(sim_trace: np.ndarray, real_trace: np.ndarray,
                              rmse_limit: float, max_abs_limit: float) -> dict:
    """Compare time-aligned simulated and measured signals (same length, same units)."""
    err = sim_trace - real_trace
    rmse = float(np.sqrt(np.mean(err ** 2)))
    max_abs = float(np.max(np.abs(err)))
    return {"rmse": rmse, "max_abs": max_abs,
            "valid_for_intended_use": rmse <= rmse_limit and max_abs <= max_abs_limit}
```

The limits come from the intended use. A simulator valid for logic testing can be invalid for stopping-distance claims. Record the range of conditions over which the model was validated, since extrapolation beyond that range is unvalidated [Inference: model fidelity commonly degrades outside the calibrated operating envelope].

### Statistical Evidence in Verification and Validation

Both activities frequently produce rate-type claims (success rate, failure rate, intervention rate). A point estimate from a finite sample needs a confidence statement.

For $k$ successes in $n$ trials with $\hat{p} = k/n$, the Wilson score interval bounds are

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

with $z = 1.96$ for 95% confidence. With zero failures in $n$ independent trials, the one-sided 95% upper bound on the failure probability is approximately $3/n$ (rule of three).

```python
import math


def wilson(k, n, z=1.96):
    if n == 0:
        return 0.0, 1.0
    p = k / n
    d = 1 + z * z / n
    c = p + z * z / (2 * n)
    m = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return (c - m) / d, (c + m) / d


def verdict(k, n, threshold):
    lo, hi = wilson(k, n)
    return "PASS" if lo >= threshold else ("FAIL" if hi < threshold else "INCONCLUSIVE")


# Verification on the reference set vs. validation on the operational mix
print("verification (reference set):", verdict(1200, 1200, 0.995))
print("validation (field SKU mix):  ", verdict(1710, 1800, 0.995))
```

**Output**

```text
verification (reference set): PASS
validation (field SKU mix):   FAIL
```

The numbers in this example are illustrative. The pattern is realistic: the same requirement can pass against the specified reference conditions and fail against operational conditions, which is why the sampling frame (what the trials were drawn from) must be reported with the result. Trials drawn from the operational distribution support validation claims. Trials drawn from a fixed reference set support verification claims about that set only.

### Handling Disagreement Between Verification and Validation Outcomes

| Verification | Validation | Interpretation | Action |
| --- | --- | --- | --- |
| Pass | Pass | Conforms and fit for purpose | Proceed; document residual risk and limits |
| Pass | Fail | Requirements incomplete, wrong, or environment mismatch | Revisit requirements and needs through change control; add requirements; re-verify |
| Fail | Pass | Specification stricter than needed, or measurement problem | Review whether the requirement is overspecified; fix the defect or revise the requirement with approval; do not silently relax |
| Fail | Fail | Build or design defects, possibly with requirement issues | Fix defects first; then re-run both |
| Pass | Not yet done | Conformance shown, fitness unproven | Do not claim fitness; schedule validation |
| Not done | Pass (informal) | Anecdotal success without systematic evidence | Treat as encouragement, not evidence; complete verification |

A requirement change prompted by validation findings invalidates earlier verification results that depended on that requirement, so impact analysis and re-verification are needed.

### Relationship to Related Terms

| Term | Relation to V&V |
| --- | --- |
| Quality assurance (QA) | Process-oriented: ensuring the development process is adequate and followed. Verification and validation are product-oriented evaluation activities within a QA framework |
| Quality control (QC) | Product inspection and measurement to detect defects, closely related to verification |
| Testing | One method of verification (and of validation when performed in operational context) |
| Acceptance testing (FAT/SAT/UAT) | Contractual confirmation events that contain verification elements (conformance to the specification) and validation elements (use in the real environment) |
| Certification | Third-party attestation of conformance to a standard, mainly a verification-type judgment, though some schemes include validation elements |
| Qualification (IQ/OQ/PQ) | Regulated-industry framework: installation and operational qualification resemble verification, and performance qualification resembles validation [Inference: mapping varies by regulator and industry] |
| Safety validation | In functional safety standards, confirms that safety functions meet the safety requirements specification in the installed context, then residual-risk acceptability is judged against the risk assessment |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Testing is verification and field use is validation." | Testing can serve either purpose, and the distinction is the reference (specification versus intended use), not the activity type |
| "If all tests pass, the system is validated." | Passing tests show conformance to whatever was tested. If tests derive from flawed requirements, the system can pass and still be unfit |
| "Validation only happens at the end." | Requirements validation, prototype evaluation, and operational scenario reviews happen early and repeatedly |
| "Validation is subjective, so it cannot be rigorous." | Criteria can be defined in advance and measured, such as task success rate, intervention rate, and throughput on real product |
| "Simulation validates the system." | Simulation provides evidence only within the validated range of the model. It does not replace operational validation unless justified |
| "Verification is for engineers and validation is for customers." | Both involve engineering rigor, and customers participate in both through witnessing and acceptance |
| "A verified requirement set means a valid requirement set." | Verification of requirements checks their quality as statements. Validation checks that they capture the real need |
| "The two definitions are universal." | Standards define them differently, and some regulated-industry usage differs, so follow the governing definition |

### Practical Guidelines

1. Capture stakeholder needs separately from system requirements, and keep a traceable link between them.
2. Validate requirements early with prototypes, scenario walkthroughs, and stakeholder reviews.
3. Assign a verification method to every requirement when it is written.
4. Define validation criteria from operational scenarios with measurable indicators where possible.
5. Draw validation samples from the operational distribution (real product mix, real conditions, real users), and state the sampling frame in reports.
6. Label each evidence item with its environment (simulation, bench, HIL, factory, site, field) and its fidelity limits.
7. Validate simulators and test rigs before using them as evidence sources.
8. Report verification and validation status separately, and do not let one stand in for the other.
9. Treat validation failures as potential requirement defects and route them through change control with impact analysis.
10. Select the independence level of verifiers and validators according to risk and the applicable standard.
11. Keep residual risks and untested conditions explicit in the final report.

**Conclusion**

Verification establishes that the system conforms to what was specified. Validation establishes that what was specified, and what was built, serves the real purpose in the real context. Verification protects against implementation and design errors, and validation protects against flawed or incomplete requirements and mismatched assumptions about the operating environment. Robust robotic and automation projects plan both from the outset, trace each to its proper reference (requirements for verification, stakeholder needs for validation), bind evidence to configurations and environments, and report them separately so that confidence in conformance is never mistaken for confidence in fitness for purpose.

**Related Topics**

- Requirements engineering and requirement validation techniques
- V-model and systems engineering lifecycle processes (ISO/IEC/IEEE 15288)
- Independent verification and validation (IV&V)
- Verification and validation planning and master test plans
- Test reporting and traceability to requirements
- Factory and site acceptance testing
- Modeling and simulation credibility assessment
- Operational design domain definition
- Functional safety verification and validation (IEC 61508, ISO 13849-1, ISO 10218)
- Qualification frameworks (IQ/OQ/PQ) and computerized system validation
- Usability and human-factors evaluation
- Statistical sampling and confidence reporting for reliability demonstration
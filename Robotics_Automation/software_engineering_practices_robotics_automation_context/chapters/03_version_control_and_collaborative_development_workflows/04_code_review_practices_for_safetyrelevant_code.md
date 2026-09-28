## Code Review Practices for Safety-Relevant Code

### Overview

Safety-relevant code—software whose failure can cause physical harm, injury, or significant equipment damage (robot arms, autonomous vehicles, medical devices, industrial control systems)—requires code review practices that go well beyond standard peer review for correctness and style. Reviews must produce an auditable trail demonstrating that hazards were considered, traceability to requirements is maintained, and the review process itself meets the rigor expected by relevant safety standards. This differs from general-purpose code review in both *what* is checked and *how the checking is documented*.

### Regulatory and Standards Context

Safety-relevant review practices are typically shaped by domain-specific functional safety standards:

- **ISO 26262** (automotive) – defines Automotive Safety Integrity Levels (ASIL A–D) and mandates review rigor proportional to ASIL.
- **IEC 61508** (generic industrial functional safety) – defines Safety Integrity Levels (SIL 1–4).
- **ISO 13849** / **IEC 62061** (machinery safety, including robotics) – performance levels (PL a–e) for control systems.
- **DO-178C** (airborne systems) – Design Assurance Levels (DAL A–E).
- **IEC 62304** (medical device software) – software safety classes A/B/C.

[Inference] The specific standard(s) that apply depend on the robot's deployment domain and jurisdiction; a collaborative robot (cobot) in a factory setting is more likely to fall under ISO 13849/IEC 62061 than DO-178C.

Across all of these, code review is one of the required **verification activities**, and the standards generally expect: independence of the reviewer from the author, documented review criteria, and records retained for audit.

### Core Practices

**1. Reviewer Independence and Competency**

- The reviewer should not be the sole author of the logic under review, and for higher safety levels (ASIL C/D, SIL 3/4), standards often call for review by someone independent of the development team's reporting line.
- Reviewers for safety-critical paths (motion control, e-stop handling, collision avoidance) should have demonstrated familiarity with the relevant hazard analysis, not just general code-quality skill.

**2. Traceability to Requirements and Hazard Analysis**

Every change touching a safety-relevant code path should be traceable back to:

- A specific requirement or safety goal (from a requirements management tool or document).
- Relevant hazard/risk analysis entries (e.g., from an FMEA or STPA) that the code addresses or must not violate.

**Example traceability comment convention**

```c
// [REQ-SAFE-0142] Actuator torque limiting per hazard H-07 (unintended motion)
// See: Hazard Analysis Rev 3, Section 4.2
if (commanded_torque > TORQUE_LIMIT_NM) {
    commanded_torque = TORQUE_LIMIT_NM;
    log_safety_event(SAFETY_EVT_TORQUE_CLAMP);
}
```

**3. Checklists Tailored to Hazard Classes**

Generic review checklists ("does it compile," "is it tested") are insufficient. Safety-relevant reviews typically use supplementary checklists covering:

- Boundary and overflow conditions on sensor inputs (e.g., encoder wraparound, NaN/Inf from filters).
- Fail-safe behavior on communication loss (e.g., CAN bus timeout triggers safe-stop, not last-known-value hold).
- Deterministic timing behavior in real-time paths (no unbounded loops, no dynamic memory allocation in ISR/RT threads where prohibited by the coding standard).
- Correct handling of concurrent access to shared safety-state (mutex/lock discipline around e-stop flags, watchdog counters).
- Redundancy and diversity checks where dual-channel architectures are used (e.g., two independent sensor readings must agree within tolerance before an action proceeds).

**Key Points**

- A checklist should be a living artifact tied to the hazard log, not a generic style guide.
- Checklist items themselves should be traceable to a standard's clause (e.g., "MISRA C Rule 17.2: no recursion" mapped to a specific ISO 26262 verification objective).

**4. Coding Standard Conformance**

Safety-relevant embedded/robotics code commonly must conform to a static analyzable subset of the language:

- **MISRA C / MISRA C++** – widely used in automotive and industrial embedded contexts; restricts undefined/implementation-defined behavior, banned constructs (e.g., unconstrained pointer arithmetic, implicit type conversions).
- **JSF AV C++** – used in some aerospace/defense contexts.
- **AUTOSAR C++14** – automotive-focused C++ subset.

Reviews should confirm both automated static analysis tool results (a MISRA compliance report) *and* manual review of any documented deviations, since deviations typically require explicit sign-off with justification.

**5. Multi-Stage / Gated Review for Higher Integrity Levels**

For higher SIL/ASIL/DAL classifications, a single reviewer approval is often insufficient. A common pattern:

```mermaid
flowchart TD
    A[Author submits PR] --> B[Automated static analysis + MISRA check]
    B --> C{Passes gate?}
    C -- No --> A
    C -- Yes --> D[Peer review: correctness + style]
    D --> E[Safety reviewer: hazard traceability + fail-safe behavior]
    E --> F{Safety-critical path?}
    F -- Yes --> G[Independent safety assessor sign-off]
    F -- No --> H[Merge]
    G --> H
    H --> I[Review record archived for audit]
```

**6. Documented, Immutable Review Records**

Unlike casual PR comment threads, safety-relevant reviews typically require:

- A permanent record of who reviewed what, when, against which checklist version.
- Explicit sign-off statements (not just an approval click) tied to specific hazard mitigations claimed by the change.
- Retention policy aligned with the product's certification lifecycle (often years, sometimes the life of the product).

Many teams supplement standard PR approval (GitHub/GitLab) with a structured review form stored alongside the safety case documentation, since PR history alone is rarely considered sufficient audit evidence for a certifying body. [Unverified: exact audit evidence requirements vary by certifying body and jurisdiction]

**7. Handling Deviations and Waivers**

When a coding rule or design guideline must be knowingly violated (e.g., a MISRA deviation for a specific performance-critical routine), the review process should require:

- A written justification for the deviation.
- Analysis of what hazard, if any, the deviation could introduce.
- Explicit approval from a role with safety authority, not just the assigned code reviewer.

**Example deviation record**



```
Deviation ID: DEV-2024-017
Rule: MISRA C Rule 8.13 (pointer should point to const-qualified type)
Location: hal/sensor_dma.c:142
Justification: DMA buffer requires non-const pointer for hardware register write;
                 buffer is bounds-checked at compile time via static_assert.
Hazard impact: None identified — buffer size fixed, no runtime bounds violation possible.
Approved by: [Safety Lead], 2024-03-12
```

### Common Anti-Patterns

- **Rubber-stamp approvals** on safety-critical PRs due to time pressure—defeats the independence requirement.
- **Treating static analysis as a substitute for human review** rather than a complement; tools catch syntactic/rule violations, not logical hazard omissions.
- **Reviewing the diff in isolation** without re-examining whether the change invalidates an assumption made elsewhere in the hazard analysis (e.g., a timing change that violates a previously-verified worst-case execution time bound).
- **No re-review trigger on requirement changes**: if a safety requirement is amended after code was approved, the previously-reviewed code should be flagged for re-review, not grandfathered in silently.

### Integration with CI/CD

- Static analysis (MISRA, CERT C, etc.) and coding-standard checks should run as **mandatory, non-bypassable CI gates** for files under safety-relevant paths (often enforced via `CODEOWNERS`-style path restrictions requiring safety-team approval).
- Test coverage requirements are typically stricter for safety-relevant modules (e.g., MC/DC—Modified Condition/Decision Coverage—required for DAL A/B under DO-178C) and should be checked as part of the review, not left to a separate QA phase.

**Conclusion**

Code review for safety-relevant code shifts the practice from a quality/style gate to a formal verification activity: it demands reviewer independence, explicit traceability to hazard analyses and requirements, standard-conformance checking (e.g., MISRA), tiered sign-off for higher integrity levels, and durable, audit-ready records. The specific process rigor required scales with the applicable safety integrity level, and organizations should confirm exact audit and documentation requirements against the specific standard and certifying body governing their product.

**Related Topics**

- MISRA C/C++ static analysis integration in CI
- Hazard analysis techniques (FMEA, STPA, FTA) and their link to code review
- Modified Condition/Decision Coverage (MC/DC) testing
- Traceability matrices linking requirements, hazards, code, and tests
- Branching Strategies for Hardware-Coupled Codebases
- Change impact analysis for certified/frozen software baselines
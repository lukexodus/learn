## Code Review Practices for Safety-Relevant Systems


### Overview

Code review for safety-relevant systems is human examination of source code changes before integration, distinguished from general-purpose code review by its explicit purpose as a verification activity with documented, auditable outcomes — not merely a quality-improvement or knowledge-sharing practice, though it serves those purposes too. Where static analysis and coding standards (covered separately) provide automated, scalable enforcement of structural and syntactic properties, code review is positioned to catch what tooling structurally cannot: whether a requirement was correctly understood, whether a design decision is sound, whether a fix actually addresses the root cause rather than a symptom, and whether a change interacts correctly with parts of the system a static tool has no way to reason about semantically.

### Key Points

- Code review for safety-relevant code typically requires **independence** — reviewers who are not the change's author, and for the highest integrity levels, reviewers organizationally independent of the development team entirely (as covered under test coverage strategies for safety-relevant code's IV&V discussion).
- Review scope and rigor should be **tiered by the safety criticality of the code being changed**, mirroring the SIL/ASIL-based tiering applied elsewhere in this curriculum's testing and coding-standard practices, rather than applying uniform review depth regardless of risk.
- A structured review **checklist tied to specific requirements and known defect classes** produces more consistent, auditable outcomes than open-ended, unstructured review, particularly for reviewers checking whether specific safety properties are preserved.
- Review **records and traceability** — what was reviewed, by whom, against what criteria, and with what outcome — are frequently required as certification evidence, making the review process itself an artifact subject to audit, not merely an internal quality gate.

### Code Review's Position Relative to Other QA Practices

```mermaid
flowchart TB
    CHANGE["Proposed Code Change"]
    CHANGE --> STATIC["Static Analysis
(automated, scalable,
structural/syntactic defects)"]
    CHANGE --> REVIEW["Code Review
(human, semantic/design defects,
requirement correctness)"]
    CHANGE --> TEST["Automated Testing
(unit/integration/SIL/HIL,
behavioral verification)"]
    STATIC --> MERGE_GATE["Merge Gate:
all three required to pass"]
    REVIEW --> MERGE_GATE
    TEST --> MERGE_GATE
```

Each of the three practices in this diagram catches a distinct, only partially overlapping class of defect: static analysis cannot assess whether a requirement was correctly understood, automated testing cannot assess design quality or catch a defect no test case happens to exercise, and code review alone (without automated backing) does not scale reliably and is prone to reviewer fatigue for the more mechanical checks that tooling handles more consistently. Safety-relevant development typically requires all three as complementary, not substitutable, gates.

### Reviewer Independence

| Independence Level | Description | Typical Application |
| --- | --- | --- |
| Peer review (same team) | Reviewer is a team member other than the author | Standard baseline for most code changes |
| Cross-team review | Reviewer from a different team with relevant expertise but no stake in this specific change | Higher-risk changes; changes crossing module boundaries |
| Independent Verification and Validation (IV&V) | Reviewer(s) organizationally separate from the development team, sometimes a distinct function or third party | Highest SIL/ASIL-tier code, per the standard's specific independence requirements |

The rationale for escalating independence with criticality is that a change's author (and, to a lesser extent, their immediate team) shares the same assumptions and blind spots that may have produced a defect in the first place — an author who misunderstood a requirement is likely to review their own code against that same misunderstanding, and even a well-intentioned same-team reviewer may share enough context and unstated assumptions with the author to miss the same category of error. [Inference] This is why the highest safety integrity tiers typically mandate reviewer independence at an organizational level rather than merely requiring "a second pair of eyes" from anywhere convenient, though the specific independence requirements and their formal definition are set by the applicable standard (IEC 61508, ISO 26262, DO-178C, etc.) rather than being a universal fixed rule.

### Structured Review Checklists

**Example** — a review checklist excerpt for changes touching safety-relevant control logic, illustrating how a checklist ties specific review questions to known defect classes and traceable requirements rather than open-ended "does this look right?" review:

```yaml
# review_checklist_safety_control_logic.yaml
applies_to: "Changes touching modules tagged safety-relevant in module registry"
checklist:
  - id: RC-01
    question: "Does this change affect any documented safety requirement?
                If so, is the requirement ID referenced in the commit/PR
                description?"
    rationale: "Ensures traceability from code change back to requirement,
                 per the traceability matrix practice covered under test
                 coverage strategies for safety-relevant code"

  - id: RC-02
    question: "Are all boolean conditions in safety interlock logic
                covered by MC/DC-level test cases, per the project's
                coverage tier for this module?"
    rationale: "Structural coverage requirement for high-SIL/ASIL logic"

  - id: RC-03
    question: "Does this change introduce any new implicit type
                conversion, particularly signed/unsigned or
                narrowing conversions?"
    rationale: "A recurring defect class in embedded control code
                 (see coding standards and MISRA-style guidelines)"

  - id: RC-04
    question: "If this change modifies a safe-state transition or
                fault-handling path, has the corresponding safe-state
                logic test scenario been updated or added?"
    rationale: "Safe-state logic is often under-tested relative to
                 nominal-path code precisely because it triggers rarely
                 in normal operation"

  - id: RC-05
    question: "Does the reviewer understand WHY this change resolves
                the stated issue, not merely THAT it appears to?"
    rationale: "Distinguishes genuine root-cause review from superficial
                 pattern-matching approval"
```

A checklist item like RC-05 is deliberately included because it targets a failure mode of review itself — a reviewer approving a change because it looks plausible or matches a familiar pattern, without having actually traced through why the specific fix addresses the specific root cause, is a known way for a review to provide the appearance of verification without its substance.

### Review Depth Tiering by Safety Criticality

```mermaid
flowchart LR
    CHANGE2["Code Change"] --> CLASSIFY{"Which module/
safety tier does
this change touch?"}
    CLASSIFY -- "Low criticality
(e.g., logging, diagnostics)" --> LIGHTREVIEW["Standard peer review,
checklist optional"]
    CLASSIFY -- "Moderate criticality" --> STANDARDREVIEW["Peer review + structured
checklist required"]
    CLASSIFY -- "High criticality
(safety interlocks,
fault handling)" --> DEEPREVIEW["Cross-team or independent
review + full checklist +
traceability verification
+ explicit sign-off record"]
```

This tiering mirrors the SIL/ASIL-based structural coverage tiering covered under test coverage strategies for safety-relevant code: applying the heaviest review process uniformly to every change regardless of the criticality of the code it touches creates unnecessary friction and reviewer fatigue for low-risk changes, while applying insufficient review rigor to genuinely high-criticality changes leaves the actual highest-risk code under-scrutinized — correct classification of which tier a given change belongs to (typically via a maintained module or file safety-tier registry) is a prerequisite for the tiering to function correctly.

### Review Records as Certification Evidence

**Example** — a review record capturing the auditable outcome of a completed review, distinct from the transient discussion in a pull request thread (which may not be preserved or may not be structured for audit purposes):

```yaml
# review_records/PR-4821_review_record.yaml
change_id: "PR-4821"
change_summary: "Fix E-stop response latency regression introduced in v2.3.0"
requirement_traceability: ["SR-014"]  # ties back to traceability matrix,
                                        # as covered under test coverage
                                        # strategies for safety-relevant code
module_safety_tier: high_criticality
reviewers:
  - name: "cross_team_reviewer_1"
    independence_level: cross_team
  - name: "safety_engineer_1"
    independence_level: ivv
checklist_used: "review_checklist_safety_control_logic.yaml"
checklist_results:
  RC-01: pass
  RC-02: pass
  RC-03: "N/A - no type conversions introduced"
  RC-04: pass
  RC-05: pass
outcome: approved
review_date: "2026-09-18"
notes: "Reviewers independently traced the fix against SR-014's 50ms
         timing requirement and confirmed the MC/DC test cases added
         cover the modified condition logic."
```

This structured record — as opposed to an informal approval comment on a pull request — is what makes the review itself usable as certification evidence: an auditor can confirm not just that a review occurred, but who performed it, at what independence level, against what specific checklist, with what specific outcome per checklist item, and tied to which specific safety requirement.

### What Code Review Catches That Tooling Cannot

- **Requirement misunderstanding**: static analysis and automated tests can confirm code behaves as the *code* specifies, but cannot independently verify the code correctly reflects what the *requirement* actually demands — this requires a human reviewer with access to and understanding of the original requirement.
- **Root-cause vs. symptom fixes**: a change that makes a specific failing test pass without addressing the underlying defect (e.g., adjusting a threshold to mask a timing issue rather than fixing the timing issue itself) can pass every automated gate while representing a poor or even risky fix — recognizing this distinction typically requires a reviewer to understand the broader context of why the original issue occurred.
- **Design and architectural soundness**: whether a change fits coherently with the system's broader architecture, introduces unnecessary coupling, or creates a maintenance burden is a judgment automated tooling generally cannot make, requiring human design review.
- **Cross-cutting semantic interactions**: a change that is locally correct in isolation but interacts incorrectly with another part of the system in a way no automated test happens to exercise (related to, but broader than, the interprocedural defect classes deep static analyzers can sometimes catch) often requires a reviewer with sufficient system-wide context to recognize the interaction.

### Common Pitfalls

- **Rubber-stamp review**: approval given without genuine engagement — a reviewer who approves quickly without tracing through the logic, particularly under time pressure — undermines the entire premise of review as a verification activity, regardless of how rigorous the documented process appears on paper.
- **Review checklist as a substitute for genuine understanding**: mechanically checking off checklist items without the reviewer actually engaging with whether each item's underlying concern is genuinely addressed (the specific failure mode RC-05 above is designed to counter) produces a compliant-looking but hollow review record.
- **Insufficient reviewer independence for the actual risk level**: assigning a same-team, time-pressured peer reviewer to a change touching the highest-criticality safety logic, where the applicable standard or the organization's own risk assessment calls for cross-team or IV&V-level independence, undermines the review's value regardless of how thorough the reviewer's checklist-following appears.
- **No connection between review and traceability**: a review that does not explicitly confirm and record which safety requirement(s) a change relates to (RC-01 above) breaks the traceability chain that requirements-based coverage and certification evidence depend on, even if the review itself was otherwise substantively rigorous.
- **Treating review as purely a gate rather than also a learning mechanism**: [Inference] organizations that treat review solely as a pass/fail checkpoint, without using review findings to inform coding standard updates, checklist refinement, or targeted training, forgo a feedback loop that could reduce the recurrence of the same defect classes in future changes — mirroring the field-incident-to-regression-corpus feedback loop covered under simulation-based regression testing, applied to review findings rather than field observations.

### Conclusion

Code review for safety-relevant systems is a verification activity in its own right, distinguished from general software code review by explicit independence requirements tiered to safety criticality, structured checklists tying specific review questions to known defect classes and traceable requirements, and documented review records suitable as certification evidence. Its enduring value lies precisely in catching what automated static analysis and testing structurally cannot — requirement misunderstanding, root-cause versus symptomatic fixes, and design-level or cross-cutting semantic issues — making it a necessary complement to, rather than a substitute for or duplicate of, the automated QA practices covered elsewhere in this curriculum.

**Related Topics**

- Independent Verification and Validation (IV&V) organizational models
- Requirements traceability matrices and their connection to review records
- Structured checklist design for domain-specific defect classes
- Review depth tiering by safety integrity level (SIL/ASIL)
- Root-cause analysis practices distinguishing symptomatic fixes from genuine resolutions
- Feedback loops from review findings into coding standards and training
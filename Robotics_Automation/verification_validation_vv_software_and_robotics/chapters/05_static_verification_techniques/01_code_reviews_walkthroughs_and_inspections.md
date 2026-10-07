## Code Reviews, Walkthroughs, and Inspections


### Position in the Static Verification Family

This chapter shifts from requirements engineering to static verification — techniques that examine an artifact (in this item's case, source code) without executing it, as distinct from dynamic testing techniques covered elsewhere in this curriculum. Code reviews, walkthroughs, and inspections are the human-centered branch of static verification, complementary to automated static analysis (covered as a later item in this chapter): they rely on human reading and reasoning rather than tool-based pattern matching, and are capable of catching defect classes — design-intent mismatches, subtle logic errors requiring domain understanding, maintainability concerns — that automated tools generally cannot detect, at the cost of being labor-intensive, variable in rigor depending on execution, and imperfectly repeatable across different reviewers.

### Three Distinct Techniques, Frequently Conflated

**Key Points**

Despite frequent informal interchangeability in casual usage, "code review," "walkthrough," and "inspection" denote three techniques with meaningfully different formality, structure, and defect-detection rigor:

| Aspect | Code Review (informal) | Walkthrough | Formal Inspection |
| --- | --- | --- | --- |
| Formality | Low — often ad hoc | Moderate — structured presentation | High — defined roles, process, metrics |
| Driver | Reviewer reads code independently | Author presents/walks through code | Independent reviewers prepare beforehand |
| Defect logging | Often informal (comments, chat) | Verbal discussion, may or may not be logged | Formal defect log, categorized and tracked |
| Independence | Reviewer independent of author | Author-led, less independent by structure | Explicitly designed for reviewer independence |
| Typical defect yield | Moderate, reviewer-dependent | Moderate — author's framing can bias attention | Highest, per unit of study, of the three techniques |
| Typical use | Everyday development practice | Design/code understanding transfer, less rigor-focused | Highest-criticality code, regulated environments |

This distinction matters for V&V process design specifically because these techniques are not interchangeable substitutes at every integrity level — the rigor-allocation principle from Integrity Levels and Rigor Allocation applies directly here: routine informal code review is generally adequate for lower-criticality code, while the highest integrity levels (DAL A, ASIL D) typically mandate formal inspection specifically because of its superior, more consistently documented defect-detection rigor and its structurally enforced independence.

### Formal Inspection: Structure and Roles

The formal inspection process, most closely associated with Michael Fagan's original methodology (Fagan Inspection), defines explicit roles and a multi-stage process specifically designed to maximize defect detection while producing auditable evidence — directly analogous in structural rigor to the formal requirements inspection introduced under Requirements-Phase Verification Activities, here applied to code rather than requirements text.

```mermaid
flowchart TD
    A["Planning<br/>(select artifact, assign roles)"] --> B["Overview / Kickoff<br/>(author briefs context, not content)"]
    B --> C["Individual Preparation<br/>(each reviewer independently studies the code)"]
    C --> D["Inspection Meeting<br/>(defects logged, not resolved, in-meeting)"]
    D --> E["Rework<br/>(author addresses logged defects)"]
    E --> F["Follow-up<br/>(moderator verifies all defects resolved)"]
```

**Defined roles**:

- **Moderator**: Facilitates the process, enforces time-boxing and process discipline, and is explicitly *not* the code's author — a structural independence requirement.
- **Author**: Present to answer clarifying questions but does not lead the defect-finding discussion and does not defend the code during the meeting — the process is deliberately structured to prevent the author's framing from suppressing reviewer-identified defects, a specific and well-documented risk in less formal review structures where the author naturally tends to lead the conversation.
- **Reader**: Paraphrases the code's logic aloud during the meeting (sometimes distinct from the author reading their own code) — forcing an independent restatement of what the code does, which frequently surfaces discrepancies between what the code appears to do on independent reading and what the author intended, a technique structurally similar to the peer-paraphrase ambiguity-detection technique introduced under Requirements Testability and Ambiguity Analysis.
- **Recorder/Scribe**: Logs each identified defect with a category and severity, producing the formal defect log that becomes the inspection's auditable output.
- **Reviewers**: Independent participants who prepared individually beforehand (a critical, frequently-skipped step in degraded implementations of the process — inspection effectiveness depends heavily on genuine independent preparation time, not merely meeting attendance).

**Critical process principle — defects are logged, not resolved, during the meeting**: The inspection meeting's purpose is defect *identification*, not defect *resolution* — attempting to design a fix during the meeting consumes the group's limited synchronous time on a task (fixing) that does not require the full reviewer group, at the expense of defect-finding time, which does. This is a frequently-violated discipline in practice and a common reason informally-run "inspections" underperform the formal method's documented effectiveness.

### Effectiveness Data and Rationale

[Inference] Formal code inspection has been documented across various empirical software engineering studies (including Fagan's original published results and substantial subsequent replication literature) as generally more effective per unit of reviewer time at defect detection than less structured review approaches, and often more cost-effective than detecting the same defects later via dynamic testing — however, specific effectiveness figures vary considerably across studies, codebases, and defect types, and should be treated as illustrating a general, well-supported trend (structured review outperforms unstructured review, and early code-phase detection is generally cheaper than late-phase detection, consistent with the cost curve discussed under Waterfall Lifecycle V&V Activities) rather than a precise, universally applicable multiplier.

**Why structured process improves yield — mechanisms, not just observed outcomes**:

- **Independent preparation** surfaces defects each reviewer would find on their own before groupthink or social dynamics in a meeting can suppress individual observations.
- **Defined roles preventing author-dominance** reduce the risk that a persuasive or authoritative author's framing causes reviewers to under-scrutinize code they would otherwise have flagged.
- **Checklists tailored to common defect classes** (discussed below) focus limited reviewer attention on historically high-yield defect categories rather than relying entirely on unstructured, uneven reading.
- **Time-boxing and pace limits** (a documented inspection best practice recommends limiting the code volume reviewed per session) counter a well-documented effect where reviewer defect-detection rate declines sharply as reviewed volume per session increases — reviewing a large amount of code in one session yields disproportionately lower defect-detection rates per line than reviewing smaller volumes at a sustainable pace, which is why formal inspection processes typically impose an explicit page/line-count limit per session.

### Checklist-Driven Review

A practical technique applicable across all three formality levels (informal review, walkthrough, formal inspection) is checklist-driven focus — providing reviewers with a list of historically common defect categories specific to the language, domain, or codebase, rather than relying on unstructured "read and look for problems":

**Representative checklist categories for safety-relevant robotics code**:

- **Boundary and off-by-one errors**: Directly connecting to the boundary value analysis technique from Requirements-Based Test Case Derivation — code reviewers checking boundary conditions in implementation logic are performing a structurally similar defect search to boundary value test derivation, applied to code rather than generating test inputs.
- **Error/exception handling completeness**: Does every fallible operation (sensor read, network call, file I/O) have explicit, considered error handling, or is failure handling silently assumed away — connecting directly to the failure-mode completeness concern raised under Requirements-Phase Verification Activities and Design-Phase Verification Activities' state-machine completeness checking.
- **Resource management**: Memory allocation/deallocation pairing, file handle closure, lock acquisition/release symmetry — defect classes with severe consequences in long-running embedded/robotics control software specifically, where a slow resource leak may not manifest during short test runs but causes field failures after extended operation.
- **Concurrency hazards**: Race conditions, deadlock potential, and shared-state access without appropriate synchronization — particularly relevant to robotics control software's typically multi-threaded or multi-process real-time architecture (sensor processing, control loop, communication handling frequently running concurrently).
- **Requirements/design conformance**: Does the code actually implement the specific requirement or design element it claims to trace to (per Requirements Traceability Matrices), including edge cases the requirement specifies — a reviewer with the traced requirement in hand during review, rather than reviewing code in isolation from its originating specification, substantially improves this specific check's reliability.

### Review Rigor Scaling with Integrity Level

Consistent with the rigor-allocation principle from Integrity Levels and Rigor Allocation, code review formality and required independence typically scale with the criticality of the reviewed code:

- **Highest integrity levels**: Formal inspection generally required, with documented reviewer independence (the reviewer must not be the code's author, and in the highest-rigor implementations, not even a close collaborator on the same feature), formal defect logs retained as certification evidence, and inspection metrics (defect density found, preparation time invested) themselves tracked and audited.
- **Moderate integrity levels**: Structured peer review required (at minimum, one reviewer independent of the author, with review comments logged in a code-review tool), but full formal inspection with defined roles and dedicated meetings is not mandatory.
- **Lower integrity levels**: Informal peer review is typically sufficient, often integrated directly into the development workflow (pull-request-based review) without dedicated process overhead beyond requiring at least one independent reviewer's approval before merge.

### Review Techniques in Continuous/Agile Contexts

As introduced under Agile and Iterative Development V&V Integration's Definition of Done discussion, modern iterative and DevOps-influenced development predominantly uses **pull-request-based review** — asynchronous, tool-mediated review integrated directly into the version control and CI pipeline workflow rather than scheduled as a separate meeting-based activity. This substantially changes review cadence and integration (review occurs continuously, on every change, rather than at discrete milestone-gated points) while generally sacrificing some of formal inspection's structural rigor (defined roles, mandatory independent preparation time, formal defect categorization) unless deliberately reintroduced through process discipline (e.g., a mandatory reviewer checklist embedded in the pull-request template, or a required minimum review time before approval is permitted) — mature Agile/DevOps programs targeting higher-criticality code frequently layer these formal-inspection-derived disciplines back onto the pull-request workflow rather than treating "PR approved" as inherently equivalent to a rigorous review regardless of how quickly or superficially that approval was granted.

### Example: Formal Inspection Defect Log Excerpt

**Scenario**: Formal code inspection of a robot's `emergency_stop_handler.c` module, a DAL A-equivalent safety-critical component.

**Finding 1 (Severity: Major)**: Reader's independent paraphrase of the `check_stop_conditions()` function's logic diverges from the author's stated intent during overview — the reader interprets the function as checking conditions in priority order and returning on first match, while the code's actual control flow (via a fallthrough switch-statement bug) evaluates all conditions and returns the *last* matching condition rather than the first. **Category**: Logic error, caught specifically by the independent-paraphrase mechanism the formal process structurally requires — an author-led walkthrough of the same code, where the author narrates their own intended logic, would likely not have surfaced this discrepancy as readily, since the author's narration would tend to describe the intended behavior rather than the actual control flow.

**Finding 2 (Severity: Minor)**: Checklist-driven review of error handling reveals the sensor-read function's timeout path does not log the timeout event, unlike all other error paths in the module, which is inconsistent and complicates field diagnosis. **Category**: Error-handling completeness/consistency, caught via the structured checklist applied specifically to this defect category rather than incidentally during unstructured reading.

**Process note**: Per formal inspection discipline, both findings are logged with category and severity but not resolved during the meeting; the author addresses both in the Rework stage, and the Moderator formally verifies resolution during Follow-up before the module is considered to have passed this inspection gate — producing an auditable record suitable as certification evidence, consistent with the documentation expectations discussed under NASA and Defense V&V Guidance and DO-178C.

### Related Topics

- Static Analysis Techniques for Design and Code Artifacts
- Integrity Levels and Rigor Allocation
- Design-Phase Verification Activities — State Machine Verification
- Requirements-Phase Verification Activities — Formal Inspection of Requirements
- Requirements Traceability Matrices — Code-Level Traceability Checking
- Agile and Iterative Development V&V Integration — Definition of Done and Pull-Request Review
- IV&V Principles — Independence in Verification Activities
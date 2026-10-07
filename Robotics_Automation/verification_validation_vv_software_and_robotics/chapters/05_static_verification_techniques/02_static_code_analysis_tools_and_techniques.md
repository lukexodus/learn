## Static Code Analysis Tools and Techniques


### Position Relative to Human-Centered Review

This item covers the automated, tool-based branch of static verification, complementary to the human-centered techniques covered under Code Reviews, Walkthroughs, and Inspections. Static analysis tools examine source code (or, for some techniques, compiled artifacts or design models) without executing them, applying algorithmic analysis rather than human reading — this trades the contextual and design-intent judgment a human reviewer brings for exhaustiveness, consistency, and scale: a static analysis tool applies the identical rule set to every line of a million-line codebase with perfect consistency and no fatigue-driven attention decay, a property no human review process (however formally structured, per the prior item's discussion of degraded defect-detection rate over large review volumes) can match.

### Categories of Static Analysis Techniques

**Key Points**

**Pattern-based / rule-based analysis (linting)**: Matches code against a library of known problematic syntactic or structural patterns — unused variables, suspicious comparisons (e.g., assignment where equality was likely intended), inconsistent formatting, deprecated API usage. Generally fast, low false-positive rate for well-established rules, but limited to patterns the rule author anticipated in advance; cannot detect genuinely novel defect patterns outside its rule library.

**Data-flow analysis**: Tracks how values propagate through a program's execution paths without actually executing it, detecting defects such as use of uninitialized variables, null-pointer dereferences, and variables assigned but never used before being overwritten — this requires modeling the program's possible execution paths (control-flow graph) and tracking value states across them, a substantially more sophisticated analysis than simple pattern matching, capable of catching defects that depend on the relationship between statements rather than any single statement in isolation.

**Control-flow analysis**: Examines the structure of possible execution paths through a program — detecting unreachable code (dead code following an unconditional return or break), infinite loop risk, and structural complexity metrics (cyclomatic complexity) that correlate with defect-proneness and maintainability risk, providing input to risk-based prioritization of which code warrants the highest review/testing rigor.

**Abstract interpretation**: A formal technique that computes a sound over-approximation of a program's possible runtime states without executing it, used by the most rigorous static analyzers to make mathematically justified claims about the *absence* of certain defect classes (e.g., proving no runtime array-bounds violation can occur, for all possible inputs, not merely for tested inputs) — this is a meaningfully stronger claim than pattern-based or data-flow analysis typically provides, and is the technique underlying tools used in the highest-integrity-level certification contexts (discussed further below), at the cost of being more computationally expensive and often requiring more tool configuration/tuning to manage false positives.

**Formal static verification / theorem proving**: The most rigorous end of the static analysis spectrum, using formal methods (directly connected to the formal notations introduced under Formal and Semi-Formal Requirements Notations, here applied to code and its specification rather than requirements text) to mathematically prove code satisfies a formally stated property — capable of exhaustive, provably complete verification of the stated property, but requiring the property itself to be formally specified (a non-trivial cost) and generally applied only to the highest-criticality, most tightly-scoped code modules given the specialized expertise and tooling investment required.

### The Soundness/Completeness Trade-off

A foundational theoretical concept governing static analysis tool design and selection:

```mermaid
flowchart TD
    A["Static Analysis Tool"] --> B{"Design Priority"}
    B --> C["Sound<br/>(no false negatives —<br/>flags every real defect,<br/>but may over-flag)"]
    B --> D["Complete<br/>(no false positives —<br/>every flag is a real defect,<br/>but may miss some)"]
    C --> E["Higher false-positive rate<br/>(analyst review burden)"]
    D --> F["Risk of missed defects<br/>(false negatives)"]
```

No static analysis tool for a sufficiently expressive programming language can be simultaneously perfectly sound and perfectly complete for arbitrary properties — this is a consequence of fundamental undecidability results in computer science (related to the halting problem), meaning every practical static analysis tool makes an explicit or implicit engineering trade-off between these two properties. Tools targeting the highest-integrity-level certification use cases (discussed below) frequently prioritize soundness — accepting a higher false-positive rate (requiring more human review-and-dismiss effort) in exchange for a documented, justifiable claim that no instance of the targeted defect class was missed — since for safety-critical code, a missed defect (false negative) is categorically more consequential than an analyst's wasted time dismissing a false positive.

### Static Analysis Defect Categories by Technique

| Technique | Typical Defects Caught | False Positive Tendency | Typical Use Context |
| --- | --- | --- | --- |
| Pattern-based linting | Style violations, deprecated API use, obvious anti-patterns | Low | Every codebase, continuous/CI-integrated |
| Data-flow analysis | Uninitialized variables, null dereferences, unused assignments | Moderate | Most codebases, particularly C/C++ and similar |
| Control-flow analysis | Dead code, unreachable branches, excessive complexity | Low–moderate | Code quality/maintainability gating |
| Abstract interpretation | Runtime errors provably absent/present (array bounds, overflow, division by zero) | Moderate–high (soundness-prioritized tools) | Highest-integrity-level certification evidence |
| Formal/theorem-proving verification | Mathematically specified functional correctness properties | Low (by construction, for proven properties) | Highest-criticality, narrowly-scoped modules |

### Static Analysis as Certification Evidence: DO-178C and MISRA

Static analysis holds a distinctive, formally recognized role in aerospace software certification, connecting directly to the structural coverage discussion under Integrity Levels and Rigor Allocation:

**DO-178C and DO-333 (Formal Methods Supplement)**: DO-333 explicitly permits certain formal-methods-based static analysis techniques to substitute for or supplement structural coverage analysis (e.g., using abstract interpretation to demonstrate absence of certain runtime error classes) — recognizing that exhaustive static analysis can, for specific well-defined properties, provide equal or stronger verification evidence than sampled dynamic testing, particularly valuable for the properties dynamic testing struggles to verify exhaustively (e.g., proving *no* input causes an array-bounds violation, versus testing a finite sample of inputs and hoping none was missed).

**MISRA C / MISRA C++**: A widely referenced coding standard (originally developed for automotive, now broadly used across embedded/safety-critical domains including robotics) defining a restricted, static-analysis-checkable subset of the C/C++ language specifically designed to eliminate constructs associated with high defect risk or analysis difficulty (e.g., restricting certain pointer arithmetic patterns, mandating explicit type conversions, prohibiting certain forms of undefined behavior) — MISRA compliance is itself verified through static analysis tooling, and MISRA compliance checking is frequently a mandatory or strongly expected practice on safety-critical embedded robotics projects specifically because the standard's rule set was designed with static analyzability as an explicit design goal, not merely as a general good-practice style guide.

[Inference] The specific mapping between MISRA rule categories (mandatory, required, advisory) and required deviation-justification processes varies by MISRA version and by the specific certification/compliance regime a given program operates under; current program-specific requirements should be confirmed against the applicable MISRA guideline version and any program-specific tailoring rather than assumed generically.

### False Positive Management and Tool Tuning

A practical, frequently underestimated aspect of static analysis tool deployment is managing the false-positive burden, since an unmanaged high false-positive rate leads to the same trust-erosion failure mode discussed for flaky regression tests under Maintenance-Phase and Regression V&V — if developers routinely encounter and dismiss false positives without a disciplined process, they risk beginning to ignore genuine findings as well:

**Key Points**

- **Rule suppression with documented justification**: Rather than silently ignoring a flagged finding, mature processes require an explicit, reviewed suppression annotation with a recorded rationale (e.g., "false positive: bounds are provably constrained by the caller, verified in code review dated X") — creating an auditable record distinguishing deliberate, justified suppression from unaddressed neglect, directly relevant to certification audit contexts where an auditor may specifically sample suppressed findings for justification adequacy.
- **Baseline and incremental analysis**: For an existing, large codebase newly subjected to static analysis, an initial full scan frequently surfaces a large volume of pre-existing findings that are impractical to remediate immediately — establishing a baseline (accepting pre-existing findings as a tracked backlog rather than a blocking gate) while requiring zero new findings on newly-written or newly-modified code is a common practical adoption strategy, directly parallel to the shift-left philosophy discussed under DevOps, DevSecOps, and Continuous V&V.
- **Tool tuning to codebase/domain conventions**: Generic rule sets frequently require tuning (enabling/disabling specific rules, adjusting severity thresholds) to match a specific codebase's established conventions and avoid overwhelming developers with findings that reflect a mismatch between the tool's default assumptions and the project's legitimate, considered design choices, rather than actual defects.

### Static Analysis Integration Across the Lifecycle

Consistent with the shift-left principle introduced under DevOps, DevSecOps, and Continuous V&V, static analysis is increasingly integrated at multiple points rather than run only as a discrete pre-release gate:

```mermaid
flowchart LR
    A["IDE-integrated<br/>(real-time, as-you-type)"] --> B["Pre-commit hook<br/>(local, before commit)"]
    B --> C["CI pipeline<br/>(every push/PR)"]
    C --> D["Scheduled deep scan<br/>(full codebase, less frequent,<br/>more expensive analysis)"]
    D --> E["Certification evidence package<br/>(formal report, for regulated programs)"]
```

Lighter-weight, faster analysis (pattern-based linting) is generally suited to the earliest, most frequent integration points (IDE, pre-commit) where near-instant feedback is valuable, while the most computationally expensive techniques (abstract interpretation, formal verification) are typically reserved for less frequent, deeper scheduled analysis runs or dedicated certification-evidence-generation passes, reflecting a practical rigor/cost trade-off analogous to the coverage-criteria scaling discussed under Integrity Levels and Rigor Allocation, here applied to analysis technique selection and frequency rather than test coverage type.

### Static Analysis for Robotics-Specific Concerns

**Key Points**

- **Real-time and embedded-specific rule sets**: Beyond general-purpose defect patterns, robotics/embedded static analysis frequently targets domain-specific concerns — dynamic memory allocation in hard-real-time control loops (a common MISRA-adjacent restriction, since allocation timing is often non-deterministic and unsuitable for deterministic control-loop timing requirements), stack usage bounds analysis (critical for embedded targets with fixed, limited stack memory), and interrupt-handler-specific concurrency rules.
- **Model-based design static analysis**: For robotics control software developed in model-based environments (Simulink/Stateflow, as referenced under Design-Phase Verification Activities), specialized static analysis tools operate directly on the design model rather than generated code — checking for type/unit consistency, unreachable states, and signal range violations at the model level, catching certain defect classes earlier than would be possible by analyzing only the code generated from the model.
- **Concurrency-specific static analysis**: Given the prevalence of multi-threaded/multi-process architectures in robotics control software (sensor processing, planning, and control loops frequently running concurrently, as noted under Code Reviews, Walkthroughs, and Inspections' checklist discussion), specialized static analyzers targeting race-condition and deadlock-potential detection are a particularly high-value static analysis category for this domain, complementing but not replacing dynamic concurrency testing techniques covered elsewhere in this curriculum.

### Example: Static Analysis Finding and Disposition

**Scenario**: Abstract-interpretation-based static analysis run against a robot arm's motion-control module as part of certification evidence generation.

**Finding**: The analyzer flags a potential array-bounds violation in `compute_joint_trajectory()`: an array index derived from a sensor-reported joint-count value is used to access a fixed-size array without an explicit bounds check, and the tool's sound over-approximation cannot rule out the sensor reporting a joint count exceeding the array's declared size under some execution path.

**Investigation**: Code review confirms the sensor interface specification guarantees joint count is fixed at compile time for this specific robot configuration and cannot vary at runtime — the flagged path is not reachable in practice given the actual system architecture, though the static analyzer, operating on a sound over-approximation of possible program behavior without that external architectural knowledge, correctly cannot prove this on its own.

**Disposition**: Rather than silent dismissal, an explicit bounds check is added defensively (best practice for safety-critical code regardless of the analyzer's specific finding, since defending against a currently-impossible-but-architecturally-assumed condition improves robustness against future requirement or hardware changes that might invalidate today's fixed-joint-count assumption) — the finding is closed with a documented rationale referencing both the original architectural justification and the defensive code change, producing an auditable record suitable for certification review rather than an unexplained suppression.

### Related Topics

- Code Reviews, Walkthroughs, and Inspections
- Integrity Levels and Rigor Allocation — Structural Coverage and DO-333 Formal Methods
- DevOps, DevSecOps, and Continuous V&V — SAST and Shift-Left Integration
- Formal and Semi-Formal Requirements Notations — Formal Verification Connections
- MISRA C/C++ Coding Standards and Compliance Verification
- Design-Phase Verification Activities — Model-Based Design Static Analysis
- Concurrency Testing and Race-Condition Detection Techniques
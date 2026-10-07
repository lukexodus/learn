## Assurance Case Patterns and Anti-Patterns


### Conceptual Foundation

Assurance case patterns are reusable, parameterized argument structures that capture a generic, previously validated reasoning approach for a recurring class of assurance problem, expressed typically in Goal Structuring Notation (GSN) or Claims, Arguments, and Evidence (CAE) notation. Rather than constructing a novel argument structure from scratch for every safety case, an engineer instantiates a known pattern — filling in system-specific claims, context, and evidence — benefiting from the pattern's prior scrutiny and known applicability conditions. Assurance case anti-patterns are the complementary concept: recurring, recognizable argument structures that appear superficially sound but are logically or evidentially deficient, documented specifically so reviewers and authors can recognize and avoid them.

Both patterns and anti-patterns exist because the same reasoning mistakes and the same reasoning successes recur across many independently constructed safety cases; codifying them accelerates good practice and provides independent assessors with a checklist of known failure modes to specifically probe for.

**Key Points**

- Patterns are validated, reusable argument fragments with documented applicability conditions — they are not universally applicable and must be checked against the specific system context before instantiation.
- Anti-patterns are not simply "bad arguments" in a generic sense; they are specific, recurring structural defects with recognizable signatures, distinct from one-off mistakes.
- Pattern reuse accelerates safety case construction but introduces its own risk: applying a pattern outside its valid applicability conditions produces a superficially well-formed but substantively unsound argument.
- Anti-pattern awareness is a primary tool used by Independent Safety Assessors, since recognizing a known anti-pattern signature is often faster and more reliable than evaluating an argument's soundness from first principles.

### Common Assurance Case Patterns

**1. Hazard Decomposition Pattern**

Decomposes a top-level system safety claim into sub-claims, one per identified hazard from the hazard analysis (e.g., System-Theoretic Process Analysis output), with an explicit Justification that the hazard set is complete.

```mermaid
flowchart TD
    G["Goal: System is
acceptably safe"] --> S{{"Strategy: Argument by
decomposition over
identified hazards"}}
    S -.->|InContextOf| J(["Justification: Hazard set
verified complete via STPA"])
    S --> G1["Goal: Hazard H1 mitigated"]
    S --> G2["Goal: Hazard H2 mitigated"]
    S --> Gn["Goal: Hazard Hn mitigated
(multiplicity marker)"]
```

**Applicability condition:** valid only if the hazard identification activity underlying the decomposition is itself demonstrably exhaustive — instantiating this pattern against an incomplete hazard log silently inherits that incompleteness into the top-level claim.

**2. Safety Integrity Level (SIL) Decomposition Pattern**

Decomposes a high-SIL requirement into multiple independent, lower-SIL elements, with an explicit sub-goal requiring justification of the independence assumption via Common Cause Failure Analysis.

**Applicability condition:** valid only when genuine architectural and causal independence between the decomposed elements is separately verified, not merely assumed by the decomposition itself — this pattern's misuse is common enough that it has a dedicated, named anti-pattern (see below).

**3. Product/Process/Field-Experience Multi-Legged Pattern**

Supports a single claim via three largely independent argument legs — direct product evidence (testing, formal verification), process evidence (standard-compliant development), and field-experience evidence (prior deployment data) — so that a weakness in one leg does not singlehandedly invalidate the claim.

**Applicability condition:** the legs must be genuinely independent evidence sources (not, for example, process compliance and product testing both ultimately relying on the same underlying flawed test suite) — a pattern instantiation that merely restates the same evidence three times under different leg labels provides only the appearance, not the substance, of multi-source assurance.

**4. Qualification of Pre-Existing / COTS Software Pattern**

Establishes confidence in Commercial Off-The-Shelf (COTS) or previously-developed software for which full development-process evidence is unavailable, typically combining: field-experience/operational history evidence, targeted testing evidence bridging the gap left by unavailable process evidence, and analysis of the specific integration context (since COTS qualification for one usage context does not automatically transfer to a different usage context).

**Applicability condition:** operational history evidence is only valid to the extent the prior usage profile genuinely resembles the new intended usage profile — reusing field data from a substantially different operational context is a common and serious misapplication of this pattern.

### Common Assurance Case Anti-Patterns

**1. "Assumed Independence" Anti-Pattern**

The SIL/ASIL decomposition pattern is instantiated, splitting a high-integrity requirement across multiple redundant elements, but the independence assumption underlying the decomposition's validity is asserted rather than verified — no Common Cause Failure screening evidence is cited to justify it.

```mermaid
flowchart TD
    G["Goal: SIL 3 target met"] --> S{{"Strategy: Decompose into
two independent SIL 1
elements (UNJUSTIFIED)"}}
    S --> G1["Goal: Element A
meets SIL 1"]
    S --> G2["Goal: Element B
meets SIL 1"]
    G1 --> Ev1(("Evidence: Element A
test results"))
    G2 --> Ev2(("Evidence: Element B
test results"))
```

**Recognizable signature:** a decomposition strategy claiming independence with no corresponding Context/Assumption node citing CCF screening evidence, and no Justification node explaining why the elements are believed independent.

**2. "Evidence Dumping" Anti-Pattern**

A large volume of evidence (test reports, analysis documents, review records) is attached directly beneath a goal with no intervening Strategy or Argument node explaining the reasoning connecting that evidence to the claim — the reader is left to infer sufficiency rather than being shown it explicitly.

**Recognizable signature:** goals with many direct Solution/Evidence children and no Strategy/Argument node between the goal and its evidence, especially when the evidence items appear heterogeneous (spanning different verification methods) without an explanation of how they collectively establish the claim.

**3. "Argument by Assertion" / Circular Support Anti-Pattern**

A goal is decomposed into sub-goals whose truth is ultimately justified by evidence that itself presupposes the parent goal, or a strategy claims to demonstrate a property that its cited evidence does not actually address (e.g., a strategy titled "argument by exhaustive testing" whose only cited evidence is a design review record).

**Recognizable signature:** on tracing the argument from evidence back up to the top claim, the reasoning at some point relies on restating the claim in different words rather than genuinely reducing it to independently verifiable facts.

**4. "Confirmation-Biased Decomposition" Anti-Pattern**

The argument structure is built to reach a predetermined "safe" conclusion, selectively citing supporting evidence while omitting or downplaying known counter-evidence, near-miss incidents, or residual risk that does not fit the desired narrative.

**Recognizable signature:** absence of any explicit residual risk statement or acknowledged limitation, combined with an unusually smooth, gap-free argument structure for a system of the given complexity — real complex systems rarely admit a perfectly clean, entirely gap-free safety argument, so its apparent absence is itself a review flag.

**5. "Stale Context" Anti-Pattern**

An argument's Context and Assumption nodes describe an operational environment, system configuration, or usage profile that no longer matches the actual deployed/current system, because the safety case was not revisited after a system modification, environmental change, or usage-pattern shift.

**Recognizable signature:** Context nodes referencing a system version, environment, or configuration baseline that predates the most recent change log entries or in-service modification records — a traceability/version-control discrepancy that independent assessors specifically check for during in-service safety case reviews.

**6. "Vague Solution" Anti-Pattern**

Solution/Evidence nodes reference broad categories ("testing," "analysis," "review") rather than specific, uniquely identifiable evidence artifacts (a document number, test report ID, or dataset reference), making the argument impossible to audit against the underlying evidence base.

**Recognizable signature:** Solution node labels that could apply to any of several different underlying documents, or that lack a document/report identifier entirely.

**7. "Argument-Type Overstatement" Anti-Pattern** *(most relevant to CAE-style typed arguments)*

An argument is labeled or presented as deductive/deterministic in strength when the underlying evidence only supports a probabilistic or qualitative conclusion — for example, presenting a statistically-derived reliability figure as though it constituted an absolute guarantee rather than a bounded-confidence estimate.

**Recognizable signature:** claims phrased in absolute terms ("the system cannot fail in this mode") supported by evidence that is inherently probabilistic in nature (failure rate data, statistical test coverage).

### Pattern Misapplication vs. Anti-Pattern: A Key Distinction

**[Inference]** It is useful to distinguish two related but distinct failure modes: (a) correctly recognizing and instantiating a valid pattern, but failing to verify that the specific system context satisfies the pattern's applicability conditions (a **misapplication of a valid pattern**), versus (b) constructing an argument that matches one of the anti-pattern signatures above regardless of which named pattern, if any, it superficially resembles (a **structural anti-pattern**). In practice, the "Assumed Independence" anti-pattern is frequently the direct result of misapplying the SIL Decomposition Pattern without satisfying its independence-verification applicability condition — meaning pattern misapplication and anti-pattern occurrence are closely related in cause, even though they are conceptually distinguishable defects.

### Anti-Pattern Detection Checklist for Independent Review

A structured review pass explicitly checking for the anti-patterns above typically asks:

- [ ] Does every SIL/ASIL decomposition cite explicit Common Cause Failure screening evidence, or is independence merely asserted?
- [ ] Does every goal with multiple evidence children have an explicit Strategy/Argument node explaining how that evidence collectively supports the claim?
- [ ] Tracing any argument branch from top claim to leaf evidence — does the reasoning ever restate the claim rather than reduce it to independently verifiable facts?
- [ ] Is there an explicit, honest residual risk statement, or does the argument appear suspiciously complete and gap-free for a system of this complexity?
- [ ] Do all Context/Assumption nodes match the current system baseline, or do they reference a stale configuration/environment?
- [ ] Are all Solution/Evidence nodes traceable to a specific, uniquely identified document or dataset, or do they reference vague evidence categories?
- [ ] Where an argument's strength is characterized (deductive/probabilistic/qualitative), does that characterization match what the cited evidence actually supports?

### Conclusion

Assurance case patterns capture validated, reusable argument structures that accelerate safety case construction while carrying explicit applicability conditions that must be checked, not assumed, for each new instantiation; assurance case anti-patterns capture the recurring, recognizable ways such arguments go wrong — from unjustified independence assumptions and evidence dumping to circular reasoning, confirmation bias, stale context, vague evidence references, and argument-type overstatement. Because these defects recur across independently constructed safety cases in predictable forms, maintaining an explicit anti-pattern catalog and applying it as a structured review checklist is one of the most effective tools available to an Independent Safety Assessor, often surfacing substantive argument weaknesses more reliably than an unstructured first-principles review of the same material.

**Related Topics**

- Common Cause Failure Analysis as the verification basis for valid SIL decomposition patterns
- Independent Safety Assessment review methodology and structured checklist practices
- Goal Structuring Notation (GSN) Justification and Context elements as anti-pattern countermeasures
- CAE argument-type classification (deductive/probabilistic/qualitative) and overstatement risks
- COTS software qualification evidence requirements and field-experience applicability limits
- Safety case lifecycle maintenance and stale-context detection during in-service review
## Verification and Validation for Safety Cases


### Conceptual Overview

Verification and Validation (V&V) for safety cases is the set of activities that generate the evidence a safety case relies on to argue that a system is acceptably safe for its intended use — distinct disciplines that are frequently conflated in casual usage but which functional safety standards deliberately separate, because each answers a different question and a strong safety case requires both. **Verification** asks whether each stage of development correctly implements the requirements handed down from the stage above it ("was the system built right"); **validation** asks whether the completed system, exercised in its real or realistically representative operational context, actually achieves acceptable safety for its intended use ("was the right system built"). A system can pass exhaustive verification against every written requirement while still being unsafe in practice if the requirements themselves failed to capture some aspect of real-world hazard — which is precisely the gap validation is designed to catch.

**Key Points**

- Verification is inherently a **within-level, requirements-conformance** activity performed repeatedly throughout the V-model (unit-level, component-level, integration-level, system-level), each verifying against the specific requirements allocated to that level; validation is typically a **single, system-level, real-world-context** activity performed against the original safety goals and intended use, not against any single level's derived technical requirements.
- The safety case is not the V&V evidence itself, but the **argument** that connects that evidence to the claim of acceptable safety — a well-organized set of test reports and verification records does not automatically constitute a safety case unless it is explicitly structured to show how each piece of evidence supports a specific claim in a traceable argument chain.

### Verification Techniques Across the Lifecycle

```mermaid
flowchart TD
    A[Unit-level verification] --> B[Static analysis, code review,<br/>unit testing, structural coverage]
    C[Component-level verification] --> D[Component/module testing,<br/>interface contract testing]
    E[Integration-level verification] --> F[Integration testing,<br/>fault injection testing]
    G[System-level verification] --> H[System testing against<br/>allocated safety requirements]
    B --> I[Traces to design-level requirements]
    D --> J[Traces to architecture-level requirements]
    F --> K[Traces to interface/integration requirements]
    H --> L[Traces to system-level safety requirements]
```

**Key Points**

- **Structural code coverage metrics** (statement, branch, and — for higher integrity levels — Modified Condition/Decision Coverage, MC/DC) serve a verification purpose specifically distinct from functional test coverage: they provide evidence about how thoroughly the *implementation's actual code paths* were exercised, which is a different question from whether the *specified behaviors* were tested, and safety standards at higher integrity levels typically require both kinds of evidence rather than treating one as a substitute for the other.
- **Fault injection testing** — deliberately introducing faults (a sensor value out of range, a dropped message, a delayed response) during integration or system-level verification — is a verification technique specifically aimed at confirming that fault detection and safe-state transition mechanisms actually behave as designed under fault conditions, rather than only confirming nominal, fault-free behavior; a system that has never been tested with an actual injected fault has unverified, not merely unconfirmed, fault-handling logic.
- **Requirements-based testing**, where every safety requirement has at least one corresponding, explicitly traced test case, is the backbone of demonstrable verification completeness — a requirement with no associated test evidence is, from an auditor's perspective, effectively an unverified requirement regardless of how confident the development team is that it's satisfied.

### Validation Activities and Their Distinctive Character

**Key Points**

- Validation activities characteristically emphasize **realistic operational context** over controlled, isolated conditions — field trials, operational scenario testing under representative environmental conditions, and human-factors evaluation (confirming operators actually understand and correctly use safety-relevant interfaces and warnings) are validation-flavored activities that don't map cleanly onto the requirements-traceability model verification relies on, precisely because their purpose is partly to surface gaps in the requirements themselves.
- For robotics specifically, validation often must address scenario diversity and environmental variability that is impractical to fully enumerate as discrete testable requirements in advance — a mobile robot's collision-avoidance validation, for example, benefits from exposure to varied real-world lighting, terrain, and unpredictable human behavior that a purely requirements-driven verification test suite, built from requirements written before deployment, is unlikely to have fully anticipated.
- **Simulation-based validation** has become an increasingly significant tool specifically because it allows exposure to a much larger and more diverse set of scenarios — including rare, hazardous edge cases too dangerous or impractical to physically stage — than physical field trials alone can feasibly cover, though [Inference] simulation fidelity itself becomes a validation concern in its own right: a simulation that inadequately models real sensor noise, actuator dynamics, or environmental physics can produce validation evidence that does not actually transfer to real-world confidence, meaning the simulation environment's own fidelity to reality is something that itself needs to be validated or at least justified.

```mermaid
flowchart LR
    A[Physical field trials] --> D[Validation Evidence]
    B[Simulation-based scenario testing] --> D
    C[Human factors / operator studies] --> D
    D --> E{Does evidence support claim:<br/>system achieves acceptable safety<br/>for intended use?}
    E -->|Gaps found| F[Feed back: revise requirements,<br/>hazard analysis, or design]
    F --> A
```

### The Independence Requirement

**Key Points**

- Functional safety standards specify **independence** requirements between the roles that develop a system and the roles that verify or validate it, with the required degree of independence (same person, different person, different team, or fully independent organization) scaling with the assigned integrity level — this exists because a developer verifying their own work is subject to confirmation bias regarding the very assumptions and blind spots that most need independent scrutiny, a documented and well-understood limitation of self-verification rather than a comment on any individual engineer's diligence.
- **Confirmation measures** — safety audits, functional safety assessments, and independent safety case reviews performed by parties organizationally separate from the development team — operate one level higher than ordinary verification independence: they assess whether the overall V&V *process* was executed with sufficient rigor and completeness, rather than re-checking any specific technical artifact directly, providing a check on the adequacy of the verification and validation program itself, not merely on the system it examined.

### Traceability as the Connective Tissue

```mermaid
flowchart TD
    A[Hazard identified in HARA] --> B[Safety requirement derived]
    B --> C[Requirement allocated to<br/>architecture element]
    C --> D[Implementation]
    D --> E[Verification test case]
    E --> F[Test result: Pass/Fail]
    F -.->|Traces back through<br/>every link| A
    G[Validation scenario] -.->|Traces back to| A
```

**Key Points**

- A safety case's credibility depends heavily on **bidirectional traceability** — from each hazard through its derived requirements to its implementation and verification evidence, and conversely, from each verification test case back to the specific requirement and hazard it was designed to address — since an auditor or assessor's core question is typically "show me the evidence that this specific hazard was addressed and confirmed to be adequately mitigated," which an untraceable pile of test reports, however thorough, cannot efficiently answer.
- Gaps in traceability (a requirement with no corresponding test, or a test with no traceable link back to any requirement or hazard) are among the most common findings in external safety assessments, not because the underlying verification work wasn't done, but because the traceability linking it back to the safety argument wasn't maintained or was reconstructed only retroactively and incompletely.

### Regression and the Ongoing V&V Burden

**Key Points**

- Because software changes throughout a system's operational life (bug fixes, feature updates, even configuration changes), the V&V burden is not a one-time, pre-deployment activity but a recurring obligation whenever a change affects safety-relevant requirements — an **impact analysis** determines which previously-verified requirements and validation scenarios are affected by a given change, and only the affected subset typically needs re-verification/re-validation, rather than the entire safety case being redone from scratch for every change (which would be prohibitively costly and is not what most standards actually require).
- Maintaining an automated regression test suite that directly maps to safety requirements is what makes this ongoing re-verification burden practically sustainable — without it, each safety-relevant change either requires disproportionately expensive manual re-verification or, more commonly and more dangerously, receives inadequately scoped re-verification because the true impact of the change on previously-verified requirements is difficult to determine without that traceable, automatable test coverage.

### Common Pitfalls

- **Treating verification and validation as interchangeable terms**: using "we tested it" loosely to mean both, without distinguishing which specific claim (requirements conformance vs. real-world adequacy) a given test actually supports, can produce a safety case that is strong on one dimension while silently weak on the other, without anyone having explicitly noticed the gap.
- **Validation activities designed only to confirm expected behavior, not to surface unknown gaps**: validation performed as a checklist confirmation of anticipated scenarios, rather than including deliberate exploration of edge cases and unanticipated operational conditions, forfeits validation's distinctive value — its capacity to reveal requirements gaps that verification, by definition, cannot detect since verification only checks against requirements already written.
- **Insufficient verification independence for the claimed integrity level**: having the same engineer who implemented a safety function also design and execute its sole verification test, at an integrity level where the governing standard requires greater separation, undermines the safety case's credibility even if the actual technical work was performed competently.
- **Simulation-based validation evidence presented without addressing simulation fidelity**: relying heavily on simulated scenario coverage for validation claims without a documented justification for why the simulation environment adequately represents the real operational domain (sensor noise characteristics, actuator dynamics, environmental variability) can lead to a safety case built on evidence that doesn't actually transfer to physical reality.
- **Traceability reconstructed retroactively rather than maintained throughout**: attempting to assemble hazard-to-requirement-to-test traceability only when preparing for an external audit, rather than maintaining it as artifacts are produced throughout development, typically results in incomplete or inaccurate traceability records and consumes disproportionate effort compared to maintaining it incrementally.
- **Treating a safety-relevant software change as exempt from re-verification because it "seems small"**: underestimating a change's actual impact on previously-verified requirements without performing a deliberate impact analysis can allow a seemingly minor fix to silently invalidate previously-established verification evidence for requirements the change unexpectedly affects.

**Related Topics**

- Impact analysis techniques for scoping re-verification after safety-relevant software changes
- Fault injection testing frameworks and their application to safety-related fault detection verification
- Simulation fidelity validation and sim-to-real transfer concerns in robotics testing
- Goal Structuring Notation (GSN) and other structured safety case argumentation frameworks
- Modified Condition/Decision Coverage (MC/DC) and its role at the highest software integrity levels
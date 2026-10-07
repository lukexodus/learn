## Formal Methods in Safety-Critical Standards


### Overview

Safety-critical industries — aerospace, automotive, rail, medical devices, nuclear — operate under regulatory or industry-consensus standards that govern how software (and, increasingly, robotic/autonomous systems) must be verified before deployment. These standards define assurance levels tied to failure-condition severity, and several explicitly recognize formal methods — the specification languages, proof techniques, and model checking approaches covered throughout this chapter — as acceptable, and in the highest assurance tiers sometimes effectively necessary, verification evidence. This topic surveys how formal methods integrate into DO-178C/DO-333 (avionics), ISO 26262 (automotive), and related frameworks, connecting the mathematical techniques covered earlier in this chapter to the regulatory and process context in which they carry legal and certification weight.

### Why Standards Matter for Formal Methods Adoption

As established under Formal Methods Adoption Challenges and Scalability, formal methods' industrial footprint concentrates heavily in domains with two combined conditions: severe failure consequences, and a regulatory framework that explicitly credits formal methods as acceptable verification evidence. Safety-critical standards are precisely the mechanism that creates this second condition — without a standard's explicit endorsement, formal verification evidence may not satisfy a certification authority even if it is mathematically sound, making standards conformance a *practical precondition* for formal methods to carry weight in regulated industries, not merely a technical nicety.

```mermaid
graph TD
    A[Failure Condition Severity] --> B[Assurance Level Assignment]
    B --> C[DAL A/B — Catastrophic/Hazardous]
    B --> D[ASIL D/C — Highest Automotive Risk]
    C --> E[DO-178C + DO-333 Formal Methods Supplement]
    D --> F[ISO 26262 Part 6 — Software Level]
    E --> G[Formal methods as acceptable/recommended verification evidence]
    F --> G
    G --> H[Model Checking, Theorem Proving, Static Verification credited toward objectives]
```

### DO-178C and the DO-333 Formal Methods Supplement

**DO-178C** ("Software Considerations in Airborne Systems and Equipment Certification") is the primary standard governing airborne software certification, structured around **Design Assurance Levels (DAL)** from A (catastrophic failure condition) to E (no safety effect), with verification objective counts and rigor scaling with severity.

**Key Points**

- DO-178C's base text is verification-technique-agnostic in structure but was historically interpreted as presuming test-based verification for satisfying its objectives — the **DO-333 supplement**, published alongside DO-178C, explicitly formalizes how formal methods (model checking, deductive/theorem-based proof, abstract interpretation) can satisfy the *same* verification objectives that testing would otherwise address, without requiring a separate certification pathway.
- DO-333 introduces the concept that formal analysis can substitute for certain testing-based objectives, particularly around requirements-based coverage and absence of unintended functionality — this is significant because for DAL A/B software, exhaustive testing of all input combinations is generally infeasible, whereas formal verification (model checking, SMT-based static verification) can provide exhaustive coverage of the *specified* property space by construction.
- MC/DC (Modified Condition/Decision Coverage), the structural coverage criterion required at DAL A under DO-178C (introduced under Automated Static and Dynamic Analysis in CI), remains a distinct objective from formal verification — DO-333 addresses *requirements-based* verification via formal analysis, while structural coverage analysis (including whether formal analysis can substitute for or supplement structural coverage objectives) is treated as a related but separately scoped consideration within the supplement.

**Formal methods techniques explicitly addressed by DO-333**:

- **Deductive methods**: Theorem-proving-style verification, connecting directly to Design by Contract/Hoare Logic and SAT/SMT-backed static verification tools (SPARK Ada being a prominent example with direct avionics industry usage).
- **Model checking**: Exhaustive state-space verification against temporal logic properties, connecting to the Temporal Logic and SAT/SMT Solving Foundations topics.
- **Abstract interpretation**: A static analysis technique (related to but distinct from the static analysis covered under Automated Static and Dynamic Analysis in CI) that computes sound over-approximations of program behavior, used particularly for proving absence of runtime errors (e.g., no possible arithmetic overflow, no possible null dereference) across all possible executions.

### SPARK Ada: A Worked DO-333-Aligned Example

SPARK Ada (introduced under Design by Contract and Hoare Logic) is among the most industrially mature examples of DO-333-aligned formal verification tooling in active avionics use.

```ada
-- SPARK Ada contract with formal proof obligations
procedure Set_Altitude_Target (Target : in Altitude_Type)
  with Global => (In_Out => Flight_Control_State),
       Pre    => Target in Min_Altitude .. Max_Altitude,
       Post   => Flight_Control_State.Altitude_Target = Target;
```

**Key Points**

- The `Pre`/`Post` contracts, combined with SPARK's `Global` aspect (which formally declares which global state the procedure reads/writes, enabling sound modular verification), allow the SPARK toolchain to generate verification conditions and discharge them via an underlying SMT solver, proving the contract holds for *all* possible calling contexts satisfying the precondition — directly the DO-333 "deductive methods" category applied at the function-contract granularity.
- SPARK's design deliberately restricts the Ada language subset it operates over (excluding constructs like unconstrained pointer aliasing that would make sound static verification intractable) — this is a concrete illustration of the lightweight/heavyweight trade-off discussed previously: SPARK achieves tractable, largely automated proof precisely by constraining scope and language expressiveness rather than attempting full-generality verification.

### ISO 26262: Automotive Functional Safety

**ISO 26262** governs functional safety for automotive electrical/electronic systems, using **Automotive Safety Integrity Levels (ASIL)** from A (lowest) to D (highest), analogous in structure and purpose to DO-178C's DAL scale but calibrated to automotive-specific severity, exposure, and controllability factors.

**Key Points**

- ISO 26262 Part 6 (product development at the software level) explicitly lists formal verification as a **highly recommended** technique for the highest integrity levels (ASIL C/D) when verifying software architectural and unit design against safety requirements, alongside (not exclusively instead of) testing-based techniques.
- Formal notations and model checking are specifically recommended for software architectural design verification at higher ASILs, while walkthroughs and less rigorous review are considered acceptable at lower ASILs — directly mirroring the assurance-level-scaled rigor structure common across safety-critical standards.
- [Inference] Given the automotive industry's broader adoption of model-based design tools (Simulink/Stateflow and similar), formal verification integration in automotive contexts frequently occurs through model-checking-based verification of these design models directly (verifying properties of a Simulink model against temporal logic specifications) rather than through specification languages like Z/VDM/B-Method applied to hand-written code, though the specific toolchain integration pattern varies across automotive suppliers and OEMs.

### Common Criteria and Security-Critical Formal Methods

**Common Criteria** (ISO/IEC 15408), the international standard for security product evaluation, defines **Evaluation Assurance Levels (EAL)** from EAL1 (functionally tested) to EAL7 (formally verified design and tested).

**Key Points**

- EAL5 and above explicitly require increasingly formal specification and verification: EAL6 requires a formal security policy model with semi-formal correspondence to design, and **EAL7 requires a formal presentation of the functional specification and a formal proof of correspondence** between the formal model and the implementation — this is the security-domain analog of DO-178C DAL A's highest rigor tier, and represents heavyweight formal methods (full specification plus proof) as a near-mandatory requirement at this level.
- Verified microkernels (notably seL4, formally proven correct down to binary code level using the Isabelle/HOL interactive theorem prover) are frequently cited as landmark demonstrations that EAL7-tier full formal correspondence proof is achievable in practice for bounded, carefully scoped systems, directly connecting to the heavyweight/interactive-theorem-proving end of the spectrum discussed under Lightweight versus Heavyweight Formal Methods.

### Railway Signaling: EN 50128 and B-Method's Historical Role

**EN 50128** governs software for railway control and protection systems, using Software Integrity Levels (SIL 0-4). As noted under Formal Specification Languages, B-Method has particularly notable real-world industrial adoption history in this domain (segments of the Paris Métro Line 14 automated signaling system being a frequently cited example), reflecting EN 50128's recognition of formal methods as a "highly recommended" technique at the highest SIL levels, structurally analogous to DO-178C/DO-333 and ISO 26262's treatment.

### Cross-Standard Pattern: Assurance-Level-Scaled Formal Methods Requirements

| Standard | Domain | Highest Tier | Formal Methods Status at Highest Tier |
| --- | --- | --- | --- |
| DO-178C + DO-333 | Avionics | DAL A | Explicitly credited as acceptable verification evidence supplement |
| ISO 26262 | Automotive | ASIL D | Highly recommended for architectural/unit design verification |
| Common Criteria | Security/IT | EAL7 | Formal specification + formal proof of correspondence required |
| EN 50128 | Railway signaling | SIL 4 | Highly recommended; notable real-world B-Method adoption |

**Key Points**

- Every standard surveyed follows the same underlying structural pattern: formal methods requirements/recommendations scale directly with assurance level, consistent with the risk-based justification for formal methods investment discussed under Formal Methods Adoption Challenges and Scalability — no standard mandates formal methods uniformly across all criticality tiers, reflecting the same scoped-application economic logic as an organizing regulatory principle, not merely an informal industry practice.
- None of these standards treat formal methods as a *replacement* for testing; DO-333 explicitly frames formal analysis as substituting for or supplementing *specific* verification objectives within a broader V&V process that still includes testing, structural coverage analysis, and traditional review — reinforcing the point made under Formal Methods Adoption Challenges and Scalability that formal methods strengthen rather than replace a comprehensive V&V strategy.

### Formal Methods Standards Relevance to Robotics

**Key Points**

- Robotic and autonomous systems do not yet have a single dominant safety-critical standard comparable to DO-178C for avionics; instead, robotics V&V in regulated contexts commonly draws on the *closest applicable* standard by domain (ISO 26262 for automotive-adjacent autonomous vehicle software, IEC 61508 as the general functional safety standard underlying many domain-specific derivatives, or domain-specific frameworks for industrial/collaborative robotics such as ISO 10218 and ISO/TS 15066).
- [Inference] Given this standards landscape fragmentation, robotics organizations pursuing formal verification for regulatory or certification purposes typically must interpret and adapt formal-methods guidance from the closest analogous standard (frequently ISO 26262's ASIL-scaled formal verification recommendations, given automotive-adjacent autonomy's structural similarity to many robotics safety architectures) rather than following a robotics-native formal methods standard, though standards specifically targeting autonomous system safety continue to evolve and this landscape may become less fragmented over time.

### Common Pitfalls

- Assuming formal verification evidence automatically satisfies a certification authority without confirming the specific standard (and its formal-methods supplement, where one exists) explicitly credits the particular technique and tool used
- Treating DO-333/ISO 26262 formal methods provisions as permitting formal verification to fully replace testing-based objectives, when in practice these standards frame formal analysis as substituting for or supplementing specific objectives within a still-comprehensive V&V process
- Applying heavyweight, EAL7-tier full-specification-and-proof rigor uniformly across a system regardless of actual assigned assurance/integrity level, incurring cost disproportionate to the regulatory requirement actually in force for that component
- Underestimating the standards-specific documentation and traceability burden (independent of the underlying mathematical verification itself) required to present formal verification evidence in the format a given certification authority or assessor expects

### Related Topics

- Formal Methods Adoption Challenges and Scalability
- Lightweight versus Heavyweight Formal Methods
- Design by Contract and Hoare Logic
- Model Checking and State Space Exploration
- Requirements Traceability Matrix (RTM) Construction
- Refinement and Stepwise Formal Development
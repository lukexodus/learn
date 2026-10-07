## Goal Structuring Notation (GSN)


### Conceptual Foundation

Goal Structuring Notation (GSN) is a graphical notation for explicitly documenting the elements and relationships of a structured safety (or, more generally, assurance) argument. It provides a precise, standardized vocabulary of symbols — goals, strategies, solutions, context, assumptions, and justifications — connected via defined relationship types, so that the reasoning behind a safety claim is expressed as an explicit, inspectable graph rather than left implicit in prose. GSN was developed originally at the University of York and is maintained and standardized by the Goal Structuring Notation Community Standard, now published and maintained under the Assurance Case Working Group (ACWG) of the Safety-Critical Systems Club (SCSC).

Where the Claim-Argument-Evidence (CAE) triad establishes the *conceptual* structure of a safety case, GSN is the *concrete graphical language* used to render that structure in a form suitable for construction, review, and independent assessment.

**Key Points**

- GSN's core purpose is eliminating implicit, unstated reasoning steps by requiring every goal decomposition to be justified via an explicit **Strategy** node.
- Every argument branch in a well-formed GSN structure terminates in a **Solution** node referencing concrete, traceable evidence.
- **Context**, **Assumption**, and **Justification** nodes bound and rationalize the argument, making its scope of validity explicit rather than left to reader inference.
- The GSN Community Standard defines both a **Core** notation (sufficient for most safety cases) and an **Extended** notation adding modularity constructs for large, multi-team, or multi-organization safety cases.

### Core GSN Element Set

| Element | Shape | Function |
| --- | --- | --- |
| **Goal** | Rectangle | A claim/sub-claim to be supported (e.g., "Hazard H1 is adequately mitigated") |
| **Strategy** | Parallelogram | The reasoning approach used to decompose a parent goal into child goals |
| **Solution** | Circle / rounded shape | A direct reference to a specific item of evidence |
| **Context** | Rounded rectangle | Contextual information required to interpret a goal or strategy correctly |
| **Assumption** | Rectangle marked "A" | A statement assumed true, not further justified within this argument |
| **Justification** | Rectangle marked "J" | Rationale explaining why a particular strategy or decomposition approach is appropriate |

### Core Relationship Types

GSN defines exactly two fundamental relationship types connecting nodes, each with a distinct arrow notation:

- **SupportedBy** (solid arrow) — indicates an inferential or evidential relationship: a goal is *SupportedBy* a strategy or solution; a strategy is *SupportedBy* its child goals.
- **InContextOf** (hollow/open arrow) — indicates a contextual relationship: a goal or strategy is *InContextOf* a context, assumption, or justification element, meaning that element provides necessary interpretive scope but is not itself evidential support.

```mermaid
flowchart TD
    G1[Goal G1] -->|SupportedBy| S1{{Strategy S1}}
    S1 -->|SupportedBy| G2[Goal G2]
    S1 -->|SupportedBy| G3[Goal G3]
    G1 -.->|InContextOf| C1([Context C1])
    G2 -->|SupportedBy| Sn1((Solution Sn1))
```

This distinction matters because conflating the two — treating a contextual statement as if it were evidential support, or vice versa — is one of the most common structural errors an independent assessor looks for when reviewing a GSN argument.

### Worked Example: Full GSN Structure for a Braking Function

**Top Goal (G1):** "The AMR emergency braking function is acceptably safe for the stated operational context."

**Context (C1):** "Operational context = indoor warehouse floor, maximum travel speed 1.5 m/s, human co-workers present without dedicated PPE."

**Strategy (S1):** "Argument by decomposition over the two hazards identified via STPA analysis for the braking control loop."

**Sub-Goal (G2):** "Hazard H1 (late/missed stop command) is adequately mitigated to the allocated SIL 2 target."

**Sub-Goal (G3):** "Hazard H2 (unintended motion during stop) is adequately mitigated to the allocated SIL 2 target."

**Justification (J1):** "Decomposition by hazard is appropriate because the STPA analysis for this control loop identified exactly these two independent unsafe control action categories as the complete hazard set for this function."

```mermaid
flowchart TD
    G1["G1: Braking function is
acceptably safe"] -->|SupportedBy| S1{{"S1: Decomposition
over STPA-identified hazards"}}
    G1 -.->|InContextOf| C1(["C1: Indoor warehouse,
max 1.5 m/s, human co-workers"])
    S1 -.->|InContextOf| J1(["J1: Hazard set is complete
per STPA analysis"])
    S1 -->|SupportedBy| G2["G2: Hazard H1 (late stop)
adequately mitigated"]
    S1 -->|SupportedBy| G3["G3: Hazard H2 (unintended
motion) adequately mitigated"]
    G2 -->|SupportedBy| Sn1((("Sn1: Fault injection
test report TR-014")))
    G2 -->|SupportedBy| Sn2((("Sn2: Reliability calc.
meeting SIL 2 PFH target")))
    G3 -->|SupportedBy| Sn3((("Sn3: FTA top-event
probability report")))
```

Each **Solution** node (Sn1, Sn2, Sn3) is a pointer to concrete evidence — a specific test report identifier, calculation document, or analysis output — not the evidence content itself; the GSN diagram is the argument's skeleton, with evidentiary documents referenced but stored separately.

### Multi-Legged Arguments

A mature safety argument for a critical claim frequently uses more than one independent line of reasoning supporting the same goal — a **multi-legged argument** — so that a weakness or gap in one argument leg does not by itself invalidate the overall claim. Common combinations include:

- A **process-based leg** (evidence that a rigorous, standard-compliant development process was followed)
- A **product-based leg** (direct evidence about the artifact itself — testing, static analysis, formal verification)
- A **field-experience leg** (evidence from prior operational deployment of the same or a highly similar design)

```mermaid
flowchart TD
    G1["G1: Software module is
acceptably safe"] -->|SupportedBy| S1{{"S1: Multi-legged argument"}}
    S1 -->|SupportedBy| G2["G2: Process leg —
DO-178C Level A compliance"]
    S1 -->|SupportedBy| G3["G3: Product leg —
formal verification results"]
    S1 -->|SupportedBy| G4["G4: Field-experience leg —
prior deployment data"]
```

**[Inference]** Multi-legged arguments are generally considered a mark of a stronger safety case precisely because independent lines of evidence are less likely to share the same blind spot or Common Cause Failure vulnerability than a single-leg argument relying entirely on one verification method; this is analogous in spirit to the diversity principle used in fault-tolerant redundancy design, applied here to the assurance argument itself rather than to the system architecture.

### GSN Patterns and Reuse

Because many safety arguments recur across similar systems or components, the GSN community has developed the concept of **argument patterns** — parameterized, reusable GSN fragments capturing a generic argument structure (e.g., "argument over a Safety Integrity Level decomposition," "argument for COTS software qualification") that can be instantiated with system-specific details rather than constructed from scratch for every project. Patterns are typically documented using additional notational conventions (e.g., multiplicity markers, undeveloped entity markers) defined in the Extended GSN notation.

### Extended GSN: Modularity and Undeveloped Entities

For large-scale or multi-organization safety cases (e.g., an aircraft-level safety case incorporating separately-developed subsystem safety cases from different suppliers), Extended GSN adds:

| Extended Element | Purpose |
| --- | --- |
| **Away Goal / Away Solution** | References a goal or solution defined and developed in a *separate* GSN module (owned by another team/organization), preserving traceability across module boundaries |
| **Module** | A named, distinct GSN argument fragment with defined interfaces to other modules |
| **Undeveloped Goal marker** | An explicit diamond marker indicating a goal that is not yet further decomposed/supported — flagging a deliberate, visible gap rather than an accidental omission |
| **Multiplicity marker** | Indicates a goal or strategy that is instantiated multiple times (e.g., once per hazard in a list), avoiding a visually repetitive diagram |

The **Undeveloped Goal marker** is particularly important for safety case review discipline: it distinguishes a consciously flagged, work-in-progress gap in the argument (visible to any reviewer) from an argument that silently omits a necessary decomposition step — the latter being a much more serious defect since it hides rather than surfaces the incompleteness.

### Common GSN Construction Errors

- **Strategy-goal mismatch** — a strategy that does not logically justify the decomposition into its child goals (e.g., claiming "argument by testing" as the strategy but then presenting child goals that are actually analysis-based, not test-based).
- **Solution without sufficient specificity** — a Solution node referencing a vague evidence category ("test results") rather than a specific, traceable document identifier, undermining auditability.
- **Missing Context/Assumption nodes** — goals presented without the InContextOf relationships needed to bound their meaning, leaving the claim's applicability ambiguous.
- **Circular or self-supporting structures** — a goal indirectly supported by evidence that presupposes the goal's own truth, a structural defect independent reviewers specifically probe for.
- **Argument-evidence gap** — a goal decomposition that appears logically sound at the strategy level but whose cited Solutions do not, on inspection, actually cover all cases the strategy claims to address (e.g., a strategy claiming "argument over all identified hazards" where the hazard log contains a hazard with no corresponding sub-goal).

### GSN Tooling

GSN diagrams are commonly authored using dedicated assurance-case tools (e.g., Astah GSN, the open-source **GSN community tooling** associated with the Assurance Case Working Group, and commercial platforms such as Adelard ASCE) that enforce the notation's structural rules (valid element/relationship combinations) and support pattern libraries, modular linking (Away Goals/Solutions), and traceability export to requirements management systems. **[Unverified]** Specific tool feature sets and current vendor offerings change over time; practitioners should verify current tool capabilities against the latest GSN Community Standard version rather than assuming a specific tool's feature set from general familiarity with the notation.

### Conclusion

Goal Structuring Notation provides the concrete graphical vocabulary that operationalizes the Claim-Argument-Evidence structure underlying a safety case, forcing explicit articulation of not just claims and evidence but the reasoning (Strategy) connecting them, bounded by explicit Context, Assumption, and Justification elements. Its Core notation suffices for most single-team safety arguments, while Extended GSN's modularity constructs (Away Goals, Modules, Undeveloped Goal markers) support the large-scale, multi-organization safety cases common in aerospace, automotive, and defense certification. Because GSN makes argument gaps and unjustified reasoning steps structurally visible rather than hidden within prose, it remains the dominant notation independent safety assessors rely on when reviewing whether a safety claim is genuinely — not merely superficially — supported.

**Related Topics**

- Structured Assurance Case Metamodel (SACM) and cross-notation interoperability
- GSN argument patterns for Safety Integrity Level decomposition and COTS qualification
- Independent Safety Assessment review criteria applied to GSN structures
- Multi-legged argument construction and Common Cause Failure analogy in assurance arguments
- Modular safety case integration across multi-supplier aerospace/automotive programs
- Traceability matrix linkage between GSN Solution nodes and underlying verification evidence
## Structure and Purpose of a Safety Case


### Conceptual Foundation

A safety case is a structured, documented body of evidence that provides a compelling, comprehensible, and valid argument that a system is acceptably safe to operate in a given context. It is not merely a compliance checklist or a collection of test reports — it is an explicit **argument**, connecting claims about system safety to the evidence that substantiates those claims through a stated line of reasoning. The safety case answers the question "why do we believe this system is safe?" in a form that can be independently reviewed, challenged, and audited by a regulator, certification authority, or independent safety assessor.

This distinguishes a safety case from simpler compliance-based assurance (e.g., "we followed standard X, therefore the system is safe"), which asserts safety through process adherence alone. A safety case instead makes the underlying reasoning explicit: what is claimed, why the evidence supports that claim, and what assumptions or context bound the argument's validity.

**Key Points**

- A safety case is fundamentally an **argument**, not just a document repository — evidence alone, without an explicit reasoning structure connecting it to a top-level safety claim, does not constitute a safety case.
- Safety cases are used across nuclear, aerospace, automotive, rail, medical device, and defense domains, though terminology and mandated structure vary (e.g., UK defense/nuclear traditionally uses explicit safety cases; US aerospace historically relies more on compliance-based certification, though safety-case-style argumentation is increasingly adopted, e.g., in DO-178C's supplementary guidance and FAA overlay documents).
- A safety case must be understandable and defensible to an audience that did not perform the original engineering work — typically an independent certifier, regulator, or safety assessor.
- The safety case is a living artifact: it must be maintained and updated across the system lifecycle, not produced once and frozen at a single certification milestone.

### The Claim-Argument-Evidence (CAE) Structure

The foundational conceptual structure underlying virtually all safety case notations is the **Claim-Argument-Evidence (CAE)** triad:

```mermaid
flowchart TD
    C[Claim
e.g., "System X is acceptably safe
for operational context Y"] --> A[Argument
Reasoning connecting claim to evidence]
    A --> E1[Evidence 1
e.g., test results]
    A --> E2[Evidence 2
e.g., analysis reports]
    A --> E3[Evidence 3
e.g., process compliance records]
```

- **Claim** — an assertion about the system (typically about safety, but the same structure applies to any assurance claim), stated precisely enough to be verifiable and falsifiable.
- **Argument** — the reasoning that explains *why* the cited evidence is sufficient to support the claim; this is the component most often missing or left implicit in weak safety cases, where evidence is simply listed without connecting logic.
- **Evidence** — the underlying data: test results, analysis reports (e.g., outputs from System-Theoretic Process Analysis or Fault Tree Analysis), formal verification results, process compliance records, and expert judgment.

A safety case is built by decomposing a single top-level safety claim into a hierarchy of sub-claims, each supported by its own argument and evidence, until the argument terminates in **direct, undebatable evidence** (raw test data, verified formal proofs, or similar).

### Goal Structuring Notation (GSN)

**Goal Structuring Notation (GSN)** is the most widely adopted graphical notation for representing the CAE structure explicitly and unambiguously. Its core elements:

| GSN Element | Symbol Shape | Meaning |
| --- | --- | --- |
| **Goal** | Rectangle | A claim to be supported (top-level or sub-goal) |
| **Strategy** | Parallelogram | The reasoning approach used to decompose a goal into sub-goals |
| **Solution** | Circle/Ellipse | A reference to a specific piece of evidence |
| **Context** | Rounded rectangle | Contextual information bounding a goal's scope/meaning |
| **Assumption** | Rectangle with "A" | An assumed fact not further justified within the case |
| **Justification** | Rectangle with "J" | Rationale for why a strategy or goal decomposition is valid |

**Example — GSN structure for a braking function safety claim**

```mermaid
flowchart TD
    G1["G1: The AMR braking function
is acceptably safe"] --> Ctx1["C1: Operational context
= indoor warehouse, max speed 1.5 m/s"]
    G1 --> S1["S1: Argument by decomposition
over identified hazards"]
    S1 --> G2["G2: Hazard H1 (late stop)
adequately mitigated"]
    S1 --> G3["G3: Hazard H2 (unintended motion)
adequately mitigated"]
    G2 --> Sn1((Sn1: STPA hazard
analysis report))
    G2 --> Sn2((Sn2: Fault injection
test results))
    G3 --> Sn3((Sn3: Fault tree
analysis - top event
probability))
```

GSN's principal value is forcing explicit articulation of the **strategy** (the reasoning step) rather than allowing a direct, unjustified jump from a high-level goal to raw evidence — a jump that obscures whether the evidence is actually sufficient or merely present.

### Structured Assurance Case Metamodel (SACM) and CAE Blocks

For safety cases requiring formal interchange between tools/organizations, the **Structured Assurance Case Metamodel (SACM)**, an OMG standard, provides a more formal underlying metamodel that GSN (and the alternative **CAE blocks** notation, historically associated with Adelard) can both be mapped onto — enabling tool interoperability and more rigorous automated consistency checking of the argument structure. **[Inference]** In practice, GSN remains the more commonly encountered notation in day-to-day safety engineering artifacts, with SACM more often used as an underlying interchange format between specialized assurance-case tools rather than as the primary authoring notation engineers interact with directly.

### Core Content Structure of a Safety Case Document

Beyond the graphical argument structure, a safety case document typically contains these major sections:

| Section | Content |
| --- | --- |
| **System Description** | Scope, boundaries, operational context, intended use |
| **Safety Requirements** | Derived from hazard analysis (STPA, FTA) and Safety Integrity Level allocation |
| **Hazard Log** | Complete, traceable record of identified hazards, their causes, and mitigations |
| **Argument Structure** | The GSN (or equivalent) argument connecting top claim to evidence |
| **Evidence** | Analysis reports, test results, formal verification artifacts, process records |
| **Assumptions and Limitations** | Explicit boundary conditions under which the safety argument is valid |
| **Configuration/Version Control** | Precise identification of the system configuration to which the case applies |
| **Residual Risk Statement** | Explicit acknowledgment of any risk that remains after mitigation, and justification that it is tolerable |

### The Role of Assumptions and Context

A frequently underappreciated aspect of safety case structure is that **every argument is bounded by explicit context and assumptions**, and the case is only valid within that boundary. A safety case for an AMR assuming "indoor warehouse operation, maximum speed 1.5 m/s, trained personnel only" does not automatically extend to outdoor operation, higher speeds, or public spaces — any such change requires re-evaluating (and potentially substantially reworking) the argument, not merely updating a document revision number.

This is why GSN mandates explicit **Context** and **Assumption** nodes attached directly to the goals they bound, rather than relegating this information to a separate, disconnected preamble section — the goal is to make it structurally impossible to read a claim without also seeing the conditions under which it holds.

### Safety Case Lifecycle Integration

A safety case is not produced once at the end of development; it evolves alongside the system:

```mermaid
flowchart LR
    Concept[Concept / Preliminary Safety Case] --> Design[Design / Interim Safety Case]
    Design --> PreOp[Pre-Operational / Operational Safety Case]
    PreOp --> InService[In-Service Safety Case
Updated with operational data]
    InService --> Decom[Decommissioning Safety Case]
```

- **Preliminary Safety Case (PSC)** — produced early, based on predicted hazards and preliminary design, used to guide design decisions before detailed evidence exists.
- **Interim Safety Case (ISC)** — updated as detailed design and verification evidence accumulates, often used to support phased test/trial activities.
- **Operational Safety Case (OSC)** — the case supporting entry into operational service, containing the full evidentiary basis.
- **In-Service updates** — the case must be revisited whenever operational experience (incidents, near-misses, modifications) reveals new hazards or invalidates prior assumptions — an operational safety case that is never revisited despite accumulating field data is a stale, and potentially unsafe, assurance artifact.

### Independent Safety Assessment

A critical structural feature of mature safety case practice is **independent review**: the safety case is evaluated by an Independent Safety Assessor (ISA) or certification authority who did not participate in constructing the argument, specifically to challenge whether the argument is genuinely sound (not merely internally consistent) and whether the evidence is sufficient in kind and quantity to support each claim. Common ISA findings include:

- Goals decomposed via a strategy that does not actually cover all relevant failure modes (an incomplete argument)
- Evidence that supports a narrower claim than the one it is cited against (evidence-claim mismatch)
- Assumptions that are asserted without their own supporting justification, despite being safety-critical to the argument's validity
- Traceability gaps between the safety case's hazard log and the underlying hazard analysis (e.g., STPA or FTA) output

### Common Pitfalls in Safety Case Construction

- **Evidence dumping** — assembling large volumes of test reports and analysis documents without an explicit argument connecting them to specific claims, leaving the reader to infer sufficiency rather than being shown it.
- **Confirmation bias in argument construction** — constructing the argument to justify a predetermined conclusion ("the system is safe") rather than genuinely interrogating whether the evidence supports that conclusion, including honestly surfacing counter-evidence or residual risk.
- **Context/assumption drift** — the operational system evolves (software patches, changed operating environment, changed usage patterns) while the safety case's stated context and assumptions are not revisited, silently invalidating the argument's applicability.
- **Overly broad top-level claims** — a claim such as "the system is safe" without a bounded operational context is neither verifiable nor falsifiable, and cannot be properly decomposed into a rigorous argument structure.

### Conclusion

A safety case's purpose is to make an explicit, structured, and independently reviewable argument — not merely a compliance record — that a system is acceptably safe within a stated operational context. The Claim-Argument-Evidence structure, most commonly expressed through Goal Structuring Notation, forces safety engineers to articulate not just *what* evidence exists but *why* that evidence is sufficient to support each specific claim, bounded by explicit context and assumptions. Because systems, environments, and operational experience evolve, the safety case must be treated as a living artifact throughout the lifecycle, subject to independent assessment, rather than a static document produced once and archived at certification.

**Related Topics**

- Goal Structuring Notation (GSN) core and extended element sets in depth
- Structured Assurance Case Metamodel (SACM) and tool interoperability
- Independent Safety Assessment (ISA) processes and certification authority review practices
- Hazard Log management and lifecycle traceability
- Confirmation bias and argument-construction pitfalls in assurance case practice
- Integration of STPA/FTA hazard analysis evidence into a formal safety case argument
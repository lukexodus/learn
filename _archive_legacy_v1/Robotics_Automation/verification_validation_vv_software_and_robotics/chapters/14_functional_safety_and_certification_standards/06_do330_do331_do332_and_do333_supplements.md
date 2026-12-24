## DO-330, DO-331, DO-332, and DO-333 Supplements


### Conceptual Foundation

DO-178C's base document was published alongside four dedicated technology supplements, each addressing a specific software development approach or technology whose characteristics are not adequately covered by DO-178C's original objectives, which were written primarily with traditional, hand-coded procedural software in mind. Rather than repeatedly revising the base standard as new technologies emerged, RTCA/EUROCAE adopted a supplement architecture: DO-178C's core objectives remain the baseline, and each supplement adds, modifies, or replaces specific objectives applicable when the corresponding technology (tool automation, model-based development, object-oriented techniques, or formal methods) is used.

This supplement structure is itself a notable process-assurance design decision: rather than forcing every new development technology into objectives written for a different paradigm, or requiring a full base-standard rewrite each time a new technology matures, the supplement approach allows the certification framework to extend incrementally while preserving the stable DO-178C/DO-254/ARP4754 core discussed earlier in this chapter.

**Key Points**

- All four supplements are used **in conjunction with** DO-178C, not as replacements for it — a project applies the base DO-178C objectives plus whichever supplement(s) correspond to the technologies actually used in that project's software development.
- **DO-330** (Tool Qualification) is unique among the four in applying broadly across all the others: a tool used to satisfy or replace a DO-178C, DO-331, DO-332, or DO-333 objective must itself be qualified per DO-330 if its output is not independently verified.
- **DO-331** (model-based development/verification), **DO-332** (object-oriented technology), and **DO-333** (formal methods) each address a distinct technology whose verification characteristics diverge from the traditional procedural-code assumptions underlying DO-178C's base objectives.
- Corresponding EUROCAE designations exist for all four: ED-215 (DO-330), ED-218 (DO-331), ED-217 (DO-332), and ED-216 (DO-333).

### DO-330: Software Tool Qualification Considerations

**DO-330** addresses a concern already introduced under DO-178C and Airborne Software Certification: when a software life cycle tool automates an activity whose output would otherwise require independent verification by a separate process objective, and that verification is not independently performed, the tool itself becomes a credited part of the certification evidence chain and must be qualified to a rigor commensurate with the reliance placed upon it.

DO-330 defines **Tool Qualification Levels (TQL)**, determined by two factors: the DAL of the software the tool supports, and the tool's **criteria** — whether it could insert an error (a **development tool**, e.g., a code generator) or could fail to detect an existing error (a **verification tool**, e.g., a static analyzer or test coverage tool).

```mermaid
flowchart TD
    T[Software Tool] --> Cat{Tool Category}
    Cat -->|"Could insert an error
into the airborne software
(development tool)"| Dev["Higher qualification
rigor generally required"]
    Cat -->|"Could fail to detect
an existing error
(verification tool)"| Ver["Qualification rigor tied to
whether independent verification
is otherwise performed"]
    Dev --> TQL[Tool Qualification Level
assigned per DAL and criteria]
    Ver --> TQL
    TQL --> Q["Tool Qualification Plan,
Requirements, Verification,
and Configuration Management"]
```

**[Inference]** The practical significance of DO-330 is that it forces an explicit accounting of every tool relied upon for certification credit, closing what would otherwise be a gap in the traceability chain discussed under DO-178C: a code generator or static analysis tool whose correctness is simply assumed, without qualification, constitutes an unverified link between the verified design artifacts and the eventual certification claim — the tooling-domain equivalent of a "vague solution" node in a safety case argument, per Assurance Case Patterns and Anti-Patterns, where evidence is credited without adequate substantiation of its own trustworthiness.

### DO-331: Model-Based Development and Verification Supplement

**DO-331** addresses software development approaches using models as a primary artifact — where a model (e.g., a Simulink/state-machine-style executable specification) is used not merely as design documentation but as a basis for code generation, simulation-based verification, or direct execution, and where the model itself carries a level of formality and precision approaching that of source code.

DO-331 supplements DO-178C's objectives to address model-specific concerns including:

- **Model coverage analysis** — analogous to source code structural coverage analysis (statement/decision/MC/DC), but applied to the model's own structural elements, since a model-based development approach may generate code automatically from a model whose own internal logic requires structural verification in its own right.
- **Traceability from model to code** — when code is auto-generated from a model, the traceability chain discussed under DO-178C must extend to cover the model-to-generated-code relationship, in addition to the traditional requirements-to-code traceability.
- **Model simulation as a verification method** — using model execution/simulation to verify model behavior against requirements before (or in place of some) traditional source-level testing, requiring its own rigor and, where the simulation environment itself functions as a tool credited for certification evidence, DO-330 tool qualification.
- **Distinction between specification models and design models** — a model used purely to express high-level requirements (a specification model) carries different verification obligations than a model used as a direct basis for code generation (a design model), and DO-331 requires this distinction be made explicit and consistently applied.

### DO-332: Object-Oriented Technology and Related Techniques Supplement

**DO-332** addresses verification concerns specific to object-oriented programming techniques — inheritance, polymorphism, dynamic dispatch, exception handling, and related constructs — whose behavior is substantially more difficult to structurally verify through traditional coverage criteria than simple procedural code, since the actual code path executed at a polymorphic call site may not be statically determinable from the source text alone.

Representative concerns DO-332 addresses:

| Object-Oriented Concern | Verification Challenge Addressed |
| --- | --- |
| **Inheritance and overriding** | Structural coverage must account for whether overridden methods and their base-class counterparts are each adequately exercised, since a naive coverage analysis at the base-class level could mask untested behavior in a derived class override |
| **Polymorphism and dynamic dispatch** | The actual method invoked at a call site may vary at runtime; verification must confirm all relevant dispatch targets are exercised, not merely that the call site itself is reached |
| **Exception handling** | Structural coverage and robustness testing must address exception propagation paths, which do not always correspond to conventional control-flow branches |
| **Memory management (garbage collection, dynamic allocation)** | Object-oriented runtimes often rely on dynamic memory management whose timing and behavior must be shown deterministic/bounded enough for certification, a concern less prominent in traditional static-allocation procedural code |

**[Inference]** DO-332's existence reflects a recognition that object-oriented technology's structural verification challenges are qualitatively distinct from — not simply a more complex version of — the procedural-code structural coverage concerns DO-178C's base objectives were originally written to address; a straightforward application of base DO-178C structural coverage criteria to object-oriented code without DO-332's supplementary considerations risks a false sense of adequate coverage, since standard statement/branch coverage metrics do not naturally account for dispatch-target coverage or override interaction effects.

### DO-333: Formal Methods Supplement

**DO-333** addresses the use of formal methods — mathematically rigorous specification and verification techniques, including the model checking and theorem proving approaches covered earlier in this curriculum under Model Checking and Theorem Proving — as an alternative or supplement to traditional dynamic testing for satisfying specific DO-178C verification objectives.

DO-333's central contribution is establishing the conditions under which formal analysis can substitute for, or reduce reliance on, dynamic testing objectives — most notably, the possibility of using formal verification to satisfy some or all of the structural coverage objectives (including MC/DC at DAL A) that would otherwise require extensive dynamic test case generation, addressing directly the MC/DC cost and complexity challenge discussed under DO-178C and Airborne Software Certification.

```mermaid
flowchart TD
    FM["Formal Method Applied
(model checking, theorem proving,
abstract interpretation)"] --> Scope{"Verification
Objective Addressed"}
    Scope -->|"Requirements-based
property verification"| Prop["Formal proof that code
satisfies specified
properties"]
    Scope -->|"Structural coverage
substitution"| Cov["Formal analysis used to
justify structural coverage,
reducing dynamic test burden"]
    Prop --> Sound["Soundness and completeness
of the formal method itself
must be established"]
    Cov --> Sound
```

DO-333 requires that the formal method's own **soundness** (it does not claim a property holds when it does not) be established and justified — directly connecting to the general concern, discussed under Model Checking and Theorem Proving, that formal verification results are only as trustworthy as the correctness of the formalization of requirements being checked against and the tool implementing the method itself (which, per DO-330, may itself require tool qualification if its output is relied upon without independent verification).

**[Unverified]** The precise scope of what formal methods can substitute for versus supplement within DO-178C's objective set is a nuanced, project- and certification-authority-specific determination; a project intending to leverage DO-333 for structural coverage substitution should confirm the accepted scope of substitution directly with the certifying authority (FAA, EASA) for the specific application, since the general permission DO-333 provides does not automatically translate into a fixed, universal substitution rule applicable identically across all projects and DALs.

### How the Supplements Interrelate

```mermaid
flowchart TD
    Base["DO-178C Base Objectives"] --> P331["+ DO-331
(if model-based development used)"]
    Base --> P332["+ DO-332
(if object-oriented techniques used)"]
    Base --> P333["+ DO-333
(if formal methods used)"]
    P331 --> Tools330["Any qualifying tool used to
satisfy an objective across
any of these →
DO-330 Tool Qualification"]
    P332 --> Tools330
    P333 --> Tools330
```

A single project may apply more than one supplement simultaneously — for example, a model-based development effort (DO-331) that also uses object-oriented target code generation (DO-332) and applies formal model-checking to verify certain model properties (DO-333), with the model-based development tool itself requiring DO-330 qualification if its generated code is not independently reviewed. This layered, composable structure is a deliberate design feature allowing DO-178C's certification framework to accommodate combinations of modern development technologies without requiring a bespoke certification approach negotiated from scratch for each combination.

### Conclusion

The DO-330 through DO-333 supplements extend DO-178C's base software design assurance objectives to address technologies — tool automation, model-based development, object-oriented programming, and formal methods — whose verification characteristics diverge from the traditional hand-coded procedural software the base standard was originally written to address. DO-330's tool qualification framework underpins all three technology-specific supplements by ensuring that any tool relied upon for certification credit across model-based development, object-oriented verification, or formal methods application is itself held to commensurate rigor, closing what would otherwise be an unverified link in the DO-178C traceability and evidence chain. Together, these supplements allow modern software development practices to be incorporated into airborne software certification without abandoning the base standard's objective-based compliance philosophy, while still requiring that each technology's distinctive verification challenges — model coverage, dispatch-target coverage, formal-method soundness — be explicitly and adequately addressed rather than assumed satisfied by objectives written for a different development paradigm.

**Related Topics**

- DO-178C and Airborne Software Certification as the base standard these supplements extend
- Model Checking and Theorem Proving as the formal methods techniques DO-333 governs the certification use of
- Modified Condition/Decision Coverage (MC/DC) and formal-method-based coverage substitution under DO-333
- Tool Qualification Levels and their determination by tool criteria (development vs. verification tool) and supported DAL
- V&V of Machine Learning Components as a frontier area where existing supplement structures face new applicability questions
- Object-oriented structural coverage techniques (dispatch-target coverage, override interaction testing) in depth
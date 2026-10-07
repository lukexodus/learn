## Claims, Arguments, and Evidence (CAE) Notation


### Conceptual Foundation

Claims, Arguments, and Evidence (CAE) notation is a graphical notation for constructing and documenting structured assurance arguments, developed and promoted principally by Adelard (a UK-based safety and security consultancy) as an alternative to Goal Structuring Notation (GSN). While the two notations are built on the same underlying conceptual foundation — the Claim-Argument-Evidence triad — they differ in their graphical vocabulary, emphasis, and the way they represent the reasoning connecting evidence to claims. CAE is most commonly encountered in UK nuclear, defense, and infrastructure safety cases, often via Adelard's ASCE (Assurance and Safety Case Environment) tooling.

Understanding CAE is important not because it is conceptually distinct from GSN's underlying triad, but because a practitioner working across industries or reviewing safety cases from different organizational traditions will encounter both notations representing structurally similar arguments in visually different forms, and must be able to translate between them.

**Key Points**

- CAE and GSN both instantiate the same Claim-Argument-Evidence conceptual model; the notations are largely inter-translatable, and the Structured Assurance Case Metamodel (SACM) provides a common underlying metamodel both can map onto.
- CAE places explicit emphasis on the **Argument** as a first-class node in the diagram, whereas GSN represents the equivalent reasoning primarily through the **Strategy** element combined with the SupportedBy relationship.
- CAE is the notation historically associated with Adelard's ASCE tool and is prevalent in UK nuclear and defense safety case practice.
- Both notations require the same underlying discipline: every claim must terminate, through explicit reasoning, in traceable, concrete evidence.

### Core CAE Element Set

| Element | Typical Shape | Function |
| --- | --- | --- |
| **Claim** | Rectangle | A proposition to be established (top-level safety claim or sub-claim) |
| **Argument** | Rounded/oval shape, often annotated with an explicit inference rule | The explicit reasoning connecting one or more sub-claims/evidence to a parent claim |
| **Evidence** | Distinct shape (often a rectangle with a distinguishing marker, e.g., a document icon) | The concrete data item substantiating a claim, directly or via an argument |

Some CAE variants also incorporate explicit **Assumption** nodes and **sub-claim** decomposition markers similar in spirit to GSN's Context/Assumption elements, though the specific graphical conventions vary somewhat by tool/organization compared to the more rigidly standardized GSN Community Standard.

### CAE Argument Structure

The defining structural pattern in CAE is that an **Argument** node is drawn as an explicit, distinct node type sitting between a claim and the sub-claims/evidence supporting it — making the reasoning step itself a first-class, individually labeled element in the diagram, rather than relying primarily on an implicit decomposition strategy attached via a separate relationship type as in GSN.

```mermaid
flowchart TD
    Cl1["Claim: The AMR braking
function is acceptably safe"] --> Arg1["Argument: Decomposition
over identified hazards
(deductive, exhaustive over
STPA hazard list)"]
    Arg1 --> Cl2["Sub-claim: Hazard H1
(late stop) mitigated"]
    Arg1 --> Cl3["Sub-claim: Hazard H2
(unintended motion) mitigated"]
    Cl2 --> Ev1["Evidence: Fault injection
test report TR-014"]
    Cl2 --> Ev2["Evidence: Reliability calc.
meeting SIL 2 PFH target"]
    Cl3 --> Ev3["Evidence: FTA top-event
probability report"]
```

Compare this directly against the equivalent GSN rendering from the Goal Structuring Notation reference: the same claim, decomposition, sub-claims, and evidence appear, but CAE surfaces the reasoning ("decomposition over identified hazards, deductive, exhaustive over STPA hazard list") as an explicit standalone node, whereas GSN attaches the equivalent reasoning to a Strategy node connected via SupportedBy relationships to its children, typically with separate Justification nodes providing the rationale for why that strategy is valid.

### Types of Argument in CAE

CAE places particular emphasis on classifying the **type of inference** an Argument node represents, since different inference types carry different inherent strength and require different forms of scrutiny:

| Argument Type | Description | Example |
| --- | --- | --- |
| **Deterministic/Deductive** | The sub-claims, if true, guarantee the parent claim (formal logical entailment) | A claim proven via exhaustive formal verification of all reachable states |
| **Probabilistic** | The sub-claims support the parent claim to a stated quantitative confidence level | A reliability target met with a stated statistical confidence bound from test data |
| **Qualitative** | The sub-claims support the parent claim via structured but non-quantitative engineering judgment | Expert review confirming a design pattern mitigates a known hazard class |

**[Inference]** This explicit tri-classification is one of CAE's most distinctive practical contributions relative to GSN's Core notation: by requiring the argument's inference type to be stated, CAE pushes reviewers to ask whether the claimed inference type is actually justified by the cited evidence (e.g., is a claim presented as if deductively certain, when the underlying evidence is only probabilistic in nature?) — a mismatch that is a common and serious defect in real safety cases.

### Worked Example: Multi-Type Argument

**Top Claim:** "The redundant sensor subsystem meets its allocated SIL 2 failure probability target."

**Argument (Probabilistic):** "Combined failure probability of the two redundant, diverse sensor channels, computed via the verified independence assumption per Common Cause Failure Analysis, is below the SIL 2 PFH threshold with 95% statistical confidence."

**Evidence:**

- Channel A failure rate data from qualification testing
- Channel B failure rate data from qualification testing (independently sourced/manufactured per diversity requirement)
- Common Cause Failure screening report confirming shared power/environment/maintenance independence assumptions are satisfied

```mermaid
flowchart TD
    Cl["Claim: Sensor subsystem
meets SIL 2 PFH target"] --> Arg["Argument (Probabilistic):
Combined PFH below threshold
at 95% confidence, given
verified channel independence"]
    Arg --> Ev1["Evidence: Channel A
qualification failure data"]
    Arg --> Ev2["Evidence: Channel B
qualification failure data"]
    Arg --> Ev3["Evidence: CCF screening
report confirming independence"]
```

Note that this argument's validity is explicitly conditioned on the CCF screening evidence — if that evidence were absent or weak, the probabilistic argument's core assumption (independence) would be unsubstantiated, and the argument type classification itself would be misleading (presented as probabilistic/quantified, while actually resting on an unverified qualitative assumption).

### CAE vs. GSN: Structural Comparison

| Aspect | GSN | CAE |
| --- | --- | --- |
| Reasoning representation | Strategy node + SupportedBy relationship + optional Justification | Explicit Argument node, often typed (deductive/probabilistic/qualitative) |
| Relationship typing | Two explicit relationship types (SupportedBy, InContextOf) | Typically less rigidly typed relationships; reasoning detail concentrated in the Argument node itself |
| Standardization | Formal Community Standard (GSN Standard, maintained by ACWG/SCSC) | Historically tool/organization-specific (Adelard ASCE conventions); less formally standardized across the industry as a single published standard |
| Modularity support | Extended GSN defines Away Goals/Solutions/Modules explicitly | Modularity supported via tooling (e.g., ASCE) but with less standardized cross-organization notation |
| Primary industry association | Broad adoption: aerospace, automotive, rail, defense | Strong association with UK nuclear and defense safety case practice |
| Interchange | Both map onto Structured Assurance Case Metamodel (SACM) for tool interoperability |  |

**[Unverified]** The degree of formal standardization gap described above reflects the notations' historical development paths (GSN's Community Standard has undergone multiple published revisions via a dedicated working group, while CAE's documented conventions are more closely tied to Adelard's own publications and tooling); practitioners should consult the current published version of each notation's reference documentation rather than assume a fixed, unchanging comparison, since both notations continue to evolve.

### Translating Between CAE and GSN

Because both notations instantiate the same underlying Claim-Argument-Evidence conceptual model (and both can be mapped onto the Structured Assurance Case Metamodel), translation between them generally follows a direct structural correspondence:

| CAE Element | GSN Equivalent |
| --- | --- |
| Claim | Goal |
| Argument (untyped reasoning content) | Strategy |
| Argument's typing rationale (why deductive/probabilistic/qualitative is appropriate) | Justification |
| Evidence | Solution |
| (Implicit scope statements) | Context / Assumption |

This correspondence is why an organization or regulator that primarily reviews GSN-based safety cases can generally still evaluate a CAE-based case (and vice versa) without requiring the submitting organization to fully re-author their argument in the other notation — provided reviewers on both sides understand the mapping and do not mistake a difference in graphical convention for a difference in argument substance.

### Common Pitfalls Specific to CAE Practice

- **Argument-type mismatch** — labeling an argument as deductive when the underlying evidence only supports a probabilistic or qualitative conclusion (as illustrated in the worked example above), overstating the argument's actual rigor.
- **Under-specified argument content** — because CAE concentrates reasoning into a single Argument node rather than GSN's more distributed Strategy/Justification/Context structure, there is a practical risk of that node becoming a terse label ("decomposition argument") without sufficient explanation for an independent reviewer to assess its validity — the notation's flexibility can be misused to compress away necessary detail.
- **Inconsistent evidence granularity** — Evidence nodes referencing an entire test campaign or document set rather than the specific result actually relied upon, reducing auditability in the same way vague Solution nodes undermine GSN arguments.

### Conclusion

CAE notation provides an alternative, historically UK nuclear/defense-associated graphical language for expressing the same underlying Claim-Argument-Evidence structure that GSN also formalizes, distinguished primarily by its treatment of the Argument as an explicit, often typed (deductive/probabilistic/qualitative) node rather than distributing reasoning across GSN's Strategy/Justification/Context elements. Because both notations map onto the same conceptual foundation and increasingly onto a shared metamodel (SACM), a practitioner's core responsibility is the same regardless of notation: ensure every claim is genuinely supported by a reasoning step whose type and strength is honestly represented, terminating in specific, traceable evidence rather than vague or evidence-mismatched assertions.

**Related Topics**

- Goal Structuring Notation (GSN) core element set and relationship typing in depth
- Structured Assurance Case Metamodel (SACM) as a cross-notation interchange standard
- Adelard ASCE tooling and UK nuclear/defense safety case conventions
- Argument-type classification (deductive/probabilistic/qualitative) and its role in independent review
- Common Cause Failure Analysis as a prerequisite for valid probabilistic independence arguments
- Cross-notation safety case review practices for multi-organization certification programs
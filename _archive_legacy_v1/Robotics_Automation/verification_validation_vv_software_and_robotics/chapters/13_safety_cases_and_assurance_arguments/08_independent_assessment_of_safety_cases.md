## Independent Assessment of Safety Cases


### Conceptual Foundation

Independent Assessment of Safety Cases is the practice of subjecting a completed or in-progress safety case to critical review by a party who did not participate in constructing the argument, specifically to challenge whether the argument is genuinely sound rather than merely internally consistent. This activity is the primary external check that closes the loop on every construction-side discipline covered elsewhere in this chapter: it is where Goal Structuring Notation (GSN) and Claims, Arguments, and Evidence (CAE) structures are read critically rather than authored, where Assurance Case Patterns and Anti-Patterns are actively searched for rather than merely avoided during construction, where Confidence and Defeater Analysis is independently re-performed rather than taken on trust, and where Safety Case Maintenance's traceability claims are tested against the actual configuration record.

The core rationale for independence is straightforward but easily undervalued: the people who construct a safety case have, almost unavoidably, some degree of investment in reaching the conclusion that the system is safe — whether through genuine belief, organizational pressure, schedule pressure, or simple familiarity blindness to the argument's own gaps. An assessor who did not participate in construction, and ideally has no organizational stake in the system's approval, is structurally positioned to notice what the authors could not.

**Key Points**

- Independence is a structural property (organizational separation, non-participation in construction) as well as a behavioral one (genuine willingness to challenge and, if warranted, reject the case).
- Independent assessment targets both the argument's logical structure (per GSN/CAE review) and its evidential sufficiency (per Confidence and Defeater Analysis), not merely compliance with a documentation checklist.
- The role is formalized under various titles across industries — Independent Safety Assessor (ISA) in UK/European rail and defense practice, Designated Engineering Representative (DER) in FAA aerospace certification, notified bodies under EU medical device and machinery regulation — with the specific authority and process varying by domain and jurisdiction.
- Independent assessment is not a single end-of-project gate but is typically integrated at multiple lifecycle points, consistent with the Safety Case Maintenance discipline of treating the case as a living artifact.

### Dimensions of Independence

Independence is not binary; safety engineering practice generally recognizes multiple, partially separable dimensions:

| Dimension | Description | Why It Matters |
| --- | --- | --- |
| **Organizational Independence** | The assessor reports through a different management chain than the case authors, ideally with authority to escalate concerns without fear of professional/financial retaliation | Reduces pressure to approve a case to meet schedule or budget targets set by the same management the authors answer to |
| **Technical/Financial Independence** | The assessor's compensation or organizational success is not contingent on the case being approved | Prevents an implicit incentive to find the case acceptable |
| **Cognitive Independence** | The assessor did not participate in constructing the argument and has not been primed by extended immersion in the authors' framing of the problem | Counteracts the anchoring/familiarity effect where authors stop seeing gaps they have read past many times |
| **Domain Independence** (partial) | Sometimes an assessor's independence extends to also being outside the specific sub-discipline (e.g., a general safety engineer reviewing a specialized perception-system claim) | Trades some domain-specific insight for freedom from that sub-discipline's shared assumptions and blind spots |

**[Inference]** Full independence across every dimension simultaneously is rarely fully achievable in practice — an assessor with genuine domain expertise sufficient to catch subtle technical defects has often worked within the same professional community as the authors and may share some of that community's unstated assumptions; this is a recognized tension in independent assessment practice rather than a solved problem, which is part of why multiple, partially overlapping assessment mechanisms (internal ISA review, external regulator/notified-body review, and sometimes third-party audit) are frequently layered rather than relied upon singly.

### What an Independent Assessor Reviews

An independent assessment is not a proofreading pass; it is a structured critical examination targeting specific classes of defect, many of which correspond directly to concepts introduced earlier in this chapter:

```mermaid
flowchart TD
    IA[Independent Assessment] --> Struct["Argument Structure Review
(GSN/CAE validity per element type)"]
    IA --> Anti["Anti-Pattern Screening
(evidence dumping, circular support,
assumed independence, stale context)"]
    IA --> Conf["Confidence Re-Assessment
(defeater elicitation, evidential weight)"]
    IA --> Trace["Traceability Audit
(hazard log to goals to evidence)"]
    IA --> Scope["Context/Scope Verification
(does stated context match
current system baseline?)"]
    Struct --> Findings[Findings Report]
    Anti --> Findings
    Conf --> Findings
    Trace --> Findings
    Scope --> Findings
```

**Argument Structure Review** — checking that each Strategy or Argument node's decomposition is logically sound: does the cited reasoning actually justify the sub-claims it produces, and do the sub-claims, if true, actually entail the parent claim (directly applying the Natural Language Deductivism standard from Assurance 2.0)?

**Anti-Pattern Screening** — applying the structured checklist introduced under Assurance Case Patterns and Anti-Patterns: checking every SIL/ASIL decomposition for cited Common Cause Failure screening evidence rather than asserted independence; checking for goals with many undifferentiated evidence children and no connecting Strategy; tracing branches for circular support; and specifically looking for a suspiciously complete, gap-free argument as a confirmation-bias signal.

**Confidence Re-Assessment** — rather than accepting the authors' own confidence characterization, an assessor ideally re-performs (or spot-checks) the defeater elicitation exercise, asking whether additional rebutting, undercutting, or undermining defeaters exist that the authors did not identify or adequately address.

**Traceability Audit** — confirming that every safety case goal traces back to a documented hazard (from STPA or FTA output) and forward to specific, uniquely identifiable evidence, per the traceability discipline discussed under Safety Requirements Allocation and Safety Integrity Levels and Safety Case Maintenance Across the Lifecycle.

**Context/Scope Verification** — specifically checking, per the Stale Context anti-pattern, whether the case's stated Context and Assumption nodes match the system's actual current configuration baseline, not an earlier one.

### The Independent Assessment Process

```mermaid
flowchart TD
    Sub[Safety Case Submitted
for Independent Assessment] --> Scope[Define Assessment Scope
and Assessor Independence Basis]
    Scope --> Rev[Conduct Structured Review
against defined criteria]
    Rev --> Find{Findings
Severity}
    Find -->|Minor| Doc[Document, track,
no gate block]
    Find -->|Major| Block[Block approval pending
resolution]
    Doc --> Rep[Assessment Report
with disposition of
each finding]
    Block --> Resp[Case Authors Respond:
mitigate, rebut with evidence,
or revise scope/claim]
    Resp --> Rev
    Rep --> Approve[Independent
Approval/Endorsement]
```

A critical structural feature is that findings are not simply advisory suggestions the assessor hopes are addressed — major findings typically function as a **gate**: the case cannot proceed to the certification or entry-into-service decision it supports until the finding is resolved, either through additional evidence, argument revision, or an explicit, accepted residual-risk disposition (directly paralleling the defeater-disposition options from Confidence and Defeater Analysis in Assurance Cases).

### Common Independent Assessment Findings

Drawing directly on the anti-pattern catalog, recurring finding categories include:

| Finding Category | Typical Manifestation |
| --- | --- |
| **Unjustified independence assumption** | SIL/ASIL decomposition presented without cited Common Cause Failure screening evidence |
| **Evidence-claim mismatch** | Cited evidence supports a narrower or different claim than the one it is attached to |
| **Traceability gap** | A goal or evidence item that cannot be traced back to a specific hazard analysis output or forward to a specific document |
| **Argument-type overstatement** | A claim phrased in absolute/deterministic terms supported only by probabilistic evidence |
| **Stale context** | Context/Assumption nodes referencing a system baseline that predates recent modification records |
| **Insufficient defeater elicitation** | No documented evidence that a systematic search for counter-arguments or counter-evidence was performed |
| **Missing residual risk statement** | An argument presented as though fully closed, with no disclosed limitation, for a system of a complexity where some residual risk would ordinarily be expected |

### Regulatory and Domain-Specific Formalizations

| Domain / Jurisdiction | Formal Role | General Characteristics |
| --- | --- | --- |
| UK/European Rail, Defense, Nuclear | Independent Safety Assessor (ISA) / Independent Competent Person | Often mandated by standard (e.g., EN 50126/50128/50129 in rail); degree of independence tied to system safety integrity level |
| US Aerospace (FAA) | Designated Engineering Representative (DER) / Organization Designation Authorization (ODA) | Individuals or organizational units authorized by the regulator to perform certain certification-finding functions on the regulator's behalf, under regulator oversight |
| EU Medical Devices / Machinery | Notified Body | Third-party conformity assessment organization, accredited by an EU member state, independent of the manufacturer |
| US Nuclear (NRC) | NRC Staff Review / Independent Peer Review | Regulator-conducted review, sometimes supplemented by contracted independent technical review |

**[Unverified]** These characterizations describe general regulatory structures; the precise scope of authority, required independence criteria, and current procedural requirements for each role vary by specific standard, regulation, and jurisdiction, and are subject to revision — a practitioner operating under a specific regulatory regime should confirm current requirements against the applicable current standard or regulatory guidance rather than relying on a general domain-comparison table.

### Independent Assessment and the Assurance 2.0 Confidence Perspectives

The four confidence perspectives introduced under Assurance 2.0 and Evidence-Centered Approaches map directly onto independent assessment activity: an assessor applying **logical soundness** review is checking deductive validity of inference steps; applying **probabilistic assessment** review is checking whether cited evidence's confirmatory weight actually meets the threshold the claim requires; applying **dialectical examination** review is independently re-performing or auditing the defeater elicitation exercise; and requiring an explicit **residual risk** statement is checking that the case has not silently omitted acknowledgment of what remains unaddressed. Independent assessment can therefore be understood as the institutionalized, external application of exactly the confidence-and-defeater discipline a well-constructed case should already have applied to itself internally — providing an external check on whether that internal discipline was, in fact, rigorously carried out.

### Limitations and Risks of Independent Assessment

- **Assessor capture** — over a long program, an assessor who reviews the same team's work repeatedly may gradually lose cognitive independence through familiarity, even without any formal organizational conflict of interest.
- **Scope-limited review** — an assessor's review is only as good as its defined scope; a review scoped narrowly to "check GSN structural validity" will not catch a defect that requires independently re-examining the underlying hazard analysis's completeness.
- **Resource and schedule pressure on the assessment itself** — an under-resourced or rushed independent assessment can produce a false sense of assurance identical in effect to no independent assessment at all, since a superficial review that finds nothing is often indistinguishable, from the outside, from a rigorous review that genuinely found nothing.
- **Over-reliance on a single assessment event** — treating independent assessment as a one-time certification gate rather than integrating it across the lifecycle (consistent with Safety Case Maintenance Across the Lifecycle) leaves subsequent changes and operational incidents without the same external scrutiny the original case received.

### Conclusion

Independent Assessment of Safety Cases provides the external, structurally and cognitively independent check that a safety argument is genuinely sound rather than merely internally well-formed — applying anti-pattern screening, traceability auditing, context/scope verification, and an independent re-performance of confidence and defeater analysis against a case constructed by a party with an inherent stake in its approval. Formalized across domains under titles such as Independent Safety Assessor, Designated Engineering Representative, and Notified Body, the practice is most effective when genuinely independent across organizational, financial, and cognitive dimensions, adequately resourced, and integrated repeatedly across the system lifecycle rather than treated as a single terminal certification gate — since a safety case's soundness, like its currency, is not a property established once and permanently retained.

**Related Topics**

- Assurance Case Patterns and Anti-Patterns as the structured basis for independent review checklists
- Confidence and Defeater Analysis in Assurance Cases and its independent re-performance during assessment
- Assurance 2.0's four confidence perspectives as an institutionalized independent-review framework
- Safety Case Maintenance Across the Lifecycle and multi-point assessment integration
- Regulatory certification pathways (FAA DER/ODA, EU Notified Bodies, rail ISA regimes) in depth
- Organizational conflict-of-interest management in safety-critical certification programs
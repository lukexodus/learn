## Technology Investment Evaluation Using the Six Questions

### Overview

Eliyahu Goldratt introduced a structured six-question framework for evaluating new technology, first woven into the narrative of his 1990s novel Necessary but Not Sufficient, co-written with Eli Schragenheim and Carol Ptak. Goldratt's novel presented four "new technology" questions to which he later added two more, and these six questions apply equally well to a new product, a new service, or the repurposing of an existing product for an original purpose. The framework directly addresses a documented failure pattern in technology adoption: acquiring a capability without changing the operating rules that the old limitation had forced into place, which yields little benefit despite significant investment. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)[ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

### Key Points

- The framework's origin story is instructive: the novel used the case of ERP software adoption around the Y2K period, where the twin virtues ERP salespeople were selling — risk mitigation and enterprise-wide process automation — may have been necessary for the desired outcome but were by no means sufficient, because the gap lay in what you did with the new technology once you had it. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)
- Merely automating the practices of the past would yield little for the cost and effort required for implementation — this is the central failure mode the Six Questions are designed to prevent. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)
- The framework has since been extended by TOC practitioners (notably Eli Schragenheim) beyond pure technology evaluation to project and feature selection more broadly: Goldratt's Six Questions, originally for assessing the value of new technologies, are used for choosing the right project and for focusing on maximizing user value, and for identifying the amount and cost of resources required to fulfill large project portfolios.

### The Six Questions

1. What is the power of the new technology? What are the boundaries where it will and will not work?
2. What current limitation or barrier does the new technology eliminate or vastly reduce?
3. What policies, norms or behaviour patterns do we use today to bypass the limitation?
4. What policies, norms and behaviour patterns should we use once the new technology is in place?
5. Given the above, what changes and additions to the new technology should we introduce?
6. How do we integrate the new technology with the overall strategy? [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

A shorter, earlier four-question version is also referenced in Goldratt's other lectures, asking essentially the same first four questions before the two later additions (questions 5 and 6) were incorporated — reflecting the framework's iterative development across his written and spoken work.

### Why the Sequencing Matters

The questions are ordered deliberately, and skipping ahead undermines the framework's value:

- **Questions 1–2 establish objective capability**: what the technology can actually do, and which specific limitation it removes — not a generic capability description, but the limitation it directly diminishes.
- **Question 3 surfaces hidden legacy rules**: every organization has accumulated policies, workarounds, and behavior patterns specifically built to cope with the old limitation. These rules are often invisible to the people who follow them daily, since they have become "just how we do things."
- **Question 4 is the pivot point**: it forces an explicit redesign of policy and behavior now that the limitation no longer applies — this is where most failed technology investments actually fail, because organizations frequently retain question-3 workarounds (the old coping rules) even after acquiring technology that answers question 2, producing the "automating the past" failure pattern the novel warned against.
- **Questions 5–6 close the loop**: once new working policies are envisioned, they may reveal that the technology itself needs further customization (question 5), and the whole change must be explicitly tied to competitive strategy (question 6) rather than treated as a standalone IT project.

### Diagram: The Six Questions as a Sequential Diagnostic

```mermaid
flowchart TD
    Q1[Q1: What is the power of the technology and its boundaries?] --> Q2[Q2: What limitation does it eliminate or vastly reduce?]
    Q2 --> Q3[Q3: What policies/behaviors do we use TODAY to bypass that limitation?]
    Q3 --> Q4[Q4: What policies/behaviors SHOULD we use once the limitation is gone?]
    Q4 -->|reveals gaps in the tech itself| Q5[Q5: What changes/additions to the technology follow from this?]
    Q5 --> Q6[Q6: How does this integrate with overall strategy?]
    Q6 -.->|feedback: strategic fit may reshape| Q1

    classDef pivot fill:#f96,stroke:#333,stroke-width:2px;
    class Q4 pivot;
```

### Worked Example: Applying the Six Questions to a Capital-Projects Resourcing System

A documented case involves a mining company evaluating a new resourcing-and-workforce-management system to replace spreadsheet-based tracking of contractor labor across many simultaneous capital projects.

**The prior state (context for Question 3):** planners passed spreadsheets from project to project with inevitable cross-casting and summing errors; vendor resource plans, negotiated rates, and penalty rates were tracked in separate tabs; spreadsheets were emailed back and forth between the client and vendors; and project administrators manually vetted worker qualifications by contacting training organizations directly, an especially onerous task for anyone new to the site. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

**Question 1 applied — power and boundaries of the new technology.** The evaluation produced an extensive capability checklist rather than a vague aspiration, including that the system should forecast resource requirements at increasing resolution as projects approach, develop finite-schedule-based resource requirements, provide accurate contractor cost estimates by craft/shift/penalty rate, assign qualified contractor candidates to open positions, track each candidate's mobilization stage, flag time-based qualification constraints in advance, and continuously monitor daily project load by craft against capacity. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

**Question 2 applied — the limitation removed.** The core limitation being eliminated was the inability to reconcile labor-hour claims, qualification status, and project cost data in real time across a fragmented paper-and-spreadsheet system, which previously meant it was in any practical way impossible to multiply all the hours by the correct rate for a given person, add overtime at penalty rates, and confidently produce a true reflection of the amount owing. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

**Question 3 applied — the coping policy this technology must displace.** A specific workaround illustrates why Question 3 matters: because each project ran its own budget and required its own supervisor signature to validate that a contractor worked part of their day on a second work front, it was not unknown for the more resourceful contractors to obtain two signatures — one from each supervisor — and claim two full shifts of pay for a single day's work. This is precisely the kind of entrenched behavioral workaround that Question 4 must explicitly replace, rather than simply digitizing the old dual-signature process inside the new system. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

This example illustrates the risk the framework guards against directly: without deliberately asking Question 4 (what policy should replace the dual-signature practice once real-time attendance and cross-project tracking exist), an organization could implement sophisticated new software while still running the old, exploitable manual authorization process alongside it — precisely the "necessary but not sufficient" failure pattern.

### Extension: The FOCUS Cycle as a Companion to the Six Questions

TOC-derived healthcare and technology-evaluation practice has paired the Six Questions with a five-step improvement cycle (a direct restatement of the Five Focusing Steps under the label "FOCUS") for ongoing application once a technology or process constraint has been identified: Find the constraint, Optimise for it, Collaborate around it, Uplift it, and Start Again once the constraint moves. The relationship between the two frameworks is complementary rather than overlapping: the Six Questions evaluate whether and how to adopt a *specific candidate technology*, while FOCUS is the ongoing operating discipline for managing whatever constraint currently governs system throughput, technology-related or otherwise. [ensembleconsultinggroup](https://ensembleconsultinggroup.com/how-to-judge-technology-with-six-questions/)

### Applying the Framework to Software/IT Investment Decisions Generally

| Question | Typical Software/IT Evaluation Content |
| --- | --- |
| 1. Power and boundaries | What can this platform/tool actually do, and where does it stop working (data volume limits, integration limits, scaling limits)? |
| 2. Limitation removed | What specific bottleneck (manual reconciliation, lack of real-time visibility, a slow approval chain) does it directly eliminate? |
| 3. Current coping policy | What manual workaround, shadow spreadsheet, or informal approval process exists today specifically because this limitation has always been present? |
| 4. New required policy | What must formally change in role responsibilities, approval authority, or process sequencing once the limitation is gone? |
| 5. Technology gaps revealed | Does the envisioned new-policy state reveal a missing feature or required customization not in the original technology evaluation? |
| 6. Strategic integration | Does this investment support a defined competitive edge, or is it being pursued as a generic modernization exercise disconnected from strategy? |

### Common Pitfalls

- **Stopping at Question 2**: Evaluating a technology purchase purely on capability and limitation-removal, without proceeding to Questions 3–4, leaves the old coping policies in place and risks the "automating the past" failure mode the framework was specifically designed to prevent.
- **Treating Question 3 as obvious**: Legacy workarounds are frequently so normalized that staff do not report them as workarounds at all (as with the dual-signature example above); Question 3 requires deliberate investigative effort (direct observation of actual practice, not policy documents) rather than a checklist review of formally documented procedures.
- **Skipping Question 6 for tactical purchases**: Smaller technology decisions are sometimes exempted from strategic-fit scrutiny on the assumption that only large transformation projects warrant it; this risks an accumulation of disconnected point-solution investments that individually seem justified but collectively fail to reinforce a coherent competitive position.
- **Treating the Six Questions as a one-time gate rather than a recurring discipline**: As the technology landscape or organizational strategy changes, previously "settled" answers (especially to Questions 4 and 6) may need re-examination, particularly if a subsequent technology or constraint shift changes what the ideal current policy should be.

**Related Topics**

- Constraint identification in development pipelines
- Combining TOC with iterative development practices
- Applying Critical Chain to software project timelines
- The FOCUS cycle as an operational restatement of the Five Focusing Steps
- Policy constraints versus physical constraints in Goldratt's later writings
- Multi-project resource contention and technology portfolio prioritization
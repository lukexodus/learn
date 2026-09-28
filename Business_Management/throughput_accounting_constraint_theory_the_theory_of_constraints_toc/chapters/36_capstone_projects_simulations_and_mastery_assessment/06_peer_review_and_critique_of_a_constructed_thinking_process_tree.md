## Peer Review and Critique of a Constructed Thinking Process Tree


### Purpose and Scope

This capstone activity requires learners to critically evaluate a completed Thinking Process tree — a Current Reality Tree, Evaporating Cloud, Future Reality Tree, Negative Branch Reservation, or Prerequisite Tree — constructed by a peer, applying the formal logical-validity checks (the Categories of Legitimate Reservation) that TOC's Thinking Processes use to test whether a tree's cause-and-effect logic is actually sound, rather than merely plausible-sounding.

**Key Points**

- Peer review of a Thinking Process tree is not a subjective critique of writing style; it is a structured application of specific logical tests designed to catch cause-and-effect reasoning errors before a tree is used to justify a real organizational decision.
- The review process itself models the kind of rigorous verification Goldratt's later philosophical work argues intuition must undergo — converting an intuitively plausible-seeming tree into logic that has been explicitly challenged and either survives or is revised.

### The Categories of Legitimate Reservation

```mermaid
flowchart TD
    A[Clarity - is each entity and arrow understandable] --> B[Entity Existence - does the stated cause or effect genuinely exist as described]
    B --> C[Causality Existence - does the claimed cause actually produce the claimed effect]
    C --> D[Cause Insufficiency - are there other necessary causes missing from the diagram]
    D --> E[Additional Cause - could a different, unstated cause explain the effect instead]
    E --> F[Cause-Effect Reversal - has cause and effect been mistakenly swapped]
    F --> G[Predicted Effect Existence - does the logic predict another effect not yet stated, which can be checked against reality]
    G --> H[Tautology - is the cause simply a restatement of the effect, offering no real explanatory power]
```

| Category | Reviewer's Diagnostic Question |
| --- | --- |
| Clarity | Can I understand exactly what this entity or arrow means without needing the author to explain it further? |
| Entity Existence | Does this stated cause or effect genuinely exist in reality as described, or is it vague, exaggerated, or unverifiable? |
| Causality Existence | Does the claimed cause actually and logically produce the claimed effect, or is the connection asserted without real justification? |
| Cause Insufficiency | Is the stated cause alone actually sufficient to produce the effect, or are other necessary contributing causes missing from the diagram? |
| Additional Cause | Could an entirely different, unstated cause explain the observed effect just as well or better? |
| Cause-Effect Reversal | Has the diagram mistakenly reversed cause and effect — treating the effect as if it were the cause of the stated cause? |
| Predicted Effect Existence | If this cause-and-effect logic is correct, does it predict some additional, currently unstated effect that should also be observable in reality — and can that prediction be checked? |
| Tautology | Is the stated cause merely a restatement of the effect in different words, providing no genuine explanatory content? |

**Key Points**

- These categories function as a checklist a reviewer applies to every individual cause-and-effect arrow in the tree, not merely to the tree's overall conclusion — a tree can fail the review at a single weak link even if its overall structure and final conclusion seem reasonable.
- The Predicted Effect Existence check is particularly valuable in peer review because it converts the tree from a purely internally-consistent argument into one that makes a testable claim about the real world, giving the reviewer a concrete way to challenge the tree using external evidence rather than logic alone.

### Reviewing a Current Reality Tree (CRT)

| Review Focus | What to Check |
| --- | --- |
| Undesirable Effects (UDEs) at the top of the tree | Are these genuinely undesirable, observed effects (not root causes mislabeled as symptoms), and are they specific enough to be verified against reality? |
| Causal chains connecting UDEs to root causes | Apply Causality Existence and Cause Insufficiency at each link — does each arrow represent a real, sufficient causal relationship, or an assumed one? |
| Convergence toward a small number of root causes | Consistent with the inherent-simplicity principle — does the tree genuinely trace multiple UDEs back to a small number of shared root causes, or does it artificially force convergence that isn't logically supported? |
| Core problem identification | Is the identified core problem the entity from which the largest number of UDEs can be logically traced, or has a different, more superficial entity been selected instead? |

**Key Points**

- A common peer-review finding in CRTs is Cause Insufficiency — a single stated cause presented as fully explaining an effect that, on inspection, clearly requires an additional contributing factor the tree's author omitted.
- Reviewers should specifically probe for Tautology in root-cause statements, since restating a symptom in more abstract language (e.g., "poor communication" as the stated cause of "missed deadlines," without further specifying what concretely constitutes the poor communication) is a common way trees appear to explain something while adding no real diagnostic content.

### Reviewing an Evaporating Cloud

| Review Focus | What to Check |
| --- | --- |
| The common objective | Does it genuinely represent a goal both conflicting requirements ultimately serve, or is it too vague to meaningfully connect to both sides? |
| The two requirements and their prerequisites | Are the stated prerequisites genuinely necessary for their respective requirements (Causality Existence), or only loosely associated? |
| The underlying conflict | Is the conflict between the two prerequisites genuine and necessary, or is it an assumed, avoidable conflict that a more careful analysis would dissolve without needing the cloud at all? |
| The challenged assumption | Is the assumption identified as the point of challenge actually the weakest, most challengeable link in the cloud, or has a stronger, more defensible assumption been left unchallenged instead? |

**Key Points**

- A frequent peer-review critique of Evaporating Clouds is that the author has selected an assumption to challenge because it is convenient for their preferred solution, rather than because it is genuinely the least defensible assumption in the diagram — reviewers should explicitly ask whether a different assumption might be more vulnerable to challenge.

### Reviewing a Future Reality Tree (FRT)

**Key Points**

- Apply Predicted Effect Existence rigorously here: for each injection (proposed change) in the FRT, does the diagram trace forward to genuinely testable, observable effects, or does it stop at vague, aspirational outcomes that cannot be checked against reality once implemented?
- Explicitly check for missing Negative Branches — an FRT reviewed in isolation from a corresponding Negative Branch Reservation risks presenting only the intended positive effects of an injection while omitting plausible negative side effects a careful reviewer can identify.

### Reviewing a Prerequisite Tree (PRT)

| Review Focus | What to Check |
| --- | --- |
| Identified obstacles | Are the obstacles specific and genuine, or are they vague restatements of "difficulty" without concrete diagnostic content? |
| Intermediate objectives (IOs) | Does each IO genuinely overcome its corresponding obstacle (Causality Existence), and is the IO itself achievable given the stated starting conditions? |
| Sequencing logic | Does the ordering of IOs reflect genuine logical or resource dependencies, or has an arbitrary or convenient order been imposed without justification? |

### Structuring a Peer Review Session

**Key Points**

- Begin the review with Clarity checks across the entire tree before attempting any deeper logical critique, since ambiguous entities make every subsequent category of reservation difficult to apply consistently.
- Review one causal arrow or one cloud element at a time, explicitly naming which Category of Legitimate Reservation is being applied, rather than offering general impressions — this discipline is what distinguishes a Thinking Process peer review from an ordinary editorial critique.
- Document each identified weakness with the specific category it falls under and a concrete suggested revision, providing the tree's author with actionable, categorized feedback rather than an unstructured list of concerns.
- Where a reviewer identifies a genuine Additional Cause or Cause-Effect Reversal, require the tree's author to explicitly address or incorporate the finding before the tree is considered validated, rather than treating the finding as optional commentary.

### Illustrative Review Findings Table

| Tree Element Reviewed | Category of Legitimate Reservation Applied | Finding | Suggested Revision |
| --- | --- | --- | --- |
| "Low morale causes high turnover" | Tautology / Cause Insufficiency | "Low morale" is vague and may itself require further causal explanation; turnover likely also depends on external job-market conditions not captured | Specify concrete, observable indicators of low morale; add external labor-market conditions as a contributing cause |
| "Reducing batch size increases setup frequency, which decreases constraint output" | Causality Existence | The claimed causal link is plausible but doesn't specify whether this applies at the constraint specifically or system-wide | Clarify whether this causal chain applies only at the constraint resource, consistent with batch-sizing economics covered elsewhere in this curriculum |
| Common objective in an Evaporating Cloud stated as "organizational success" | Clarity | Too abstract to meaningfully test either requirement against | Narrow to a specific, measurable objective tied to the actual conflict at hand |

### Conclusion

Peer review of a constructed Thinking Process tree is a structured application of the Categories of Legitimate Reservation — Clarity, Entity Existence, Causality Existence, Cause Insufficiency, Additional Cause, Cause-Effect Reversal, Predicted Effect Existence, and Tautology — applied systematically to each causal link or cloud element rather than as a general subjective critique, converting an intuitively plausible tree into logic that has been explicitly tested and either survives rigorous challenge or is revised, directly embodying the disciplined conversion of intuition into verified logic that TOC's Thinking Processes are designed to achieve.

**Related Topics**

- The Thinking Processes: Current Reality Tree, Evaporating Cloud, Future Reality Tree, Negative Branch Reservation, Prerequisite Tree
- The Choice and Goldratt's later philosophical reflections (intuition and logical verification)
- H. William Dettmer and the Logical Thinking Process
- Building a complete Strategy and Tactics Tree for a business
- Underestimating organizational resistance to change
## Building a Current Reality Tree


### Conceptual Foundation

A Current Reality Tree (CRT) is a structured cause-and-effect logic diagram within the Theory of Constraints (TOC) Thinking Processes that traces a set of observed Undesirable Effects (UDEs) backward through chains of intermediate causes to identify the core problem — the underlying root cause (or small number of root causes) generating most or all of the observed symptoms. The CRT is the primary tool for answering the first of the three fundamental Thinking Processes questions: **what to change?** Building a CRT is a rigorous, iterative process of hypothesizing causal relationships, testing them against formal logical validity criteria, and progressively working backward from surface-level symptoms toward the deeper systemic cause driving them.

### Structural Logic of a Current Reality Tree

A CRT is read from bottom to top: root causes and underlying conditions sit at the bottom of the diagram, connected upward through intermediate cause-and-effect entities, culminating in the observed UDEs at the top. Each connection represents a specific causal claim, typically expressed in an "if...then..." logical structure.

```mermaid
flowchart BT
    Root["Core Problem:
e.g., Chronic Understaffing
of Skilled Technicians"]
    Root --> C1["Intermediate Cause:
Existing Technicians
Routinely Work Overtime"]
    Root --> C2["Intermediate Cause:
Training of New Staff
Is Rushed or Skipped"]
    C1 --> C3["Intermediate Cause:
Technician Fatigue
Increases Error Rate"]
    C2 --> C4["Intermediate Cause:
New Staff Make More
Mistakes Early On"]
    C3 --> UDE1["UDE: Rising Quality
Defect Rate"]
    C4 --> UDE1
    C1 --> UDE2["UDE: High Technician
Turnover"]
    C3 --> UDE3["UDE: Increased
Customer Complaints"]
```

**Key Points**

- Each arrow in the diagram represents a specific, testable causal claim — "if [cause] exists, then [effect] results" — rather than a vague or associative connection; this "if-then" logical structure is central to how CRT entities are validated.
- A single cause can contribute to multiple effects (as shown with the core problem feeding multiple intermediate causes, and intermediate causes feeding multiple UDEs), and a single effect can have multiple contributing causes converging on it — the diagram's branching structure reflects the actual complexity of causal relationships within the system being analyzed, rather than forcing a single linear chain.
- The diagram's ultimate goal is convergence: demonstrating that a relatively small number of root-level causes, traced through the branching logical structure, sufficiently explain the larger number of UDEs collected at the outset.

### Step-by-Step Construction Process

1. **Start with the collected list of UDEs**: Begin with the specific, well-formed, verifiable Undesirable Effects gathered from stakeholders, data, and direct observation, positioned at the top of the eventual tree structure.
2. **Identify immediate, direct causes for each UDE**: For each UDE, ask "what directly causes this effect?" and articulate the immediate cause as a specific, testable statement, distinct from the UDE itself.
3. **Continue tracing backward iteratively**: For each identified cause, repeat the process — ask what causes *this* cause, continuing to trace the chain of causation backward through successive layers of intermediate causes.
4. **Look for convergence points**: As the tracing process continues, watch for causes that appear as contributing factors to multiple different branches of the tree — these convergence points are candidates for deeper, more fundamental causes shared across multiple UDE chains.
5. **Test each causal link using the Categories of Legitimate Reservation**: Before accepting a proposed cause-and-effect relationship as valid within the tree, subject it to formal logical scrutiny (clarity, entity existence, causality existence, cause sufficiency, additional cause, cause-effect reversal, predicted effect existence, tautology) to ensure the claimed relationship is logically sound rather than merely plausible-sounding.
6. **Continue tracing until reaching a stable root cause**: The backward-tracing process continues until arriving at a cause (or small number of causes) that is not itself clearly caused by something further back within the scope of the analysis, and that, when traced forward through the tree, accounts for a substantial proportion of the originally collected UDEs.
7. **Validate the complete tree**: Review the full diagram for logical consistency, ensuring every connection remains defensible under scrutiny and that the tree, read as a whole, presents a coherent and verifiable causal narrative from root cause to observed symptoms.

### The Categories of Legitimate Reservation as Validity Checks

**Key Points**

- **Clarity**: The cause-and-effect statement must be clearly and unambiguously worded, avoiding vague language that could be interpreted multiple ways.
- **Entity Existence**: Both the cause and the effect described must actually exist as genuine, verifiable conditions — not hypothetical or assumed states.
- **Causality Existence**: A genuine causal relationship must actually exist between the stated cause and effect, not merely a coincidental or correlational association.
- **Cause Sufficiency**: The stated cause must be sufficient, on its own, to produce the stated effect — if the effect actually requires the stated cause plus some additional unstated factor, the causal claim as written is incomplete.
- **Additional Cause**: Consideration of whether an independent, additional cause (separate from the one already identified) might also be producing the same effect, which would need to be captured as a separate branch in the tree.
- **Cause-Effect Reversal**: A check on whether the claimed direction of causality might actually be backward — whether what has been labeled the "effect" might actually be causing what has been labeled the "cause."
- **Predicted Effect Existence**: If the stated cause is true, are there other predictable effects (beyond the one explicitly being traced) that should also be observable in reality? If such predicted effects are not actually present, this raises doubt about the validity of the causal claim.
- **Tautology**: A check against circular reasoning, where the stated "cause" is essentially just a restatement of the "effect" in different words, rather than a genuinely distinct causal factor.
- [Inference] These eight categories are commonly presented as a checklist practitioners apply to each causal connection during CRT construction and review, though the degree of formal rigor applied in practice varies — some organizations apply the categories systematically to every connection, while others use them more as general critical-thinking prompts during construction and peer review.

### Example: Applying the Backward-Tracing Process

**Example**

Starting UDE: "Customer complaints about late deliveries have increased 45% over the past two quarters."

Tracing backward: "If [orders are frequently shipped later than their committed due date], then [customer complaints about late deliveries increase]." This immediate cause becomes the next entity to investigate.

Continuing backward: "If [production scheduling does not account for actual machine changeover time between product variants], then [orders frequently ship later than committed]."

Continuing further: "If [the scheduling team lacks visibility into real-time constraint resource status], then [production scheduling cannot account for actual changeover time accurately]."

At each step, the causal claim is tested against the Categories of Legitimate Reservation — for instance, checking Cause Sufficiency by asking whether lack of scheduling visibility alone is sufficient to produce inaccurate changeover accounting, or whether an additional cause (such as inconsistent changeover time data itself) might also be required. [Inference] This iterative backward-tracing and validation process, continued across all collected UDEs, is intended to eventually reveal whether multiple UDEs converge on a shared root cause (in this illustrative case, potentially inadequate real-time visibility into constraint status) or whether the organization's problems actually stem from several distinct, unrelated core issues.

### Distinguishing a True Core Problem From a Partial Explanation

**Key Points**

- A genuine core problem, when traced forward through the completed tree, should account for a substantial majority of the originally collected UDEs through valid, individually-tested causal connections — not merely appear plausible as an explanation for one or two symptoms in isolation.
- [Inference] If backward tracing from the collected UDEs converges on multiple, apparently unrelated core causes rather than a single dominant one, this may indicate the organization genuinely has more than one significant systemic problem operating simultaneously, rather than necessarily indicating a flaw in the tree-building process — the Thinking Processes methodology does not guarantee that every organizational problem set reduces to a single core cause, though convergence toward a smaller number of root causes is the general goal.
- Reviewers external to the original tree-building team are often valuable at this stage, since [Inference] individuals close to the original UDE collection or with an existing hypothesis about the cause may be more prone to accepting causal claims that confirm their prior expectations without subjecting them to the same rigorous scrutiny an independent reviewer might apply.

### Common Pitfalls

- **Accepting causal claims based on plausibility alone, without applying the Categories of Legitimate Reservation rigorously**: A causal link that sounds reasonable in isolation may not withstand scrutiny under cause-sufficiency or additional-cause testing, and skipping this validation step can allow flawed logic to persist undetected within the tree.
- **Stopping the backward-tracing process too early**: Halting at an intermediate cause that is itself clearly still caused by something further back, without continuing the trace, risks identifying a symptom-level factor as if it were the genuine root cause.
- **Forcing convergence onto a single root cause when the evidence does not support it**: Artificially connecting UDEs to a predetermined core problem, rather than allowing the causal logic to genuinely determine where convergence does or does not occur, undermines the rigor the methodology is designed to provide.
- **Building the tree in isolation without stakeholder or independent review**: Since confirmation bias can affect causal-link acceptance, particularly among those who began the process with an existing hypothesis, foregoing external review of the completed (or in-progress) tree reduces the likelihood that flawed causal claims will be caught before the analysis proceeds to solution development.
- **Treating the CRT as complete once a plausible root cause is identified, without validating that it explains the majority of collected UDEs**: A root cause that only accounts for one or two of many collected UDEs may represent a genuine but partial finding rather than the dominant systemic issue the analysis was seeking to identify.

**Next Steps**

- Undesirable Effects and Their Symptoms as the raw input for CRT construction
- Categories of Legitimate Reservation as the detailed logical validity framework
- Evaporating Cloud and structured conflict resolution technique for addressing the identified core problem
- Purpose and Scope of the Thinking Processes Toolkit
- Future Reality Tree and solution validation using the same cause-and-effect logical structure
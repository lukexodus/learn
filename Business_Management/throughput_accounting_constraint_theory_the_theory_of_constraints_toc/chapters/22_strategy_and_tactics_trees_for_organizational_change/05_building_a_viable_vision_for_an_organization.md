## Building a Viable Vision for an Organization


### Definition and Origin

**Viable Vision** is Eliyahu Goldratt's formulation of a large-scale, long-horizon organizational strategy built on the premise that an organization can, within a bounded number of years, transform itself so that **net profit exceeds current total revenue**. The Strategy and Tactics (S&T) Tree is the primary structural vehicle through which a Viable Vision is decomposed and deployed across an organization — Viable Vision defines the *content and ambition level* of the top layers of the tree, while the S&T Tree provides the *mechanism* for translating that ambition into ground-level tactical execution.

Viable Vision is distinct from conventional strategic planning in two respects: it sets an explicit, quantified, seemingly audacious financial target as the vision-layer strategy rather than a qualitative aspiration, and it requires that this target be achieved primarily through **exploiting the organization's existing core capabilities and constraint**, rather than through acquisition, unrelated diversification, or simply scaling current operations proportionally.

### The Core Premise: Decisive Competitive Edge

The foundational logic of Viable Vision rests on the concept of a **Decisive Competitive Edge (DCE)** — a value proposition so significantly better than competitors' offerings, on a dimension the market genuinely values, that customers have no rational basis for continuing to divide their business among multiple suppliers. Goldratt's formulation holds that most markets are characterized by an unsatisfied significant need that competitors are unable or unwilling to address, and that identifying and exploiting this need is what allows an organization to capture disproportionate market share without a proportional increase in operating expense.

$$\text{Viable Vision Target: } \text{Net Profit} > \text{Current Total Revenue}$$

This target is deliberately stated in a form that cannot be achieved through incremental efficiency gains alone — it requires a structural change in how the organization competes, which is why Viable Vision explicitly depends on identifying a Decisive Competitive Edge rather than pursuing continuous improvement as an end in itself.

### The Four Foundational Questions

Building a Viable Vision requires answering four sequential questions, each of which becomes the basis for a top-layer node in the resulting S&T Tree:

1. **What is the organization's core problem or core conflict** preventing it from currently capturing more of the value it is capable of delivering? (Diagnosed via Current Reality Tree analysis.)
2. **What is the organization's unexploited or underexploited core capability** that could form the basis of a Decisive Competitive Edge?
3. **What unsatisfied significant need exists in the market** that this core capability could address better than any competitor?
4. **What must change, system-wide, to convert this capability into a Decisive Competitive Edge** and sustain it against competitive response?

```mermaid
flowchart TD
    Q1["Q1: What is the core
conflict limiting current
performance?"]
    Q2["Q2: What core capability
is underexploited?"]
    Q3["Q3: What unsatisfied market
need can this capability
address?"]
    Q4["Q4: What system-wide change
converts capability into a
Decisive Competitive Edge?"]
    CRT["Current Reality Tree
Diagnosis"]
    FRT["Future Reality Tree
Validation"]
    VV["Viable Vision Statement
(Goal + Strategic layer
of S&T Tree)"]

    Q1 --> CRT
    CRT --> Q2
    Q2 --> Q3
    Q3 --> Q4
    Q4 --> FRT
    FRT --> VV
```

### Relationship to the Thinking Processes

Building a Viable Vision is not performed directly at the S&T Tree level — it is derived through the standard TOC Thinking Processes sequence, with the S&T Tree serving as the *deployment* artifact rather than the *diagnostic* one:

| Thinking Process Tool | Role in Building the Viable Vision |
| --- | --- |
| Current Reality Tree (CRT) | Diagnoses the organization's core problem — the single conflict or policy constraint responsible for the majority of undesirable effects limiting current performance |
| Evaporating Cloud (EC) | Resolves the core conflict identified by the CRT, typically a conflict between two seemingly necessary but opposing operating assumptions |
| Future Reality Tree (FRT) | Validates that the proposed injection (the resolution to the core conflict) produces the desired future state without introducing new negative branches |
| Prerequisite Tree (PRT) | Identifies obstacles standing between current reality and the injection's full implementation, and sequences intermediate objectives to overcome them |
| **Strategy and Tactics Tree** | Deploys the validated injection and its supporting logic across every organizational layer, from vision down to ground-level action |

This sequencing matters because a Viable Vision built without rigorous CRT/EC/FRT validation risks setting an ambitious financial target without a logically sound causal path to achieving it — the S&T Tree can only be as sound as the Thinking Processes work that precedes it, since the tree's top-layer Sufficiency Assumptions are directly derived from the FRT's validated causal chain.

### Structuring the Top Layers of the S&T Tree Around the Viable Vision

Once the Decisive Competitive Edge and its supporting logic are validated, they become the content of the Goal and Strategic layers of the S&T Tree:

| S&T Tree Layer | Viable Vision Content |
| --- | --- |
| **Goal** | Ensure the organization's viability now and in the future, expressed via the net-profit-exceeds-revenue target |
| **Strategic** | Build and exploit a Decisive Competitive Edge based on the identified unexploited core capability, addressing the identified unsatisfied market need |
| **System-wide / Value Chain** | How the organization's constraint is to be exploited and how the rest of the system subordinates to sustain the edge at scale |

**Example (illustrative, based on the standard due-date-reliability DCE pattern documented in Goldratt's Viable Vision materials for manufacturing organizations):**

| Component | Content |
| --- | --- |
| Goal | Achieve net profit exceeding current total revenue within the defined planning horizon |
| Strategic Strategy | Generate a Decisive Competitive Edge in the target market |
| Strategic Tactic | Exploit the unsatisfied need for reliable, fast due-date performance — a need most competitors cannot satisfy due to their own unmanaged internal variability |
| Necessary Assumption | Without a decisive, non-marginal improvement in due-date reliability, customers have no rational basis to consolidate purchasing with this organization over incumbent suppliers |
| Sufficiency Assumption | Combined with system-wide Drum-Buffer-Rope implementation and Buffer Management, this tactic is sufficient to deliver near-100% due-date performance without proportional operating expense increase |

### Sustaining the Edge: The "Fair Share Plus" Principle

A distinguishing feature of Viable Vision construction is explicit attention to **edge sustainability** — the recognition that a Decisive Competitive Edge, once demonstrated, invites competitive imitation. Goldratt's Viable Vision framework addresses this through a pricing and positioning principle sometimes referred to as **"fair share plus"**: rather than pricing the enhanced offering at a premium proportional to its value (which invites rapid competitive response as margins become visible and attractive to imitate), the organization prices to capture volume disproportionate to a "fair" market share at only a modest premium, making the edge's exploitation less visible and less immediately profitable to replicate.

[Inference] The "fair share plus" pricing logic is documented in secondary TOC practitioner literature discussing Viable Vision case studies rather than being a formally derived Thinking Processes output in the same sense as the CRT/EC/FRT sequence; it should be treated as a strategic recommendation embedded in Viable Vision practice rather than a strictly logic-derived necessity.

### Verification Requirements Before Deployment

Before a Viable Vision is translated into a full S&T Tree deployment, TOC practice requires verification against several conditions, since the scale of organizational change involved makes premature deployment costly to reverse:

- **Core capability must be genuinely underexploited, not absent** — Viable Vision presumes the organization already possesses the capability required to deliver the Decisive Competitive Edge; if the capability must be built from nothing, the initiative is a capability-building project rather than a Viable Vision in the TOC sense.
- **The unsatisfied market need must be verifiably significant**, not a minor preference — the FRT validation step should demonstrate that satisfying this need removes a genuine, high-impact obstacle for the customer, not a marginal convenience.
- **System-wide subordination must be organizationally feasible** — the Strategic-layer tactic frequently requires functions across the organization (Sales, Operations, Finance) to subordinate local practices to the edge-supporting system, which the Necessary Assumptions at each functional layer must explicitly justify and the Parallel Assumptions must explicitly cross-reference.
- **Financial modeling must confirm the target is structurally reachable**, not merely aspirational — throughput accounting ($T$, $I$, $OE$) projections across the planning horizon should demonstrate a credible path from current financial state to the net-profit-exceeds-revenue target, typically requiring the FRT to be quantified rather than left as qualitative causal logic alone.

### Common Implementation Risks

- **Treating Viable Vision as a slogan rather than a derived output**: Announcing an ambitious financial target without the underlying CRT/EC/FRT derivation produces a vision-layer statement with no defensible Necessary or Sufficiency Assumptions beneath it, undermining the entire tree's logical integrity from the top down.
- **Underestimating subordination cost**: The Strategic-layer tactic frequently requires functions to accept short-term local sub-optimization (e.g., Sales accepting order-release discipline constraints) in service of the system-wide edge, which can generate significant internal resistance if not addressed through the Layers of Resistance buy-in process at each functional layer.
- **Edge erosion through premature margin visibility**: Pricing the enhanced offering in a way that makes the new margin structure obvious and attractive to competitors can shorten the edge's viable lifespan before the organization has captured sufficient market share to justify the underlying system-wide changes.

[Unverified] The specific planning horizon Goldratt associates with Viable Vision (commonly cited as four years in secondary literature) is not treated here as a fixed methodological requirement, since available published sources vary in the exact horizon discussed across different case studies and industry contexts.

**Key Points**

- Viable Vision sets a quantified, structurally ambitious target (net profit exceeding current revenue) that becomes the Goal-layer content of the S&T Tree, while the Decisive Competitive Edge becomes the Strategic-layer content.
- Viable Vision is derived through the standard CRT/EC/FRT/PRT Thinking Processes sequence before deployment via the S&T Tree — the vision is diagnosed and validated first, then deployed, not stated directly as a top-layer assertion.
- Edge sustainability (avoiding rapid competitive imitation) is an explicit design consideration in Viable Vision construction, commonly addressed through disproportionate-volume, modest-premium pricing rather than premium pricing proportional to the edge's value.

**Related Topics**

- Current Reality Tree diagnosis of an organization's core conflict as the Viable Vision starting point
- Decisive Competitive Edge identification and market need validation via Future Reality Tree
- Purpose and structure of the Strategy and Tactics Tree as the Viable Vision deployment mechanism
- Layers of Resistance and buy-in management during system-wide subordination
- Throughput accounting ($T$, $I$, $OE$) modeling to validate Viable Vision financial feasibility
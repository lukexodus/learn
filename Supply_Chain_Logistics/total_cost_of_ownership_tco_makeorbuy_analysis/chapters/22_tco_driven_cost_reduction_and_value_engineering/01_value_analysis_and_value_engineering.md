## Value Analysis and Value Engineering


### Definition and Scope

Value Analysis (VA) and Value Engineering (VE) are structured, function-oriented methodologies for improving the value of a product, process, or system by either reducing cost without sacrificing required function, or increasing function without proportionally increasing cost. The two terms are historically distinguished by timing: **Value Analysis** is typically applied to an existing product or process already in production or use, while **Value Engineering** is applied during the design phase before production begins — though in modern practice the terms are frequently used interchangeably, and both rest on the same core discipline: rigorously separating "function" from "cost" and challenging every cost element to justify its contribution to required function.

The methodology originated with Lawrence Miles at General Electric in the 1940s, developed in response to wartime material shortages that forced substitution of scarce components — a practice that revealed many substitutions performed as well or better at lower cost, giving rise to the formal discipline.

### Core Concept: The Value Equation

Value in VA/VE is formally defined as a ratio of function to cost, not a synonym for "cheap":

$$Value = \frac{Function}{Cost}$$

Where **Function** represents what a product or process must do (expressed as a verb-noun pair, e.g., "transmit torque," "protect surface," "display information") and **Cost** represents the total resources required to provide that function, typically evaluated on a TCO basis (acquisition plus lifecycle cost) rather than purchase price alone.

Value can be improved through four distinct paths:

$$\uparrow Value = \frac{\uparrow Function}{Cost_{same}} \quad \text{or} \quad \frac{Function_{same}}{\downarrow Cost} \quad \text{or} \quad \frac{\uparrow Function}{\downarrow Cost} \quad \text{or} \quad \frac{\uparrow\uparrow Function}{\uparrow Cost}$$

The last case — function increasing by a greater proportion than cost — is a valid value improvement even though absolute cost rises, a distinction frequently misunderstood by teams that treat VE as pure cost-cutting.

### Functional Analysis: FAST Diagramming

The centerpiece analytical technique in VA/VE is **Function Analysis System Technique (FAST)**, which decomposes a product or process into a hierarchy of functions connected by "how" and "why" logic:

- Moving left to right answers "How is this function performed?"
- Moving right to left answers "Why is this function needed?"
- Functions are classified as **basic** (the fundamental reason the product exists) or **secondary** (supporting functions required to achieve the basic function, including aesthetic, convenience, or "unwanted" functions that exist only due to design limitations)

```mermaid
flowchart LR
    W["WHY? (right to left)"] -.-> H
    H["HOW? (left to right)"] -.-> W
    subgraph FAST["FAST Diagram Structure"]
        direction LR
        HigherOrder["Higher-Order Function<br/>(Why the product exists)"] --> Basic["Basic Function<br/>(Primary purpose)"]
        Basic --> Sec1["Secondary Function A<br/>(Required support)"]
        Basic --> Sec2["Secondary Function B<br/>(Required support)"]
        Sec1 --> Task1["Design/Method<br/>(How A is achieved)"]
        Sec2 --> Task2["Design/Method<br/>(How B is achieved)"]
        Basic --> Unwanted["Unwanted/All-the-Time Function<br/>(Cost without added value)"]
    end
```

Identifying "unwanted functions" — cost-incurring features that exist only as a byproduct of a particular design choice rather than genuine customer requirements — is one of the most powerful outputs of FAST analysis, since eliminating them improves value without any functional trade-off.

### The VA/VE Job Plan

VA/VE is executed through a structured, sequential job plan, most commonly formalized in six phases:

**1. Information Phase**

- Gather complete data on cost, performance specifications, volumes, and customer requirements
- Identify the highest-cost items or processes as candidates for study (Pareto-based prioritization — the top 20% of components often represent 80% of cost)

**2. Function Analysis Phase**

- Define every function using strict verb-noun pairs
- Build the FAST diagram
- Assign cost and worth to each function; **worth** is the theoretical minimum cost to achieve a function, providing a reference point for identifying high cost-to-worth ratios

**3. Creative Phase**

- Brainstorm alternative ways to perform each function, deliberately deferring judgment/criticism to maximize idea volume (classic brainstorming discipline)
- Techniques include substitution, combination, elimination, and reversal of assumptions

**4. Evaluation Phase**

- Screen and rank generated ideas against feasibility, cost impact, and function retention
- Weighted decision matrices are commonly used to compare alternatives against multiple criteria (cost, reliability, manufacturability, customer acceptance)

**5. Development Phase**

- Develop the most promising alternatives into fully specified proposals, including cost estimates, technical validation, and implementation plans

**6. Presentation/Implementation Phase**

- Present recommendations to decision-makers with supporting cost-benefit data
- Track implementation and validate realized savings against projected savings

### Worked Example: Value Engineering a Bracket Component

A manufacturer produces a metal mounting bracket currently costing $4.20 per unit at 100,000 units/year ($420,000 annual cost).

**Function analysis**: Basic function = "support load." Secondary functions identified: "resist corrosion" (achieved via galvanized coating) and "enable adjustment" (achieved via slotted holes, used by only 8% of installations in the field).

**Findings**:

- The slotted-hole adjustment feature is an unwanted/rarely-used function adding $0.35/unit in extra machining
- Galvanized coating provides 15-year corrosion resistance, but field data shows average product life is 7 years — the function is over-engineered relative to actual need

**Proposed alternatives**:

| Option | Change | Unit Cost | Annual Cost | Function Impact |
| --- | --- | --- | --- | --- |
| Baseline | Current design | $4.20 | $420,000 | Full slot adjustment + 15-yr coating |
| Option A | Remove slots, offer adjustment as optional variant | $3.85 | $385,000 | Basic function retained; adjustment available on request |
| Option B | Switch to 8-year-rated coating | $3.70 | $370,000 | Matches actual product life requirement |
| Option C | Combine A + B | $3.35 | $335,000 | Basic function retained, both secondary functions right-sized |

Option C represents a 20.2% cost reduction ($420,000 - $335,000 = $85,000 annual savings) while retaining the basic function and right-sizing secondary functions to actual field requirements — a textbook value improvement (function maintained, cost reduced).

$$Value\ Improvement = \frac{Value_{new} - Value_{old}}{Value_{old}} \times 100 = \frac{(F/3.35) - (F/4.20)}{F/4.20} \times 100 \approx 25.4\%$$

(assuming function $F$ held constant, the value ratio improves proportionally to the inverse cost reduction)

### Cost-to-Worth Ratio Analysis

A standard diagnostic tool ranks components by the ratio of actual cost to theoretical worth, prioritizing VE study effort toward the highest-ratio items:

$$Cost\text{-}to\text{-}Worth\ Ratio = \frac{Actual\ Cost}{Theoretical\ Worth}$$

| Component | Actual Cost | Theoretical Worth | Ratio | VE Priority |
| --- | --- | --- | --- | --- |
| Bracket assembly | $4.20 | $2.80 | 1.50 | High |
| Fastener set | $0.60 | $0.55 | 1.09 | Low |
| Housing | $8.90 | $6.20 | 1.44 | High |
| Wiring harness | $3.10 | $2.95 | 1.05 | Low |

Components with ratios significantly above 1.0 represent the greatest opportunity for value improvement and are prioritized first in the Information Phase.

### Relationship to Total Cost of Ownership and Make-or-Buy Analysis

VA/VE directly supports TCO reduction and make-or-buy decisions by:

- Reframing make-or-buy comparisons around **function** rather than component specification, often revealing that a lower-cost purchased part or outsourced process delivers equivalent function to a more expensive in-house design
- Surfacing "gold-plating" — functions specified above actual customer requirement — which inflates both acquisition cost and lifecycle maintenance cost
- Providing a structured method to evaluate design alternatives on a full lifecycle-cost basis (including maintenance, energy consumption, and disposal) rather than purchase price alone, aligning naturally with TCO-based sourcing decisions

### Common Pitfalls in Value Analysis / Value Engineering

- Treating VE purely as cost-cutting, leading to function degradation that damages customer satisfaction or product safety
- Skipping the Function Analysis phase and jumping directly to brainstorming solutions, which anchors ideation to the existing design rather than true functional requirements
- Failing to distinguish basic functions (must be preserved) from secondary/unwanted functions (candidates for elimination), risking removal of functions customers actually value
- Underestimating implementation cost (tooling changes, requalification, validation testing) when calculating net savings
- Applying VE as a one-time event rather than an ongoing discipline integrated into design reviews and supplier negotiations
- Excluding cross-functional stakeholders (manufacturing, quality, field service, customers) from the Creative and Evaluation phases, producing solutions that look good on paper but fail in practice

### **Related Topics**

- Function Analysis System Technique (FAST) Diagramming in Depth
- Should-Cost Modeling and Cost-to-Worth Analysis
- Design for Manufacturability and Assembly (DFMA)
- Weighted Decision Matrices for Alternative Evaluation
- Supplier-Led Value Engineering Programs and Cost-Sharing Agreements
- Life Cycle Cost Analysis in Engineering Design
- Target Costing vs. Value Engineering Approaches
- Six Sigma and Lean Integration with Value Engineering Job Plans
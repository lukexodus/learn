## Design Objectives, Constraints, and Requirements Elicitation


### Conceptual Foundation

Requirements elicitation is the structured process of identifying, capturing, and formalizing the objectives, constraints, and requirements that will govern supply chain architecture design decisions before candidate architectures are generated or evaluated. This activity sits primarily within the Architecture Vision phase and the early portion of the Current-State Documentation phase of the Architecture Development Life Cycle, and its output directly determines what "success" and "feasibility" mean for every subsequent phase — a candidate future-state architecture cannot be meaningfully evaluated using multi-criteria decision-making or simulation techniques without a well-specified set of objectives and constraints against which to score it.

A critical conceptual distinction underlies this discipline: **objectives** define what the architecture should achieve (and are typically subject to trade-offs against one another), **constraints** define what the architecture must satisfy (hard boundaries that a feasible solution cannot violate), and **requirements** are the specific, verifiable statements derived from objectives and constraints that a candidate architecture is formally checked against. Conflating these categories — for instance, treating a genuine hard constraint as merely a strongly-weighted objective — is a well-documented source of downstream design and evaluation errors.

### Key Points

- **Objectives** are typically multiple and often in tension with one another (e.g., cost minimization versus resilience maximization versus sustainability), which is precisely why multi-criteria decision-making methods (AHP, TOPSIS) and multi-objective optimization frameworks are needed downstream rather than a single-objective formulation.
- **Constraints** are binary/boundary conditions: a candidate architecture either satisfies a constraint or it does not, and constraint violation should generally result in elimination from consideration rather than a mere score penalty (though soft constraints, discussed below, are a partial exception).
- **Requirements** should be written to be **verifiable** — capable of being checked, ideally quantitatively, against a candidate architecture — following established requirements-engineering discipline (a supply chain architecture requirement such as "the network should be resilient" is not directly verifiable, whereas "the network should maintain at least 95% service level under a single-region supplier disruption scenario" is).
- Requirements elicitation must engage **multiple stakeholder perspectives** (procurement, operations, finance, commercial/sales, sustainability/ESG functions, risk management) because different functions typically hold different, sometimes conflicting, priorities and possess different pieces of constraint information (e.g., finance holds capital constraints, legal holds contractual/regulatory constraints, operations holds capacity/technology constraints).

### Categories of Design Objectives

**Cost Objectives**

- Total landed cost (procurement cost + transportation + duties/tariffs + inventory carrying cost)
- Cost-to-serve by customer segment or channel
- Capital expenditure versus operating expenditure trade-offs (e.g., owned versus leased/outsourced facilities)

**Service and Responsiveness Objectives**

- Order fulfillment lead time and lead time variability
- Service level (fill rate, on-time-in-full delivery performance)
- Flexibility to respond to demand volatility or new product introduction

**Resilience and Risk Objectives**

- Time-to-recovery following a defined disruption scenario class
- Concentration risk reduction (single-source dependency, single-region dependency)
- Structural robustness metrics such as those derivable from percolation/cascading failure simulation (e.g., percolation threshold, giant-component robustness under targeted node removal)

**Sustainability and ESG Objectives**

- Carbon footprint (often assessed via environmentally-extended input-output analysis for indirect/Scope 3 exposure)
- Labor and human-rights compliance across supplier tiers
- Circular economy and waste-reduction objectives

**Strategic and Financial Objectives**

- Working capital optimization (inventory position, payment terms)
- Market access and geographic expansion enablement
- Alignment with M&A integration or divestiture plans

### Categories of Design Constraints

**Hard Constraints (Non-Negotiable Boundaries)**

- **Regulatory and compliance constraints**: import/export controls, customs regulations, product safety certifications, data residency requirements — violation typically carries legal or licensing consequences and cannot be traded off against cost or service benefits.
- **Contractual constraints**: existing supplier agreements with defined terms (minimum volume commitments, exclusivity clauses, termination notice periods) and facility lease/ownership commitments that bound near-term restructuring options.
- **Physical and technical constraints**: production capacity limits, facility throughput capacity, transportation infrastructure limitations (e.g., port capacity, rail gauge compatibility), and technology/system integration limitations.
- **Financial constraints**: available capital budget for architecture transformation, and any covenant or credit-rating-related constraints on balance sheet structure (e.g., constraints on off-balance-sheet lease commitments).

**Soft Constraints (Strong Preferences with Limited Flexibility)**

Some requirements function as constraints in practice but retain limited negotiability under specific conditions — for example, a strong preference to maintain at least two qualified suppliers per critical component, which might be relaxed for a genuinely sole-source component with no viable alternate, but should otherwise be treated as a near-binding boundary. Explicitly distinguishing soft from hard constraints during elicitation (rather than defaulting everything to "hard") preserves valuable design flexibility later.

**Example — Constraint Classification for a Facility Consolidation Study:**

| Constraint | Type | Rationale |
| --- | --- | --- |
| Cannot exceed $50M capital budget | Hard | Board-approved financial ceiling |
| Must maintain ISO 9001/14001 certification at all retained facilities | Hard | Regulatory/customer contractual requirement |
| Existing 5-year lease at Facility C (18 months remaining) | Hard (near-term), soft (long-term) | Binding until lease expiry; renegotiable at renewal |
| Prefer minimum two qualified suppliers per critical SKU | Soft | Strong resilience preference; may be relaxed for genuinely sole-sourced components |
| Target 30% reduction in transportation carbon footprint | Objective, not constraint | Desirable outcome, subject to trade-off against cost, not a pass/fail boundary |

### Requirements Elicitation Methodology

**Structured Elicitation Techniques**

- **Stakeholder interviews and workshops**: structured sessions with representatives across procurement, operations, finance, commercial, and risk functions to surface objectives, constraints, and often-undocumented tacit knowledge about existing system limitations.
- **Document and system analysis**: review of existing contracts, ERP/system configuration, regulatory filings, and prior architecture documentation to identify constraints not readily surfaced through interviews alone (e.g., a contractual exclusivity clause a business stakeholder may not recall or be aware of).
- **Quantitative baseline analysis**: analysis of historical operational data to establish objective baselines (current cost-to-serve, current service levels, current resilience posture under historical disruption events) that ground subjective stakeholder objectives in measurable current-state performance.
- **Prioritization workshops using structured MCDM elicitation**: applying the pairwise-comparison elicitation technique underlying the Analytic Hierarchy Process directly to the objectives themselves, deriving a formal weighting of competing objectives (cost vs. resilience vs. sustainability) with a built-in consistency check, rather than relying on unstructured stakeholder debate that can be dominated by whichever function has the most organizational influence rather than the most relevant information.

**Requirements Documentation Structure**

A well-formed requirement, following standard requirements-engineering practice adapted to supply chain architecture, should specify: a unique identifier, the requirement statement itself (verifiable and unambiguous), the requirement type (objective vs. hard constraint vs. soft constraint), the responsible stakeholder/source, the verification method (how a candidate architecture will be checked against this requirement), and a priority/weight where applicable.

```mermaid
flowchart TD
    A[Identify stakeholder groups: procurement, ops, finance, commercial, risk, ESG] --> B[Conduct structured interviews and workshops]
    A --> C[Review contracts, system configuration, regulatory filings]
    A --> D[Analyze historical baseline performance data]
    B --> E[Draft candidate objectives and constraints]
    C --> E
    D --> E
    E --> F{Classify each item}
    F -->|Achievable target, tradeable| G[Objective]
    F -->|Non-negotiable boundary| H[Hard Constraint]
    F -->|Strong preference, limited flexibility| I[Soft Constraint]
    G --> J[Apply AHP-style pairwise elicitation to derive objective weights]
    H --> K[Compile Constraint Register]
    I --> K
    J --> L[Formalize as verifiable Requirements Statements]
    K --> L
    L --> M[Requirements Baseline: input to Future-State Architecture Design phase]
```

### Handling Conflicting Objectives and Stakeholder Priorities

Because different stakeholder functions typically prioritize different objectives (procurement may prioritize cost, risk management may prioritize resilience, sustainability functions may prioritize carbon footprint), the elicitation process must include an explicit **conflict resolution and prioritization mechanism** rather than assuming consensus will emerge organically:

- **Weighted objective aggregation**: using AHP-derived weights (or an equivalent structured method) to produce a single agreed-upon weighting scheme that can then feed directly into downstream TOPSIS-based or multi-objective optimization-based candidate evaluation.
- **Pareto frontier framing**: for objectives that are genuinely difficult to weight into a single score (common when stakeholders cannot agree on relative priority), presenting candidate architectures along a Pareto frontier (e.g., cost versus resilience trade-off curve) allows decision-makers to make the final trade-off judgment explicitly and transparently, rather than having that judgment implicitly embedded in a possibly-contested weighting scheme.
- **Escalation governance**: for constraint or objective disagreements that cannot be resolved at the working level (e.g., finance and risk management disagreeing on whether a specific capital threshold should be treated as a hard constraint or a strong preference), a defined escalation path to the architecture governance sponsor (established during the ADLC's Architecture Vision phase) prevents elicitation from stalling indefinitely.

### Example — Requirements Set for a Multi-Region Sourcing Redesign

**Objectives** (with illustrative AHP-derived weights): Total landed cost minimization (weight 0.35), Service level maintenance ≥98% fill rate (weight 0.25), Supplier concentration risk reduction (weight 0.25), Carbon footprint reduction (weight 0.15).

**Hard Constraints**: Must maintain current customer-facing lead time commitments (contractual); must not source from countries under current trade sanctions; total capital investment ≤ $30M; must retain existing unionized workforce commitments at two named domestic facilities through current contract term.

**Soft Constraints**: Prefer no single country to represent more than 40% of total component sourcing value; prefer retaining at least one domestic manufacturing option for the top 10 revenue-generating SKUs.

**Verification Methods**: Cost objective verified via total landed cost model; service level verified via discrete-event simulation of order fulfillment under historical demand variability; concentration risk verified via a Herfindahl-Hirschman Index calculation on sourcing value by country/supplier; carbon footprint verified via environmentally-extended input-output estimation.

This structured requirements baseline then becomes the explicit input against which the Future-State Architecture Design phase generates and screens candidate options, and against which the multi-criteria decision-making and simulation techniques covered elsewhere in this chapter are formally applied.

### Comparison to Related Disciplines

| Aspect | Supply Chain Requirements Elicitation | Software Requirements Engineering | Strategic Planning (Generic) |
| --- | --- | --- | --- |
| Verifiability emphasis | High (feeds quantitative evaluation) | High (feeds testable acceptance criteria) | Often lower (qualitative strategic statements) |
| Explicit objective/constraint separation | Central discipline | Central discipline (functional vs. non-functional requirements) | Often implicit or absent |
| Stakeholder breadth | Cross-functional (procurement, ops, finance, ESG, risk) | Typically narrower (product, engineering, users) | Executive-level, sometimes narrow |
| Downstream quantitative use | Directly weights MCDM and simulation evaluation | Drives test case design | Drives high-level strategic initiatives |

### Practical Considerations and Limitations

- **Tacit knowledge and incomplete constraint discovery**: some genuine hard constraints (an undocumented informal customer commitment, an unwritten operational dependency) may not surface even through structured stakeholder interviews, and can only be discovered later when a proposed future-state architecture violates them — a well-documented risk in requirements elicitation generally, mitigated but not eliminated by thorough document/system analysis and broad stakeholder engagement.
- **Stakeholder priority instability over time**: objective weights elicited at a single point in time (e.g., via an AHP workshop) can shift as business conditions change (a resilience-focused weighting elicited shortly after a major disruption event may not reflect priorities 18 months later), suggesting objective weights should be periodically revisited rather than treated as permanently fixed — directly connecting to the Architecture Development Life Cycle's continuous governance phase.
- **Risk of constraint over-specification**: treating too many preferences as hard constraints unnecessarily narrows the feasible design space and can eliminate genuinely superior candidate architectures from consideration; the discipline of explicitly distinguishing hard from soft constraints (rather than defaulting to hard) is a direct mitigation, though correctly classifying borderline cases often requires genuine organizational judgment rather than a mechanical rule.
- **Quantification difficulty for qualitative objectives**: some legitimate objectives (organizational risk appetite, strategic optionality value, brand/reputational risk) resist clean quantitative verification, and forcing premature quantification can produce a false sense of precision; structured qualitative scoring methods (as used within AHP's pairwise comparison approach) partially address this but do not fully eliminate the underlying difficulty. [Inference] The appropriate balance between quantitative rigor and acknowledged qualitative judgment is context-dependent and does not reduce to a universal formula.

### Related Topics

- Architecture Development Life Cycle (the overall process phase this activity feeds into)
- Multi-Criteria Decision Making: AHP and TOPSIS (downstream application of elicited objective weights)
- Multi-objective optimization and Pareto frontier analysis for conflicting objective trade-offs
- Stakeholder management and cross-functional governance in supply chain transformation
- Current-state network mapping and multi-tier visibility as a constraint-discovery input
- Contract and regulatory compliance mapping as a hard-constraint source
- Requirements traceability and verification methodology (cross-domain parallel from systems engineering)
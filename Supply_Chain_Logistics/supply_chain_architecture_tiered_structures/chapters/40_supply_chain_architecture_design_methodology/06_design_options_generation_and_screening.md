## Design Options Generation and Screening


### Conceptual Foundation

Design options generation and screening is the disciplined process of systematically producing a sufficiently broad and genuinely diverse set of candidate future-state architectures, and then applying progressively more rigorous filtering criteria to reduce that set to a manageable shortlist worthy of full quantitative evaluation. This activity sits between target-state design principle application and full quantitative evaluation within the Future-State Architecture Design phase of the Architecture Development Life Cycle: where target-state definition establishes the design principles and structural archetype dimensions that inform good design, options generation and screening addresses the distinct practical challenge of **exploring the resulting design space efficiently** — since the combinatorial space of possible facility locations, supplier allocations, and sourcing configurations is typically far too large to evaluate exhaustively using computationally expensive techniques such as full digital twin scenario simulation or detailed Bayesian network risk propagation for every conceivable combination.

The core methodological tension this activity manages is between **generation breadth** (avoiding premature narrowing that excludes a genuinely superior but non-obvious architecture from consideration) and **evaluation depth** (since detailed, high-fidelity evaluation of every generated option is generally computationally and organizationally infeasible), resolved through a **staged, funnel-shaped screening process** that applies inexpensive, approximate filters first and reserves expensive, high-fidelity evaluation for a progressively narrowing shortlist.

### Key Points

- Options generation should deliberately pursue **structural diversity** across the archetype dimensions discussed under target-state design (centralization, sourcing concentration, vertical integration, geographic configuration), rather than generating many minor variations clustered around a single structural theme, since the latter provides limited genuine choice at the final decision stage.
- Screening should proceed through **increasing levels of evaluation fidelity and computational cost**, applying hard-constraint feasibility checks first (cheapest), followed by approximate/heuristic scoring (moderate cost), reserving full simulation and detailed multi-criteria evaluation (most expensive) for the final, narrowed shortlist.
- **Hard constraint screening** should eliminate infeasible options early and decisively — an option violating a genuine hard constraint (established during requirements elicitation) should be removed from consideration regardless of how favorably it might otherwise score on objectives, since no degree of objective performance compensates for constraint infeasibility.
- The screening funnel's design should explicitly guard against **premature elimination bias** — early-stage approximate screening methods carry their own uncertainty, and an option scoring marginally below a screening threshold on an approximate metric should not necessarily be eliminated with the same confidence as one clearly violating a hard constraint.

### Options Generation Approaches

**Combinatorial/Morphological Analysis**

A structured technique for systematically generating candidate architectures by defining the key structural decision dimensions (e.g., facility count: {2, 4, 6}, sourcing strategy per critical component: {single, dual, triple}, geographic configuration: {concentrated, regional, fully distributed}) and then generating combinations across these dimensions — either exhaustively (for a small number of dimensions with few discrete levels each) or via structured sampling (for larger combinatorial spaces where exhaustive enumeration is impractical), ensuring the generation process does not implicitly and unintentionally restrict attention to only the most obvious or familiar combinations.

**Expert-Driven Scenario Generation**

Leveraging the structured design principles and archetype selection discussed under target-state definition, domain experts and stakeholders generate a smaller number of deliberately distinct, principle-grounded candidate architectures (as illustrated by the cost-optimized, resilience-optimized, and balanced/modular archetype example under target-state definition) — favoring depth of principled reasoning behind fewer candidates over breadth of mechanically generated combinations, and often used in combination with combinatorial generation to ensure the mechanically generated set does not miss expert-identified structurally important options.

**Optimization-Based Generation**

For architecture problems with well-defined mathematical structure (e.g., facility location problems with defined cost functions), formal optimization techniques — such as mixed-integer linear programming (MILP) formulations of facility location and network flow problems — can generate mathematically optimal or near-optimal candidate configurations under a specified single-objective or weighted-objective formulation, which can then be supplemented with additional candidates reflecting alternative objective weightings to ensure the generated set spans the relevant trade-off space rather than reflecting only one particular weighting choice.

**Benchmarking and Analogous-Case Generation**

Drawing candidate structural approaches from documented practices at comparable organizations (recognizing that direct architecture details are often not fully public and that direct transferability across organizational contexts should not be assumed) or from generalized industry-standard reference architectures for the relevant sector, providing an external reality-check against options generated purely through internal analytical or expert-driven processes.

```mermaid
flowchart TD
    A[Design Principles and Archetype Dimensions from Target-State Definition] --> B[Options Generation]
    B --> B1[Combinatorial/Morphological Analysis]
    B --> B2[Expert-Driven Scenario Generation]
    B --> B3[Optimization-Based Generation: MILP facility location]
    B --> B4[Benchmarking and Analogous-Case Reference]
    B1 --> C[Raw Candidate Set: broad and structurally diverse]
    B2 --> C
    B3 --> C
    B4 --> C
    C --> D[Stage 1 Screen: Hard Constraint Feasibility Check]
    D --> E{Feasible?}
    E -->|No| F[Eliminate: infeasible regardless of objective performance]
    E -->|Yes| G[Stage 2 Screen: Approximate/Heuristic Scoring]
    G --> H{Meets approximate screening threshold?}
    H -->|Clearly No| F
    H -->|Marginal or Yes| I[Shortlist for Full Evaluation]
    I --> J[Stage 3: Full Quantitative Evaluation]
    J --> J1[Digital Twin Scenario Simulation]
    J --> J2[Bayesian Network Risk Propagation]
    J --> J3[AHP/TOPSIS or DEA Multi-Criteria Scoring]
    J1 --> K[Final Candidate Architectures for Decision]
    J2 --> K
    J3 --> K
```

### Staged Screening Methodology

**Stage 1: Hard Constraint Feasibility Screening**

The least computationally expensive and most decisive screening stage: systematically checking each generated candidate against the hard constraints established during requirements elicitation (regulatory/compliance constraints, contractual constraints, financial ceilings, physical/technical capacity limits). This stage should be implemented as a straightforward, largely automatable checklist evaluation, and any candidate failing a genuine hard constraint should be eliminated regardless of otherwise-attractive objective performance, consistent with the requirements-elicitation principle that constraints represent non-negotiable boundaries rather than tradeable considerations.

**Stage 2: Approximate/Heuristic Scoring**

For candidates surviving Stage 1, a moderate-cost approximate evaluation applies simplified proxy metrics rather than full high-fidelity simulation — for example, using a simplified analytical cost model (rather than full discrete-event simulation) for a first-pass cost estimate, or using basic network topology metrics such as node degree distribution and simple connectivity measures (rather than full Monte Carlo cascading-failure simulation) as a first-pass resilience proxy. This stage aims to eliminate candidates that are clearly and substantially dominated by others on the elicited objectives, without incurring the computational and analytical cost of full evaluation for every surviving candidate.

**Stage 3: Full Quantitative Evaluation**

Reserved for the narrowed shortlist (typically a small number of genuinely distinct, structurally diverse candidates surviving Stages 1–2), applying the full suite of quantitative evaluation techniques covered elsewhere in this chapter: digital twin scenario simulation across multiple disruption and demand scenarios, detailed Bayesian network risk propagation analysis, formal multi-criteria decision-making scoring (AHP-weighted TOPSIS) or DEA-based efficiency comparison, and detailed financial business case modeling — the depth of analysis appropriate for informing a major architectural decision, now applied to a manageably small candidate set.

### Screening Threshold Calibration

**Balancing False Elimination Against Screening Efficiency**

Setting Stage 2 approximate screening thresholds too strictly risks eliminating a genuinely promising candidate based on proxy-metric imprecision (a **false elimination**, analogous to a false negative in classification terminology) before it has the opportunity to be properly assessed via full evaluation; setting thresholds too loosely undermines the screening funnel's purpose of managing evaluation cost by allowing too many candidates through to the expensive Stage 3 evaluation. [Inference] The appropriate threshold calibration depends on the relative cost of Stage 3 evaluation versus the cost of a missed superior candidate, and does not reduce to a universal rule — organizations with cheaper simulation/evaluation infrastructure can reasonably afford looser Stage 2 thresholds and a larger Stage 3 shortlist.

**Sensitivity Checking at Screening Boundaries**

For candidates scoring near a Stage 2 screening threshold, a useful practical safeguard is to apply a lighter-weight sensitivity check (e.g., testing the approximate score's stability under plausible alternative assumptions) before final elimination, rather than treating the approximate score as precisely authoritative — since Stage 2's entire purpose is computational efficiency, which is achieved precisely by accepting some degree of scoring imprecision relative to full evaluation.

**Example — Screening Funnel Applied to a Facility Network Redesign:**

Fifteen candidate facility network configurations are generated via combinatorial analysis (varying facility count, location set, and regional allocation) combined with three expert-driven principle-based candidates. Stage 1 hard-constraint screening (capital budget ceiling, minimum service-level radius coverage requirement, existing lease commitment constraints) eliminates six candidates as infeasible. Of the remaining twelve, Stage 2 approximate scoring (simplified transportation-cost-distance proxy and basic facility-count concentration risk proxy) eliminates five candidates as clearly dominated, with one additional borderline candidate retained pending a sensitivity check that confirms its approximate resilience score is not an artifact of the proxy metric's simplification. The resulting shortlist of eight candidates proceeds to full Stage 3 evaluation via digital twin simulation and AHP-weighted TOPSIS scoring against the complete elicited objective set.

### Documenting the Generation and Screening Process

Maintaining a transparent, auditable record of which candidates were generated, which screening criteria eliminated which candidates at each stage, and the rationale for threshold choices serves multiple purposes: it supports governance accountability (a later stakeholder questioning why a particular structural option was not pursued can be shown the specific screening rationale rather than an undocumented decision), and it provides a reusable reference for future architecture cycles (the Architecture Development Life Cycle's cyclical nature means a future re-entry into the design phase can benefit from understanding why previously-considered options were or were not pursued, rather than re-litigating the same generation and screening process from scratch).

### Comparison to Related Activities

| Aspect | Options Generation and Screening | Target State Definition | Full Quantitative Evaluation (Stage 3) |
| --- | --- | --- | --- |
| Primary purpose | Efficiently narrow a broad design space to a manageable shortlist | Establish structural principles and archetype choices | Rigorously score a small shortlist against elicited objectives |
| Computational cost per candidate | Low (Stage 1–2) to high (Stage 3 only) | Not directly applicable (conceptual/principle activity) | High (simulation, detailed risk modeling) |
| Number of candidates typically handled | Many (generation) narrowing to few (post-screening) | Few (illustrative archetypes) | Small shortlist (post-screening) |
| Risk of premature narrowing | Primary risk to manage | Lower (principles are meant to be broadly applied) | Not applicable (already narrowed) |

### Practical Considerations and Limitations

- **Approximate screening metric validity**: Stage 2's efficiency depends on its proxy metrics being reasonably correlated with the full Stage 3 evaluation outcomes; if a chosen approximate metric (e.g., simple node-degree-based resilience proxy) diverges substantially from what full cascading-failure simulation would reveal for structurally unusual candidates, the screening stage risks systematically mis-ranking those candidates — periodic validation of approximate metrics against a sample of full-evaluation results is a reasonable practical safeguard, though this itself adds process overhead.
- **Generation breadth versus organizational bandwidth**: while broad, structurally diverse options generation is methodologically desirable, it also consumes stakeholder time and analytical resources; the appropriate breadth of initial generation should be calibrated against the decision's strategic significance (a major multi-year network redesign warrants broader generation effort than a narrower, lower-stakes sourcing decision), echoing the same proportionality consideration raised under requirements elicitation regarding analytical rigor versus decision timelines.
- **Anchoring risk from benchmarking and analogous-case generation**: while external benchmarking provides a valuable reality-check, over-reliance on analogous industry practice risks anchoring the generated option set too closely to conventional approaches, potentially excluding genuinely novel but well-suited architectures specific to the organization's particular circumstances — a risk best mitigated by ensuring benchmarking supplements rather than substitutes for combinatorial and expert-driven generation.
- **Screening stage boundary artificiality**: the three-stage funnel described here is a useful organizing framework, but real screening processes often involve iteration and blending across stages (e.g., a Stage 2 finding might prompt generation of additional candidates not originally conceived) rather than a strictly linear, one-pass funnel; treating the staged framework as a rigid sequential gate rather than a flexible organizing structure can itself introduce unnecessary process rigidity. [Unverified: the degree of iteration versus strict linearity appropriate for a given screening process is context-specific and not governed by a fixed methodological rule.]

### Related Topics

- Target State Definition and Design Principles (source of structural archetype dimensions guiding generation)
- Design Objectives, Constraints, and Requirements Elicitation (source of hard constraints applied at Stage 1 screening)
- Digital Twin Modeling and Scenario Engines (primary Stage 3 full-evaluation infrastructure)
- Multi-Criteria Decision Making: AHP and TOPSIS (Stage 3 formal scoring methodology)
- Data Envelopment Analysis for Supplier Efficiency (alternative Stage 3 efficiency-based comparison method)
- Mixed-integer linear programming and facility location optimization
- Gap Analysis and Transition Roadmap (downstream activity applied to the selected final candidate)
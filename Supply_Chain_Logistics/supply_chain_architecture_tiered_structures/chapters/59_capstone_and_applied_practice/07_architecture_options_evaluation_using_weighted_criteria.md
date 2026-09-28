## Architecture Options Evaluation Using Weighted Criteria

### Purpose and Scope

Weighted criteria evaluation is the decision-analysis technique used to compare discrete supply chain architecture alternatives — tier configurations, network design scenarios, sourcing strategy archetypes — against multiple, often conflicting objectives (cost, resilience, service level, sustainability, implementation feasibility) in a single, transparent, defensible scoring framework. Where the network design case exercise and sourcing strategy blueprint each produce a small set of named alternatives, this technique is the formal mechanism for converting those qualitative/quantitative alternatives into a ranked recommendation, making the trade-off logic explicit rather than implicit in a narrative recommendation.

This is the standard multi-criteria decision analysis (MCDA) method applied at the capstone synthesis stage, where a final architecture decision must integrate outputs from tier mapping, classification, concentration/criticality scoring, and network design into one selection.

### Core Methodology: Weighted Sum Model (WSM)

The most common and most interpretable MCDA approach for supply chain architecture decisions. Each alternative $A_j$ receives a composite score:

$$S_j = \sum_{i=1}^{n} w_i \cdot r_{ij}$$

where $w_i$ is the weight assigned to criterion $i$ (weights sum to 1), and $r_{ij}$ is alternative $j$'s normalized score on criterion $i$ (typically rescaled to a common 0–1 or 0–100 range so that dissimilar units — dollars, days, percentages — can be combined).

**Key Points**

- Normalization must precede weighting: raw criterion values in different units (cost in dollars, lead time in days, risk in a 0–1 index) cannot be directly weighted and summed without first converting each to a comparable scale.
- For "lower is better" criteria (cost, lead time, risk exposure), normalization must invert the scale so that a lower raw value produces a higher normalized score, consistent with "higher score is better" across all criteria.
- Weights should be elicited from the relevant cross-functional stakeholder group (echoing the classification workshop's cross-functional composition), not set unilaterally by the analyst, since weight selection embeds the organization's actual risk appetite and strategic priorities.

### Standard Evaluation Criteria for Supply Chain Architecture Decisions

| Criterion Category | Example Metrics | Typical Data Source |
| --- | --- | --- |
| Total Cost | Landed cost delta, fixed + variable cost, transition/switching cost | Network design cost model |
| Service Level | Lead time, on-time-in-full (OTIF) rate, fill rate | Demand/logistics data |
| Resilience / Risk | HHI, geographic concentration flag, node centrality score | Concentration-criticality assessment |
| Flexibility | Ramp-up/ramp-down capability, contract term flexibility | Sourcing strategy blueprint |
| Sustainability / Compliance | Carbon footprint, ESG audit status, regulatory compliance flags | Supplier classification registry |
| Implementation Feasibility | Transition timeline, capital investment required, organizational change burden | Network design roadmap |

### Procedure

```mermaid
flowchart TD
    A[Define Architecture Alternatives<br/>from Network Design + Sourcing Blueprint] --> B[Select Evaluation Criteria]
    B --> C[Elicit Criteria Weights from Stakeholder Group]
    C --> D[Collect/Estimate Raw Data per Alternative per Criterion]
    D --> E[Normalize Raw Scores to Common Scale]
    E --> F[Apply Weights and Compute Composite Score]
    F --> G[Rank Alternatives]
    G --> H[Sensitivity Analysis on Weights]
    H --> I[Select Recommended Architecture]
```

#### Step 1: Define Alternatives

Alternatives are typically carried forward directly from the network design case exercise's scenario set (e.g., As-Is, Cost-Optimized, Risk-Constrained, Regionalized) rather than generated fresh, ensuring evaluation consistency with prior capstone work.

#### Step 2: Select and Weight Criteria

**Common weight elicitation methods:**

- **Direct allocation:** Stakeholders distribute 100 points across criteria directly.
- **Pairwise comparison (Analytic Hierarchy Process, AHP):** Stakeholders compare criteria two at a time ("is cost more or less important than resilience, and by how much?"), producing a more internally consistent weight set at the cost of additional elicitation effort. AHP additionally provides a consistency ratio check to flag contradictory pairwise judgments.
- **Ranking-then-weighting:** Stakeholders rank criteria in priority order, with weights derived via a fixed formula (e.g., rank-order centroid weighting) rather than direct point allocation.

#### Step 3: Normalization

Common normalization formula for "higher is better" criteria (linear min-max scaling):

$$r_{ij} = \frac{x_{ij} - \min_j(x_{ij})}{\max_j(x_{ij}) - \min_j(x_{ij})}$$

For "lower is better" criteria (cost, risk, lead time), the inverted form:

$$r_{ij} = \frac{\max_j(x_{ij}) - x_{ij}}{\max_j(x_{ij}) - \min_j(x_{ij})}$$

#### Step 4: Compute and Rank

**Example**

Using the four scenarios from the network design case exercise with illustrative weights (Cost 30%, Resilience 30%, Service Level 20%, Feasibility 20%):

| Scenario | Cost (norm.) | Resilience (norm.) | Service (norm.) | Feasibility (norm.) | Weighted Score |
| --- | --- | --- | --- | --- | --- |
| A – As-Is | 0.60 | 0.20 | 0.55 | 1.00 | 0.30(0.60)+0.30(0.20)+0.20(0.55)+0.20(1.00) = **0.55** |
| B – Cost-Optimized | 1.00 | 0.00 | 0.40 | 0.70 | **0.52** |
| C – Risk-Constrained | 0.75 | 0.70 | 0.65 | 0.50 | **0.66** |
| D – Regionalized | 0.20 | 1.00 | 1.00 | 0.20 | **0.61** |

In this illustrative example, Scenario C (Risk-Constrained) ranks highest under the stated weights despite not being the cost leader (Scenario B) or the resilience leader (Scenario D) — the composite score's function is precisely to surface this kind of balanced alternative that no single-criterion view would identify as the top choice.

#### Step 5: Sensitivity Analysis on Weights

Because weights are inherently a subjective/stakeholder-elicited input, the ranking's robustness to weight assumptions must be tested before finalizing a recommendation:

- Re-run the scoring with each stakeholder group's individually elicited weights (rather than only the averaged/consensus weight set) to check whether the top-ranked alternative changes.
- Identify the "tipping point" weight shift required to flip the ranking (e.g., "Scenario C remains top-ranked unless Cost weight exceeds 45%"), giving decision-makers a concrete sense of how weight-dependent the recommendation is.

```mermaid
flowchart LR
    A[Base Weight Set<br/>Cost 30/Resilience 30/Service 20/Feasibility 20] --> B{Vary Cost Weight ±15pts}
    B -->|Cost weight up to 45%| C[Scenario C remains top-ranked]
    B -->|Cost weight above 45%| D[Scenario B becomes top-ranked]
```

### Common Pitfalls

- **Skipping normalization and directly weighting raw values in mixed units**, producing mathematically meaningless composite scores (e.g., summing a dollar figure and a 0–1 risk index without rescaling).
- **Setting weights unilaterally after seeing preliminary scores**, reverse-engineering the weighting to justify a pre-determined preferred alternative rather than eliciting weights independent of outcome knowledge.
- **Presenting only the final composite ranking without the underlying per-criterion breakdown**, hiding the trade-offs a decision-maker needs to see (per the earlier heat-map principle of not over-compositing away important detail).
- **Omitting weight sensitivity analysis**, presenting a ranking as robust when it may flip under a modest, plausible change in stakeholder priorities.
- **Using criteria that are not actually independent** (e.g., "cost" and "feasibility" both partly capturing transition investment), causing implicit double-counting of a single underlying factor.

**Next Steps**

- Analytic Hierarchy Process (AHP) for Structured Weight Elicitation
- Sensitivity and Robustness Analysis in Multi-Criteria Decision Models
- Capstone Synthesis: From Architecture Selection to Implementation Roadmap
- Stakeholder Facilitation Techniques for Cross-Functional Weight Elicitation
- TOPSIS and Other Alternative MCDA Methods for Supply Chain Decisions
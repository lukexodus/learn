## Asset Life Cycle Stages


### Overview

Asset life cycle stages describe the sequential phases an asset passes through from initial conception to final disposal. Life cycle costing (LCC) uses this staging as its organizing structure: each stage is associated with characteristic cost types, and the total of costs across all stages constitutes the life cycle cost, which forms the basis for Total Cost of Ownership (TCO) analysis. Understanding the stage boundaries is a prerequisite for correctly assigning costs to time periods and avoiding gaps or double counting in a life cycle cost model.

### Standard Stage Model

Most life cycle costing frameworks (including ISO 15686-5 for buildings and IEC 60300-3-3 for systems generally) use a five- to six-stage decomposition. A commonly used generalized version:

1. **Concept/Planning** — needs identification, feasibility study, requirements definition
2. **Acquisition/Procurement** — design or vendor selection, contracting, purchase
3. **Implementation/Installation** — deployment, configuration, commissioning, initial testing
4. **Operation and Maintenance (O&M)** — the productive-use phase, including routine operating costs and both preventive and corrective maintenance
5. **Renewal/Upgrade** (sometimes folded into O&M) — mid-life refurbishment, capacity expansion, or major component replacement
6. **Disposal/Decommissioning** — decommissioning, disposal, demolition, or transition to a replacement asset

```mermaid
flowchart LR
    A["Concept / Planning (svg_diagram)"] --> B[Acquisition / Procurement]
    B --> C[Implementation / Installation]
    C --> D[Operation and Maintenance]
    D --> E[Renewal / Upgrade]
    E --> D
    D --> F[Disposal / Decommissioning]
```

**Key Points**

- The Operation and Maintenance stage is typically the longest in duration and, for most asset classes, the largest contributor to total life cycle cost — often exceeding acquisition cost by a significant multiple over a multi-year service life [Inference: the exact ratio is asset-class dependent and should be verified against sector-specific benchmarks rather than assumed universally].
- The Renewal/Upgrade stage is cyclical rather than strictly sequential: an asset may pass through multiple renewal cycles before reaching disposal, which is why the diagram above shows a loop back into O&M.
- Stage boundaries are not always crisp in practice — implementation activities can continue in parallel with early operation (a "hypercare" or stabilization period), and this overlap should be handled explicitly in a life cycle cost model rather than assumed away.

### Cost Characteristics by Stage

| Stage | Typical Cost Nature | Cost Certainty |
| --- | --- | --- |
| Concept/Planning | Small, one-time, mostly labor (studies, analysis) | High — usually well-scoped |
| Acquisition/Procurement | Large, one-time, capital in nature | High — often contracted |
| Implementation | Large, one-time, mix of capital and labor | Medium — subject to scope changes |
| Operation and Maintenance | Recurring, mix of fixed and variable | Medium to low — depends on usage and failure rates |
| Renewal/Upgrade | Periodic, lumpy, capital in nature | Low — timing and scope both uncertain |
| Disposal | Small to moderate, one-time | Low — regulatory and market-dependent |

A general pattern observed across asset classes, sometimes called the "1-4-40 rule" in facilities and infrastructure contexts, holds that if design cost is 1 unit, construction/acquisition cost is roughly 4 units, then operating and maintenance cost over the asset's service life can be on the order of 40 units [Unverified — this ratio is a widely cited industry heuristic rather than a derived constant, and varies substantially by asset type, service life length, and sector].

### Relationship to Total Cost of Ownership

**Key Points**

- Life cycle costing and TCO are closely related but not identical: LCC traditionally emphasizes the full ownership period from a single-owner or single-system perspective, often used in capital planning and asset replacement decisions, while TCO is more commonly applied to compare competing alternatives (e.g., vendor A vs. vendor B, or build vs. buy) at the point of an acquisition decision.
- In practice, a TCO model for a single-alternative decision is usually structured directly around the asset life cycle stages, since the stages provide a natural timeline for discounting future cash flows to present value.
- The stage model determines the analysis horizon: TCO calculations require an assumed useful life or study period, which is bounded by the Concept/Planning stage at one end and the Disposal stage at the other.

### Example: LGU Document Management System

Applying the stage model to a government document management system (DMS) deployment:

1. **Concept/Planning** — needs assessment against existing paper-based records workflow, feasibility study, budget appropriation request
2. **Acquisition/Procurement** — vendor bidding process (subject to public procurement law), contract award, license purchase
3. **Implementation** — server setup, data migration from legacy records, integration with existing civil registry systems, staff training
4. **Operation and Maintenance** — daily system operation, help desk support, routine patching, hosting fees
5. **Renewal/Upgrade** — mid-life hardware refresh (e.g., year 3 of a 5-year plan), feature upgrades to meet new regulatory requirements
6. **Disposal/Decommissioning** — data archival or migration to a successor system, contract termination, secure disposal of legacy hardware

### Modeling Implications

- **Discounting**: because life cycle stages span multiple years, costs occurring in later stages (O&M, disposal) must be discounted to present value using a chosen discount rate before being summed with near-term acquisition costs, so that the comparison is made in consistent monetary terms.
- **Stage-gate cost re-estimation**: many organizations re-estimate life cycle costs at the transition between stages (a "stage gate"), since actual costs from completed stages typically provide better information than the original planning-stage estimate.
- **Sunk cost exclusion**: once the Concept/Planning and Acquisition stages are complete, life cycle cost models used for ongoing decisions (e.g., "should we replace this asset now or wait?") should exclude those historical costs, since they are sunk and do not affect the forward-looking economic comparison.

**Next Steps**

- Discounting Future Costs and Net Present Value in Life Cycle Costing
- Determining Useful Life and Study Period Assumptions
- Preventive vs. Corrective Maintenance Cost Modeling in the O&M Stage
- Stage-Gate Cost Re-estimation and Budget Variance Tracking
- End-of-Life Disposal Cost Estimation and Residual Value
- Public Procurement Constraints on the Acquisition Stage (Philippine Context)
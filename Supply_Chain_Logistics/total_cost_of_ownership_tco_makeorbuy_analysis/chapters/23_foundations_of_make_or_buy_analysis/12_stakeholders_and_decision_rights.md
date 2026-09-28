## Stakeholders and Decision Rights


### Overview

Make-or-buy analysis is frequently modeled as a purely quantitative exercise (compare $TCO_{\text{build}}$ vs. $TCO_{\text{buy}}$, select the lower figure), but in practice the decision is mediated by a set of stakeholders with divergent incentives, unequal information, and formally or informally allocated decision rights. A technically correct TCO model that ignores who has authority to approve, veto, or influence the decision frequently fails to translate into an actual organizational outcome. This section catalogs the standard stakeholder roles, the decision-rights frameworks used to formalize their authority, and the failure modes that arise when roles and rights are misaligned.

### Core Stakeholder Roles

**Key Points**

| Role | Primary Incentive | Typical Bias in Make-or-Buy | Information Advantage |
| --- | --- | --- | --- |
| Engineering / Technical Leadership | Technical elegance, team growth, skill development | Bias toward "build" | Deep knowledge of internal system complexity and true build effort |
| Finance / FP&A | Cash flow predictability, capital efficiency | Bias toward "buy" (opex) or "build" (capex), depending on accounting treatment preference | Visibility into cost of capital, budget cycles, tax treatment |
| Procurement / Vendor Management | Contract terms, vendor risk management, negotiated savings | Bias toward "buy" (justifies function's existence) | Market pricing benchmarks, vendor track record data |
| Security / Compliance | Risk minimization, audit readiness | Bias toward whichever option is easier to certify/audit | Regulatory requirement interpretation, incident history with vendors |
| Product / Business Unit Owner | Speed to market, feature completeness | Bias toward "buy" if it accelerates roadmap, "build" if differentiation is claimed | Customer requirements, competitive positioning |
| Operations / Platform Team | Long-term maintainability, on-call burden | Bias toward "buy" (reduces ongoing ops load) unless build increases their scope/headcount | Historical incident data, maintenance cost of existing systems |
| Executive Sponsor / CFO/CTO | Strategic alignment, portfolio-level resource allocation | Neutral in principle, but influenced by political capital and prior public commitments | Cross-functional visibility, board-level strategic priorities |

Each role's stated bias is a tendency, not a certainty — `[Inference]` the direction and strength of bias varies by individual incentive structure (e.g., an engineering leader compensated on team size behaves differently from one compensated on system reliability).

### Formalizing Decision Rights: The RACI Model

A **RACI matrix** (Responsible, Accountable, Consulted, Informed) is the most common tool for making decision rights explicit in a make-or-buy process.

- **Responsible**: The party who performs the analysis (builds the TCO model, gathers vendor quotes, runs technical proof-of-concept). Often a technical lead or a cross-functional analyst.
- **Accountable**: The single individual who owns the final decision and is answerable for its outcome. Critically, RACI requires exactly one Accountable party per decision — ambiguity here is the single most common cause of stalled or reversed make-or-buy decisions.
- **Consulted**: Stakeholders whose input is solicited before the decision (two-way communication) but who do not hold veto power — typically security, legal, and affected engineering teams.
- **Informed**: Stakeholders notified of the decision after it is made (one-way communication) — typically adjacent teams whose systems will integrate with the outcome.

**Example RACI for a Mid-Sized Organization**

| Activity | Eng Lead | CTO | Finance | Procurement | Security | Product Owner |
| --- | --- | --- | --- | --- | --- | --- |
| Build TCO model | R | I | C | C | I | C |
| Approve budget threshold | I | C | A | I | I | I |
| Final build/buy decision | C | A | C | C | C | C |
| Vendor contract negotiation | I | I | C | R/A | C | I |
| Security sign-off (if buy) | I | I | I | I | A | I |

Note that decision rights can be activity-specific: the CTO may be Accountable for the overall build/buy call, while Procurement is separately Accountable for contract terms once "buy" is selected, and Security is Accountable for the go/no-go gate on vendor risk regardless of who made the initial recommendation.

### Decision Rights Frameworks Beyond RACI

**DACI (Driver, Approver, Contributors, Informed)**

A variant popularized in product organizations, DACI separates the "Driver" (who runs the process, analogous to Responsible) from the "Approver" (analogous to Accountable), and is often preferred when the analysis and the approval sit in genuinely different organizational functions — e.g., a Driver in engineering and an Approver in the C-suite.

**RAPID (Recommend, Agree, Perform, Input, Decide)**

Developed for more contested, cross-functional strategic decisions, RAPID separates "Recommend" (who proposes the option) from "Decide" (who has final authority), and explicitly includes an "Agree" role — a party whose formal sign-off is required (often legal or compliance), distinct from parties who are merely "Input" (consulted but non-binding). `[Inference]` RAPID is more commonly seen in larger, more mature organizations because it presumes the organizational bandwidth to run a more elaborate consensus process; smaller organizations often collapse Recommend/Agree/Decide into one or two people.

### Governance Structures at Different Decision Thresholds

**Key Points**

Organizations typically tier decision rights by dollar value or risk level of the make-or-buy decision, rather than applying identical governance to every decision:

```mermaid
flowchart TD
    A[Make-or-Buy Decision Identified] --> B{Estimated Total Cost}
    B -->|Below Team Threshold e.g. under $10K/yr| C[Team Lead Decides Directly]
    B -->|Mid-Range e.g. $10K-$100K/yr| D[Department Head Approval + Finance Review]
    B -->|High-Value e.g. above $100K/yr or multi-year commitment| E[Architecture Review Board + Executive Sponsor Sign-off]
    E --> F{Touches Regulated Data or Core IP?}
    F -->|Yes| G[Add Legal + Security Formal Gate]
    F -->|No| H[Standard ARB Approval]
    C --> I[Document Decision + Rationale]
    D --> I
    G --> I
    H --> I
```

The thresholds themselves ($10K, $100K in the illustration above) are organization-specific policy parameters, not universal constants, and are typically set by finance governance policy scaled to overall budget size.

### Common Misalignments and Failure Modes

- **Accountable-Responsible Collapse**: When the same individual (frequently an engineering lead) is both Responsible for producing the TCO analysis and de facto Accountable for the decision, there is a structural conflict of interest — the person building the model has a professional incentive (interesting work, career growth) to favor "build," and no independent check exists. Best practice separates these roles even when both sit in engineering, e.g., by requiring finance sign-off as a formal gate.
- **Silent Veto via Non-Response**: A stakeholder formally "Consulted" who never responds to a request for input, and whose silence is retroactively treated as tacit approval, can lead to a decision being reversed later when that stakeholder raises objections after the fact (e.g., security discovering post-hoc that a "buy" vendor does not meet compliance requirements). Formal processes should specify a response SLA and an escalation path for non-response, not treat silence as consent.
- **Procurement-Engineering Adversarial Dynamic**: In organizations where procurement's KPIs are tied to negotiated cost savings on vendor contracts, and engineering's KPIs are tied to shipped features, the two functions can develop structurally opposed incentives on a given make-or-buy call — procurement pushing "buy" to demonstrate contract wins, engineering pushing "build" to demonstrate technical capability — independent of which option is actually lower TCO. `[Speculation]` Some organizations mitigate this by shifting procurement incentives toward total lifecycle cost outcomes rather than negotiated unit price, though the prevalence of this practice is not well documented.
- **Executive Override Without Process**: An executive sponsor invoking positional authority to reverse a decision reached through the formal process, without engaging the established Consulted/Informed stakeholders, undermines the credibility of the governance framework for future decisions and can result in stakeholders disengaging from future analysis efforts ("why bother building a rigorous model if it gets overridden anyway").
- **Missing Change-Control Stakeholder**: Decision rights are often defined only for the initial make-or-buy call, with no formal Accountable party assigned for *revisiting* the decision when circumstances change (e.g., vendor pricing increases substantially, or the "core competency" classification shifts). This creates decision inertia — options remain locked in long after the original justification has eroded.

### Stakeholder Engagement Timing

**Key Points**

- **Early engagement (during TCO model construction)**: Security, legal, and operations should ideally be consulted while the model is being built, not after a recommendation is finalized — late-stage security objections (e.g., a preferred vendor fails a required certification) are a common and costly source of rework.
- **Mid-process engagement (option validation)**: Procurement should validate vendor pricing assumptions and negotiate preliminary terms before the final decision is presented, since list pricing used in early TCO estimates is frequently negotiable by 15–30%. `[Unverified]` This percentage range is a commonly cited industry rule of thumb rather than a rigorously sourced statistic and varies significantly by vendor, contract size, and negotiating leverage.
- **Late-stage engagement (ratification)**: Executive sponsors typically engage at the ratification stage, reviewing a completed analysis rather than participating in its construction — their role is oversight and resource commitment authority, not analytical input.

### Documenting Decision Rights: The Decision Record

A well-formed decision record for a make-or-buy call should capture, at minimum:

- **Decision Statement**: The specific system/capability in scope.
- **Accountable Party**: Named individual, not just a role/title.
- **Options Considered**: Including options rejected early, with brief rationale.
- **Consulted Stakeholders and Their Input**: Documented even when input was not ultimately followed, to preserve institutional memory of dissent.
- **Decision Rationale**: Explicit linkage back to the TCO model and any non-quantitative factors (strategic control, regulatory constraint) that influenced the outcome.
- **Review Trigger Conditions**: Explicit conditions under which the decision should be revisited (e.g., vendor price increase beyond X%, internal team attrition of key build-option personnel, core-competency reclassification).

**Related Topics**

- RACI/DACI/RAPID Frameworks Applied to Broader IT Governance Decisions
- Conflict of Interest Management in Technical Decision-Making
- Vendor Risk Assessment and Security Sign-Off Processes
- Escalation Path Design for Stalled Cross-Functional Decisions
- Decision Record Templates and Institutional Knowledge Retention
- Incentive Alignment Between Procurement KPIs and Total Lifecycle Cost Outcomes
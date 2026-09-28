## Outsourcing Failure and Backsourcing Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) and Make-or-Buy analysis in the context of **backsourcing** — the reversal of a prior outsourcing decision, bringing a previously outsourced function back in-house after the original arrangement failed to deliver expected value. Backsourcing scenarios provide a particularly instructive lens for TCO practice because they surface the gap between *projected* TCO at the time of the original outsourcing decision and *realized* TCO once the arrangement was operating, along with the additional transition costs incurred specifically because the first Make-or-Buy decision did not perform as modeled.

### Case Background

**Company profile**: A mid-sized financial services company outsourced its customer support and back-office claims processing function to a third-party Business Process Outsourcing (BPO) provider four years ago, projecting a 22% cost reduction versus continued in-house operation.

**What went wrong**: Over the subsequent four years, the company experienced escalating quality issues (rising customer complaint rates and claims processing error rates), unplanned cost escalation beyond the original contract terms (change-order fees for process modifications not anticipated in the original scope), and declining service-level agreement (SLA) performance that the BPO provider failed to remediate despite repeated escalation.

**Decision trigger**: A board-level review, prompted by a serious claims-processing error with regulatory implications, initiates a formal reassessment of whether to remain with the BPO provider, switch providers, or bring the function back in-house (backsource).

### Step 1: Reconstruct the Original TCO Projection vs. Realized Cost

A critical first step in any backsourcing analysis is an honest reconciliation between what was originally projected and what actually occurred — this reconciliation itself becomes a key input for calibrating the new decision's risk assumptions:

| Cost Element | Original Projection (Annual) | Realized Actual (Annual, Year 4) | Variance |
| --- | --- | --- | --- |
| Base BPO contract fee | $2,400,000 | $2,400,000 | On plan |
| Change-order/scope-modification fees | $0 (not anticipated) | $485,000 | +$485,000 |
| Internal oversight/vendor management team | $180,000 (2 FTE) | $340,000 (3.5 FTE — scaled up due to escalating issues) | +$160,000 |
| Quality remediation cost (rework, customer credits/goodwill) | $0 (not anticipated) | $295,000 | +$295,000 |
| Regulatory/compliance risk exposure (realized, one incident) | $0 (not anticipated) | $620,000 (one-time, current year) | +$620,000 |
| **Total Realized vs. Projected Gap** | **$2,580,000** | **$4,140,000** | **+$1,560,000 (60% above original projection)** |

This reconciliation demonstrates a pattern common in outsourcing failure post-mortems: the original TCO model's omission of change-order fees, escalating oversight burden, and quality-remediation/compliance risk costs — all categories that a more rigorous risk-adjusted TCO model (of the kind covered elsewhere in this curriculum) would have explicitly attempted to quantify probabilistically rather than assuming as zero. [Inference — this reconciliation is illustrative and constructed for this case study; real backsourcing decisions should be grounded in the specific organization's actual contract history and cost records]

### Step 2: Model the Backsourcing Transition Cost

| Transition Cost Category | Estimated One-Time Cost |
| --- | --- |
| Recruitment and hiring (rebuilding an internal team of 45 FTE) | $540,000 |
| Training and knowledge transfer from outgoing BPO provider | $210,000 |
| Systems/technology re-platforming (BPO used proprietary case management system) | $380,000 |
| Facilities and workstation setup for insourced team | $165,000 |
| Contract termination/exit fees per original BPO agreement | $310,000 |
| Parallel-run cost (BPO and internal team operating simultaneously during transition) | $295,000 |
| Project management and change management | $120,000 |
| **Total Backsourcing Transition Cost** | **$2,020,000** |

Backsourcing transitions frequently carry higher one-time transition costs than the original outsourcing transition did, since the company must not only rebuild internal capability but also extract itself from the vendor's proprietary systems and contract terms — a pattern that argues for including realistic exit-cost provisions in any *original* outsourcing contract, a lesson this case study directly illustrates in hindsight. [Inference — this pattern is a commonly observed characteristic of backsourcing cases in industry practice rather than a universal rule]

### Step 3: Compare Forward-Looking TCO — Continue BPO vs. Backsource vs. Switch Provider

The board considers three forward options, each modeled over a 5-year horizon:

```mermaid
flowchart TD
    A[Backsourcing Decision Point] --> B[Option 1: Remain with Current BPO - Renegotiated Terms]
    A --> C[Option 2: Switch to Alternative BPO Provider]
    A --> D[Option 3: Backsource - Bring Function In-House]
    B --> E[Risk: Same Provider, Track Record of Underperformance]
    C --> F[Risk: New Vendor Transition Cost Plus Unproven Track Record]
    D --> G[Risk: Rebuild Cost Plus Loss of Any Genuine BPO Scale Efficiency]
    E --> H[5-Year Risk-Adjusted TCO Comparison]
    F --> H
    G --> H
    H --> I[Board Decision]
```

| Option | Estimated 5-Year TCO (Risk-Adjusted) | Key Risk Consideration |
| --- | --- | --- |
| Remain with current BPO (renegotiated) | $21.8M | Track record of underperformance; renegotiation may not resolve root causes |
| Switch to alternative BPO provider | $19.6M | New vendor transition cost plus unproven performance risk with this specific company's workflows |
| Backsource (bring in-house) | $18.4M | Higher one-time transition cost, but eliminates ongoing vendor-management/quality-remediation risk exposure and regulatory risk tied to third-party control gaps |

The risk-adjusted comparison incorporates a probability-weighted allowance for recurrence of the categories of unplanned cost experienced in the original arrangement (change orders, quality remediation, compliance exposure), applying a lower recurrence probability to the Backsource option since the company retains direct operational control, a moderate probability to the Switch option (new vendor, unproven for this company), and the highest recurrence probability to the Remain option given the demonstrated track record. [Inference — illustrative constructed figures; a real analysis would derive these risk-adjustment weightings from structured vendor due diligence and the company's own documented performance history rather than assumed proportions]

### Step 4: Root Cause Assessment — Why the Original Decision Underperformed

A rigorous backsourcing case should include explicit root-cause analysis, distinguishing between failures attributable to (a) a flawed original decision analysis, (b) sound analysis but poor vendor selection/management, or (c) unforeseeable external change:

- **Original TCO model gaps**: The original business case did not incorporate risk-adjusted contingency for change-order fees, quality-remediation cost, or compliance exposure — treating the projected 22% savings as a point estimate rather than a probability-weighted range, a methodological gap directly addressed by the risk-adjusted TCO frameworks covered elsewhere in this curriculum.
- **Governance and oversight gaps**: The internal vendor-management function was understaffed relative to the complexity of the outsourced process, limiting the company's ability to detect and escalate quality issues early rather than allowing them to compound over four years.
- **Contractual gaps**: The original contract lacked sufficiently detailed SLA remediation triggers and change-order pricing caps, leaving the company with limited contractual leverage once issues emerged.
- **Vendor-specific factors**: Some portion of the underperformance appears attributable to vendor-specific execution failures rather than the outsourcing model itself being inherently unsuitable for this function — a distinction that matters because it informs whether "Switch provider" remains a viable option or whether the function is simply poorly suited to third-party BPO delivery in this company's specific regulatory context. [Inference — apportioning root cause between model failure, governance failure, contract failure, and vendor-specific failure requires case-specific investigation; the relative weighting given here is illustrative]

### Outcome

The board selects Backsourcing, weighing the risk-adjusted TCO advantage alongside the specific regulatory risk profile of the claims-processing function — concluding that direct operational control provides materially better regulatory risk management for this specific process, even though the cost advantage over the Switch-provider option is comparatively modest. The decision is paired with two structural changes to prevent recurrence of the original failure pattern:

- A strengthened internal governance function (a formal vendor/process risk committee) applied to any future outsourcing decisions across the company, not just this function.
- A revised standard outsourcing contract template requiring explicit change-order pricing caps and quantified SLA remediation triggers for any future outsourcing arrangement.

### Key Lessons from This Case

- **Original TCO models should explicitly quantify categories often assumed to be zero**: Change-order risk, quality-remediation cost, and compliance exposure should be modeled probabilistically rather than omitted, as their omission was a central driver of this case's cost overrun.
- **Backsourcing carries its own substantial transition cost**: Reversing an outsourcing decision is not cost-free; realistic exit-cost planning should ideally be built into the *original* outsourcing contract rather than discovered only when backsourcing becomes necessary.
- **Root cause analysis should distinguish model failure from execution failure**: The appropriate remedy differs materially depending on whether the original TCO analysis was methodologically flawed, governance was inadequate, contract terms were weak, or the specific vendor simply underperformed — conflating these can lead to the wrong corrective action.
- **Regulatory/compliance risk exposure can be a decisive, not merely a supporting, factor**: In regulated industries, the qualitative weight of direct operational control over compliance-sensitive functions can justify a decision even when it is not the largest quantitative cost advantage among the options considered.

### Related Topics

- Risk-Adjusted TCO Modeling and Contingency for Contractual Change-Order Exposure
- SLA Design and Remediation Trigger Contract Structuring
- Vendor Governance and Internal Oversight Capacity Planning
- Root Cause Analysis Frameworks for Outsourcing Underperformance
- Regulatory and Compliance Risk in Third-Party Process Control
- Exit Cost Planning as a Mandatory Original-Contract Provision
- Contract Manufacturing Transition Case Study (parallel transition-cost patterns)
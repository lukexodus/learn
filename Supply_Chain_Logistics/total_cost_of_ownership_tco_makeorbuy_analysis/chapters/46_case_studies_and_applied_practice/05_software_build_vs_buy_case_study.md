## Software Build vs Buy Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) analysis for a mid-sized logistics company deciding whether to build a custom warehouse management system (WMS) internally or purchase/license a commercial off-the-shelf (COTS) solution. Software build-vs-buy is among the most common Make-or-Buy decisions in modern organizations, distinguished from physical asset or manufacturing decisions by unique cost patterns: high customization value but significant ongoing maintenance burden for "Build," versus lower initial cost but recurring licensing and configuration-limitation costs for "Buy."

### Case Background

**Company profile**: A regional logistics company operates three distribution centers and currently manages warehouse operations using a combination of spreadsheets and an aging, heavily customized legacy system nearing end of vendor support.

**Decision trigger**: The legacy system's vendor has announced end-of-life support within 18 months, forcing a replacement decision rather than continued patching of the existing system.

**Candidate options**:

- **Build**: Develop a custom WMS in-house, tailored precisely to the company's specific workflows.
- **Buy**: License a commercial COTS WMS platform, likely requiring some business process adaptation to fit the vendor's standard workflows.

### Step 1: Establish the Build Option Cost Structure

| Cost Element | Build (Year 1) | Build (Ongoing, Annual) |
| --- | --- | --- |
| Development team (6 engineers, fully loaded, 14-month build) | $980,000 | N/A (one-time) |
| Product/UX design and business analysis | $145,000 | N/A (one-time) |
| Infrastructure/hosting during development | $60,000 | $85,000/year (production hosting) |
| Third-party integrations (barcode scanners, carrier APIs, ERP connectors) | $120,000 | $18,000/year (API maintenance) |
| Ongoing maintenance and feature development team (2.5 FTE post-launch) | N/A | $375,000/year |
| Security and compliance audits | $35,000 | $40,000/year |
| **Total Build Cost** | **$1,340,000** | **$518,000/year** |

**Key risk flag**: Software development projects, particularly custom builds, carry well-documented schedule and cost overrun risk. The team applies a contingency-adjusted estimate: rather than treating the $1.34M Year 1 figure as fixed, the team incorporates a 25% schedule/cost contingency based on the company's own historical project performance on comparable internal software initiatives, yielding an adjusted Year 1 estimate of approximately $1.675M. [Inference — the appropriate contingency percentage is organization- and project-specific; this figure reflects this company's own historical pattern rather than a universal industry benchmark]

### Step 2: Establish the Buy Option Cost Structure

| Cost Element | Buy (Year 1) | Buy (Ongoing, Annual) |
| --- | --- | --- |
| Software license/subscription (per-user, 85 warehouse users) | $255,000 | $255,000/year |
| Implementation and configuration services (vendor-provided) | $310,000 | N/A (one-time) |
| Data migration from legacy system | $95,000 | N/A (one-time) |
| Business process adaptation/change management | $140,000 | N/A (largely one-time) |
| Third-party integration configuration (using vendor's integration framework) | $65,000 | $12,000/year (integration support) |
| Internal administration/configuration team (1 FTE) | N/A | $135,000/year |
| Vendor support/maintenance contract | Included in license | Included in license |
| **Total Buy Cost** | **$865,000** | **$402,000/year** |

### Step 3: Five-Year Discounted TCO Comparison

$$TCO_{Build} = C_{Y1,adjusted} + \sum_{t=1}^{4} \frac{C_{ongoing,build}}{(1+r)^t}$$



$$TCO_{Buy} = C_{Y1} + \sum_{t=1}^{4} \frac{C_{ongoing,buy}}{(1+r)^t}$$

Using an 8% discount rate over a 5-year total horizon (Year 1 upfront, Years 2–5 ongoing):

$$TCO_{Build} = \$1{,}675{,}000 + \sum_{t=1}^{4} \frac{\$518{,}000}{(1.08)^t} \approx \$1{,}675{,}000 + \$1{,}715{,}000 \approx \$3{,}390{,}000$$



$$TCO_{Buy} = \$865{,}000 + \sum_{t=1}^{4} \frac{\$402{,}000}{(1.08)^t} \approx \$865{,}000 + \$1{,}331{,}000 \approx \$2{,}196{,}000$$

Under this constructed comparison, the Buy option shows a substantially lower five-year TCO, driven primarily by the large upfront development cost and contingency-adjusted risk in the Build option. [Inference — illustrative figures constructed for this case study; real analyses must use vendor-specific quotes, actual internal engineering cost rates, and organization-specific contingency assumptions]

```mermaid
flowchart TD
    A[Software Build vs Buy Decision] --> B[Step 1: Model Build Cost Structure with Contingency]
    A --> C[Step 2: Model Buy Cost Structure]
    B --> D[Step 3: Five-Year Discounted TCO Comparison]
    C --> D
    D --> E{TCO Clearly Favors One Option?}
    E -- Buy Favored on Cost --> F[Step 4: Assess Customization Gap and Strategic Fit]
    E -- Build Favored on Cost --> F
    F --> G[Final Recommendation]
```

### Step 4: Beyond Cost — Customization Gap and Strategic Fit Assessment

A pure TCO comparison, while favoring Buy in this case, is incomplete without assessing whether the COTS solution can actually meet the company's operational requirements:

- **Customization gap analysis**: The team conducts a structured gap analysis comparing the COTS platform's standard workflow capabilities against the company's current (often historically accumulated, not necessarily optimal) processes. This reveals that approximately 15% of current workflow steps have no direct equivalent in the standard COTS configuration, requiring either paid customization (increasing Buy cost), business process change (operational disruption cost, not fully captured in the financial TCO model), or acceptance of a workflow gap.
- **Vendor lock-in and switching cost**: Adopting a COTS platform, particularly one using proprietary data structures or workflow logic, introduces future switching cost risk analogous to the vendor lock-in concern raised in cloud migration and public sector procurement contexts. The team specifically evaluates the vendor's data export capabilities and contract terms governing data portability at contract termination.
- **Strategic differentiation question**: Management assesses whether warehouse management process design is a genuine competitive differentiator for this company, or a largely commoditized operational function best served by proven, widely adopted commercial software. In this case, management concludes that warehouse execution efficiency is operationally important but not a market-differentiating capability — supporting a Buy-oriented strategic lean that aligns with the cost-based conclusion.
- **Time-to-value**: The Buy option's shorter implementation timeline (an estimated 7 months to go-live versus 14+ months for Build) is weighted heavily given the hard 18-month legacy system end-of-life deadline, since a Build option carries meaningfully higher schedule risk relative to that deadline.

### Step 5: Risk-Adjusted Consideration

| Risk Factor | Build Exposure | Buy Exposure |
| --- | --- | --- |
| Schedule risk relative to 18-month legacy deadline | High (14-month plan with limited buffer; software project overruns are common) | Lower (7-month implementation plan provides more schedule buffer) |
| Customization/requirements-fit risk | Low (built to spec) | Moderate (15% workflow gap identified) |
| Key-person/knowledge-retention risk | Moderate (custom system depends on retained institutional knowledge of the original build team) | Lower (vendor-supported platform with broader talent pool for administration) |
| Vendor viability/lock-in risk | None (no external vendor dependency) | Moderate (dependent on vendor's continued market viability and contract terms) |

This risk comparison illustrates that Build and Buy each carry distinct, non-overlapping risk profiles rather than one option being uniformly safer — the decision requires management to weigh which specific risks it is more willing to accept given its own risk tolerance and mitigation capacity. [Inference — risk severity ratings reflect this case's constructed scenario and are illustrative rather than universal to all software Build-vs-Buy decisions]

### Outcome

Based on the combined quantitative TCO advantage, faster time-to-value against the hard legacy-deadline constraint, and the strategic assessment that warehouse execution is not a core differentiator, the company selects the Buy option, with two specific risk-mitigation commitments incorporated into the vendor contract:

- Contractually guaranteed data export/portability terms to reduce long-term vendor lock-in exposure.
- A phased implementation approach prioritizing the highest-value workflow gaps for paid customization first, deferring lower-priority gaps to a post-launch phase to protect the go-live timeline against the legacy system deadline.

### Key Lessons from This Case

- **Contingency-adjusted estimation is essential for Build options**: Raw development cost estimates without a schedule/cost overrun contingency systematically understate Build's true expected cost, given the well-documented tendency of custom software projects to exceed initial estimates.
- **A pure cost comparison must be paired with a customization gap analysis**: TCO favoring Buy is not sufficient justification alone if the COTS platform cannot meet a meaningful share of operational requirements; the gap analysis is what confirms the cost conclusion is operationally viable.
- **Hard external deadlines (like a legacy system's end-of-life date) are a legitimate and often decisive input**: Schedule risk relative to a fixed deadline can outweigh a marginal cost difference between options.
- **Vendor lock-in risk in Buy decisions should be actively negotiated, not just accepted**: Specific contract terms (data portability guarantees) can materially reduce this risk category without requiring the decision itself to change.

### Related Topics

- Software Development Cost Estimation and Overrun Contingency Practices
- Vendor Lock-In Risk and Data Portability Contract Terms
- Customization Gap Analysis for COTS Software Selection
- Change Management for Business Process Adaptation to Vendor Workflows
- Time-to-Value as a Decision Criterion Under Hard Deadline Constraints
- Cloud Migration TCO Case Study (parallel vendor lock-in considerations)
- Strategic Core Competency Assessment in Make-or-Buy Decisions
## Public-Private Partnerships and Value for Money


### Overview

Public-Private Partnerships and Value for Money addresses the specific analytical framework governments use to evaluate whether a Public-Private Partnership (PPP) structure — introduced in the discussion of Privatization and Concession Models as an arrangement combining private capital and expertise with government oversight to develop or operate public infrastructure — represents better value than continued public provision. Value for Money (VfM) analysis is the formal methodology many jurisdictions require before committing to a PPP, providing a structured, auditable basis for what would otherwise be a highly consequential, long-term, and often politically contested decision.

### What Value for Money Analysis Evaluates

Value for Money analysis compares the projected lifetime cost and risk profile of a Public Sector Comparator (PSC) — a hypothetical model of how the project would be delivered through conventional public procurement and financing — against the projected cost and risk profile of the proposed PPP structure, adjusted for risk transfer and other qualitative factors not captured in raw cost comparison.

- **Public Sector Comparator (PSC)**: A constructed baseline estimate of what the project would cost if delivered through traditional public financing and operation, including estimated risk costs the government would bear under that approach
- **PPP bid cost**: The cost proposed by private bidders for delivering the same project scope, including their financing costs, operational costs, and profit margin
- **Risk-adjusted comparison**: Both scenarios are adjusted for the estimated cost of risks each party would bear under that delivery model, since risk transfer is often central to the argument for PPP structures

```mermaid
flowchart TD
    A["Major Infrastructure/
Service Project Identified"] --> B["Construct Public Sector
Comparator (PSC) Baseline"]
    B --> C["Solicit PPP Bids from
Private Consortiums"]
    C --> D["Adjust Both PSC and
PPP Bids for Risk
Allocation Differences"]
    D --> E{"Risk-Adjusted PPP Cost
Lower Than Risk-Adjusted
PSC Cost?"}
    E -- Yes --> F["VfM Analysis Supports
Proceeding with PPP"]
    E -- No --> G["VfM Analysis Favors
Conventional Public
Procurement"]
    F --> H["Proceed to Detailed
Contract Negotiation"]
    G --> I["Proceed with Traditional
Public Procurement Path"]
```

### Core Components of Value for Money Analysis

**Risk Identification and Quantification**

- Identifying specific project risks (construction cost overrun, schedule delay, demand/usage risk, operational cost escalation, regulatory change) and estimating their probability and financial impact under each delivery scenario
- Risk quantification is often the most methodologically contested element of VfM analysis, since assigning monetary values to probabilistic future risks involves significant estimation judgment

**Discount Rate Selection**

- The discount rate used to calculate present value of future costs materially affects the comparison outcome; governments typically have access to lower borrowing costs than private consortiums, which affects how the comparison should be framed
- [Unverified] There is genuine, ongoing debate in public finance and policy literature regarding the appropriate discount rate methodology for VfM comparisons, particularly regarding whether the government's lower cost of borrowing should be used directly or adjusted to reflect the risk profile of the specific cash flows being discounted; this is a contested methodological question rather than a settled matter.

**Qualitative Factors Beyond Direct Cost Comparison**

- Innovation and efficiency incentives potentially unlocked by private-sector operational expertise and profit motive
- Service quality and performance incentive alignment through contractually specified performance standards
- Flexibility considerations and the value (or cost) of long-term contractual commitment

**Sensitivity Analysis**

- Given the significant estimation uncertainty in constructing both the PSC and risk quantification, robust VfM analysis typically includes sensitivity testing across a range of assumptions rather than relying on a single point estimate

### Comparative Analysis: VfM Methodology Considerations

| Analytical Element | Challenge | Mitigation Approach |
| --- | --- | --- |
| Constructing the Public Sector Comparator | Hypothetical baseline requires estimating a project that will never actually be built this way | Use of standardized cost benchmarks and historical project data from comparable public projects |
| Risk quantification | Assigning monetary values to probabilistic future risks is inherently uncertain | Structured risk workshops with subject matter experts; reference to historical risk realization data where available |
| Discount rate selection | Materially affects comparison outcome; methodologically contested | Sensitivity analysis across multiple discount rate assumptions; transparency about methodology chosen |
| Optimism bias in cost estimation | Both PSC and PPP bid estimates may be subject to systematic underestimation of costs and overestimation of benefits | Application of standardized optimism bias adjustment factors, where such frameworks exist in the jurisdiction |
| Qualitative factor weighting | Innovation, flexibility, and service quality benefits are difficult to monetize precisely | Structured qualitative scoring frameworks alongside quantitative VfM comparison, rather than relying on quantitative analysis alone |

### TCO Modeling: Value for Money Formalization

$$VfM = PV(PSC_{risk-adjusted}) - PV(PPP_{risk-adjusted})$$

Where:

$$PV(PSC_{risk-adjusted}) = \sum_{t=1}^{n} \frac{C_{construction,t} + C_{operation,t} + C_{retained\_risk,t}}{(1+r_{public})^t}$$



$$PV(PPP_{risk-adjusted}) = \sum_{t=1}^{n} \frac{C_{payment\_to\_operator,t} + C_{government\_retained\_risk,t} + C_{contract\_monitoring,t}}{(1+r_{public})^t}$$

- A positive $VfM$ result (PSC cost exceeds PPP cost on a risk-adjusted basis) is generally interpreted as supporting proceeding with the PPP structure, though the result should be considered alongside the qualitative factors and sensitivity analysis discussed above rather than treated as a mechanically decisive figure.
- $C_{retained\_risk,t}$ and $C_{government\_retained\_risk,t}$ represent the core distinguishing variables between the two scenarios: the PSC calculation assumes government retains most project risks (as it would under conventional procurement), while the PPP calculation reflects risks contractually transferred to the private operator, with government retaining only specifically negotiated residual risks.
- [Inference] Because $C_{retained\_risk,t}$ estimation involves substantial judgment, VfM analysis outcomes can be sensitive to the specific risk quantification assumptions used, which is why methodological transparency and independent review of VfM analyses are widely considered important safeguards against analyses being constructed (deliberately or inadvertently) to favor a predetermined conclusion.

### Worked Example: Hospital Facility PPP Value for Money Assessment

A government health authority evaluates whether to deliver a new hospital facility through conventional public procurement or a Design-Build-Finance-Operate (DBFO) PPP structure.

1. **Public Sector Comparator construction**: The health authority estimates construction cost, financing cost (based on government borrowing rates), and ongoing facilities management cost under conventional public delivery, incorporating estimated costs for risks the government would retain (construction delay, cost overrun, long-term maintenance backlog risk).
2. **PPP bid risk-adjustment**: Private consortium bids for the DBFO structure are evaluated not just on headline bid price, but adjusted to reflect which specific risks (construction risk, availability/performance risk, long-term maintenance risk) are contractually transferred to the private consortium under the proposed structure.
3. **Sensitivity analysis**: Given significant uncertainty in risk quantification and discount rate selection, the health authority conducts sensitivity analysis testing how the VfM conclusion changes under different discount rate and risk-cost assumptions, rather than relying on a single point estimate.

**Key Points**

- The comparison's outcome depends heavily on how specific risks are quantified and which discount rate is applied, meaning transparent methodology disclosure is important for the analysis to be genuinely useful for accountability purposes rather than simply justifying a predetermined preference.
- Sensitivity analysis across key assumptions provides a more robust basis for decision-making than a single-point VfM calculation, given the inherent estimation uncertainty in constructing both scenarios.
- [Unverified] The specific figures, risk categories, and outcome of any real VfM analysis are highly project- and jurisdiction-specific; this worked example illustrates the analytical framework rather than a benchmarked or typical numerical outcome.

### Governance and Methodological Safeguards

- **Independent review of VfM methodology**: Given the significant judgment involved in constructing both the PSC and risk quantification, independent review (by an audit office, independent economic consultant, or oversight body) helps guard against analyses being structured to favor a predetermined outcome
- **Transparent publication of methodology and assumptions**: Publishing the discount rate, risk quantification approach, and key assumptions used in a VfM analysis supports public accountability and allows external scrutiny of the analytical basis for a major public commitment
- **Standardized guidance frameworks**: Many jurisdictions with established PPP programs have developed standardized VfM methodology guidance to promote consistency and reduce the risk of ad hoc, inconsistent analytical approaches across different projects
- **Post-project VfM outcome tracking**: Comparing actual realized costs and outcomes against original VfM projections after project completion provides a feedback mechanism to improve future VfM methodology and assumptions, though this practice is not universally implemented across jurisdictions

### Risk Considerations

- **Methodological contestability**: Because VfM analysis involves significant estimation judgment (particularly around risk quantification and discount rates), critics of specific PPP decisions frequently challenge the underlying VfM analysis rather than the PPP concept itself, and these methodological disputes are often genuinely unresolved rather than reflecting clear analytical error
- **Optimism bias and strategic misrepresentation risk**: Both public sector cost estimates and private bid estimates can be subject to systematic optimism bias or, in some documented cases, strategic underestimation to secure project approval or contract award, which standardized bias-adjustment frameworks attempt to address but may not fully eliminate
- **Discount rate sensitivity**: Given that government borrowing rates are often lower than private financing costs, the choice of discount rate can substantially influence whether a PPP appears favorable, making this a particularly consequential and contested methodological choice
- **Post-hoc outcome divergence from projections**: [Unverified] Some evaluations of completed PPP projects across various jurisdictions have found realized costs or outcomes diverging from original VfM projections, though the direction, magnitude, and generalizability of such divergence is contested in policy literature and varies substantially by project, sector, and jurisdiction, and should not be assumed to follow a consistent pattern
- **Qualitative factor subjectivity**: Value attributed to innovation, service quality improvements, or flexibility considerations involves inherently more subjective judgment than direct cost figures, creating room for legitimate disagreement about appropriate weighting even among analysts using the same underlying data

**Next Steps**

- Privatization and Concession Models
- Public Procurement Rules and Transparency
- Risk Allocation and Contract Structuring in Long-Term Infrastructure Agreements
- Total Cost of Ownership (TCO) Modeling for Public Sector Services
- Public Sector Outsourcing and Contracting Out
- Independent Audit and Oversight Mechanisms for Government Contracts
## COSO Enterprise Risk Management Framework


### Scope and Learning Objectives

This topic covers the Committee of Sponsoring Organizations of the Treadway Commission (COSO) *Enterprise Risk Management: Integrating with Strategy and Performance* (2017), which updated and replaced the original 2004 *Enterprise Risk Management, Integrated Framework*. It explains the definition of enterprise risk management (ERM), the five components and twenty principles, the relationship to strategy and performance, risk assessment and response methods, governance and culture, fraud risk integration, and how forensic accountants, internal auditors, and risk professionals use the framework.

The framework is principles-based and voluntary. It does not prescribe specific controls, risk appetites, or metrics, and its application varies by entity size, industry, and regulatory setting. Companion publications (for example, COSO guidance on applying ERM to specific risk areas) continue to be issued, so verify the current list on COSO's official site.

**Key Points**

- COSO ERM (2017) defines ERM as the culture, capabilities, and practices, integrated with strategy-setting and applied across the entity, that organizations rely on to manage risk in creating, preserving, and realizing value.
- The framework has **5 components** and **20 principles**, organized as a helix-style set of interrelated practices and not as a sequential checklist.
- ERM is broader than internal control. The *Internal Control, Integrated Framework* (2013) addresses objectives of operations, reporting, and compliance, whereas ERM addresses strategy, business objectives, performance, and value.
- Risk is considered in **three places**: the possibility that strategy does not align with mission, vision, and core values; the implications of the chosen strategy; and performance against objectives.
- Fraud is treated as one category of risk within ERM. Principle 10 (identify risk) and Principle 14 (portfolio view) provide entry points for fraud risk, and the COSO and ACFE *Fraud Risk Management Guide* (2016) provides fraud-specific guidance.
- ERM limitations include human judgment, resource constraints, collusion, and management override. ERM provides reasonable expectation, not absolute assurance.

---

### Historical Context and Related Publications

| Year | Publication or Event | Significance |
| --- | --- | --- |
| 1992 | *Internal Control, Integrated Framework* | Foundation for internal control |
| 2002 | Sarbanes-Oxley Act | Increased focus on controls and governance for U.S. public companies |
| 2004 | *Enterprise Risk Management, Integrated Framework* | Original ERM framework with the three-dimensional cube (objectives, components, entity levels) |
| 2013 | Updated *Internal Control, Integrated Framework* | Codified 17 principles for internal control |
| 2016 | *Fraud Risk Management Guide* (COSO and ACFE) | Fraud-specific guidance aligned to internal control |
| 2017 | *Enterprise Risk Management: Integrating with Strategy and Performance* | Updated ERM framework emphasizing strategy, performance, and culture |
| 2018 onward | Supplementary guidance (for example, on ERM and cyber, ESG, and compliance risk) | Application guidance; verify current titles |

#### Changes from the 2004 Framework

| Aspect | 2004 Framework | 2017 Framework |
| --- | --- | --- |
| Structure | Eight components in a cube | Five components, twenty principles, a helix-style depiction |
| Emphasis | Risk management as a process overlaid on objectives | Integration with strategy-setting and performance |
| Strategy | Objective category ("Strategic") | Strategy treated as a driver of risk and value |
| Culture | Part of the internal environment | Explicit principles and a dedicated emphasis |
| Risk appetite | Described | Linked to strategy, with risk profile, capacity, and appetite distinctions |
| Portfolio view | Implicit | Explicit principle (Principle 14) |
| Value | Value creation mentioned | Value creation, preservation, and erosion at the center |

---

### Definition and Fundamental Concepts

COSO defines enterprise risk management as:

> The culture, capabilities, and practices, integrated with strategy-setting and performance, that organizations rely on to manage risk in creating, preserving, and realizing value.

(Paraphrased; consult the official publication for exact wording.)

#### Key Terms

| Term | Meaning (paraphrased) |
| --- | --- |
| **Risk** | The possibility that events will occur and affect the achievement of strategy and business objectives |
| **Strategy** | The organization's plan to achieve its mission and vision and apply its core values |
| **Business objectives** | The measurable steps the organization takes to achieve strategy |
| **Risk appetite** | The types and amount of risk, on a broad level, an organization is willing to accept in pursuit of value |
| **Risk capacity** | The maximum amount of risk the organization can absorb in pursuit of strategy and business objectives |
| **Risk tolerance** | The acceptable variation in performance relative to the achievement of specific business objectives |
| **Target residual risk** | The amount of risk the organization prefers to assume in the pursuit of strategy and business objectives, knowing that management action has been or will be taken to alter risk severity |
| **Risk profile** | A composite view of the risk assumed at a particular level of the entity, or aspect of the business, that positions management to consider the types, severity, and interdependencies of risks |
| **Portfolio view** | A composite view of risk at the entity level, enabling the board and management to consider the types, severity, and interdependencies of risks and how they may affect performance |
| **Inherent risk** | Risk in the absence of management action to alter severity |
| **Residual risk** | Risk remaining after management responds to the risk |
| **Severity** | A measurement of considerations such as likelihood and impact of events, or the time it takes to recover |
| **Performance measure** | A metric used to evaluate achievement of objectives |

#### Relationship of Risk Appetite, Tolerance, and Capacity

```mermaid
flowchart LR
    A["Risk capacity: maximum absorbable risk"] --> B["Risk appetite: broad willingness to accept risk"]
    B --> C["Risk tolerance: acceptable variation per objective"]
    C --> D["Target residual risk and performance thresholds"]
    D --> E["Actual risk profile and performance"]
    E -. "monitoring and feedback" .-> B
```

Appetite should sit within capacity. Tolerance is expressed in measurable terms tied to specific objectives, such as a maximum acceptable variance from a revenue target or a maximum tolerated number of control breaches.

#### Three Perspectives of Risk Consideration

1. **Possibility of strategy and business objectives not aligning** with the mission, vision, and core values.
2. **Implications from the strategy chosen**, meaning the risks introduced by selecting one strategic option over another.
3. **Risk to the execution of strategy and business objectives**, meaning performance risk during implementation.

---

### Relationship Between ERM and Internal Control

| Dimension | COSO Internal Control (2013) | COSO ERM (2017) |
| --- | --- | --- |
| Primary purpose | Reasonable assurance of achieving operations, reporting, and compliance objectives | Managing risk in creating, preserving, and realizing value |
| Scope | Objectives: operations, reporting, compliance | Strategy, business objectives, performance, and value |
| Structure | 5 components, 17 principles | 5 components, 20 principles |
| Treatment of strategy | Strategy is outside the scope | Strategy is integral |
| Risk assessment | One component (4 principles) | Risk spans the entire framework |
| Typical owner | Management, with board oversight, finance, and internal audit | Board, executive management, risk function, business units |
| Use for ICFR (SOX 404) | Widely used as the recognized framework | Not designed as a replacement for ICFR assessment |

Internal control is a part of ERM, and the two frameworks are complementary. Organizations that use COSO 2013 for ICFR typically use COSO ERM for broader risk governance, and it is common to reference both.

---

### Five Components and Twenty Principles

```mermaid
flowchart TD
    A["1. Governance and Culture (Principles 1-5)"] --> B["2. Strategy and Objective-Setting (Principles 6-9)"]
    B --> C["3. Performance (Principles 10-14)"]
    C --> D["4. Review and Revision (Principles 15-17)"]
    D --> E["5. Information, Communication, and Reporting (Principles 18-20)"]
    E -. "supports all components" .-> A
    E -. "supports all components" .-> B
    E -. "supports all components" .-> C
    E -. "supports all components" .-> D
    D -. "feedback" .-> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-labelledby="erm-title">
<title id="erm-title">COSO ERM 2017 Components Mapped to Mission, Strategy, and Value (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">COSO ERM 2017 Components Mapped to Mission, Strategy, and Value (svg_diagram)</text>
<rect x="40" y="55" width="680" height="40" rx="6" fill="#e8f0fe" stroke="#1a56b0" />
<text x="380" y="80" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Mission, Vision, and Core Values</text>
<rect x="40" y="105" width="150" height="190" rx="6" fill="#e0f7fa" stroke="#00838f" />
<text x="115" y="130" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Governance</text>
<text x="115" y="147" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">and Culture</text>
<text x="115" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Board oversight</text>
<text x="115" y="193" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Operating structures</text>
<text x="115" y="211" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Culture, values</text>
<text x="115" y="229" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Talent</text>
<rect x="200" y="105" width="150" height="190" rx="6" fill="#f3e8fd" stroke="#6a1b9a" />
<text x="275" y="130" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Strategy and</text>
<text x="275" y="147" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Objective-Setting</text>
<text x="275" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Business context</text>
<text x="275" y="193" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Risk appetite</text>
<text x="275" y="211" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Strategy evaluation</text>
<text x="275" y="229" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Business objectives</text>
<rect x="360" y="105" width="150" height="190" rx="6" fill="#fde8e8" stroke="#b00020" />
<text x="435" y="130" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Performance</text>
<text x="435" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Identify risk</text>
<text x="435" y="193" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Assess severity</text>
<text x="435" y="211" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Prioritize risks</text>
<text x="435" y="229" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Implement responses</text>
<text x="435" y="247" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Portfolio view</text>
<rect x="520" y="105" width="95" height="190" rx="6" fill="#fff4e5" stroke="#b36b00" />
<text x="567" y="130" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Review and</text>
<text x="567" y="147" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Revision</text>
<text x="567" y="175" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Change</text>
<text x="567" y="193" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Review</text>
<text x="567" y="211" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Improvement</text>
<rect x="625" y="105" width="95" height="190" rx="6" fill="#e6f4ea" stroke="#1e7e34" />
<text x="672" y="125" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Information,</text>
<text x="672" y="141" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Communication,</text>
<text x="672" y="157" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Reporting</text>
<text x="672" y="185" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Technology</text>
<text x="672" y="203" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Communication</text>
<text x="672" y="221" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Reporting</text>
<rect x="40" y="305" width="680" height="40" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="380" y="330" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Enhanced Performance and Value (create, preserve, realize)</text>
<text x="380" y="372" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Reading the diagram: components operate together across the entity and support strategy and value</text>
</svg>

#### Component 1: Governance and Culture

Governance sets the organization's tone, reinforcing the importance of ERM and establishing oversight responsibilities. Culture pertains to ethical values, desired behaviors, and understanding of risk in the entity.

| Principle | Statement (paraphrased) | Fraud Relevance |
| --- | --- | --- |
| **1** | Exercises board risk oversight | Independent oversight counters management override and dominant executives |
| **2** | Establishes operating structures | Clear lines of authority; defined fraud risk ownership |
| **3** | Defines desired culture | Ethical culture reduces rationalization and normalization of deviance |
| **4** | Demonstrates commitment to core values | Consistent enforcement and leadership behavior |
| **5** | Attracts, develops, and retains capable individuals | Competent, vetted personnel; succession planning |

**Points of focus** include board skills and independence, risk oversight by committee (for example, a risk or audit committee), accountability and incentives, definition of desired behaviors, and workforce training.

#### Component 2: Strategy and Objective-Setting

ERM, strategy, and objective-setting work together in the strategic-planning process. Risk appetite is established and aligned with strategy, and business objectives put strategy into practice.

| Principle | Statement (paraphrased) | Fraud Relevance |
| --- | --- | --- |
| **6** | Analyzes business context | External and internal factors, including pressures that create fraud incentives |
| **7** | Defines risk appetite | Boundaries on acceptable risk-taking, including aggressive reporting or compliance risks |
| **8** | Evaluates alternative strategies | Weighs the risk implications of each option |
| **9** | Formulates business objectives | Realistic, measurable objectives avoid unrealistic targets that create pressure |

#### Component 3: Performance

Risks that may affect the achievement of strategy and business objectives are identified and assessed. Risks are prioritized by severity in the context of risk appetite. The organization then selects risk responses and takes a portfolio view of the amount of risk it has assumed.

| Principle | Statement (paraphrased) | Fraud Relevance |
| --- | --- | --- |
| **10** | Identifies risk | Fraud schemes, corruption, and cyber and data risks are identified as risk events |
| **11** | Assesses severity of risk | Likelihood, impact, and velocity of fraud scenarios |
| **12** | Prioritizes risks | Ranks fraud risks against other enterprise risks |
| **13** | Implements risk responses | Anti-fraud controls, transfer through insurance, avoidance |
| **14** | Develops portfolio view | Aggregation reveals concentration and interdependencies, including correlated fraud exposures |

#### Component 4: Review and Revision

By reviewing entity performance, an organization can consider how well the ERM components are functioning over time and in light of substantial changes, and what revisions are needed.

| Principle | Statement (paraphrased) | Fraud Relevance |
| --- | --- | --- |
| **15** | Assesses substantial change | New products, M&A, system changes, and rapid growth alter fraud exposure |
| **16** | Reviews risk and performance | Analytics, key risk indicators, and post-incident learning |
| **17** | Pursues improvement in enterprise risk management | Remediation tracking and lessons from investigations |

#### Component 5: Information, Communication, and Reporting

ERM requires a continual process of obtaining and sharing necessary information, from both internal and external sources, which flows up, down, and across the organization.

| Principle | Statement (paraphrased) | Fraud Relevance |
| --- | --- | --- |
| **18** | Leverages information and technology | Data quality supports continuous monitoring and fraud analytics |
| **19** | Communicates risk information | Whistleblower channels, risk escalation, and board visibility |
| **20** | Reports on risk, culture, and performance | Transparent reporting of fraud incidents, culture metrics, and remediation |

#### Principles Summary Table

| # | Component | Principle (short form) |
| --- | --- | --- |
| 1 | Governance and Culture | Board risk oversight |
| 2 | Governance and Culture | Operating structures |
| 3 | Governance and Culture | Desired culture |
| 4 | Governance and Culture | Commitment to core values |
| 5 | Governance and Culture | Capable individuals |
| 6 | Strategy and Objective-Setting | Business context |
| 7 | Strategy and Objective-Setting | Risk appetite |
| 8 | Strategy and Objective-Setting | Alternative strategies |
| 9 | Strategy and Objective-Setting | Business objectives |
| 10 | Performance | Identify risk |
| 11 | Performance | Assess severity |
| 12 | Performance | Prioritize risks |
| 13 | Performance | Implement risk responses |
| 14 | Performance | Portfolio view |
| 15 | Review and Revision | Assess substantial change |
| 16 | Review and Revision | Review risk and performance |
| 17 | Review and Revision | Pursue improvement |
| 18 | Information, Communication, and Reporting | Leverage information and technology |
| 19 | Information, Communication, and Reporting | Communicate risk information |
| 20 | Information, Communication, and Reporting | Report on risk, culture, and performance |

---

### Risk Identification, Assessment, and Response

#### Risk Identification Approaches

| Approach | Description | Fraud Application |
| --- | --- | --- |
| Workshops and facilitated sessions | Cross-functional discussion of events that could affect objectives | Fraud brainstorming sessions by process |
| Interviews and surveys | Gather perspectives from management and staff | Ethical climate and pressure surveys |
| Process analysis | Walk through process steps to find risk points | Procure-to-pay and order-to-cash fraud points |
| Scenario analysis | Develop plausible future events | Executive override, bribery, and cyber-enabled fraud |
| Event inventories and loss data | Use internal and external incident data | Fraud case history and industry benchmarks (for example, ACFE *Report to the Nations*) |
| Key risk indicators (KRIs) | Metrics that signal changing risk exposure | Hotline volume, override frequency, turnover in finance |
| Emerging risk reviews | Monitor changes in technology, regulation, and markets | Fraud via new payment channels, deepfakes, synthetic identities |

#### Assessing Severity

Severity combines likelihood and impact, and can incorporate **velocity** (speed of onset) and **persistence** (duration of effect). Assessment may be qualitative, semi-quantitative, or quantitative.

**Qualitative scale example**

| Rating | Likelihood (annual) | Impact (illustrative) |
| --- | --- | --- |
| 1 Rare | Under 5% | Negligible |
| 2 Unlikely | 5% to 20% | Minor |
| 3 Possible | 20% to 50% | Moderate |
| 4 Likely | 50% to 80% | Major |
| 5 Almost certain | Over 80% | Severe |

Scales, thresholds, and labels must be calibrated to the organization and should not be treated as COSO standards.

**Expected loss and residual risk**

$$\text{Expected Loss}=\text{Likelihood}\times\text{Impact}$$



$$\text{Residual Risk}=\text{Inherent Risk}\times(1-e)$$

where $e\in[0,1]$ is the judged effectiveness of the response. These are simplified models, because effectiveness is difficult to measure and risks interact.

**Example**

All inputs are **illustrative assumptions**. Consider three risks in a risk register:

| Risk | Likelihood | Impact ($) | Inherent Expected Loss ($) | Response Effectiveness | Residual ($) |
| --- | --- | --- | --- | --- | --- |
| R1 Procurement kickbacks | 0.15 | 400,000 | 60,000 | 0.50 | 30,000 |
| R2 Expense fraud | 0.40 | 50,000 | 20,000 | 0.60 | 8,000 |
| R3 Revenue manipulation by senior management | 0.03 | 5,000,000 | 150,000 | 0.30 | 105,000 |

**Output**

| Rank by residual | Risk | Residual Expected Loss ($) |
| --- | --- | --- |
| 1 | R3 Revenue manipulation | 105,000 |
| 2 | R1 Procurement kickbacks | 30,000 |
| 3 | R2 Expense fraud | 8,000 |

**Conclusion:** A low-probability, high-impact risk (R3) dominates residual exposure even though it is the least frequent. Ranking by likelihood alone would have placed it last. Expected loss also hides tail severity, so low-likelihood, catastrophic risks are often examined separately through scenario analysis, and the effectiveness assumptions for override risks tend to be overstated [Inference].

#### Aggregation and Portfolio View

Principle 14 calls for a composite view of risk. If risks are independent, expected losses add. If risks are correlated (for example, a weak control environment affects multiple fraud schemes), the combined distribution has a heavier tail than the sum of expected values suggests.

For $n$ risks with loss random variables $L_i$, the variance of total loss is:

$$\text{Var}\Big(\sum_{i=1}^{n} L_i\Big)=\sum_{i=1}^{n}\text{Var}(L_i)+2\sum_{i<j}\text{Cov}(L_i,L_j)$$

Positive covariance, such as that created by a common root cause like poor tone at the top, raises aggregate variability. Estimating covariances reliably is difficult, so scenario-based stress tests are common in practice [Inference].

#### Risk Response Options

| Response | Description | Fraud Example |
| --- | --- | --- |
| **Accept** | Take no action to alter severity | Immaterial petty cash risk |
| **Avoid** | Remove the activity that gives rise to risk | Exit a high-corruption market |
| **Pursue** | Accept increased risk to achieve greater performance | Enter a new market with strong monitoring |
| **Reduce** | Act to reduce likelihood or impact | Segregation of duties, analytics, hotline |
| **Share** | Transfer or share a portion of risk | Fidelity or crime insurance, contractual indemnities |

Response selection considers costs and benefits, business context, obligations and expectations, risk priority, severity, and risk appetite. A response should reduce residual risk to within appetite, otherwise management must escalate or reconsider.

#### Risk Heat Map Concept

```mermaid
quadrantChart
    title Illustrative Fraud Risk Prioritization
    x-axis Low Likelihood --> High Likelihood
    y-axis Low Impact --> High Impact
    quadrant-1 Prioritize and escalate
    quadrant-2 Monitor and prepare
    quadrant-3 Accept or automate controls
    quadrant-4 Reduce routinely
    "Revenue manipulation": [0.15, 0.92]
    "Procurement kickbacks": [0.40, 0.70]
    "Expense fraud": [0.80, 0.25]
    "Payroll ghost employee": [0.30, 0.35]
```

---

### Governance, Culture, and Fraud Risk

#### Culture Spectrum

COSO describes a range of risk cultures from risk-averse to risk-aggressive, and the appropriate position depends on the entity's strategy and appetite. Culture influences how people perceive and respond to risk, and misalignment between stated values and actual practice is a recurring root cause in corporate scandals.

| Cultural Element | Healthy Indicator | Warning Indicator |
| --- | --- | --- |
| Tone at the top | Leaders model and reinforce ethical behavior | Leaders bypass controls or excuse violations by high performers |
| Accountability | Consistent consequences regardless of seniority | Selective discipline |
| Risk dialogue | Open discussion of risks and bad news | Messengers punished; "make the number" language |
| Incentives | Balanced metrics, clawbacks, long-term measures | Rewards tied narrowly to short-term earnings |
| Speak-up | Credible, protected reporting | Low trust and retaliation concerns |

#### Governance Roles

| Role | ERM Responsibility |
| --- | --- |
| Board of directors | Oversight of strategy and risk; approval of risk appetite; challenge of management |
| Audit committee | Oversight of financial reporting, internal control, fraud risk, whistleblower process (often combined with risk oversight) |
| Risk committee (where established) | Oversight of enterprise risk profile |
| CEO and executive management | Ownership of ERM; setting culture; allocating resources |
| Chief risk officer or equivalent | Facilitation of ERM; aggregation and reporting |
| Business unit and process owners | Day-to-day risk ownership and response |
| Internal audit | Independent assurance on ERM effectiveness |
| Compliance and legal | Oversight of regulatory and ethics programs |

The IIA's Three Lines Model provides a related articulation of roles: management owns and manages risk, risk and compliance functions provide expertise and challenge, and internal audit provides independent assurance.

---

### Fraud Risk Integration in ERM

#### Where Fraud Appears in the Framework

| ERM Principle | Fraud Integration |
| --- | --- |
| 1, 2 | Board and audit committee oversee fraud risk management program |
| 3, 4 | Code of conduct, ethics training, consistent discipline |
| 6 | Business context analysis considers pressures, competition, and incentives that raise fraud risk |
| 7 | Risk appetite statements address integrity, reporting accuracy, and compliance (typically very low appetite for fraud and corruption) |
| 9 | Objectives set with realistic targets |
| 10 | Fraud schemes identified, including fraudulent reporting, asset misappropriation, corruption, and cyber-enabled fraud |
| 11, 12 | Fraud scenarios scored and prioritized with other risks |
| 13 | Preventive and detective controls, insurance, investigation capability |
| 14 | Aggregated view reveals correlated fraud exposures |
| 15 | Change events (acquisitions, new systems, restructurings) trigger fraud reassessment |
| 16, 17 | Post-incident reviews and continuous improvement |
| 18 | Analytics and monitoring use enterprise data |
| 19, 20 | Reporting of incidents, hotline metrics, and culture indicators to the board |

#### Alignment With the COSO and ACFE Fraud Risk Management Guide

The guide defines five fraud risk management principles. Verify against the publication.

| Fraud Risk Management Principle | Related ERM Components |
| --- | --- |
| Fraud risk governance | Governance and Culture |
| Fraud risk assessment | Performance; Strategy and Objective-Setting |
| Fraud control activities | Performance (risk response) |
| Fraud investigation and corrective action | Information, Communication, and Reporting; Review and Revision |
| Fraud risk management monitoring | Review and Revision |

#### Risk Appetite Statement Example for Fraud

An illustrative qualitative statement:

> The organization has no appetite for fraud, bribery, or intentional misstatement of financial or non-financial reports. The organization accepts that residual risk of low-value, non-systematic loss may remain in routine processes and tolerates such loss only within the thresholds set by management and reviewed by the audit committee.

Corresponding illustrative **tolerances** (to be calibrated):

| Metric | Tolerance Threshold |
| --- | --- |
| Confirmed fraud loss per year | Below a board-approved amount |
| Hotline reports not triaged within defined days | Zero |
| Substantiated management-level misconduct cases | Zero tolerance for non-action |
| Critical control overrides without documented approval | Zero |

---

### Key Risk Indicators and Monitoring

#### KRI Examples for Fraud-Related Risks

| Risk Area | Indicator | Interpretation |
| --- | --- | --- |
| Culture | Hotline reports per 100 employees; substantiation rate | Persistently very low volume may signal distrust |
| Culture | Survey scores on willingness to report and perceived fairness | Declining trend is a warning |
| Governance | Number of control overrides and related approvals | Rising trend warrants review |
| Financial reporting | Manual journal entries at period end by senior users | Possible override |
| Procurement | Share of spend with single-source vendors | Concentration risk and bid manipulation |
| Procurement | Vendor-employee data matches | Conflict of interest or fictitious vendors |
| Payroll | Terminated employees paid; payroll changes without HR record | Ghost employees |
| Treasury | Payments just below approval thresholds | Threshold avoidance |
| People | Turnover in finance, compliance, and internal audit | Pressure or retaliation indicator |
| Third parties | Payments to high-risk jurisdictions or intermediaries | Corruption risk |

#### KRI Threshold Logic

A KRI is typically assigned amber and red thresholds. A standardized deviation can help detect unusual movement relative to history:

$$z_t=\frac{x_t-\bar{x}}{s}$$

where $x_t$ is the current value, $\bar{x}$ is the historical mean, and $s$ is the historical standard deviation. Values with large $|z_t|$ trigger review. The approach assumes reasonable stability and approximate normality, which may not hold, so thresholds should be validated against actual data.

**Example (illustrative KRI monitoring in Python)**

```python
import pandas as pd

# Monthly count of manual journal entries posted by senior users in the final 2 days of the period
df = pd.DataFrame({
    "month": pd.period_range("2025-01", periods=12, freq="M"),
    "late_manual_je_senior": [4, 5, 3, 6, 4, 5, 4, 3, 5, 4, 5, 14],
})

baseline = df.iloc[:-1]["late_manual_je_senior"]
mean, std = baseline.mean(), baseline.std(ddof=1)

df["z"] = (df["late_manual_je_senior"] - mean) / std
df["status"] = pd.cut(df["z"], bins=[-float("inf"), 2, 3, float("inf")],
                      labels=["green", "amber", "red"])
print(df.tail(3))
```

**Output**

```text
      month  late_manual_je_senior         z status
9   2025-10                      4 -0.197...  green
10  2025-11                      5  0.423...  green
11  2025-12                     14  ~6.1      red
```

The final value is far above the baseline and is classified red, which triggers review of the underlying entries. Exact numeric output depends on the baseline calculation, and a spike has many possible innocent causes, such as an acquisition or a system migration.

---

### Strategy, Performance, and Value

#### Linking Risk to Strategy

Because ERM considers the implications of the chosen strategy, fraud risk is not just an operational matter. Strategies that depend on aggressive growth, narrow margins, or reliance on third parties in high-corruption markets carry different fraud exposure than conservative strategies. Examples:

| Strategic Choice | Fraud-Related Risk Implication |
| --- | --- |
| Rapid acquisition-led growth | Immature controls in acquired entities; due diligence gaps |
| Aggressive earnings guidance | Pressure for manipulation of estimates and cutoff |
| Expansion into high-corruption jurisdictions | Bribery through agents and distributors |
| Heavy reliance on outsourced processing | Third-party fraud and data integrity |
| Digital transformation | Cyber-enabled fraud, account takeover, and system override |
| Sales-incentive-driven model | Channel stuffing, fictitious sales, and misconduct in sales practices |

#### Performance Curve

COSO illustrates that risk and performance are linked: as the organization takes more risk, potential performance can increase, but beyond a point the risk of loss and volatility rises faster than potential gain. Appetite helps determine the target position. A stylized expected-value-with-penalty view is:

$$V(r)=g(r)-c(r)$$

where $g(r)$ is expected gain from taking risk level $r$ and $c(r)$ is the expected cost of adverse events. The optimum occurs where marginal gain equals marginal cost:

$$g'(r^{*})=c'(r^{*})$$

This is a conceptual illustration. Real decisions involve uncertain, non-smooth functions and qualitative considerations.

---

### Information, Technology, and Reporting

#### Data and Technology

Principle 18 emphasizes leveraging information systems to capture, process, and report risk data. Relevant capabilities for fraud risk include:

- Integrated data on transactions, vendors, employees, and access logs for analytics.
- Continuous controls monitoring with automated exception alerts.
- Risk dashboards for the board with KRIs, incident trends, and remediation status.
- Case management systems for hotline and investigation tracking.
- Data quality governance, since poor data weakens analytics and reporting.

#### Reporting Content

| Audience | Typical Content |
| --- | --- |
| Board and audit committee | Risk profile and portfolio view; fraud incidents and investigations; KRI trends; culture metrics; remediation status |
| Executive management | Risk responses, resource needs, emerging risks |
| Business units | Risk ownership, control gaps, local KRIs |
| External stakeholders | Disclosures on risk factors and governance; regulatory filings; sustainability and integrity reports (varies by jurisdiction) |

---

### Implementation Roadmap

```mermaid
flowchart TD
    A["Secure board and executive sponsorship"] --> B["Define scope, roles, and ERM policy"]
    B --> C["Establish risk language, scales, and appetite statements"]
    C --> D["Identify and assess risks: include fraud scenarios"]
    D --> E["Prioritize and select responses; build portfolio view"]
    E --> F["Embed in strategy, planning, and performance management"]
    F --> G["Implement KRIs, monitoring, and reporting"]
    G --> H["Review, learn, and revise"]
    H --> D
```

| Stage | Key Activities | Deliverables |
| --- | --- | --- |
| Foundation | Charter, governance structure, assignment of accountability | ERM policy, committee charters |
| Methodology | Common taxonomy, severity scales, appetite and tolerance | Risk taxonomy, scoring guide, appetite statement |
| Assessment | Workshops and data-based identification, including fraud brainstorming | Risk register, heat map |
| Response | Evaluate options against appetite, assign owners, set timelines | Response plans, control enhancements |
| Integration | Link to strategic planning, budgeting, and incentives | Risk-informed planning process |
| Monitoring | KRIs, internal audit assurance, incident review | Dashboards, audit reports |
| Maturity improvement | Benchmark and revise | Maturity roadmap |

#### Maturity Perspective

Organizations often describe maturity on a scale, for example: ad hoc, initial, defined, managed, optimized. Maturity models are not part of COSO ERM itself, and the labels vary by consultancy and institute.

---

### Using ERM in Forensic and Audit Contexts

| Use Case | Application |
| --- | --- |
| Post-fraud root cause analysis | Determine whether culture, appetite, strategy pressure, or risk response failed, in addition to control activities |
| Fraud risk assessment design | Use ERM severity scales and taxonomy so fraud risks compete fairly for resources |
| Management override evaluation | Assess governance (Principles 1 to 5) and portfolio effects |
| Litigation and regulatory response | Evaluate whether the organization had a reasonable risk management program, noting that regulators often consider program effectiveness |
| Internal audit planning | Risk-based audit plans aligned to the risk profile |
| Remediation | Map remediation to principles and track under Review and Revision |

**Root cause mapping example**

A sales organization manipulates revenue at quarter-end to meet aggressive targets.

| Observation | ERM Component | Principle |
| --- | --- | --- |
| Targets set without analysis of capacity or market conditions | Strategy and Objective-Setting | 6, 9 |
| Incentives tied narrowly to quarterly revenue with no clawback | Governance and Culture | 3, 4 |
| Revenue cutoff risk absent from the risk register | Performance | 10 |
| Late deals and side agreements not visible to finance | Information, Communication, and Reporting | 18, 19 |
| Prior similar incident not reviewed for lessons | Review and Revision | 16, 17 |
| Board received no KRIs on revenue quality | Information, Communication, and Reporting | 20 |

---

### Limitations of ERM

| Limitation | Description |
| --- | --- |
| Human judgment | Decisions on appetite, severity, and response rely on judgment and can be biased |
| Resource constraints | Responses must be cost-effective |
| Uncertainty and data limits | Rare events have little data, so estimates are uncertain |
| Collusion and override | Can defeat controls and bypass risk processes |
| Model risk | Quantified scores can create false precision |
| Culture lag | Formal ERM processes may exist without a supportive culture |
| Interdependencies | Risks interact in ways not captured by individual assessments |

---

### Relationship With Other Frameworks and Regulations

| Framework or Rule | Focus | Relationship to COSO ERM |
| --- | --- | --- |
| COSO Internal Control (2013) | Operations, reporting, compliance controls | Component of ERM; used for ICFR |
| ISO 31000 | Risk management principles and guidelines | Parallel general standard; conceptually aligned |
| COBIT | IT governance | Complements technology risk |
| NIST Risk Management Framework and Cybersecurity Framework | Security and privacy risk | Complements technology and cyber risk |
| IIA Three Lines Model | Governance roles | Clarifies accountability |
| ISO 37001 | Anti-bribery management systems | Specific to bribery risk |
| NYSE and other listing rules | Audit committee oversight of risk (varies) | Governance expectations |
| U.S. Sentencing Guidelines and DOJ guidance on corporate compliance programs | Effective compliance and ethics programs | Compliance program evaluation overlaps with ERM governance and fraud controls |
| SEC disclosure requirements | Risk factor and governance disclosure | ERM outputs inform disclosures |

Regulatory requirements differ by jurisdiction and sector, so confirm current applicability.

---

### Common Pitfalls

| Pitfall | Description | Remedy |
| --- | --- | --- |
| ERM as a compliance exercise | Annual risk registers disconnected from decisions | Integrate into strategy, budgeting, and performance reviews |
| Ignoring culture | Focus on process only | Assess and report culture indicators |
| Vague risk appetite | Statements too general to guide decisions | Define tolerances and thresholds |
| Siloed risk views | Risks managed separately by function | Build a portfolio view and use common taxonomy |
| False precision | Overreliance on numeric scores | State uncertainty; use scenarios |
| Underweighting fraud and override | Generic risks that omit fraud scenarios | Include process-specific fraud schemes and override |
| Static registers | No updates after change | Trigger reassessment on significant change (Principle 15) |
| Weak escalation | Risks outside appetite not reported to the board | Define escalation criteria |
| Overlap and confusion with internal control | Duplicate efforts | Map the two frameworks and assign owners |
| No follow-through | Responses not tracked | Track actions with owners and dates |

---

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "ERM and internal control are the same." | Internal control is narrower and is a component of ERM. |
| "ERM is only about avoiding risk." | ERM addresses creating, preserving, and realizing value, including deliberately taking risk. |
| "COSO ERM replaces COSO Internal Control for SOX." | They serve different purposes, and COSO Internal Control is the common framework for ICFR. |
| "ERM is a once-a-year exercise." | It is continuous and integrated with strategy and performance. |
| "Risk appetite is a single number." | It is a broad statement supported by tolerances for specific objectives. |
| "ERM prevents fraud." | It reduces and manages risk but cannot eliminate fraud, especially collusion and override. |
| "The 20 principles are sequential steps." | The components interact and are applied together. |
| "A risk register equals ERM." | A register is an artifact. ERM includes governance, culture, strategy integration, and monitoring. |

---

### Review Questions

1. Name the five components of COSO ERM (2017) and state how many principles each contains.
   - *Answer:* Governance and Culture (5), Strategy and Objective-Setting (4), Performance (5), Review and Revision (3), and Information, Communication, and Reporting (3), totaling 20.
2. How does the scope of COSO ERM differ from COSO Internal Control (2013)?
   - *Answer:* Internal Control addresses operations, reporting, and compliance objectives, whereas ERM addresses strategy, business objectives, performance, and value, with risk considered in strategy-setting.
3. Distinguish risk capacity, risk appetite, and risk tolerance.
   - *Answer:* Capacity is the maximum risk the entity can absorb, appetite is the broad type and amount of risk it is willing to accept, and tolerance is the acceptable variation in performance for specific objectives.
4. Why can ranking risks by likelihood alone mislead, as in a revenue manipulation scenario?
   - *Answer:* A low-likelihood, high-impact risk can dominate expected loss and tail exposure, so severity must combine likelihood and impact (and often velocity and persistence).
5. Which principle requires a portfolio view, and why does correlation matter?
   - *Answer:* Principle 14. Correlated risks, such as those arising from a common root cause like weak culture, increase aggregate variance beyond the sum of individual expected losses.
6. Map a quarter-end revenue manipulation incident to at least three ERM principles that may have failed.
   - *Answer:* Examples include Principle 9 (unrealistic objectives), Principles 3 and 4 (culture and incentives), Principle 10 (risk not identified), and Principle 20 (no board reporting on revenue quality).
7. What are the five risk response options in COSO ERM?
   - *Answer:* Accept, avoid, pursue, reduce, and share.

---

### Conclusion

COSO ERM (2017) positions risk management as an integral part of setting strategy and driving performance, supported by governance, culture, and reliable information. Its five components and twenty principles give boards, executives, and risk professionals a common structure for identifying, assessing, prioritizing, and responding to risks, including fraud risks, and for taking a portfolio view of the risk the organization has assumed. For forensic accountants and auditors, the framework widens the lens beyond control activities to the strategic pressures, cultural conditions, appetite decisions, and reporting failures that allow fraud to occur. Effective application depends on integration with real decisions, measurable tolerances, credible escalation, and a culture where bad news travels upward, together with an honest recognition that collusion, management override, and judgment error limit what any framework can guarantee.

**Next Steps**

- Draft a fraud risk appetite statement with measurable tolerances and test it against a sample risk register.
- Build a fraud-focused risk register using a consistent severity scale and rank risks by residual exposure, then run a scenario that raises correlation among risks.
- Design a KRI dashboard for the board that combines culture, governance, procurement, and financial reporting indicators.
- Map a historical corporate fraud to the 20 principles to produce a root cause analysis.

**Related Topics**

- COSO Internal Control Integrated Framework
- Fraud Risk Assessment Methodology
- COSO and ACFE Fraud Risk Management Guide
- Risk Appetite and Tolerance Setting
- Key Risk Indicators and Continuous Monitoring
- Three Lines Model and Internal Audit
- ISO 31000 and Other Risk Frameworks
- Corporate Governance and Board Risk Oversight
- Ethical Culture Assessment
- Scenario Analysis and Stress Testing
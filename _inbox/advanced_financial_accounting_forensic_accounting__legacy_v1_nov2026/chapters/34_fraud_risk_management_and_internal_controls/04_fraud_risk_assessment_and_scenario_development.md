## Fraud Risk Assessment and Scenario Development


### Scope and Learning Objectives

This topic covers how organizations systematically identify, analyze, and prioritize fraud risks, and how they translate abstract risk categories into concrete, testable **fraud scenarios**. It addresses planning, information gathering, risk factor analysis, scheme identification, scenario construction, likelihood and significance rating, control mapping, residual risk determination, response planning, quantification, testing through analytics, documentation, and ongoing maintenance.

A **fraud risk assessment (FRA)** is a structured process for identifying who could commit what kind of fraud, how, why, and with what consequence, and for evaluating whether existing controls would prevent or detect it. A **fraud scenario** is a specific, narrative description of a plausible fraud event that links a perpetrator, a scheme, a process, the control points it must pass, and the expected consequence. Scenarios make assessments testable, because each one can be tied to a control, a data test, or a response action.

The assessment is a judgment-based tool. Its ratings are estimates, not measurements, and its output supports prioritization and resource allocation. It does not prove that any fraud exists or does not exist.

**Key Points**

- Effective assessments work at the **scheme level** ("fictitious vendor created by an accounts payable employee"), not at the category level ("procurement fraud").
- Inputs combine **fraud risk factors** (incentive or pressure, opportunity, attitude or rationalization), **loss history**, **industry data**, and **process knowledge**.
- A scenario links **perpetrator, scheme, process, concealment method, controls, detection likelihood, and impact**.
- Both **inherent risk** (before controls) and **residual risk** (after controls) should be rated, because comparing them shows whether controls matter.
- Management override and collusion must be assessed explicitly, because they can defeat controls that appear effective on paper.
- Ratings are ordinal judgments. Document assumptions and test sensitivity before using scores to rank risks.
- Assessments are living documents and must be updated when business conditions, systems, personnel, or incentives change.
- Standards such as COSO *Internal Control, Integrated Framework* (2013, Principle 8), the COSO and ACFE *Fraud Risk Management Guide* (2016), and auditing standards (PCAOB AS 2110 and AS 2401, AICPA AU-C 240, IAASB ISA 240) require or encourage consideration of fraud risk. Verify current standard text and effective dates for your jurisdiction.

---

### Conceptual Foundations

#### Definitions

| Term | Meaning |
| --- | --- |
| **Fraud risk** | The possibility that fraud will occur and affect the achievement of objectives |
| **Inherent fraud risk** | Risk before considering controls or other responses |
| **Residual fraud risk** | Risk remaining after controls and other responses |
| **Fraud risk factor** | A condition or event that signals incentive or pressure, opportunity, or attitude or rationalization |
| **Fraud scheme** | A method of committing fraud (for example, skimming, kickbacks, fictitious revenue) |
| **Fraud scenario** | A specific, plausible narrative of a scheme within a defined process, including actors, mechanics, concealment, and consequences |
| **Fraud risk tolerance** | The level of fraud risk the organization will accept, informed by risk appetite |
| **Red flag** | An observable indicator that warrants attention and does not prove fraud |
| **Control gap** | A point where a scenario can proceed without being prevented or detected |

#### Theoretical Refreshers

- **Fraud Triangle (Cressey, 1953).** Fraud tends to occur when perceived non-shareable pressure, perceived opportunity, and rationalization coexist. Assessments use these three dimensions to structure risk factors.
- **Fraud Diamond (Wolfe and Hermanson, 2004).** Adds **capability**: the position, skills, and personality traits needed to execute and conceal the scheme.
- **Fraud Pentagon.** Adds **competence** and **arrogance**.
- **Fraud Tree (ACFE Occupational Fraud and Abuse Classification System).** Classifies occupational fraud into **corruption**, **asset misappropriation**, and **financial statement fraud**, with sub-schemes under each. The tree is a convenient scheme taxonomy for scenario development.
- **Three Lines Model (IIA).** Management owns and manages risk (first line), risk and compliance functions provide expertise and challenge (second line), and internal audit provides independent assurance (third line).

#### Relationship to Enterprise Risk Management and Internal Control

| Framework | Role in Fraud Risk Assessment |
| --- | --- |
| COSO Internal Control (2013) | Principle 8 requires consideration of fraud potential, including types of fraud, incentives and pressures, opportunities, attitudes and rationalizations, and management override |
| COSO and ACFE Fraud Risk Management Guide (2016) | Principle 2 of the guide defines the fraud risk assessment process in detail |
| COSO ERM (2017) | Fraud scenarios feed the enterprise risk register and portfolio view |
| Auditing standards | Auditors perform their own fraud risk assessment, including a team discussion about susceptibility to material misstatement due to fraud |
| ISO 31000 | General risk management process that can be adapted to fraud |

---

### Assessment Lifecycle

```mermaid
flowchart TD
    A["1. Plan and scope"] --> B["2. Gather information"]
    B --> C["3. Identify fraud risk factors"]
    C --> D["4. Identify schemes using a taxonomy"]
    D --> E["5. Develop scenarios"]
    E --> F["6. Rate inherent likelihood and significance"]
    F --> G["7. Map and evaluate controls"]
    G --> H["8. Rate residual risk"]
    H --> I{"Within tolerance?"}
    I -- "No" --> J["9. Design responses and assign owners"]
    I -- "Yes" --> K["Accept and document rationale"]
    J --> L["10. Test with analytics and procedures"]
    K --> L
    L --> M["11. Report and monitor"]
    M --> N["12. Update on change and on schedule"]
    N --> B
```

---

### Step 1: Plan and Scope

| Planning Element | Considerations |
| --- | --- |
| **Objectives** | Compliance with a standard, support for an audit, design of an anti-fraud program, or response to an incident |
| **Scope** | Legal entities, business units, processes, geographies, third-party relationships, systems |
| **Fraud categories** | Corruption, asset misappropriation, financial statement fraud, and cyber-enabled or technology-driven fraud |
| **Team composition** | Finance, operations, procurement, sales, HR, IT, legal, compliance, internal audit, and a fraud specialist. Include people who know how work is actually done, not only how policy describes it |
| **Facilitation** | An independent facilitator (internal audit or an external specialist) helps counter ownership bias, while process owners supply knowledge |
| **Methodology** | Common taxonomy, rating scales, templates, and documentation standards agreed before workshops |
| **Confidentiality** | Participants may include individuals who are themselves the subject of scenarios, so handle scenario details carefully |
| **Cadence** | Annual at minimum, with event-driven updates |
| **Legal review** | Counsel may advise on privilege and the handling of sensitive findings |

---

### Step 2: Gather Information

| Source | Use |
| --- | --- |
| Organization charts and role descriptions | Identify concentrations of authority and potential segregation conflicts |
| Process maps and walkthroughs | Locate the points where transactions are initiated, approved, recorded, and reconciled |
| Prior fraud incidents, hotline reports, and investigation outcomes | Internal loss history and cultural signals |
| Audit findings and control deficiency logs | Known control gaps |
| Financial analysis (trends, ratios, estimates, unusual transactions) | Pressure, estimate-driven risk, and anomalies |
| Compensation and incentive plans | Incentive and pressure analysis |
| Industry and peer data (for example, ACFE *Report to the Nations*, regulatory enforcement actions) | External benchmarks for scheme prevalence and detection patterns |
| Regulatory and legal environment | Compliance-driven risks such as bribery laws |
| Third-party data (vendors, agents, distributors) | Exposure to corruption and external fraud |
| IT environment and access rights | Systems that enable or constrain override and unauthorized change |
| Culture surveys and exit interview themes | Attitude and rationalization indicators |

Information gathering includes **interviews** and **surveys**. Interviews with employees at multiple levels often reveal workarounds and perceived pressures that formal documentation omits. Treat statements as inputs to be corroborated, not as conclusions.

---

### Step 3: Identify Fraud Risk Factors

#### Fraud Risk Factor Categories

| Dimension | Illustrative Factors |
| --- | --- |
| **Incentive or pressure** | Aggressive targets, bonus plans tied to short-term metrics, debt covenant proximity, market expectations, personal financial stress, threat of layoffs, perceived pay inequity |
| **Opportunity** | Weak or absent controls, complex or unusual transactions, significant estimates and judgments, dominant management, decentralized operations with little oversight, high reliance on third parties, access to cash or portable assets, ineffective monitoring |
| **Attitude or rationalization** | Poor tone, history of rule violations, inconsistent discipline, tolerance of "creative" accounting, disrespect for controls, perceived unfairness, strained relationships with auditors |
| **Capability** | Position of authority, technical knowledge of systems and controls, persuasive ability, resilience under stress |

#### Entity-Level and Process-Level Factors

| Level | Example Factors |
| --- | --- |
| Entity | Culture, governance, executive compensation, financial condition, industry volatility, rapid growth, restructuring |
| Business unit | Local management dominance, performance targets, distance from headquarters, turnover |
| Process | Cash handling, approvals concentrated in one person, manual overrides, high transaction volume with low review |
| Individual role | Exclusive control of a process, long tenure without rotation or leave, access to master data |

The presence of a risk factor does not imply that fraud has occurred, and many honest organizations have several factors. Factors inform where to look and how much attention to give.

---

### Step 4: Identify Schemes Using a Taxonomy

The ACFE fraud tree offers a practical scheme inventory.

#### Scheme Inventory by Category

| Category | Sub-category | Example Schemes |
| --- | --- | --- |
| **Corruption** | Conflicts of interest | Purchasing schemes with undisclosed interests, sales schemes |
|  | Bribery | Invoice kickbacks, bid rigging |
|  | Illegal gratuities | Payments for past favorable decisions |
|  | Economic extortion | Demands for payment in exchange for business |
| **Asset misappropriation: cash** | Skimming | Sales skimming, receivables skimming, refunds and others |
|  | Larceny | Cash larceny from deposits or on hand |
|  | Fraudulent disbursements | Billing schemes (shell companies, non-accomplice vendors, personal purchases), payroll schemes (ghost employees, falsified wages, commission schemes), expense reimbursement schemes, check and payment tampering, register disbursements |
| **Asset misappropriation: non-cash** | Misuse | Use of company assets for personal purposes |
|  | Larceny | Theft of inventory, equipment, or data |
| **Financial statement fraud** | Overstatement | Fictitious revenue, timing differences, concealed liabilities and expenses, improper asset valuation, improper disclosures |
|  | Understatement | Understated revenue or overstated liabilities and expenses (for example, to smooth income or reduce taxes) |
| **Technology-enabled** | Cyber-enabled fraud | Business email compromise, account takeover, payment redirection, insider data manipulation |
| **Third-party fraud** | External fraud | Vendor overbilling, customer fraud, supplier collusion, false claims |

Consider adding **procurement-specific**, **revenue-specific**, **inventory-specific**, **payroll-specific**, **treasury-specific**, and **IT-specific** scheme lists for deeper work.

#### Scheme-by-Process Matrix

| Process | Common Scheme Families |
| --- | --- |
| Procure-to-pay | Fictitious vendors, shell companies, kickbacks, bid rigging, duplicate payments, invoice splitting, change of vendor bank details |
| Order-to-cash | Fictitious sales, side agreements, channel stuffing, bill-and-hold, credit memo abuse, lapping, skimming |
| Payroll and HR | Ghost employees, falsified hours, unauthorized pay changes, commission manipulation |
| Inventory and fixed assets | Theft, fictitious receipts, manipulation of valuation, improper capitalization |
| Financial close and reporting | Management override of journal entries, biased estimates, cutoff manipulation, improper disclosures |
| Treasury and cash | Unauthorized transfers, check tampering, bank reconciliation manipulation |
| Expenses and cards | Fictitious or inflated claims, personal expenses, duplicate submissions |
| IT and data | Unauthorized access, privileged account abuse, data tampering, system override |
| Third parties and agents | Bribery through intermediaries, overbilling, conflicts of interest |

---

### Step 5: Scenario Development

#### What a Good Scenario Contains

A scenario is specific enough to be tested. Each should answer the following questions.

| Element | Question |
| --- | --- |
| **Scenario ID and title** | What do we call it? |
| **Process and location** | Where does it occur? |
| **Perpetrator(s)** | Who has the access, knowledge, and incentive? (employee, manager, executive, vendor, customer, collusive group) |
| **Fraud category and scheme** | What type is it, using the taxonomy? |
| **Motivation and risk factors** | What pressure, opportunity, and rationalization apply? |
| **Mechanics** | What steps does the perpetrator take? |
| **Concealment** | How is it hidden (altered documents, timing manipulation, coordinated narratives)? |
| **Control points** | Which controls must the scenario defeat or evade? |
| **Detection pathways** | How might it be detected (analytics, reconciliation, tip, audit)? |
| **Indicators** | What red flags or data patterns would it create? |
| **Impact** | Financial, legal, regulatory, reputational, operational |
| **Time horizon and scale** | How long could it persist, and how large could it grow? |

#### Scenario Template

| Field | Content |
| --- | --- |
| ID | S-P2P-03 |
| Title | Accounts payable clerk creates a fictitious vendor and approves low-value invoices |
| Process | Procure-to-pay |
| Perpetrator | Accounts payable clerk with vendor master and payment processing access |
| Scheme | Billing scheme: shell company |
| Risk factors | Opportunity: vendor setup and payment not segregated; pressure: personal financial stress; rationalization: perceived underpayment |
| Mechanics | Create vendor with a mailbox address and personal bank account; submit invoices below the dual-approval threshold; self-approve |
| Concealment | Generic service descriptions; invoices spaced over time; no purchase order |
| Controls to evade | Vendor onboarding, three-way match, approval limits, bank detail validation |
| Detection pathways | Vendor-employee data matching, sequential invoice analytics, threshold-proximity analysis, hotline tip, rotation or forced leave |
| Indicators | Vendor address or bank account matches an employee; invoices without purchase orders; invoice amounts just below threshold |
| Impact | Direct loss; potential control deficiency reporting; reputational damage |
| Time horizon | Months to years if unmonitored |

#### Scenario Development Techniques

| Technique | Description | Strength |
| --- | --- | --- |
| **Structured brainstorming ("think like a fraudster")** | Participants adopt the perpetrator's perspective and ask how to steal or manipulate without being caught | Surfaces creative and non-obvious schemes |
| **Taxonomy walk-through** | Step through the fraud tree for each process and ask whether each scheme could occur | Systematic coverage |
| **Process walkthrough with attack points** | Trace a transaction from initiation to reconciliation and identify points of weak review | Grounded in actual process |
| **Pre-mortem** | Assume a significant fraud has been discovered and work backward to how it happened | Counters optimism and groupthink |
| **Red-team exercise** | A separate team attempts to design or simulate circumvention of controls | Tests control robustness |
| **Historical case analysis** | Review internal and public fraud cases involving similar processes or industry | Evidence-based realism |
| **Delphi or anonymous input** | Collect independent estimates and iterate | Limits deference to senior voices |
| **Data-driven discovery** | Use analytics to detect patterns suggesting a scenario already occurring | Evidence of actual exposure |
| **Attack trees** | Decompose a goal (steal cash) into sub-goals and routes with required conditions | Reveals combinations and dependencies |
| **Control inversion** | For each control, ask "how would I get around this?" | Reveals weak or bypassable controls |

#### Attack Tree Example

```mermaid
flowchart TD
    G["Goal: Divert funds through accounts payable"] --> A["Route A: Fictitious vendor"]
    G --> B["Route B: Change legitimate vendor bank details"]
    G --> C["Route C: Duplicate or inflated invoices with accomplice vendor"]
    A --> A1["Gain vendor master access"]
    A --> A2["Create vendor with controlled bank account"]
    A --> A3["Submit and approve invoices below threshold"]
    B --> B1["Obtain change request authority or social-engineer staff"]
    B --> B2["Redirect payment to controlled account"]
    B --> B3["Revert details after payment"]
    C --> C1["Collude with vendor"]
    C --> C2["Approve without receiving evidence"]
    C --> C3["Share proceeds"]
```

Each leaf is a place where a control can be positioned and a data test can be run.

#### Scenarios for Management Override

Management override is always present, so include dedicated scenarios.

| Scenario | Mechanics | Typical Indicators |
| --- | --- | --- |
| Inappropriate journal entries | Senior user posts manual entries at period end to adjust revenue or expense | Late entries, round amounts, unusual users, weak descriptions, entries to seldom-used accounts |
| Biased estimates | Reserves, impairments, or valuation assumptions adjusted to reach targets | Changes in assumptions without change in facts; estimates consistently falling just inside targets |
| Significant unusual transactions | Complex transactions with unclear business purpose near period end | Related parties, special-purpose structures, side agreements |
| Pressure on subordinates | Instruction to record or alter entries without support | Hotline reports, turnover in finance, staff reluctance |
| Obstruction of oversight | Limiting auditor or internal audit access | Delayed responses, restricted access, disputes over scope |

#### Scenarios for Collusion

| Scenario | Participants | Why Controls Fail |
| --- | --- | --- |
| Kickbacks in procurement | Buyer and vendor | Both control the evidence; the vendor is external |
| Bid rigging | Procurement official and bidders | Evaluation depends on the integrity of the people running it |
| Revenue manipulation with customers | Sales and customer | Confirmations from the customer may also be false |
| Mutual cover in cash handling | Cash handler and reconciler | Segregation of duties exists only on paper |
| Gatekeeper complicity | Management and advisor or auditor | Independent review becomes a participant |

Collusion scenarios should explicitly state which control assumptions break (for example, "independent approver is a participant").

#### Cyber-Enabled and Emerging Scenarios

| Scenario | Mechanics |
| --- | --- |
| Business email compromise | An attacker impersonates an executive or vendor and requests a change of payment instructions |
| Synthetic identity or account takeover | False or hijacked identities used to obtain credit or payments |
| Deepfake-assisted impersonation | Audio or video impersonation used to authorize payments |
| Insider data manipulation | Privileged user alters records directly in the database to bypass application controls |
| Automation abuse | Scripts or robotic process automation used to split or submit transactions |
| Ransomware-linked extortion payments | Pressure to pay or conceal |

Emerging scenarios change quickly, so verify the current threat landscape with security teams and current industry sources.

---

### Step 6: Rate Inherent Likelihood and Significance

#### Likelihood

Consider the frequency of similar events in the organization, in the industry, and in comparable processes. Consider the presence and intensity of risk factors, the number and type of people with access, and the attractiveness of the target.

#### Significance

Significance combines financial and non-financial impact.

| Impact Dimension | Considerations |
| --- | --- |
| Financial | Direct loss, remediation costs, fines, restatement costs |
| Regulatory and legal | Enforcement actions, litigation, loss of licenses |
| Reputational | Customer, investor, and employee trust |
| Operational | Disruption, loss of key personnel |
| Reporting | Misstatement of financial or non-financial results |
| Strategic | Impact on objectives, financing, or market position |

#### Illustrative Rating Scales

Scales must be calibrated to the organization and are not standards.

| Rating | Likelihood (annual) | Significance (financial, illustrative) | Significance (qualitative) |
| --- | --- | --- | --- |
| 1 Remote | Under 5% | Under $10,000 | No external exposure |
| 2 Unlikely | 5% to 20% | $10,000 to $100,000 | Internal consequences only |
| 3 Possible | 20% to 50% | $100,000 to $1 million | Possible regulatory attention |
| 4 Likely | 50% to 80% | $1 million to $10 million | Likely regulatory or reputational damage |
| 5 Almost certain | Over 80% | Over $10 million | Threatens viability or triggers major sanctions |

For financial statement fraud, significance should be tied to **materiality** thresholds, which are set relative to the entity's financial results and users' needs, and it should include qualitative factors, since small misstatements can be material when they change a trend, meet a covenant, or affect compensation.

#### Combining Ratings

$$\text{Risk Score}=\text{Likelihood Rating}\times\text{Significance Rating}$$

Multiplying ordinal ratings is convenient but has known weaknesses: the numbers are ranks and not magnitudes, different combinations can yield equal scores (a 5 by 1 and a 1 by 5 both yield 5), and the scale compresses distinctions among extreme risks. Use scores for sorting and supplement them with judgment, particularly for **low-likelihood, high-significance** scenarios such as management-driven financial statement fraud.

#### Quantitative Expected Loss (Optional)

Where data are sufficient, an expected loss view complements ordinal ratings:

$$\text{Expected Loss}=\sum_{k} p_k \cdot L_k$$

where $p_k$ is the annual probability of scenario $k$ and $L_k$ is the loss given occurrence. For a scenario with a distribution of loss sizes, a mean, a high percentile, or both are used.

**Example (illustrative inputs only)**

| Scenario | Annual Probability | Loss if Occurs ($) | Expected Annual Loss ($) |
| --- | --- | --- | --- |
| Fictitious vendor | 0.10 | 150,000 | 15,000 |
| Expense fraud | 0.50 | 20,000 | 10,000 |
| Revenue manipulation by management | 0.02 | 8,000,000 | 160,000 |

**Output**

| Rank by expected loss | Scenario | Expected Annual Loss ($) |
| --- | --- | --- |
| 1 | Revenue manipulation by management | 160,000 |
| 2 | Fictitious vendor | 15,000 |
| 3 | Expense fraud | 10,000 |

**Conclusion:** A rare but severe scenario dominates expected loss, so ranking by likelihood alone would mislead. Probability estimates for rare events are highly uncertain, so present ranges and run sensitivity analysis. Expected loss also hides tail severity and non-financial consequences, so complement it with scenario narratives [Inference].

---

### Step 7: Map and Evaluate Controls

#### Control Mapping Principles

1. **Map controls to scenarios, not only to processes.** A generic approval control may not address a fictitious vendor scenario unless vendor setup and verification are covered.
2. **Identify the control's role** against the scenario: prevent, detect, or deter.
3. **Test the control's independence assumption.** If the control relies on one independent person, ask what happens if that person colludes or is overridden.
4. **Evaluate design and operation.** Design effectiveness asks whether the control would address the scenario if performed as intended. Operating effectiveness asks whether it actually operated throughout the period.
5. **Consider data reliability.** Automated controls and analytics depend on IT general controls and data integrity.

#### Scenario-Control Matrix Example

| Scenario | Preventive Control | Detective Control | Independence Assumption | Can Override or Collusion Defeat It? |
| --- | --- | --- | --- | --- |
| S-P2P-03 Fictitious vendor | Segregated vendor master and payment duties; vendor verification | Vendor-employee match; sequential invoice analytics | Verifier is independent | Yes, if verifier colludes or has system access to bypass |
| S-P2P-05 Kickbacks | Competitive bidding; conflict disclosure | Price benchmarking; win-rate analytics | Evaluators are independent | Yes, if evaluators participate |
| S-FCR-02 Override of journal entries | Restricted posting rights; manual JE approval | JE analytics; independent review | Approver is independent of poster | Yes, if poster is senior to approver |
| S-O2C-04 Premature revenue | Contract review; cutoff controls | Side-letter attestations; customer confirmations | Reviewers are independent of sales | Yes, if pressure is applied or customers collude |

#### Control Effectiveness Judgment

| Effectiveness Level | Meaning |
| --- | --- |
| Strong | Designed to address the scenario, tested, operating, and robust to plausible override or collusion |
| Moderate | Addresses the scenario but has gaps in coverage, evidence, or independence |
| Weak | Partially addresses the scenario or is rarely performed or poorly evidenced |
| None | No control addresses the scenario |

Assign a numeric effectiveness factor only when the organization has a defined method, since the numbers are judgments.

---

### Step 8: Rate Residual Risk

Residual risk reflects what remains after controls:

$$\text{Residual Risk}=\text{Inherent Risk}\times(1-e)$$

where $e\in[0,1]$ is the judged effectiveness of the controls.

**Example (illustrative assumptions)**

| ID | Scenario | Inherent L | Inherent S | Inherent Score | Effectiveness $e$ | Residual Score |
| --- | --- | --- | --- | --- | --- | --- |
| S1 | Fictitious vendor | 3 | 4 | 12 | 0.60 | 4.8 |
| S2 | Procurement kickbacks | 3 | 4 | 12 | 0.40 | 7.2 |
| S3 | Override of journal entries | 2 | 5 | 10 | 0.50 | 5.0 |
| S4 | Premature revenue recognition | 3 | 5 | 15 | 0.40 | 9.0 |
| S5 | Ghost employees | 2 | 3 | 6 | 0.80 | 1.2 |
| S6 | Inflated expense claims | 4 | 2 | 8 | 0.60 | 3.2 |

#### Sensitivity Analysis in Python

Controls that rely on independent staff are least reliable against management and collusion, so test how the ranking changes if their effectiveness is reduced.

```python
import pandas as pd

reg = pd.DataFrame({
    "id": ["S1","S2","S3","S4","S5","S6"],
    "scenario": ["Fictitious vendor","Kickbacks","JE override",
                 "Premature revenue","Ghost employees","Inflated expenses"],
    "likelihood": [3,3,2,3,2,4],
    "significance": [4,4,5,5,3,2],
    "effectiveness": [0.60,0.40,0.50,0.40,0.80,0.60],
    "override_or_collusion_prone": [False,True,True,True,False,False],
})

reg["inherent"] = reg["likelihood"] * reg["significance"]
reg["residual"] = reg["inherent"] * (1 - reg["effectiveness"])

# Stress: reduce effectiveness by 0.20 where override or collusion can defeat the control
stress = reg.copy()
mask = stress["override_or_collusion_prone"]
stress.loc[mask, "effectiveness"] = (stress.loc[mask, "effectiveness"] - 0.20).clip(lower=0)
stress["residual_stressed"] = stress["inherent"] * (1 - stress["effectiveness"])

out = stress[["id","scenario","inherent","residual","residual_stressed"]] \
        .sort_values("residual_stressed", ascending=False)
print(out.to_string(index=False))
```

**Output**

```text
id          scenario  inherent  residual  residual_stressed
S4 Premature revenue        15       9.0               10.5
S2         Kickbacks        12       7.2                9.6
S3       JE override        10       5.0                6.0
S1 Fictitious vendor        12       4.8                4.8
S6 Inflated expenses         8       3.2                3.2
S5   Ghost employees         6       1.2                1.2
```

Column spacing in an actual run will differ from the text above. The stressed values widen the gap between management-involved scenarios and employee-level scenarios, and the ranking in this example does not change. A different stress or different judgments could change it, so document assumptions and review the sensitivity result with the assessment team.

#### Heat Map

```mermaid
quadrantChart
    title Illustrative Inherent Fraud Risk Prioritization
    x-axis Low Likelihood --> High Likelihood
    y-axis Low Significance --> High Significance
    quadrant-1 Escalate and respond
    quadrant-2 Prepare and monitor
    quadrant-3 Accept and automate
    quadrant-4 Reduce routinely
    "Premature revenue": [0.60, 0.95]
    "Kickbacks": [0.60, 0.80]
    "Fictitious vendor": [0.60, 0.80]
    "JE override": [0.40, 0.95]
    "Inflated expenses": [0.80, 0.40]
    "Ghost employees": [0.40, 0.60]
```

Placement is illustrative and derived from the inherent ratings in the example above.

---

### Step 9: Design Responses

| Response | Description | Fraud Example |
| --- | --- | --- |
| **Avoid** | Stop the activity that creates the risk | Exit a market that requires paying agents in a high-corruption environment |
| **Reduce** | Add or strengthen preventive or detective controls | Vendor-employee matching, restricted posting rights, mandatory leave, independent revenue review |
| **Share** | Transfer a portion of the risk | Crime or fidelity insurance, contractual indemnities |
| **Accept** | Tolerate within risk appetite | Low-value petty cash risk, with monitoring |

#### Response Planning Table

| Element | Content |
| --- | --- |
| Owner | A named individual responsible for implementation |
| Action | Specific control or process change |
| Target date | Realistic timeline |
| Resources | Budget, tools, and people required |
| Success measure | How effectiveness will be evaluated (for example, KRI, test result) |
| Residual risk after action | Re-rated expectation |
| Escalation | Who is informed if the date is missed or risk remains above tolerance |

Responses should address **root causes**. A control targeted at one scheme while the underlying pressure, culture, or opportunity persists may displace fraud to another scheme (**displacement effect**), so consider cultural and incentive responses together with technical controls.

---

### Step 10: Test Scenarios with Analytics and Procedures

Scenarios become more credible when tested against actual data. Syntax below is generic SQL and varies by database engine. Adapt table and column names to the actual schema.

**Example: Vendors sharing attributes with employees (supports S-P2P-03)**

```sql
SELECT v.vendor_id, v.vendor_name, e.employee_id,
       CASE WHEN v.bank_account = e.bank_account THEN 'BANK_ACCOUNT'
            WHEN v.tax_id       = e.tax_id       THEN 'TAX_ID'
            WHEN v.address      = e.address      THEN 'ADDRESS'
            WHEN v.phone        = e.phone        THEN 'PHONE' END AS match_type
FROM   vendor_master v
JOIN   employee_master e
  ON   v.bank_account = e.bank_account
    OR v.tax_id       = e.tax_id
    OR v.address      = e.address
    OR v.phone        = e.phone;
```

**Example: Payments just below an approval threshold**

```sql
SELECT approver_id,
       COUNT(*)    AS n_payments,
       SUM(amount) AS total_amount
FROM   ap_payments
WHERE  amount BETWEEN 0.90 * 10000 AND 9999.99
  AND  payment_date >= CURRENT_DATE - INTERVAL '12 months'
GROUP  BY approver_id
HAVING COUNT(*) >= 10
ORDER  BY n_payments DESC;
```

**Example: Late manual journal entries by senior users (supports override scenarios)**

```sql
SELECT je.entry_id, je.posted_by, u.job_level,
       je.posting_date, je.total_amount, je.description
FROM   journal_entries je
JOIN   users u ON u.user_id = je.posted_by
WHERE  je.is_manual = 1
  AND  je.posting_date > je.period_end_date
  AND  (u.job_level IN ('VP','SVP','C-Level')
        OR MOD(je.total_amount, 1000) = 0
        OR je.description IS NULL)
ORDER  BY je.total_amount DESC;
```

**Interpretation.** Each query returns leads and not conclusions. Many hits have legitimate explanations, such as an authorized buyer in a family business or a legitimate month-end true-up. Follow-up requires corroboration through documents, third-party confirmation, and interviews conducted under legal and HR protocols.

#### Positive Predictive Value of Analytics

Fraud is rare relative to transaction volume, so even accurate tests yield many false positives. With sensitivity $Se$, specificity $Sp$, and prevalence $\pi$:

$$\text{PPV}=\frac{Se\cdot\pi}{Se\cdot\pi+(1-Sp)(1-\pi)}$$

**Example (illustrative):** $Se=0.90$, $Sp=0.95$, $\pi=0.01$:

$$\text{PPV}=\frac{0.009}{0.009+0.0495}=\frac{0.009}{0.0585}\approx 0.154$$

**Output:** About 15% of flagged items are true positives, so roughly 85% are false positives despite a seemingly accurate test. Prioritize flags by risk scoring and corroborating indicators, and plan investigative capacity accordingly.

---

### Step 11: Document, Report, and Monitor

#### Documentation Contents

| Item | Purpose |
| --- | --- |
| Methodology and scales | Reproducibility |
| Participants and dates | Evidence of cross-functional input |
| Scenario register | Primary output |
| Control mapping and effectiveness conclusions | Support for ratings |
| Residual risk conclusions and tolerance comparison | Prioritization |
| Response plans with owners and dates | Accountability |
| Testing results | Evidence of validation |
| Approvals | Management ownership |
| Reports to the audit committee | Oversight |

#### Reporting to Management and the Audit Committee

| Content | Rationale |
| --- | --- |
| Top residual risks and how they were determined | Focus on priorities |
| Changes since the last assessment | Dynamic view |
| Management override and collusion exposure | Areas where ordinary controls are weakest |
| Control gaps and remediation status | Follow-through |
| Testing and analytics results | Evidence-based view |
| Emerging risks | Forward-looking awareness |
| Limitations and key assumptions | Honest interpretation |

#### Key Risk Indicators for Ongoing Monitoring

| Risk Area | Indicator |
| --- | --- |
| Culture | Hotline volume per 100 employees, substantiation rate, survey scores on willingness to report |
| Governance | Number of control overrides and related approvals |
| Financial reporting | Late manual entries by senior users; estimates changing without factual change |
| Procurement | Share of single-source awards; vendor-employee matches |
| Payroll | Payroll changes without HR record |
| Treasury | Payments just below thresholds; changes to vendor bank details |
| People | Turnover in finance, compliance, or internal audit |

A standardized deviation can flag unusual movement relative to history:

$$z_t=\frac{x_t-\bar{x}}{s}$$

where $x_t$ is the current value, $\bar{x}$ the historical mean, and $s$ the historical standard deviation. Large $|z_t|$ indicates a possibly unusual change, and the method assumes reasonably stable data, so validate thresholds against actual patterns.

---

### Step 12: Maintain and Update

| Trigger | Action |
| --- | --- |
| Acquisition, divestiture, or restructuring | Reassess affected entities and processes |
| New system implementation or data migration | Reassess access, override, and data integrity risks |
| New products, markets, or channels | Add scenarios for new schemes and jurisdictions |
| Change in incentives or targets | Reassess pressure-related scenarios |
| Leadership or key personnel change | Reassess tone, authority, and segregation |
| Fraud incident or significant tip | Add or revise scenarios; update control ratings |
| Regulatory change | Update compliance-related scenarios |
| Emerging external threat | Add scenarios (for example, new payment fraud methods) |
| Scheduled cycle | Perform periodic comprehensive reassessment |

---

### Special Topics

#### Financial Statement Fraud Scenario Development

Scenario development for financial statement fraud ties incentives to specific accounts and assertions.

| Incentive | Likely Accounts and Assertions | Example Scenario |
| --- | --- | --- |
| Meet earnings guidance | Revenue (occurrence, cutoff), reserves (valuation) | Quarter-end shipment recorded before transfer of control |
| Avoid covenant breach | Debt classification, liabilities (completeness) | Unrecorded or reclassified obligations |
| Maximize bonuses | Expenses (cutoff), capitalized costs | Deferral of expenses through improper capitalization |
| Smooth earnings | Reserves, accruals | Cookie jar reserves released in weak periods |
| Support valuation or financing | Revenue, assets (existence, valuation) | Fictitious customers or inflated asset values |

Auditing standards require auditors to presume a risk of fraud in revenue recognition, which a rebuttable presumption allows them to overcome only with documented justification. Check the current standard text for specifics.

#### Corruption and Third-Party Scenario Development

| Factor | Considerations |
| --- | --- |
| Jurisdiction | Corruption indices (for example, Transparency International's Corruption Perceptions Index), local enforcement environment |
| Interaction with public officials | Licenses, customs, inspections, tax authorities |
| Use of intermediaries | Agents, distributors, consultants, joint venture partners |
| Payment patterns | Success fees, unusual commissions, cash payments, offshore accounts |
| Due diligence | Ownership transparency, references, sanctions screening |
| Applicable laws | U.S. FCPA, U.K. Bribery Act 2010, and local laws (verify current provisions) |

#### Small Entity Considerations

| Challenge | Approach |
| --- | --- |
| Limited segregation of duties | Owner or board review of bank statements, rotation, outsourced bookkeeping review, mandatory leave |
| Limited resources | Use a simplified scenario list focused on cash, payroll, and purchasing |
| Owner-manager dominance | Independent advisors or an external reviewer for the largest risks |
| Documentation | Lightweight register with clear ownership |

#### Incorporating Culture and Behavioral Factors

Scenario ratings improve when informed by culture measures such as survey results, hotline patterns, discipline consistency, and turnover. Behavioral red flags (for example, refusal to take leave, close vendor relationships) are inputs that raise the need for testing. They do not establish wrongdoing, and applying them to a particular person without corroborating evidence creates legal and accuracy risks.

---

### Cognitive and Process Biases in Assessments

| Bias | Effect on the Assessment | Mitigation |
| --- | --- | --- |
| Optimism and "it can't happen here" | Underrated likelihood | Use external case data and pre-mortems |
| Anchoring on prior-year ratings | Insufficient update | Re-rate from scratch periodically |
| Availability heuristic | Overweighting recent or vivid cases | Use base rates and structured taxonomy |
| Authority and groupthink | Junior voices suppressed | Anonymous input and independent facilitation |
| Ownership bias | Process owners understate risk in their areas | Independent challenge |
| Confirmation bias | Seeking evidence that controls work | Seek disconfirming evidence; red-team tests |
| False precision | Treating scores as exact | Ranges, sensitivity analysis, narrative support |
| Checklist mentality | Completing templates without thinking | Scenario-specific discussion and testing |

---

### Quality Criteria for an Assessment

| Criterion | Question |
| --- | --- |
| Specificity | Are scenarios scheme-level, with perpetrators and mechanics? |
| Coverage | Do scenarios cover all major processes, fraud categories, and levels of perpetrator, including management? |
| Independence | Was the process challenged by someone without ownership of the area? |
| Evidence | Are ratings supported by data, history, or testing? |
| Control linkage | Is each scenario mapped to specific controls, with design and operation evaluated? |
| Override and collusion | Are these explicitly assessed? |
| Actionability | Do high residual risks have owners, dates, and success measures? |
| Currency | Has the assessment been updated for change? |
| Governance | Has the audit committee reviewed it? |

---

### Legal, Regulatory, and Professional Context

1. **COSO 2013 Principle 8** requires consideration of fraud potential, including management override. Management of U.S. SEC registrants must assess internal control over financial reporting under Sarbanes-Oxley Section 404, and fraud risk assessment supports that assessment. Thresholds and exemptions change, so check current rules.
2. **Auditing standards** (PCAOB AS 2110 and AS 2401, AICPA AU-C 315 and AU-C 240, IAASB ISA 315 and ISA 240) require auditors to identify and assess risks of material misstatement due to fraud, to hold a team discussion on susceptibility to fraud, and to address management override. The IAASB has issued a revised ISA 240, so check its effective date and current text in your jurisdiction.
3. **Anti-bribery and corporate offense laws** (for example, FCPA and the U.K. Bribery Act 2010) make risk assessment a core element of effective compliance programs, and enforcement guidance in several jurisdictions emphasizes periodic, documented, risk-based assessment. Confirm current provisions with counsel.
4. **Privilege.** Where an assessment may reveal potential violations, structure it with counsel to manage confidentiality and privilege. Privilege rules vary by jurisdiction.
5. **Employment and data protection law.** Interviews, surveys, and analytics involving personal data must comply with applicable privacy and labor law, including regimes such as the EU GDPR. Obtain legal guidance before profiling individuals or monitoring communications.
6. **Defamation risk.** Scenarios should describe roles and mechanics and should not name individuals as suspects without evidence.

---

### Common Pitfalls

| Pitfall | Description | Remedy |
| --- | --- | --- |
| Generic categories | "Procurement fraud" without scheme detail | Require scheme-level scenarios and control mapping |
| Management exclusion | Assessment omits senior management scenarios | Include override scenarios and involve the audit committee |
| One-time exercise | Assessment disconnected from change | Define triggers and cadence |
| Over-reliance on scoring | Numbers drive decisions without judgment | Pair scores with narratives and sensitivity testing |
| No testing | Ratings rest solely on opinion | Run analytics and control tests |
| Weak documentation | Cannot demonstrate process | Standard templates and retained evidence |
| Ownership conflicts | Process owners rate their own areas without challenge | Independent facilitation |
| Ignoring detection capability | Low reported fraud is read as low risk | Evaluate detection coverage, since low detection can mimic low incidence |
| No follow-through | Responses lack owners or dates | Track and report overdue items |
| Scope gaps | Third parties, IT, and new channels are omitted | Include in scoping checklist |
| Excess length | Hundreds of scenarios without prioritization | Group by process and prioritize the top residual risks |

---

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "A fraud risk assessment proves where fraud is occurring." | It prioritizes where fraud could occur and where controls are weak. Evidence of actual fraud comes from testing and investigation. |
| "Low incident counts mean low fraud risk." | Undetected fraud is not counted, so low counts may reflect weak detection. |
| "Internal controls remove the need for scenarios." | Controls must be tested against specific scenarios, particularly override and collusion. |
| "Fraud risk assessment is an internal audit task." | Management owns risk. Internal audit may facilitate and provides independent assurance. |
| "A single annual workshop satisfies the requirement." | The assessment must be updated as conditions change. |
| "Higher scores always mean higher priority." | Ordinal scores hide differences, and rare catastrophic scenarios may need separate attention. |
| "Fraud factors prove fraud." | They are indicators that guide attention. |
| "Only employees commit fraud." | Management, vendors, customers, and other third parties are included. |

---

### Review Questions

1. What is the difference between a fraud risk category and a fraud scenario, and why does the distinction matter?
   - *Answer:* A category (such as procurement fraud) is broad, while a scenario specifies perpetrator, scheme, mechanics, concealment, control points, and impact. Only scenarios can be mapped to specific controls and tested.
2. Explain how inherent risk and residual risk differ and why both are rated.
   - *Answer:* Inherent risk ignores controls and residual risk reflects them. Comparing the two shows the value of controls and exposes areas where controls are weak.
3. Why can multiplying ordinal likelihood and significance ratings mislead?
   - *Answer:* The ratings are ranks, not magnitudes. Different combinations yield the same product, and extreme low-likelihood, high-significance scenarios may be under-prioritized.
4. Why are management-involved scenarios typically assigned lower control effectiveness?
   - *Answer:* Controls usually depend on independent staff, and management can override, pressure, or collude with those staff.
5. Describe three scenario development techniques and one strength of each.
   - *Answer:* Examples: structured brainstorming (surfaces creative schemes), taxonomy walk-through (systematic coverage), pre-mortem (counters optimism and groupthink), red-team exercise (tests control robustness), attack trees (reveal dependencies).
6. A screening test has 90% sensitivity, 95% specificity, and is run on a population where 1% of items involve fraud. Why is the positive predictive value low?
   - *Answer:* The large number of non-fraud items generates many false positives relative to true positives, giving a PPV of about 15% under these assumptions.
7. List events that should trigger an update of the assessment.
   - *Answer:* Acquisitions or restructuring, new systems, new products or markets, incentive changes, leadership turnover, fraud incidents, regulatory changes, emerging threats, and the scheduled cycle.

---

### Conclusion

Fraud risk assessment and scenario development convert a general concern about fraud into specific, testable, and prioritized statements about who could do what, how they could conceal it, which controls they would need to defeat, and what the consequence would be. The strongest assessments rest on cross-functional input, a scheme taxonomy, explicit treatment of management override and collusion, evidence from data analytics, sensitivity-tested ratings, and clear ownership of responses. Because ratings are judgments, they should be documented with assumptions, challenged by independent parties, and revisited when conditions change. For forensic accountants and auditors, a well-constructed scenario register also provides a ready framework for targeted testing, root cause analysis after an incident, and evaluation of whether an organization's program was reasonably designed and operating.

**Next Steps**

- Build a scenario register for one process (for example, procure-to-pay) using the ACFE fraud tree, and map each scenario to preventive and detective controls.
- Run a pre-mortem and a red-team session on one high-residual scenario and record the new control gaps they reveal.
- Implement three analytics tests tied to specific scenarios and calculate expected positive predictive value before deploying them.
- Develop a board-level report that presents top residual risks, sensitivity results, and remediation status.

**Related Topics**

- COSO and ACFE Fraud Risk Management Guide
- COSO Internal Control Integrated Framework
- COSO Enterprise Risk Management Framework
- ACFE Fraud Tree and Occupational Fraud Classification
- Management Override of Controls
- Forensic Data Analytics for Fraud Detection
- Key Risk Indicators and Continuous Monitoring
- Anti-Bribery and Corruption Risk Assessment
- Whistleblower Programs and Hotline Design
- Cognitive Biases and Investigator Bias
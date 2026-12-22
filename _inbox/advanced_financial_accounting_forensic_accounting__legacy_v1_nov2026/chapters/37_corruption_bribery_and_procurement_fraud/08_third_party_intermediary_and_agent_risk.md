## Third Party Intermediary and Agent Risk


### Scope and Purpose

A **third party intermediary** is any person or entity that acts for, on behalf of, or alongside an organisation in dealings with customers, governments or other counterparties. An **agent** is the subset that is authorised to represent the organisation or to solicit business for it. Bribery risk concentrates in these relationships because the organisation can pay an official indirectly, in a way that is hard to see in the books, while retaining deniability.

This topic covers the legal basis for liability, the typical schemes and red flags, risk-tiering and due diligence design, contract and payment controls, forensic analytics, and the investigation of suspect intermediaries. It is an educational reference and not legal advice. Laws, guidance and enforcement priorities change, and readers should verify against primary sources.

**Key Points**

- Corruption cases routinely run through intermediaries. The OECD's 2014 Foreign Bribery Report found intermediaries involved in roughly three quarters of the concluded foreign bribery cases it analysed, most often sales or marketing agents and corporate vehicles [verify exact figures against the report]. A practitioner webcast in February 2026 put the share of US FCPA actions involving intermediaries above 90%, citing agents, consultants, distributors and joint venture partners. [Unverified: methodology of that figure.] [gibsondunn](https://www.gibsondunn.com/wp-content/uploads/2026/02/WebcastSlides-Managing-Third-Party-Risk-in-a-Shifting-Regulatory-Landscape-5-FEB-2026.pdf)
- Each major regime reaches intermediary conduct: the UK Bribery Act through "associated persons", the US FCPA through the "knowing" standard (which includes deliberate ignorance), Sapin II through mandatory third-party due diligence, and the OECD Convention through bribery "directly or through intermediaries".
- Risk is best managed as a lifecycle: justify the need, tier the risk, perform proportionate due diligence, contract for transparency, control payments, monitor, audit, and exit.
- The strongest forensic evidence is a clean trail from the third-party register through the contract and invoice to the payment and bank record. Gaps in that trail are the usual indicators of a problem.
- Documentation of red flags and how they were resolved is often decisive. It proves diligence where there was no wrongdoing, and it proves knowledge or wilful blindness where there was.

### Legal Foundations: A Refresher

| Regime | Third-party hook | Standard | Mitigation |
| --- | --- | --- | --- |
| UK Bribery Act 2010, s.7 and s.8 | A commercial organisation commits an offence if a person who performs services for or on its behalf (an "associated person", whatever their capacity) bribes to obtain or retain business or advantage for it | Strict liability; no need for senior management knowledge | Burden on the organisation to prove adequate procedures (due diligence is one of six guidance principles) |
| US Foreign Corrupt Practices Act (FCPA) | Prohibits payments to any person while knowing that all or part will be passed to a foreign official; "knowing" includes awareness of a high probability, so wilful blindness is not a defence | Knowledge-based for the anti-bribery provisions; books-and-records and internal-controls provisions apply to SEC issuers | Risk-based due diligence and documented follow-up of red flags; DOJ's compliance programme evaluation guidance treats third-party management as a topic |
| France: Sapin II, Article 17 | In-scope companies (at least 500 employees and more than €100 million turnover, with group extension) must run due diligence on customers, first-tier suppliers and intermediaries in line with the risk map, and the AFA encourages broader voluntary coverage | Administrative compliance duty enforced by the AFA, alongside criminal liability under the Penal Code | The programme itself, tested through AFA controls |
| OECD Anti-Bribery Convention, Article 1 | Offence covers advantages offered, promised or given to a foreign public official "directly or through intermediaries" | Treaty obligation implemented nationally | Good Practice Guidance calls for documented, risk-based due diligence and oversight of agents and business partners |
| UK failure to prevent fraud (ECCTA 2023) | Large organisations are liable for specified fraud offences by associated persons who intend to benefit the organisation; the circle of associated persons is broad and includes employees, subsidiaries, contractors and suppliers | Strict liability | Reasonable prevention procedures [ganintegrity](https://ganintegrity.com/reference/sapin-ii)[transparency](https://www.transparency.org.uk/news/failure-prevent-fraud-here) |

**Forensic implication.** Whether the legal test is "adequate procedures", "knowing" or "risk-based due diligence", the evidence is the same: what the organisation knew, what it asked, what it checked and what it did with the answers.

### Typology of Third Parties

| Type | Typical role | Distinctive risk | Priority controls |
| --- | --- | --- | --- |
| Sales or commercial agent | Finds and closes deals, often on commission | Success-fee structures create incentives to pay officials | Business case, commission benchmarking, audit rights |
| Consultant or lobbyist | Advice, access, permits, regulatory engagement | Intangible deliverables, government contact | Detailed scope, deliverables evidence, political-link checks |
| Distributor or reseller | Buys and resells; takes title | Margin and discount inflation can fund bribes | Margin and rebate analytics, end-customer visibility |
| Customs broker, freight forwarder, logistics | Clearance, permits, shipping | Small-value payments to officials, facilitation payments | Fee schedules, receipts for official fees, cash controls |
| Visa, licence or permit expeditor | Speeds up approvals | Direct official contact | Itemised invoices, pass-through fee evidence |
| Joint venture partner or consortium member | Co-bids, shares control | Limited visibility into partner conduct | Pre-formation diligence, governance rights, audit access |
| Subcontractor or supplier | Delivers part of scope | Over-invoicing, pass-through | Pricing benchmarks, subcontract approval |
| Professional advisers and "introducers" | Legal, accounting, introductions | Blurred roles; fees for access | Engagement letters, fee reasonableness |
| Charity or sponsorship intermediary | Channels donations | Benefit to official-linked causes | Beneficiary vetting, no donations at official's request |
| Sub-agents | Agents engaged by agents | No direct contract, no diligence | Prohibit without consent; require disclosure and flow-down |

### How Bribery Moves Through Intermediaries

```mermaid
flowchart LR
    CO["Company: books fee as consulting or commission"] -->|"Success fee or retainer"| AG["Agent or consultant"]
    AG -->|"Split, overseas transfer"| SA["Sub-agent or shell company"]
    SA -->|"Cash, asset, travel, hiring, donation"| OF["Public official or decision-maker"]
    OF -->|"Contract award, permit, clearance"| CO
    CO -.->|"Control point 1: due diligence and approval"| AG
    AG -.->|"Control point 2: payment to verified account in country of service"| SA
    CO -.->|"Control point 3: evidence of services before payment"| AG
```

**Common schemes**

| Scheme | Mechanics | Accounting footprint | Detection angle |
| --- | --- | --- | --- |
| Inflated success fee | Commission well above market, payable on award | "Professional fees" or "commissions" proportional to contract value | Commission benchmarking by role and sector |
| Layered sub-agents | Agent pays undisclosed sub-agents or shell companies | Invoices from the agent with vague "third-party costs" | Request sub-agent disclosure; trace outbound transfers |
| Distributor margin | Distributor receives unusually deep discounts or rebates and funds improper payments | Credit notes, rebates, price exceptions | Price variance and rebate analytics |
| Disguised services | Invoices for "market studies", "training" or "advocacy" with no work product | Services expense with no deliverables | Deliverables testing; timesheets |
| Reimbursable expenses | Agent charges travel, gifts and hospitality at cost | Pass-through expense lines | Receipt testing; official-linked beneficiaries |
| Offshore payment | Payment to an account in a jurisdiction unrelated to the service | Bank country differs from vendor or service country | Bank-country mismatch test |
| Split and structured payments | Invoices below approval thresholds | Many payments just under limits | Threshold clustering |
| Related-party conduit | Vendor owned by an official's relative or an employee | Vendor master with shared address or bank details | Vendor-employee and vendor-official matching |

### Red Flags

| Category | Examples |
| --- | --- |
| Counterparty profile | Recently formed, no track record, no staff or premises, shell-like structure, ownership hidden or in secrecy jurisdictions |
| Government nexus | Recommended or insisted on by an official or state customer; owner or director is a politically exposed person (PEP) or relative; agent's primary asset is "relationships" |
| Compensation | Commission far above market; success fee tied to award; large upfront or lump-sum payments; payments in cash; requests to adjust or backdate invoices |
| Payment instructions | Account in a third country or in a different name; request to split payments; urgent, off-cycle payments |
| Documentation and behaviour | Vague scope; recycled invoice templates; resistance to audit rights or anti-bribery clauses; refusal to disclose sub-agents; evasive answers in due diligence |
| Transaction pattern | Payments soon after award or inspection; change orders after award; unexplained spikes before decisions |

A red flag is not proof of bribery. It triggers an obligation to inquire, document the answer, and either resolve the flag or end the relationship.

### Risk Assessment and Tiering

#### Scoring Model

A common design combines weighted factor scores with hard triggers. For third party $i$ and factor $k$, with score $s_{ik} \in [0,100]$ and weights $w_k$ that sum to one:

$$R_i = \sum_{k=1}^{K} w_k \, s_{ik}, \qquad \sum_{k=1}^{K} w_k = 1$$

**Illustrative factors and weights** (calibrate to the organisation's own data):

| Factor | Weight | Scoring considerations |
| --- | --- | --- |
| Country | 0.25 | Corruption perception, enforcement environment, sanctions exposure |
| Government interaction | 0.25 | Whether the third party deals with officials, and how directly |
| Compensation structure | 0.20 | Success fees, commission level, payment route |
| Ownership and governance | 0.15 | Transparency, PEP links, shell indicators |
| Sector | 0.10 | Extractives, construction, defence, infrastructure, healthcare |
| History | 0.05 | Adverse media, past allegations, litigation |

**Hard triggers.** Certain conditions override the numeric score and force the highest tier, for example PEP or official ownership, introduction by a government customer, or refusal to provide ownership information. Scores can mask a single decisive fact.

**Illustrative tier cutoffs:** High at 65 or above, Medium from 40 to 64, Low below 40.

The AFA recommends that the corruption risk map that drives these decisions be updated regularly, and suggests at least annually. A decision of the AFA's Sanctions Committee highlighted that risk mapping is foundational, and the other breaches in that case flowed from its absence. [speakup](https://www.speakup.com/regulations/sapin-ii-frnce-anti-corruption-law)[mondaq](https://www.mondaq.com/france/white-collar-crime-anti-corruption-fraud/1826404/first-direct-pecuniary-sanction-under-sapin-ii-compliance-lessons-from-decision-25-01-soci%C3%A9t%C3%A9-v-and-ms)

#### Risk-Proportionate Due Diligence

| Tier | Illustrative scope | Illustrative approvers | Illustrative refresh |
| --- | --- | --- | --- |
| High | Enhanced due diligence: verified ultimate beneficial ownership, local-language adverse media, interviews, references, capability and premises check, sub-agent disclosure, legal and compliance review | Compliance function plus senior business and legal sign-off | 12 months, with pre-approval of payments |
| Medium | Standard due diligence: questionnaire, ownership, screening, references | Compliance plus business head | 24 months |
| Low | Basic screening: identity, sanctions and PEP screening, contract terms | Procurement or business owner | 36 months or event-driven |

These tiers are practice conventions, not statutory requirements. Their design should reflect the organisation's own risk profile and the applicable guidance. The AFA's earlier guidance, for example, recommended three levels of participants in the due diligence process and listed fourteen categories of information to collect. [paulhastings](https://www.paulhastings.com/insights/client-alerts/french-anticorruption-agency-issues-detailed-new-guidelines-for-compliance-with-sapin-ii)

### The Third-Party Lifecycle

```mermaid
flowchart TD
    N["Business need and justification"] --> T["Risk tiering"]
    T --> D["Due diligence proportionate to tier"]
    D --> F{"Red flags?"}
    F -- Yes --> R["Investigate, mitigate, document resolution"]
    R --> A{"Residual risk acceptable?"}
    A -- No --> X["Reject or exit"]
    A -- Yes --> AP["Approval by level"]
    F -- No --> AP
    AP --> C["Contract with anti-bribery and audit terms"]
    C --> P["Payment controls and evidence of services"]
    P --> M["Monitoring, audit, periodic refresh"]
    M --> E{"New red flags or end of term?"}
    E -- Yes --> R
    E -- No --> M
```

#### Third-Party Risk Control Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 370" width="100%" role="img" aria-labelledby="t2 d2">
<title id="t2">Third-Party Risk Control Layers (svg_diagram)</title>
<desc id="d2">Three stages of third-party risk control: before engagement, during engagement, and monitoring and response.</desc>
<rect x="0" y="0" width="840" height="370" rx="12" fill="#f9fafb" stroke="#d1d5db" />
<text x="420" y="30" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Third-Party Risk Control Layers (svg_diagram)</text>
<rect x="20" y="55" width="250" height="230" rx="10" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="145" y="85" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">1. Before engagement</text>
<text x="145" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Business justification</text>
<text x="145" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Risk tiering (country, role, pay)</text>
<text x="145" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Due diligence and ownership check</text>
<text x="145" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Red-flag resolution and approval</text>
<line x1="270" y1="170" x2="295" y2="170" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<rect x="295" y="55" width="250" height="230" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="420" y="85" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">2. During engagement</text>
<text x="420" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Contract with audit and ABC terms</text>
<text x="420" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Payment only to verified account</text>
<text x="420" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Deliverables evidence per invoice</text>
<text x="420" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Training and annual certification</text>
<line x1="545" y1="170" x2="570" y2="170" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<rect x="570" y="55" width="250" height="230" rx="10" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="695" y="85" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">3. Monitor, detect, respond</text>
<text x="695" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Vendor and payment analytics</text>
<text x="695" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Register to ledger reconciliation</text>
<text x="695" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Audit of agents (use audit rights)</text>
<text x="695" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Escalate, investigate, terminate</text>
<rect x="20" y="305" width="800" height="45" rx="10" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="420" y="333" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Evidence trail: register - contract - invoice - payment - bank record</text>
</svg>

### Due Diligence Content

A defensible file records both the information obtained and the analysis of it. Typical content:

1. **Identity and registration:** legal name, registration number, address, date of formation.
2. **Ownership and control:** shareholders, ultimate beneficial owners, directors, and any nominee arrangements.
3. **Government and PEP links:** current or former officials, relatives, state-owned shareholders, and any referral by an official.
4. **Screening:** sanctions, PEP, adverse media (including local language), litigation, debarment lists.
5. **Capability:** staff, premises, track record, evidence that the third party can perform the scope.
6. **Financial standing:** accounts, bank details, source of funds where relevant.
7. **References and prior engagements:** including prior terminations.
8. **Compliance programme:** policies, training, willingness to accept contractual commitments.
9. **Commercial terms:** proposed compensation, benchmark rationale, payment route.
10. **Sub-agent plans:** any intention to subcontract or engage others.

The **business justification** is a distinct and often neglected element. It documents why the organisation needs this party, why this party was chosen, and why the compensation is commercially reasonable. Without it, later reviewers cannot distinguish a legitimate engagement from a conduit.

**Regulatory guidance is developing.** The AFA ran a public consultation in 2025 on draft sheets for assessing third parties, and its draft was aimed at a wider audience than the companies subject to Article 17. Commentators report that the AFA was expected to publish updated third-party due diligence guidance following that consultation, and the AFA website now lists a guide on assessing third parties with regard to corruption risk. The file path indicates September 2026 publication. [Unverified: confirm final scope and content with the AFA text.] [20250709%20Projet%20fiches%20%C3%A9valuation%20des%20tiers%20pour%20consultation 0 +2](https://www.agence-francaise-anticorruption.gouv.fr/files/20250709%20Projet%20fiches%20%C3%A9valuation%20des%20tiers%20pour%20consultation_0.pdf)

### Contractual Protections

| Clause | Purpose |
| --- | --- |
| Anti-bribery representations and warranties | Third party confirms no improper payments and compliance with applicable laws (UK Bribery Act, FCPA, Sapin II, local law) |
| No payments to officials and no facilitation payments | Reflects the strictest applicable standard |
| Audit and inspection rights | Access to books, records, personnel and sub-agents; survives termination for a stated period |
| Books and records | Accurate, itemised records of work and costs |
| Disclosure of government links | Initial and continuing duty to disclose officials, PEPs, relatives |
| Sub-agent controls | No subcontracting or sub-agents without written consent and flow-down of obligations |
| Payment terms | Payment only against invoices with evidence of services, to a named account in the country of performance or registration, never in cash |
| Compensation limits | Cap on commission and expenses; no unexplained success fees |
| Termination and forfeiture | Right to suspend payment and terminate without penalty on credible breach; forfeiture of unpaid amounts |
| Training and certification | Initial training and annual compliance certification |
| Cooperation | Duty to cooperate with investigations and notify the organisation of allegations |

Clauses are only as good as their enforcement. A contract that gives audit rights that are never exercised, or a certification that is never reviewed, offers little protection.

### Payment and Accounting Controls

**Vendor master discipline**

- Create or change a third-party record only after due diligence approval is recorded.
- Verify bank account ownership independently, and block account changes without dual authorisation.
- Maintain a unique third-party register, with tier, approval date and refresh date, and reconcile it to the accounts payable sub-ledger.

**Payment controls**

- Match each payment to a contract, an invoice and evidence of services before release.
- Prevent payment before approval and after contract expiry.
- Require senior sign-off for high-tier third parties and for any payment outside normal terms.
- Prohibit cash and payments to accounts in third countries unless approved by exception.
- Record the nature of the service accurately in the general ledger, avoiding catch-all codes such as "miscellaneous" or "consulting" where specific coding is available.

These controls map directly onto the books-and-records and accounting-control obligations in the major regimes, including the accounting controls required by Sapin II. The AFA has reported that incomplete third-party assessments and insufficiently developed anti-corruption measures within accounting controls are common shortcomings. [anticor](https://anticor.world/main/news_page/afa_itogi_raboty_22_07_2026)

### Forensic Analytics

| Test | Logic | Indicates |
| --- | --- | --- |
| Register-to-ledger completeness | Payees in the ledger that are absent from, or not approved in, the third-party register | Unapproved third parties |
| Pre-approval and post-expiry payments | Payment date before approval date or after contract end | Control override |
| Commission benchmarking | Compare each agent's fee-to-contract-value ratio with peers | Excess commission |
| Bank-country mismatch | Bank country differs from registration or service country | Offshore routing |
| Shared attributes | Vendor bank account, address or phone matches an employee, official or another vendor | Related-party conduits |
| Threshold clustering | Payments clustered just below approval limits | Structured payments |
| Invoice anomalies | Round sums, sequential or duplicate invoices, missing purchase orders, split invoices | Fabricated or inflated billing |
| Timing analysis | Payments near award, licensing or inspection dates | Linkage to decisions |
| Description analytics | Vague or high-risk keywords in invoice text | Disguised services |
| Network analysis | Links among beneficiaries, directors and accounts | Hidden relationships |

#### Commission Benchmarking with a Robust Z-Score

For third party $i$ with fees $F_i$ and contract value $V_i$, define the effective commission rate:

$$c_i = \frac{F_i}{V_i}$$

Using the peer median $\tilde{c}$ and the median absolute deviation $\text{MAD} = \text{median}\left(|c_j - \tilde{c}|\right)$, the robust z-score is:

$$z_i = 0.6745 \cdot \frac{c_i - \tilde{c}}{\text{MAD}}$$

A common screening convention flags $|z_i| > 3.5$. The robust version resists distortion by the outlier itself, unlike a standard deviation-based score.

The **excess over the peer median** gives a rough ceiling on the funds that might have been available for improper payments:

$$E_i = (c_i - \tilde{c}) \cdot V_i$$

This is an indicator for prioritising enquiry, not proof of wrongdoing, because legitimate factors such as scope, risk, currency or market can explain differences.

The OECD's 2014 analysis reported that, in the cases it studied, bribes averaged about 10.9% of transaction value and 34.5% of profits [verify against the report]. These are historical averages across heterogeneous cases and should not be used as benchmarks for a particular engagement.

**Example: tiering and commission screening**

The script below scores six hypothetical third parties using the weights above, applies hard triggers, and benchmarks six sales agents' commission rates. The data is invented for illustration.

```python
import pandas as pd

# ---------- 1. Weighted inherent-risk scoring with hard triggers ----------
weights = {"country": 0.25, "gov_interaction": 0.25, "compensation": 0.20,
           "ownership": 0.15, "sector": 0.10, "history": 0.05}

rows = [
    # id, label,                  country, gov, comp, own, sector, history, pep,   gov_referred
    ("TP01", "Sales agent",           85,  90,  90,  70,  70,  30, False, True),
    ("TP02", "Customs broker",        60,  70,  40,  30,  60,  10, False, False),
    ("TP03", "Distributor",           20,  30,  50,  20,  40,  10, False, False),
    ("TP04", "Lobbying consultant",   55,  95,  70,  50,  50,  20, False, False),
    ("TP05", "Subcontractor",         40,  40,  30,  30,  60,  10, False, False),
    ("TP06", "Marketing agency",      30,  20,  40,  40,  20,   0, True,  False),
]
cols = ["id", "label", "country", "gov_interaction", "compensation",
        "ownership", "sector", "history", "pep_link", "gov_referred"]
tp = pd.DataFrame(rows, columns=cols)

tp["score"] = sum(tp[k] * w for k, w in weights.items())

def tier(row):
    if row.pep_link or row.gov_referred:       # hard triggers override the score
        return "HIGH (trigger)"
    if row.score >= 65:
        return "HIGH"
    if row.score >= 40:
        return "MEDIUM"
    return "LOW"

tp["tier"] = tp.apply(tier, axis=1)
print(tp[["id", "label", "score", "pep_link", "gov_referred", "tier"]]
      .round({"score": 1}).to_string(index=False))

# ---------- 2. Commission benchmarking with a robust (MAD-based) z-score ----------
agents = pd.DataFrame({
    "agent": ["A1", "A2", "A3", "A4", "A5", "A6"],
    "fees": [1.1e6, 0.9e6, 1.6e6, 0.7e6, 1.2e6, 4.0e6],
    "contract_value": [50e6, 40e6, 60e6, 30e6, 45e6, 50e6],
})
agents["rate"] = agents.fees / agents.contract_value
med = agents.rate.median()
mad = (agents.rate - med).abs().median()
agents["robust_z"] = 0.6745 * (agents.rate - med) / mad
agents["flag"] = agents.robust_z.abs() > 3.5

print(f"\nPeer median commission rate = {med:.4f}, MAD = {mad:.5f}")
print(agents.assign(rate_pct=(agents.rate * 100).round(2),
                    robust_z=agents.robust_z.round(1))
      [["agent", "rate_pct", "robust_z", "flag"]].to_string(index=False))
```

**Output**

```text
  id               label  score  pep_link  gov_referred           tier
TP01         Sales agent   80.8     False          True HIGH (trigger)
TP02      Customs broker   51.5     False         False         MEDIUM
TP03         Distributor   30.0     False         False            LOW
TP04 Lobbying consultant   65.0     False         False           HIGH
TP05       Subcontractor   37.0     False         False            LOW
TP06    Marketing agency   28.5      True         False HIGH (trigger)

Peer median commission rate = 0.0250, MAD = 0.00208
agent  rate_pct  robust_z  flag
    A1      2.20      -1.0 False
    A2      2.25      -0.8 False
    A3      2.67       0.5 False
    A4      2.33      -0.5 False
    A5      2.67       0.5 False
    A6      8.00      17.8  True
```

**Interpretation.** TP06 (the marketing agency) scores only 28.5 on the numeric model but is rated High because its owner has a PEP link, which shows why hard triggers matter. TP04 reaches High on score alone because of heavy government interaction. Agent A6 charges 8.00% against a peer median of 2.50%, giving a robust z-score of 17.8. Using $E_i = (c_i - \tilde{c}) \cdot V_i$, the excess over the median is $(0.0800 - 0.0250) \times £50\text{m} = £2.75\text{m}$. That figure prioritises A6 for review. It does not establish that bribes were paid. With six peers the benchmark is statistically thin, so real programmes should use larger, segmented peer groups. Results will vary with the data and parameters chosen.

### Illustrative Hypothetical: "Project Meridian"

*This scenario is fictional and constructed to illustrate method.*

A mid-sized engineering company wins a £50m state infrastructure contract in a high-risk country after engaging a local agent. The agent's contract provides an 8% success fee. Internal audit is asked to review after a whistleblower report.

| Step | Finding | Significance |
| --- | --- | --- |
| Register check | Agent onboarded after the first payment was released | Control override; payment before due diligence |
| Business justification | One-paragraph memo citing "relationships with the ministry" | Weak need analysis; red flag on its own |
| Commission benchmark | 8% against a peer median near 2.5% for comparable engagements | Excess of roughly £2.75m; prioritise the file |
| Bank details | Payments to an account in a third country, in a company name that differs from the contract party | Offshore routing and a possible shell vehicle |
| Beneficial ownership | Registry shows a director who shares a surname with a senior ministry official | Possible related-party link; requires verification |
| Invoices | Three invoices of identical round amounts, no deliverables, generic description | Disguised services indicators |
| Audit rights | Agent declines to provide records or sub-agent details | Breach of contract; heightens suspicion |
| Accounting | Fees coded to "business development - miscellaneous" | Inadequately identified transactions |

**Response sequence.** Preserve records and email, and suspend further payments on counsel's advice, mindful of contractual and legal consequences. Trace funds from the company's account through the agent to onward beneficiaries. Obtain legal advice on disclosure and money laundering reporting duties and tipping-off restrictions in the relevant jurisdictions. Quantify gain from the tainted contract. Assess whether the control failures amount to inadequate procedures. Remediate by redesigning approval and payment controls and consider terminating the relationship.

### Investigating a Suspect Intermediary

1. **Preserve and scope.** Secure financial, email and messaging data, third-party files and approvals, and define the period and entities in scope.
2. **Reconstruct the file.** Compare the third-party register, due diligence file, contract, invoices and payments, and note every deviation from policy.
3. **Analyse payments.** Run the analytics above, including bank-country mismatch, shared attributes, timing and threshold tests.
4. **Trace flow of funds.** Follow money from company accounts to intermediary accounts, then to onward transfers where records or cooperation allow.
5. **Exercise audit rights.** Request books, records and sub-agent information under the contract, and record any refusal or delay.
6. **Interview.** Business sponsors, finance approvers and compliance reviewers, taking account of local employment and data protection law and legal privilege.
7. **Corroborate externally.** Corporate registries, beneficial ownership sources, litigation and media, with local counsel where needed.
8. **Quantify.** Excess commission, gain on tainted contracts and costs, using defensible attribution of revenue and direct costs.
9. **Decide on disclosure and remediation.** Assess self-reporting, cooperation credit and cross-border coordination, and document corrective action.
10. **Preserve the evidence trail.** Maintain chain of custody and working papers sufficient to withstand challenge.

### Enforcement Context and Recent Developments

- **UK.** The SFO's May 2026 deferred prosecution agreement with Ultra Electronics resolved failure-to-prevent-bribery counts. Commentary on the case stresses that joint ventures and third-party intermediaries remain high-risk areas, and that liability does not depend on the bribe succeeding or the project being profitable. The same commentary notes that acquirers can inherit historic section 7 exposure, which makes forensic due diligence on unsuccessful bids important. [gherson](https://www.gherson.com/blog/the-sfo-deferred-prosecution-agreement-ultra-electronics-bribery-case/)[gherson](https://www.gherson.com/blog/the-sfo-deferred-prosecution-agreement-ultra-electronics-bribery-case/)
- **France.** In its first financial penalties under Article 17 in July 2026, the AFA Sanctions Committee found breaches that included the lack of due diligence procedures for clients, first-tier suppliers and intermediaries. A 2025 AFA review of French subsidiaries in one sector found programmes copied from parent companies with little local adaptation (see the Sapin II discussion in the preceding instruments reference). [jonesday](https://www.jonesday.com/es/insights/2026/07/sapin-ii-first-financial-penalties-imposed-by-the-afa-sanctions-committee)
- **United States.** The Department of Justice's June 2025 FCPA enforcement guidelines ended the pause established by a February 2025 executive order and refocused priorities. Commentary advises that companies in the affected regions should tailor compliance programmes to those risks, including by enhancing due diligence of third parties and intermediaries. Practitioners also note that tying cartel activity to FCPA enforcement requires closer scrutiny of intermediaries, agents, vendors and joint venturers. DOJ has not announced changes to its guidance on evaluating corporate compliance programmes. [doj fcpa guidelines end the enforcement pause and shift focus to us interests +3](https://www.paulweiss.com/insights/client-memos/doj-fcpa-guidelines-end-the-enforcement-pause-and-shift-focus-to-us-interests)
- **Recurring themes.** Recent analyses across jurisdictions identify third-party risk, accurate books and records, and increasingly sophisticated concealment tactics as persistent patterns. [mondaq](https://webiis10.mondaq.com/unitedstates/corporate-and-company-law/1730536/a-guide-for-foreign-companies-after-fcpa-pause-maintaining-strong-compliance-through-shifting-us-expectations)

### Special Situations

- **Mandatory or government-nominated agents.** Where local law or a state customer requires use of a local agent, due diligence still applies. The requirement does not remove the risk and may heighten it.
- **Joint ventures and consortia.** Diligence should occur before formation, with governance rights, audit access and the ability to exit if the partner's conduct becomes a concern.
- **Mergers and acquisitions.** Inventory the target's intermediaries, test historic payments, and do not assume that exiting an unsuccessful project ends exposure.
- **Customs and logistics.** Small, frequent payments are hard to spot individually. Insist on itemised official fees with receipts and prohibit cash.
- **Distributors.** Monitor price exceptions, rebates and margin to detect value transfers that could fund improper payments.
- **Professional advisers and introducers.** Require engagement letters with clear scope and fee rationale, since "advisory" labels are easy to abuse.
- **Sub-agents.** Treat undisclosed sub-agents as a default breach and require disclosure and flow-down of obligations.
- **Charitable and sponsorship channels.** Do not make donations at an official's request, and vet beneficiaries for links to decision-makers.

### Governance and Metrics

| Metric | Definition | Direction |
| --- | --- | --- |
| Diligence-before-payment rate | Share of third parties with completed, approved diligence before first payment | Should approach 100% |
| Register completeness | Ledger payees matched to the register | Should approach 100% |
| High-tier refresh timeliness | High-tier third parties refreshed within policy period | Should approach 100% |
| Open red flags | Count and age of unresolved flags | Should fall |
| Commission outliers | Agents beyond the benchmark threshold, with documented justification | Each should be explained |
| Audit-right usage | Audits performed on high-tier third parties | Should be risk-based and regular |
| Exceptions | Payments or onboarding outside policy | Should fall, with reasons recorded |
| Training and certification | Coverage of exposed staff and third parties | Should approach 100% |

Accountability should be clear: business owners sponsor and justify relationships, compliance assesses risk and approves, finance enforces payment controls, internal audit tests the system, and the board or audit committee oversees. Under the UK guidance principles, leadership commitment and proportionate, risk-based procedures are as relevant to third-party controls as to any other area.

### Common Pitfalls and Misconceptions

1. **"We hired a reputable-looking firm, so we are covered."** Liability regimes focus on what was known and done, not on reputation. Good screening does not replace inquiry into the actual role, compensation and conduct.
2. **"Due diligence at onboarding is enough."** Risk changes with time. Without monitoring and refresh, the file becomes stale evidence.
3. **"A strong contract protects us."** Clauses without audit follow-through offer little defence, and weak implementation can look worse than having no clause.
4. **"Success fees are normal in this market."** They may be, but the benchmark, justification and evidence of services must still support them.
5. **"Facilitation payments by a broker are minor."** The UK Bribery Act has no exception for them, and French law has no statutory exception either.
6. **"The agent is mandated by the customer, so diligence is unnecessary."** A mandated relationship still carries the risk.
7. **"The numeric score tells the whole story."** Hard triggers and judgment are necessary, as the PEP-linked marketing agency in the example shows.
8. **"Outliers prove bribery."** Statistical flags prioritise inquiry. Legitimate explanations must be tested before conclusions are drawn.
9. **"Exit ends exposure."** Prior payments, unrecorded sub-agent flows and inherited relationships can create liability after termination.
10. **"Group policies automatically cover local subsidiaries."** Local adaptation of risk mapping and procedures is expected by regulators such as the AFA.

### Conclusion

Intermediaries are the most frequent route through which bribes reach officials, and the major anti-corruption regimes reflect that by attaching liability to third-party conduct and by expecting proportionate, documented, risk-based controls. Effective management follows the lifecycle: justify the relationship, tier the risk, perform due diligence that matches the tier, contract for transparency, pay only against evidence to verified accounts, and monitor and audit with analytics that expose deviations. For forensic accountants, the central skills are reconstructing the evidence trail from register to bank record, benchmarking compensation, tracing flows of funds, and quantifying gain and exposure defensibly. Equally important is recognising that statistical flags and red flags are starting points whose resolution must be documented.

**Related Topics**

- Beneficial ownership verification and corporate vehicle analysis
- Politically exposed persons screening and adverse media methodology
- Joint venture and consortium anti-corruption governance
- Anti-corruption due diligence in mergers and acquisitions
- Gifts, hospitality and facilitation payments controls
- Procurement fraud schemes: bid rigging, kickbacks and change-order abuse
- Vendor master file fraud and shell company detection
- ISO 37001 anti-bribery management systems and business associate controls [verify clause numbering]
- Flow-of-funds tracing and bribery-related money laundering
- Debarment, exclusion and supply chain consequences of third-party misconduct
- Continuous monitoring technology and data analytics for third-party risk
- Cross-border investigations, data protection and legal privilege
- Self-disclosure, cooperation credit and multijurisdictional resolutions
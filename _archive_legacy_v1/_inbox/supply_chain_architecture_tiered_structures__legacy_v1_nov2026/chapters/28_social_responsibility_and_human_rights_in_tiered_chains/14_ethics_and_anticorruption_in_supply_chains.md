## Ethics and Anticorruption in Supply Chains


### Overview

Ethics and anticorruption in supply chains is the discipline of preventing, detecting, and responding to bribery, fraud, conflicts of interest, and related misconduct across a network of buyers, suppliers, and intermediaries. A **tiered supply chain** is a network in which Tier 1 suppliers sell directly to the focal firm (the buyer), Tier 2 suppliers sell to Tier 1, and so on to raw-material extraction or agricultural production. Corruption risk in this structure does not sit only with the buyer's own staff. It also sits with agents, customs brokers, freight forwarders, and sub-suppliers who deal with public officials on the supply chain's behalf, often without the buyer's direct knowledge.

**Ethics** is the broader set of values and conduct standards: honesty, fair dealing, integrity in records, and respect for law. **Anticorruption compliance** is the subset of controls that prevent improper payments and advantages. This reference covers definitions, the exposure map across tiers, the current legal landscape, program architecture, third-party risk management, buyer-side procurement integrity, financial controls and analytics, speak-up and investigations, collective action, metrics, and a worked example.

**Note:** Laws, enforcement priorities, thresholds, and effective dates change frequently. Verify current status with qualified legal counsel. Nothing here is legal advice.

### Core Concepts and Definitions

| Term | Meaning |
| --- | --- |
| **Bribery** | Offering, promising, giving, requesting, or accepting an undue advantage to influence an act or decision. It covers both public officials and private-sector counterparts |
| **Kickback** | A payment, often a share of a contract value, returned to a decision-maker in exchange for awarding business |
| **Facilitation (grease) payment** | A small payment to speed up a routine government action. Treatment varies by law |
| **Extortion / solicitation** | A demand for payment backed by a threat. A genuine threat to health or safety is generally treated differently from a demand for money |
| **Trading in influence** | Giving or receiving an advantage for the exercise of real or supposed influence over a decision. The EU's 2026 directive makes it a standalone offense |
| **Conflict of interest** | A situation where personal interests could improperly influence professional judgment, such as an employee owning part of a supplier |
| **Gifts and hospitality** | Items or entertainment given or received. They are acceptable when modest, transparent, and unrelated to a pending decision |
| **Bid rigging / collusion** | Coordinated bidding that undermines fair competition |
| **Fraud** | Deception for gain, including invoice fraud, fake vendors, and falsified certifications or audit results |
| **Money laundering** | Concealing the origin of illicit funds, often through supplier or trade payments |
| **Improper payment through a third party** | An indirect bribe routed through an agent, consultant, distributor, or subcontractor. Most supply chain exposure arises this way |

**Ethics versus compliance.** Compliance asks whether conduct meets legal and policy requirements. Ethics asks whether it is the right thing to do. An effective program covers both, because rules cannot anticipate every situation and ethical culture determines whether people follow rules when no one is watching.

### Why Tiered Chains Create Corruption Exposure

Several structural features make multi-tier chains especially exposed:

1. **Distance and opacity.** The buyer contracts with Tier 1 and often has no relationship with deeper tiers, so payments made by sub-suppliers to officials are invisible.
2. **Frequent official touchpoints.** Permits, licenses, inspections, customs clearance, certifications, and tax all involve officials who can solicit or accept payments.
3. **Intermediaries.** Agents, brokers, and forwarders are used because they know local procedures. Their compensation structures (success fees, commissions, "disbursements") can conceal bribes.
4. **Buyer-side pressure and incentives.** Aggressive targets for cost, speed, or market access can push employees and suppliers to take shortcuts.
5. **Procurement discretion.** Staff who select suppliers and approve invoices are targets for kickbacks.
6. **Audit and certification integrity.** Social, quality, and safety audits can be undermined if auditors are bribed or records falsified. This links corruption directly to other supply chain risks such as labor and safety.
7. **Fragmented accountability.** Tier 2–4 entities may fall outside the buyer's code of conduct, training, and audit rights.

(svg_diagram) Corruption Touchpoints Across Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="Arial, Helvetica, sans-serif">
<title>Corruption touchpoints across a tiered supply chain (svg_diagram)</title>
<rect x="0" y="0" width="820" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Where Improper Payments Typically Arise (svg_diagram)</text>
<rect x="20" y="60" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#335c99" />
<text x="85" y="86" text-anchor="middle" font-size="12" fill="#111111">Tier 3</text>
<text x="85" y="104" text-anchor="middle" font-size="12" fill="#111111">Extraction / farms</text>
<rect x="180" y="60" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#335c99" />
<text x="245" y="86" text-anchor="middle" font-size="12" fill="#111111">Tier 2</text>
<text x="245" y="104" text-anchor="middle" font-size="12" fill="#111111">Processor / mill</text>
<rect x="340" y="60" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#335c99" />
<text x="405" y="86" text-anchor="middle" font-size="12" fill="#111111">Tier 1</text>
<text x="405" y="104" text-anchor="middle" font-size="12" fill="#111111">Manufacturer</text>
<rect x="500" y="60" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#335c99" />
<text x="565" y="86" text-anchor="middle" font-size="12" fill="#111111">Logistics</text>
<text x="565" y="104" text-anchor="middle" font-size="12" fill="#111111">Forwarder / broker</text>
<rect x="660" y="60" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#335c99" />
<text x="725" y="86" text-anchor="middle" font-size="12" fill="#111111">Tier 0</text>
<text x="725" y="104" text-anchor="middle" font-size="12" fill="#111111">Buyer</text>
<line x1="150" y1="90" x2="178" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="310" y1="90" x2="338" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="470" y1="90" x2="498" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="630" y1="90" x2="658" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arr2)" />
<line x1="85" y1="120" x2="85" y2="190" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="245" y1="120" x2="245" y2="190" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="405" y1="120" x2="405" y2="190" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="565" y1="120" x2="565" y2="190" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="725" y1="120" x2="725" y2="190" stroke="#d68910" stroke-width="1.5" stroke-dasharray="5,4" />
<rect x="10" y="190" width="150" height="56" rx="6" fill="#fdecea" stroke="#c0392b" stroke-dasharray="5,4" />
<text x="85" y="214" text-anchor="middle" font-size="11" fill="#111111">Permits, licences,</text>
<text x="85" y="230" text-anchor="middle" font-size="11" fill="#111111">land access</text>
<rect x="170" y="190" width="150" height="56" rx="6" fill="#fdecea" stroke="#c0392b" stroke-dasharray="5,4" />
<text x="245" y="214" text-anchor="middle" font-size="11" fill="#111111">Environmental, labour,</text>
<text x="245" y="230" text-anchor="middle" font-size="11" fill="#111111">safety inspections</text>
<rect x="330" y="190" width="150" height="56" rx="6" fill="#fdecea" stroke="#c0392b" stroke-dasharray="5,4" />
<text x="405" y="214" text-anchor="middle" font-size="11" fill="#111111">Inspections, audits,</text>
<text x="405" y="230" text-anchor="middle" font-size="11" fill="#111111">tax, certification</text>
<rect x="490" y="190" width="150" height="56" rx="6" fill="#fdecea" stroke="#c0392b" stroke-dasharray="5,4" />
<text x="565" y="214" text-anchor="middle" font-size="11" fill="#111111">Customs clearance, port</text>
<text x="565" y="230" text-anchor="middle" font-size="11" fill="#111111">fees, export licences</text>
<rect x="650" y="190" width="150" height="56" rx="6" fill="#fff4e0" stroke="#d68910" stroke-dasharray="5,4" />
<text x="725" y="214" text-anchor="middle" font-size="11" fill="#111111">Procurement kickbacks,</text>
<text x="725" y="230" text-anchor="middle" font-size="11" fill="#111111">conflicts of interest</text>
<rect x="20" y="285" width="770" height="44" rx="6" fill="#eef7ee" stroke="#2e7d32" />
<text x="405" y="312" text-anchor="middle" font-size="12" fill="#111111">Agents, consultants, and sub-suppliers can sit at any tier and carry payments to officials</text>
<rect x="150" y="360" width="14" height="14" fill="#fdecea" stroke="#c0392b" />
<text x="172" y="372" font-size="12" fill="#222222">Public-official touchpoint</text>
<rect x="360" y="360" width="14" height="14" fill="#fff4e0" stroke="#d68910" />
<text x="382" y="372" font-size="12" fill="#222222">Private-sector / internal touchpoint</text>
<text x="410" y="404" text-anchor="middle" font-size="11" fill="#555555">Illustrative; actual exposure depends on commodity, geography, and business model [Inference]</text>
</svg>

#### Typical High-Exposure Activities

| Activity | Why it is exposed | Typical tier |
| --- | --- | --- |
| Customs clearance and border processing | Frequent contact with officials; time pressure; "fees" that are hard to verify | Logistics, Tier 1 |
| Licenses, permits, and concessions | Discretionary approvals; high value | Tier 2–4, extraction and agriculture |
| Government inspections (labor, environmental, safety, food) | Inspectors can solicit payments to overlook violations | Tier 1–3 |
| Third-party certifications and audits | Auditors may be paid to overlook issues or to alter results | Tier 1–3 |
| Sales and market-access agents | Success-based compensation; government customers | Tier 1, Tier 0 |
| Procurement and supplier selection | Discretionary awards; kickback and conflict-of-interest risk | Tier 0 |
| Charitable donations, sponsorships, and community payments | Can mask improper advantages to officials | Any tier |
| Public tenders | Collusion and bribery in awards | Tier 0–1 |

### Legal and Standards Landscape

#### Global Instruments

| Instrument | Role |
| --- | --- |
| UN Convention against Corruption (UNCAC, 2003) | The near-universal global treaty covering criminalization, prevention, international cooperation, and asset recovery |
| OECD Anti-Bribery Convention (1997) | Requires parties to criminalize bribery of foreign public officials in international business |
| OECD Guidelines for Multinational Enterprises (combating bribery chapter) | Expectations for responsible business conduct, including third-party risk |
| ISO 37001 (anti-bribery management systems) | Certifiable standard for an anti-bribery management system |
| ISO 37301 (compliance management systems) | Certifiable standard for a broader compliance management system |
| ISO 37002 (whistleblowing management systems) | Guidance for reporting and investigation systems |

#### National and Regional Regimes

| Regime | Core features |
| --- | --- |
| **US Foreign Corrupt Practices Act (FCPA, 1977)** | Anti-bribery provisions for bribes to foreign officials. Accounting provisions (books and records, internal controls) for issuers. Liability can arise through third parties when a company knows of, or consciously disregards, a high probability of improper payments |
| **UK Bribery Act 2010** | Covers bribery of officials and private persons, receiving bribes, and bribery of foreign officials. Section 7 makes a commercial organization liable for failing to prevent bribery by an associated person, with a defense of having adequate procedures. It has no facilitation-payment exception |
| **UK failure to prevent fraud (Economic Crime and Corporate Transparency Act 2023)** | In effect from 1 September 2025 for large organizations. Liability for fraud by associated persons unless reasonable prevention procedures were in place. Verify current thresholds |
| **France Sapin II (2016)** | Requires large French companies to maintain an anti-corruption compliance program with defined pillars, including third-party due diligence. Overseen by the French Anticorruption Agency |
| **Brazil Clean Company Act (2013)** | Strict civil and administrative liability for companies; compliance programs are a mitigating factor |
| **EU Anti-Corruption Directive (EU) 2026/1021** | New harmonized criminal-law framework (see below) |

#### EU Anti-Corruption Directive

The EU adopted Directive (EU) 2026/1021 on combatting corruption on 29 April 2026, creating a uniform anti-corruption criminal law framework with a broad corporate liability standard, turnover-based corporate fines, and formal recognition of effective compliance programs as a mitigating factor. Member states have until 1 June 2028 to transpose it into national law. Sources differ by a day on the exact entry-into-force date, so confirm it in the Official Journal. [mondaq](https://www.mondaq.com/corporate-governance/1853964/new-eu-anti-corruption-directive-what-private-companies-need-to-know)[mondaq](https://www.mondaq.com/corporate-governance/1853964/new-eu-anti-corruption-directive-what-private-companies-need-to-know)

Other reported features:

- Criminal liability attaches to a legal person where an offense is committed for its benefit by a person in a leading position, and the directive adds a standalone offense of trading in influence. [mondaq](https://www.mondaq.com/uk/white-collar-crime-anti-corruption-fraud/1803784/the-eu-anti-corruption-directive-raises-compliance-standard-for-businesses)
- The directive requires all member states to recognize corporate liability and adopt a "failure to prevent" model. [kslaw](https://www.kslaw.com/insights/articles/eu-adopts-anti-corruption-directive-takeaways-for-u-s-and-global-companies-overview)
- Member states must create dedicated anti-corruption bodies, publish national strategies, and adopt sectoral risk assessments. [jdsupra](https://www.jdsupra.com/legalnews/white-collar-crime-and-the-eu-8902445/)
- Denmark is not bound by the directive. [eucrim](https://eucrim.eu/news/directive-on-combatting-corruption-adopted-and-published/pdf/)
- Observers have disagreed about its ambition. Transparency International criticized the directive for lacking ambition and enforceability after some member states diluted key provisions. [esgpost](https://esgpost.com/global-corruption-perceptions-index-average-falls-to-42/)

**Architectural implication:** Companies with EU operations or EU-based group entities should expect compliance programs, third-party controls, and investigation processes to become part of how they demonstrate "preventive measures" in EU proceedings. Treat this as an expectation to evidence, not just a policy to publish.

#### US FCPA Enforcement Posture

The legal framework and the enforcement posture are separate. On 10 February 2025 an executive order paused FCPA enforcement pending new guidelines, and on 9 June 2025 the Department of Justice released those guidelines, which direct prosecutors toward priorities set out in the order while stating that FCPA enforcement continues. The priorities include cases connected to cartels and transnational criminal organizations and to American interests and national security. On 10 March 2026 the DOJ announced a department-wide corporate enforcement policy for criminal matters, which applies to FCPA cases. In March 2026 the DOJ declined to prosecute a French medical device manufacturer after voluntary self-disclosure, and in July 2026 it announced a corporate FCPA resolution with an agricultural supply chain company. [DOJ Releases New FCPA Enforcement Guidelines +3](https://www.lit-wc.aoshearman.com/DOJ-Releases-New-FCPA-Enforcement-Guidelines)

Commentators describe FCPA enforcement as having tapered but still existing. They also note that international authorities are increasingly assertive and filling perceived gaps. One example is the International Anti-Corruption Taskforce founded by prosecutors from the United Kingdom, France, and Switzerland. The practical conclusion is that a multinational should not assume lower enforcement risk, because exposure is shaped by multiple jurisdictions, by the statute of limitations, and by future policy changes. [Inference] [2026 Mid-Year Update On DOJ Corporate And White Collar Enforcement +2](https://www.mondaq.com/unitedstates/crime/1820958/2026-mid-year-update-on-doj-corporate-and-white-collar-enforcement)

#### Facilitation Payments Across Regimes

| Regime | Treatment |
| --- | --- |
| FCPA | Narrow exception for routine governmental action. It does not cover decisions to award or continue business |
| UK Bribery Act | No exception; facilitation payments can be offenses |
| Most corporate policies | Prohibit facilitation payments outright, except where there is an imminent threat to health, safety, or liberty, which must be reported promptly |

#### Corruption Risk at Country Level

The Corruption Perceptions Index (CPI) from Transparency International ranks countries on a 0 (highly corrupt) to 100 (very clean) scale. It measures perceived public-sector corruption. In the 2025 edition, the global average was 42, the lowest in over a decade, and 122 of the 182 countries and territories surveyed scored below 50. The index measures perceptions rather than reported incidents, so recent developments may not yet be reflected. Use CPI as one input to country risk, not as evidence about a specific supplier. [Corruption Perception Index 2025 | 16 Feb 2026 +2](https://www.drishtiias.com/daily-updates/daily-news-analysis/corruption-perception-index-2025/print_manually)

### Ethics Program Architecture

A defensible program is designed, resourced, applied in good faith, and effective in practice. The US Department of Justice's guidance on evaluating corporate compliance programs asks whether a program is well designed, whether it is adequately resourced and empowered, and whether it works in practice. The UK Bribery Act guidance lists six principles for adequate procedures: proportionate procedures, top-level commitment, risk assessment, due diligence, communication and training, and monitoring and review.

| Pillar | Key elements |
| --- | --- |
| **Governance and tone from the top** | Board oversight; named executive sponsor; independent chief compliance officer with direct board access; visible leadership behavior |
| **Risk assessment** | Periodic assessment by country, sector, business model, third-party type, and government interaction; documented and refreshed |
| **Policies and code of conduct** | Anti-bribery, gifts and hospitality, conflicts of interest, political and charitable contributions, facilitation payments, third-party management, anti-retaliation |
| **Third-party management** | Risk-based due diligence, contracts, onboarding, monitoring, and offboarding |
| **Financial controls** | Accurate books and records; approval limits; segregation of duties; payment controls |
| **Training and communication** | Role-based training; supplier communication; practical scenarios |
| **Speak-up and investigations** | Confidential reporting; non-retaliation; independent investigation; consistent discipline |
| **Monitoring, auditing, and improvement** | Testing of controls; data analytics; lessons learned; periodic program review |
| **Incentives and consequences** | Performance targets that do not reward misconduct; compensation clawbacks where appropriate; consistent discipline |

#### Three Lines Model

| Line | Role |
| --- | --- |
| First line (business and procurement) | Owns the risk and operates the controls |
| Second line (compliance, legal, risk) | Sets policy, advises, monitors, and challenges |
| Third line (internal audit) | Provides independent assurance |

### Third-Party Risk Management

Third parties are the main channel through which supply chain corruption occurs, so third-party controls carry most of the program's weight.

```mermaid
flowchart LR
    A["Identify need and<br/>business rationale"] --> B["Risk-tier the<br/>third party"]
    B --> C{"Risk tier"}
    C -- "Low" --> D["Basic screening<br/>and attestation"]
    C -- "Medium" --> E["Standard due diligence<br/>questionnaire, screening"]
    C -- "High" --> F["Enhanced due diligence<br/>ownership, references, interviews"]
    D --> G["Contract with<br/>anti-corruption terms"]
    E --> G
    F --> H{"Red flags<br/>resolved?"}
    H -- "No" --> I["Reject or<br/>restructure"]
    H -- "Yes" --> G
    G --> J["Onboard and train"]
    J --> K["Monitor payments,<br/>re-screen, audit"]
    K --> L{"Trigger or<br/>periodic review"}
    L -- "Issue found" --> M["Investigate, remediate,<br/>consider exit"]
    L -- "No issue" --> K
```

#### Due Diligence Depth

| Level | Typical activities |
| --- | --- |
| Basic | Registration check, sanctions and adverse-media screening, signed code attestation |
| Standard | Questionnaire; ownership disclosure; reference checks; PEP (politically exposed person) screening; review of compensation and scope |
| Enhanced | Beneficial ownership verification; independent investigation; interviews; review of government relationships; on-site visit; senior approval; pre-agreed monitoring |

#### Common Third-Party Red Flags

The US government's FCPA Resource Guide and similar guidance describe red flags that include:

- commissions or fees that are unusually high for the service
- vaguely described services such as "consulting" or "miscellaneous fees"
- a third party closely associated with, or related to, a government official
- a third party introduced or required at the express request of an official
- a shell company or offshore entity with no clear business purpose
- requests for payment in cash, to offshore accounts, or to accounts in a different country from the work
- unusually large discounts to distributors with no commercial rationale
- reluctance to disclose ownership, certify compliance, or accept audit rights
- lack of qualifications or resources for the work
- prior allegations or a poor reputation for integrity

#### Contract Terms

Typical anti-corruption terms for higher-risk third parties:

- compliance with applicable anti-corruption laws and the buyer's code
- no direct or indirect improper payments
- accurate books and records, and audit rights
- prior approval and flow-down for sub-agents and subcontractors
- disclosure of government and PEP relationships and ownership changes
- training and periodic certification
- obligation to report requests for improper payments
- payment only against documented services, to named accounts in the contracting entity's country
- termination and payment-withholding rights for breach

> Supplier shall not, directly or indirectly, offer, promise, give, request, or accept any improper payment or advantage to or from any person, including any public official, to obtain or retain business or any improper benefit. Supplier shall maintain accurate records of all payments made in connection with this Agreement, permit Buyer to audit those records on reasonable notice, engage no sub-agent or subcontractor to deal with public officials without Buyer's prior written approval, and promptly notify Buyer of any request for an improper payment. Buyer may suspend payment and terminate this Agreement immediately upon reasonable evidence of breach.

This clause is illustrative only and is not legal advice.

#### Risk Scoring Model

Third-party risk scoring prioritizes diligence and monitoring effort. The model below is **illustrative**, not a standardized formula, and should be calibrated with local expertise.

Country risk $C$ is derived from the CPI score:

$$C = 1 + 4\left(1 - \frac{\text{CPI}}{100}\right)$$

Interaction risk $G$ is 1, 3, or 5 for no, indirect, or direct interaction with officials. Compensation risk $F$ is 4 for success-based or opaque fees and 1 otherwise. Ownership risk $O$ is 4 if ownership is opaque and 1 otherwise. Value risk $V$ is 1, 3, or 5 by spend band. Inherent risk is a weighted sum:

$$R_{inh} = 0.30\,C + 0.30\,G + 0.15\,F + 0.15\,O + 0.10\,V$$

With control effectiveness $E$ between 0 and 1, residual risk is:

$$R_{res} = R_{inh}\,(1 - E)$$

Inherent risk sets the **due diligence depth**, because diligence is what reveals hidden risk. Residual risk sets **monitoring priority**.

```python
from dataclasses import dataclass

@dataclass
class ThirdParty:
    name: str
    tier: int
    cpi: int              # country CPI score, 0-100
    gov_touch: int        # 0 none, 1 indirect, 2 direct official interaction
    success_fee: bool
    ownership_opaque: bool
    annual_spend_k: int   # annual spend in thousands of EUR
    controls: float       # E: 0-1 control effectiveness

def score(tp: ThirdParty):
    country = 1 + 4 * (1 - tp.cpi / 100)
    interaction = 1 + 2 * tp.gov_touch              # 1, 3, or 5
    comp = 4 if tp.success_fee else 1
    owner = 4 if tp.ownership_opaque else 1
    value = 1 if tp.annual_spend_k < 100 else 3 if tp.annual_spend_k < 1000 else 5
    inherent = (0.30 * country + 0.30 * interaction +
                0.15 * comp + 0.15 * owner + 0.10 * value)
    residual = inherent * (1 - tp.controls)
    return inherent, residual

def dd_level(inherent: float) -> str:
    if inherent >= 4.0: return "ENHANCED"
    if inherent >= 2.5: return "STANDARD"
    return "BASIC"

def monitor_band(residual: float) -> str:
    if residual >= 3.0: return "HIGH"
    if residual >= 2.0: return "MEDIUM"
    return "LOW"

parties = [
    ThirdParty("Customs broker",        1, 28, 2, False, False,  450, 0.60),
    ThirdParty("Regional sales agent",  1, 20, 2, True,  True,  1200, 0.30),
    ThirdParty("Packaging supplier",    1, 70, 0, False, False,   80, 0.50),
    ThirdParty("Port logistics sub",    2, 35, 1, False, True,   600, 0.20),
]

for tp in parties:
    inh, res = score(tp)
    print(f"{tp.name:<22} T{tp.tier}  inh={inh:.2f}  res={res:.2f}  "
          f"DD={dd_level(inh):<9}  residual={monitor_band(res)}")
```

**Output:**

```text
Customs broker         T1  inh=3.26  res=1.31  DD=STANDARD   residual=LOW
Regional sales agent   T1  inh=4.46  res=3.12  DD=ENHANCED   residual=HIGH
Packaging supplier     T1  inh=1.36  res=0.68  DD=BASIC      residual=LOW
Port logistics sub     T2  inh=3.03  res=2.42  DD=STANDARD   residual=MEDIUM
```

Exact spacing and last-digit rounding may vary with the Python version and floating-point behavior.

**Interpretation:**

- The sales agent combines a low-CPI country, direct official contact, a success fee, and opaque ownership. It requires enhanced diligence and high-priority monitoring.
- The customs broker has high inherent exposure because of official contact, but strong controls bring residual risk down. Keep the controls in place, because removing them would raise residual risk.
- The Tier 2 port logistics subcontractor has moderate scores, but the buyer has little visibility into it. Add flow-down clauses and payment transparency requirements through the Tier 1 relationship.
- Scores prioritize effort and are not probabilities of misconduct. Overrides by compliance judgment are expected.

### Buyer-Side Integrity: Procurement and Sourcing

Corruption also occurs inside the buyer. Controls should address the buyer's own people:

| Control | Purpose |
| --- | --- |
| Competitive bidding for material spend, with documented criteria and scoring | Reduces favoritism and kickback opportunities |
| Segregation of duties between requisition, supplier selection, contract approval, receipt, and payment | Prevents one person from controlling the whole cycle |
| Conflict-of-interest declarations, refreshed periodically and on triggering events | Surfaces undisclosed relationships with suppliers |
| Gifts and hospitality policy with thresholds, pre-approval, and a register | Keeps courtesies modest and transparent |
| Blackout rules during active tenders | Prevents influence during decision periods |
| Supplier master data controls (vendor onboarding, bank detail change verification) | Prevents fake vendors and payment redirection fraud |
| Job rotation and mandatory leave in sensitive roles | Exposes concealed arrangements |
| Rules on supplier-paid travel and entertainment | Limits undue influence |
| Supplier-side channels to report solicitation by buyer staff | Lets suppliers report pressure without fear of losing business |

**Principle of reciprocity.** A buyer that demands compliance from suppliers while its own staff solicit favors undermines the whole program. Suppliers should be told clearly that buyer employees may not request gifts, payments, or personal benefits, and how to report such requests.

### Financial Controls and Data Analytics

Anti-bribery compliance depends on accurate accounting. Typical controls include:

- documented approval limits and dual authorization for higher-risk payments
- required supporting documents (contract, deliverables, invoice) before payment
- restrictions on cash payments and on payments to third-country or unrelated accounts
- special review of payments with government touchpoints, including customs, permits, and "facilitation" categories
- reconciliation of agent commissions to documented services
- periodic testing by internal audit

Data analytics can screen payment populations for anomalies. The following example applies simple, transparent rules to payment records.

```python
from collections import Counter

LIMIT = 10_000                      # approval threshold
VAGUE = {"consulting", "misc fees", "services"}

payments = [
    {"id": "P1", "vendor": "V-Alpha", "amount": 9_800,  "vendor_country": "KE", "bank_country": "KE", "desc": "clearance services"},
    {"id": "P2", "vendor": "V-Beta",  "amount": 25_000, "vendor_country": "VN", "bank_country": "SG", "desc": "consulting"},
    {"id": "P3", "vendor": "V-Gamma", "amount": 1_250,  "vendor_country": "TR", "bank_country": "TR", "desc": "pallet supply"},
    {"id": "P4", "vendor": "V-Alpha", "amount": 9_900,  "vendor_country": "KE", "bank_country": "KE", "desc": "clearance services"},
    {"id": "P5", "vendor": "V-Delta", "amount": 5_000,  "vendor_country": "IN", "bank_country": "AE", "desc": "misc fees"},
    {"id": "P6", "vendor": "V-Beta",  "amount": 25_000, "vendor_country": "VN", "bank_country": "SG", "desc": "consulting"},
]

def near_limit(p):
    return 0.95 * LIMIT <= p["amount"] < LIMIT

near_by_vendor = Counter(p["vendor"] for p in payments if near_limit(p))
seen = set()
results = []

for p in payments:
    flags = []
    if near_limit(p):
        flags.append("NEAR_LIMIT")
        if near_by_vendor[p["vendor"]] >= 2:
            flags.append("SPLIT_PATTERN")
    if p["vendor_country"] != p["bank_country"]:
        flags.append("BANK_MISMATCH")
    if p["desc"] in VAGUE:
        flags.append("VAGUE_DESC")
    if p["amount"] >= 5_000 and p["amount"] % 1_000 == 0:
        flags.append("ROUND_AMOUNT")
    key = (p["vendor"], p["amount"])
    if key in seen:
        flags.append("DUPLICATE")
    seen.add(key)
    if flags:
        results.append((p["id"], flags))

results.sort(key=lambda r: (-len(r[1]), r[0]))
for pid, flags in results:
    print(f"{pid} score={len(flags)} {', '.join(flags)}")
```

**Output:**

```text
P6 score=4 BANK_MISMATCH, VAGUE_DESC, ROUND_AMOUNT, DUPLICATE
P2 score=3 BANK_MISMATCH, VAGUE_DESC, ROUND_AMOUNT
P5 score=3 BANK_MISMATCH, VAGUE_DESC, ROUND_AMOUNT
P1 score=2 NEAR_LIMIT, SPLIT_PATTERN
P4 score=2 NEAR_LIMIT, SPLIT_PATTERN
```

**Cautions:**

- Flags are screening heuristics, not evidence of wrongdoing. Many flagged payments have legitimate explanations, so each flag leads to review, not conclusion.
- Rules need local calibration. Thresholds, legitimate offshore banking, and common descriptions differ by business.
- Other analytics, such as Benford's-law digit analysis, vendor–employee data matching, and network analysis of payee relationships, can supplement rules. Their false-positive rates depend on data quality and should be validated before use. [Inference]

### Speak-Up, Investigation, and Response

Reporting channels are among the most effective detection mechanisms, but only if people trust them. Principles include:

- multiple confidential or anonymous channels, available in local languages and open to employees, suppliers, workers, and communities
- strict non-retaliation, enforced in practice
- timely acknowledgment, independent triage, and feedback to the reporter where possible
- investigators independent of the people involved
- consistent discipline regardless of seniority or commercial importance

In the EU, the Whistleblower Protection Directive (2019/1937) requires protected internal and external reporting channels in covered organizations. ISO 37002 provides guidance on designing a whistleblowing management system. Specific legal duties and incentives vary by jurisdiction.

```mermaid
flowchart TD
    A["Report received<br/>hotline, manager, supplier, auditor"] --> B["Log and acknowledge<br/>within defined timeframe"]
    B --> C{"Triage:<br/>credible and in scope?"}
    C -- "No" --> D["Document rationale<br/>and inform reporter where possible"]
    C -- "Yes" --> E["Assign independent investigator<br/>and preserve evidence"]
    E --> F{"Conflict of interest<br/>or senior involvement?"}
    F -- "Yes" --> G["Escalate to audit committee<br/>or external counsel"]
    F -- "No" --> H["Investigate under privilege<br/>where applicable"]
    G --> H
    H --> I{"Substantiated?"}
    I -- "No" --> J["Close and record<br/>protect reporter from retaliation"]
    I -- "Yes" --> K["Remediate: discipline, contract action,<br/>control fixes"]
    K --> L{"Legal duty or benefit<br/>to self-report?"}
    L -- "Yes" --> M["Consult counsel and<br/>consider voluntary disclosure"]
    L -- "No" --> N["Document decision"]
    M --> O["Lessons learned and<br/>program update"]
    N --> O
```

**Voluntary disclosure.** Enforcement policies in several jurisdictions credit self-reporting, cooperation, and remediation. US commentary on the March 2026 policy describes it as offering substantial benefits for voluntary disclosure. Whether and when to disclose is a legal decision that requires qualified counsel in each affected jurisdiction. [mondaq](https://www.mondaq.com/unitedstates/contracts-and-commercial-law/1849596/the-state-of-fcpa-enforcement-fewer-cases-but-risk-remains)

### Training, Communication, and Collective Action

#### Training and Supplier Capacity Building

| Audience | Focus |
| --- | --- |
| Board and executives | Oversight duties, tone from the top, escalation |
| Procurement, sales, and logistics staff | Red flags, gifts and hospitality, third-party scenarios, how to refuse and report |
| Finance | Payment controls, books and records, analytics follow-up |
| Third parties and suppliers | Code expectations, prohibited conduct, reporting channels, practical scenarios in local language |
| Tier 2+ suppliers (reached via Tier 1 or collective programs) | Basic standards and reporting, delivered with local partners |

Training should use realistic scenarios, such as how to respond to a border official's request for a "fee," and should be tested for effectiveness, not just completion.

#### Collective Action

Companies often cannot change local practices alone. Collective initiatives reduce the competitive disadvantage of refusing to pay:

- **Industry initiatives**, such as the Maritime Anti-Corruption Network, which brings shipping and port stakeholders together to reduce facilitation payments.
- **Integrity pacts** in public procurement, in which bidders and the authority commit to transparency and independent monitoring.
- **Transparency initiatives**, such as the Extractive Industries Transparency Initiative for revenue disclosure in extractive sectors.
- **Multi-stakeholder engagement** with customs authorities, chambers of commerce, and civil society to simplify procedures and reduce discretionary payments.

### Link to Human Rights Due Diligence

**Human rights due diligence** is the risk-based process of identifying, preventing, mitigating, and remedying adverse human rights impacts across the value chain. It overlaps with anticorruption controls in several ways:

- Bribing inspectors, auditors, or certifiers can conceal child labor, forced labor, or unsafe conditions.
- Corruption in recruitment, permits, and land allocation can enable exploitation.
- Shared tools serve both programs: third-party mapping, risk scoring, contract flow-down, grievance mechanisms, and supplier capacity building.
- A single integrated risk assessment avoids duplicate supplier questionnaires and inconsistent findings.

Integrated governance, with one third-party risk platform and coordinated escalation, reduces cost and closes gaps. Keep legal differences in view, because the legal triggers, liability standards, and regulators differ between the two domains.

### Metrics and KPIs

| Metric | Formula or definition | Notes |
| --- | --- | --- |
| Third-party diligence coverage | $\dfrac{\text{high- and medium-risk third parties with completed due diligence}}{\text{total high- and medium-risk third parties}}$ | Track by tier and by risk rating |
| Tier visibility ratio | $V_t = \dfrac{\text{spend or volume traced to named entities at tier } t}{\text{total spend or volume at tier } t}$ | Low visibility means unobserved, not low, risk |
| Red-flag resolution time | Mean days from flag raised to documented resolution | Measures responsiveness |
| Payment exception rate | $\dfrac{\text{payments flagged and confirmed as exceptions}}{\text{payments screened}}$ | A rising rate may reflect better detection |
| Speak-up volume | Reports per 1,000 employees | A very low rate can indicate low trust, not low risk |
| Substantiation rate | $\dfrac{\text{substantiated reports}}{\text{investigated reports}}$ | Read with volume and report quality |
| Retaliation indicators | Survey results and case outcomes for reporters | Core trust indicator |
| Training effectiveness | Assessment scores, scenario results, post-training behavior indicators | Completion rates alone are insufficient |
| Consistent discipline | Share of substantiated cases with documented, proportionate consequences, including for senior staff | Credibility measure |
| Contract coverage | Share of in-scope third parties with current anti-corruption terms | Measures contractual reach |
| Remediation closure | $\dfrac{\text{control gaps closed and verified}}{\text{gaps identified}}$ | Measures follow-through |

### Worked Example: Food Ingredient Importer

**Scenario.** A European food company (Tier 0) imports a spice blend. Its Tier 1 packer buys from a Tier 2 aggregator, which buys from Tier 3 smallholder collectors. The company uses a customs broker at the origin port and a regional sales agent for market access in a country with a low CPI score.

**Step 1: Map touchpoints.** The company identifies official interactions: export licenses and phytosanitary certificates (Tier 2), port clearance (logistics), and government tenders (agent).

**Step 2: Score.** Using the model above, the sales agent is rated enhanced diligence and high residual risk. The Tier 2 port logistics subcontractor is rated standard diligence and medium residual risk.

**Step 3: Enhanced due diligence on the agent.** The company verifies beneficial ownership, screens for PEP links, interviews references, and checks the agent's government relationships. It finds that a director is a relative of a procurement official in the target market. This is a red flag that the company must resolve, and if it cannot, it should restructure or reject the relationship.

**Step 4: Contract and payment controls.** The company converts the success-fee arrangement to a fixed fee tied to documented services, adds audit rights and sub-agent approval clauses, and requires payment only to an account in the agent's own name in the contracting country.

**Step 5: Customs broker monitoring.** Analytics flag recurring unexplained "special handling" disbursements. The company requires itemized receipts for each government fee and a formal fee schedule, and asks the broker to attest that no facilitation payments are made.

**Step 6: Flow-down to deeper tiers.** The company adds anti-corruption and reporting expectations to the Tier 1 contract and requires disclosure of the Tier 2 aggregator and any agents it uses. It joins a regional industry initiative with customs authorities to reduce discretionary fees.

**Step 7: Respond to a report.** A supplier reports that a company purchasing manager asked for a personal favor. The case is triaged, an independent investigator is assigned, and the reporter is protected. If it is substantiated, the company disciplines the employee, reviews related awards, and decides with counsel whether any disclosure is warranted.

### Common Pitfalls

- Treating anti-corruption as a Tier 1 questionnaire exercise while intermediaries and deeper tiers go unmapped.
- Using country scores like the CPI as proof about a supplier, or ignoring a low-risk country's agent because of its location.
- Approving agents with success-based or vaguely defined compensation without justification.
- Tolerating "small" facilitation payments without a clear policy, recording, and escalation rule.
- Focusing on supplier behavior while ignoring buyer-side conflicts of interest and kickbacks.
- Writing strong policies but rewarding employees for hitting targets at any cost.
- Letting due diligence become a one-time onboarding step with no monitoring.
- Depending on audits and certifications without testing whether they could themselves be compromised.
- Poor investigation independence, inconsistent discipline, or retaliation against reporters.
- Assuming that a reduction in one jurisdiction's enforcement removes exposure elsewhere.
- Relying on outdated legal thresholds and effective dates.

**Key Points**

- Corruption risk in tiered supply chains arises mainly through third parties and official touchpoints such as customs, permits, inspections, and certifications, with additional risk inside the buyer's own procurement function.
- Legal exposure spans multiple regimes. The EU's Directive (EU) 2026/1021 introduces a broad corporate liability standard, turnover-based fines, and recognition of effective compliance programs as mitigating, with transposition due by June 2028. US FCPA enforcement continues under guidelines issued in June 2025 with redirected priorities. [mondaq](https://www.mondaq.com/corporate-governance/1853964/new-eu-anti-corruption-directive-what-private-companies-need-to-know)[aoshearman](https://www.lit-wc.aoshearman.com/DOJ-Releases-New-FCPA-Enforcement-Guidelines)
- A risk-based program combines governance, risk assessment, third-party due diligence, contract terms, financial controls, training, speak-up channels, and continuous monitoring.
- Inherent risk should determine diligence depth, and residual risk should determine monitoring priority.
- Analytics and payment controls turn policies into detectable behavior, but flags are leads for review, not proof.
- Strong, trusted speak-up channels and consistent discipline are essential to credibility.
- Collective action and integration with human rights due diligence extend reach into deeper tiers.
- The 2025 Corruption Perceptions Index recorded a global average of 42, the lowest in over a decade, so baseline country risk remains high across many sourcing regions. [cp24](https://www.cp24.com/news/world/2026/02/10/survey-says-democracies-anti-corruption-efforts-are-slipping-and-raises-concern-about-the-us/)

**Conclusion**

Ethics and anticorruption controls in tiered supply chains work only when they extend beyond the buyer's own walls and beyond Tier 1. The core architecture is a documented risk assessment, risk-tiered third-party due diligence, contracts and payment controls that make improper payments hard to hide, buyer-side procurement integrity, analytics and audits that test the controls, trusted reporting and independent investigation, and collective action where local practices cannot be changed alone. As the EU adopts harmonized corporate liability and enforcement priorities shift elsewhere, companies should be able to show that their programs are designed, resourced, and effective in practice across every jurisdiction in which they operate.

**Related Topics**

- Third-party due diligence and beneficial ownership verification
- Customs, trade compliance, and border-clearance integrity
- Gifts, hospitality, and conflict-of-interest policy design
- Procurement integrity, tender design, and anti-collusion controls
- Whistleblower protection regimes and reporting-channel design
- Sanctions, export controls, and anti-money-laundering in supplier networks
- Forced labor and modern slavery due diligence
- Audit integrity, certification fraud, and assurance quality
- Corporate liability, "adequate procedures," and defense strategies
- Collective action initiatives and integrity pacts
- Anti-corruption analytics and continuous controls monitoring
- Supplier capacity building and responsible purchasing practices
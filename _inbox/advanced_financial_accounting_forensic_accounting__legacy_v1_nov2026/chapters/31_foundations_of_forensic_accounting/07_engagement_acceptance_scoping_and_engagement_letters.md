## Engagement Acceptance, Scoping, and Engagement Letters


### Overview

Engagement acceptance, scoping, and the engagement letter form the contractual and risk-management foundation of every forensic accounting assignment. Decisions made before any evidence is reviewed determine who the client is, what the practitioner is and is not asked to do, which privileges apply, how fees are earned, and whether the resulting work product will withstand challenge by a court, regulator, or opposing expert.

Forensic engagements differ from routine accounting engagements in several respects:

- The work is often adversarial, and the output may be tested through cross-examination, *Daubert*-type admissibility challenges, or regulatory scrutiny.
- The scope frequently evolves as facts emerge, so scope-change mechanisms matter more than in recurring engagements.
- Privilege, work-product protection, and confidentiality depend on how the engagement is structured at the outset.
- The practitioner's role (consulting expert, testifying expert, investigator, fact witness, neutral) changes duties and risks.
- Reputational and legal exposure is high, including claims of negligence, breach of confidentiality, and professional discipline.

**Key Points**

- Acceptance is a risk decision, and declining is a legitimate and sometimes necessary outcome.
- Scope defines both the deliverable and the practitioner's liability boundary.
- The engagement letter is the primary evidence of what the parties agreed, and it is frequently produced in discovery.
- Standards and legal requirements are version- and jurisdiction-dependent. Verify against current authoritative sources.

### End-to-End Engagement Lifecycle

```mermaid
flowchart TD
    A["Initial inquiry and intake"] --> B["Preliminary conflict and independence screen"]
    B --> C{"Clear to continue?"}
    C -- "No" --> X["Decline and document"]
    C -- "Yes" --> D["Preliminary understanding of matter, parties, and objectives"]
    D --> E["Client and engagement risk assessment"]
    E --> F{"Acceptable risk and competence available?"}
    F -- "No" --> X
    F -- "Yes" --> G["Define role, scope, assumptions, and deliverables"]
    G --> H["Staffing, budget, and fee proposal"]
    H --> I["Draft engagement letter"]
    I --> J["Internal approval (partner and risk review)"]
    J --> K["Client or counsel review and signature"]
    K --> L["Kickoff, evidence preservation, and work begins"]
    L --> M{"Scope change or new information?"}
    M -- "Yes" --> N["Change order or amended letter"]
    N --> L
    M -- "No" --> O["Deliverables, reporting, closeout"]
    O --> P["Archive file, return or destroy data per terms"]
```

### Engagement Acceptance

#### Information to Gather at Intake

| Category | Items to establish |
| --- | --- |
| **Parties and relationships** | Legal names of all parties, affiliates, ultimate owners, counsel, key individuals, and adverse parties (for conflict screening) |
| **Nature of matter** | Litigation, arbitration, regulatory inquiry, internal investigation, insurance claim, criminal defense, divorce, bankruptcy, or advisory |
| **Objectives** | What the client wants to know or prove, and the decision the work will support |
| **Timeline** | Court deadlines, regulatory response dates, board meetings, limitation periods, trial or hearing dates |
| **Venue and governing law** | Jurisdiction, applicable evidentiary rules, and local licensing or practice restrictions |
| **Information sources** | Availability of books and records, electronic data, key witnesses, third-party records |
| **Status of the matter** | Stage of proceedings, prior experts, prior investigative work, and any existing opinions |
| **Retaining party** | Whether counsel or the client directly engages the practitioner (affects privilege) |

#### Client and Engagement Risk Assessment

Acceptance should follow a documented risk assessment. Typical factors are shown below.

| Risk factor | Higher-risk indicators | Typical response |
| --- | --- | --- |
| **Client integrity** | Prior fraud allegations, evasive answers, history of disputes with advisors, unwillingness to provide documents | Enhanced due diligence, decline, or tighter terms |
| **Management involvement** | Senior management is a suspected wrongdoer but controls the engagement | Report to a board committee, audit committee, or independent counsel, not to the implicated individuals |
| **Pressure on conclusions** | Client expects a predetermined result or links fees to outcome | Decline or restructure; confirm objectivity in writing |
| **Competence and capacity** | Required industry, technology, or jurisdictional skills are unavailable | Add specialists, subcontract with approval, or decline |
| **Timeline feasibility** | Deadlines incompatible with data volume or quality of work required | Negotiate phasing or decline |
| **Data access** | Limited or conditional access to records | Define limitations and assumptions explicitly in the letter |
| **Payment risk** | Client is financially distressed, or fees depend on a third party | Retainer, advance payment, or payment through counsel |
| **Legal and regulatory exposure** | Possible sanctions, anti-bribery, anti-money-laundering, or data-transfer concerns | Legal review and appropriate safeguards |
| **Reputation** | Association with the matter could damage the firm | Senior risk-committee review |
| **Conflicts and independence** | Relationships with parties, counsel, or witnesses | Apply the threats-and-safeguards framework; obtain consents or decline |

#### Acceptance Decision Matrix

A simple, documented scoring approach can structure the decision. This is a practitioner heuristic and not a standard, so it supports and does not replace professional judgment.

$$R_{total}=\sum_{i=1}^{n} w_i\,s_i$$

where $s_i$ is the score (1 to 5) for risk factor $i$ and $w_i$ is its weight, with $\sum w_i = 1$.

**Example**

| Factor | Weight $w_i$ | Score $s_i$ | Weighted |
| --- | --- | --- | --- |
| Client integrity | 0.25 | 2 | 0.50 |
| Pressure on conclusions | 0.20 | 4 | 0.80 |
| Competence and capacity | 0.15 | 1 | 0.15 |
| Data access | 0.15 | 3 | 0.45 |
| Payment risk | 0.10 | 2 | 0.20 |
| Legal and regulatory exposure | 0.15 | 3 | 0.45 |

$$R_{total}=0.50+0.80+0.15+0.45+0.20+0.45=2.55$$

[Inference] A firm might set bands such as below 2.0 (accept), 2.0 to 3.5 (accept with enhanced safeguards and partner approval), and above 3.5 (decline or escalate to the risk committee). The pressure-on-conclusions score of 4 would typically warrant a specific safeguard (for example, a written objectivity clause) even though the total falls in the middle band. Any single factor rated at the maximum may justify declining regardless of the weighted total.

#### Independence, Objectivity, and Conflict Checks

Before acceptance, the firm should complete a conflict screen against current and former clients, adverse parties, counsel, and key individuals, and evaluate any independence requirements that apply (for example, where the entity is an audit client of the firm). Where conflicts are identified, the firm should evaluate whether they can be eliminated, mitigated through safeguards such as information barriers, or waived with informed consent from affected parties, or whether the engagement must be declined. The result should be documented in the acceptance file.

#### Competence and Resources

Professional standards for forensic services require that practitioners have professional competence to complete the engagement, exercise due professional care, plan and supervise the work, and obtain sufficient relevant data to support conclusions (as reflected in AICPA SSFS No. 1 and comparable codes). At acceptance, document:

- Named team members and their qualifications and licenses.
- Any specialists required (digital forensics, valuation, industry experts, foreign-language reviewers).
- Capacity to meet deadlines without compromising quality.
- Local licensing or admission requirements for cross-border work.

#### Anti-Money-Laundering, Sanctions, and Know-Your-Client Considerations

[Inference] Many firms apply client-identification and sanctions screening to forensic engagements, particularly when the work involves cross-border parties or asset tracing. Requirements vary by jurisdiction and firm policy. Practitioners should consult applicable regulations, and in some jurisdictions accountants may have reporting obligations on suspicion of money laundering that interact with confidentiality duties. Legal counsel should be involved where those obligations may be triggered.

#### Reasons to Decline or Withdraw

- Unresolvable conflict of interest or independence impairment.
- Client demands a predetermined conclusion or restricts access in a way that makes a reliable opinion impossible.
- Fee arrangement dependent on outcome where such arrangements are prohibited or incompatible with the intended role.
- Lack of competence or capacity.
- Credible indication that the client seeks to use the work to further fraud, obstruct justice, or conceal evidence.
- Client refuses to sign terms addressing core protections (scope, confidentiality, limitation of liability, objectivity).

If declining, the firm should communicate promptly, avoid disclosing confidential information received during intake, return any documents received, and document the decision. A non-engagement letter is good practice, because it clarifies that no engagement exists and that no ongoing duties are owed beyond confidentiality of information already received.

### Role Definition and Engagement Structure

#### Common Roles

| Role | Description | Key implications |
| --- | --- | --- |
| **Consulting (non-testifying) expert** | Advises counsel on strategy, damages, or evidence | Work may be protected as attorney work product, and *Kovel* arrangements may extend privilege when the accountant is retained by counsel to assist in giving legal advice. Protection varies by jurisdiction. |
| **Testifying expert** | Provides opinion evidence in court or arbitration | Subject to disclosure rules (for example, FRCP 26(a)(2)(B) reports, compensation disclosure) and to *Daubert* and Rule 702 admissibility standards in U.S. federal courts. |
| **Investigator (internal or special committee)** | Fact-finding for a board, audit committee, or special committee | Independence of reporting line is critical. Findings may be shared with regulators, so privilege strategy must be deliberate. |
| **Fact witness** | Testifies to what was observed or done | Differs from expert; opinions are generally limited, and the practitioner is subject to subpoena. |
| **Neutral or court-appointed expert** | Appointed by the tribunal or by agreement of the parties | Duty runs to the tribunal or to both parties, with no advocacy role. |
| **Dispute-resolution accountant (expert determination)** | Decides a contractual accounting dispute (for example, a purchase-price adjustment) | Acts as an expert and not as an arbitrator in many contracts. Terms of the contract govern authority and finality. |
| **Compliance or remediation advisor** | Designs controls or monitors remediation after a finding | Possible self-review conflicts if the firm also investigated. |

#### Role Transition Risk

Role changes during a matter (for example, consulting expert becoming testifying expert) can expose previously protected communications and drafts to discovery. Best practice is to define the role at the outset, state in the letter that role changes require a formal amendment, and consider using separate individuals for consulting and testifying work. Rules on discoverability of drafts and communications with counsel differ among jurisdictions. U.S. federal rules provide protection for many draft reports and attorney-expert communications, subject to exceptions. Verify local rules.

#### Who Is the Client?

Clarify whether the client is:

- The company, its board, an audit committee, or a special committee.
- Outside counsel (preferred when privilege is important).
- An individual, an insurer, a regulator, or a trustee.

The engagement letter should name the client and state to whom the practitioner reports and from whom instructions are accepted. Where the company is the client and management is implicated, the letter should designate an independent contact.

### Scoping

#### Purpose of Scoping

Scoping translates the client's objective into a defined set of questions, procedures, data sources, time periods, deliverables, and limitations. A well-scoped engagement protects the client from cost overruns, protects the practitioner from claims that unstated tasks were promised, and supports the defensibility of conclusions.

#### Scoping Elements

| Element | Questions to answer |
| --- | --- |
| **Objectives and questions** | What specific questions will be answered? (for example, "Were funds misappropriated, and if so, how much and by whom?") |
| **Subject matter** | Which entities, accounts, transactions, or individuals are in scope? |
| **Time period** | Which periods are included, and why? |
| **Procedures** | Document review, interviews, forensic data analytics, tracing, reconstruction, valuation, damages modeling, site visits |
| **Data sources** | Accounting systems, bank records, email, third-party records, public records, and expected access conditions |
| **Deliverables** | Oral briefing, preliminary findings, written report, expert report, declarations, trial exhibits |
| **Standards and methodology** | AICPA SSFS, valuation standards, ACFE guidance, or specified analytical methods |
| **Assumptions** | Facts provided by the client or counsel that the practitioner will accept without verification |
| **Limitations and exclusions** | Items explicitly not covered (legal conclusions, audit assurance, guilt or innocence determinations, tax advice) |
| **Phasing** | Phase 1 diagnostic, Phase 2 deep dive, Phase 3 reporting, with decision points between phases |
| **Timetable** | Milestones aligned to legal and regulatory deadlines |
| **Communication protocol** | Who receives updates and in what form (oral versus written affects discoverability) |

#### Phased Scoping Approach

Phasing is useful because the full scope of a forensic matter is rarely known at acceptance.

| Phase | Typical activities | Output | Decision point |
| --- | --- | --- | --- |
| **Phase 1: Preliminary assessment** | Interviews with counsel, high-level data review, red-flag analysis, evidence preservation advice | Preliminary findings (often oral) and recommended Phase 2 plan | Proceed, narrow, or stop |
| **Phase 2: Detailed analysis** | Transaction testing, tracing, reconstruction, digital forensics, damages modeling | Working papers and draft findings | Confirm conclusions and reporting format |
| **Phase 3: Reporting and testimony support** | Written report, exhibits, rebuttal analysis, deposition and trial preparation | Final report and testimony | Close or extend |

#### Scope Boundaries and Legal Conclusions

Forensic accountants typically do not offer legal conclusions (for example, whether conduct constitutes fraud or breach in the legal sense), do not opine on credibility of witnesses, and do not provide assurance under audit standards unless separately engaged to do so. [Inference] Stating these boundaries in the scope section reduces the risk of scope creep into areas where the practitioner lacks competence or where the opinion would be inadmissible. Whether a particular opinion crosses into a legal conclusion is determined by the applicable court.

#### Estimating Effort and Budget

A common approach decomposes work into tasks, estimates hours by staff level, and adds contingency.

$$B=\sum_{j=1}^{m}\left(h_j\times r_j\right)\times(1+c)+E$$

where $h_j$ is the estimated hours for staff level $j$, $r_j$ is the hourly rate, $c$ is the contingency percentage, and $E$ is estimated expenses (data hosting, travel, specialists).

**Example**

| Staff level | Hours $h_j$ | Rate $r_j$ (USD) | Fees |
| --- | --- | --- | --- |
| Partner | 40 | 650 | $26,000 |
| Manager | 120 | 450 | $54,000 |
| Senior | 240 | 300 | $72,000 |
| Analyst | 300 | 200 | $60,000 |

Base fees total $212,000. With contingency $c=0.10$ and expenses $E=\$18,000$:

$$B=212{,}000\times(1+0.10)+18{,}000=233{,}200+18{,}000=\$251{,}200$$

[Inference] Contingency of 10 to 20 percent is a common planning assumption for matters with uncertain data quality. The appropriate figure depends on the firm's experience and the specific engagement. Estimates should be presented as non-binding unless the parties agree to a fixed or capped fee.

#### Scope-Change Control

```mermaid
flowchart LR
    A["New request or discovery"] --> B{"Within current scope?"}
    B -- "Yes" --> C["Proceed and record"]
    B -- "No" --> D["Assess impact: hours, cost, timeline, independence, competence"]
    D --> E["Prepare written change order"]
    E --> F{"Client approves in writing?"}
    F -- "Yes" --> G["Update scope, budget, and file"]
    F -- "No" --> H["Hold, narrow, or decline additional work"]
    G --> C
```

Changes affecting roles, fees, deliverables, or independence should be documented in a written amendment before the work proceeds.

### The Engagement Letter

#### Functions of the Engagement Letter

1. Establishes the contractual relationship and identifies the client.
2. Defines scope, role, deliverables, and limitations.
3. Allocates risk through liability, indemnification, and dispute-resolution clauses.
4. Documents fee terms and payment expectations.
5. Preserves privilege and confidentiality structures.
6. Confirms objectivity and the practitioner's right to reach independent conclusions.
7. Provides evidence of professional diligence if the engagement is later challenged.

#### Essential Clauses

| Clause | Content | Forensic-specific considerations |
| --- | --- | --- |
| **Parties and addressee** | Legal names, who retains whom, reporting line | If retained through counsel, state that the engagement is at counsel's direction to assist in rendering legal advice |
| **Purpose and background** | Brief description of the matter | Keep neutral. Letters may be discoverable. |
| **Role of the practitioner** | Consulting, testifying, investigator, neutral | State whether role changes require written amendment |
| **Scope of services** | Objectives, procedures, periods, deliverables | Cross-reference a scope schedule |
| **Exclusions and limitations** | What is not included | No legal conclusions, no audit or assurance, no guarantee of outcome |
| **Assumptions and reliance** | Information provided is relied upon without verification unless stated | Allocate responsibility for the accuracy and completeness of client information |
| **Client responsibilities** | Timely access, cooperation, preservation of evidence, designated contact | Legal hold and preservation duties rest with the client and counsel |
| **Objectivity and independence** | Confirmation that fees are not contingent on conclusions and that the practitioner will report findings objectively | Critical for credibility. Reserve the right to withdraw if pressured. |
| **Fees and expenses** | Rates, retainer, billing frequency, expense policy, fee basis | Avoid outcome-dependent fees where prohibited or inconsistent with the role. Address who pays when counsel retains the practitioner and the client funds. |
| **Fee for testimony and delays** | Rates for depositions, hearings, trial preparation, cancellations | Testimony time is often billed at a higher rate and with minimum charges |
| **Confidentiality** | Obligations on both sides | Include permitted disclosures (court orders, regulators, professional-body inspections) |
| **Privilege and work product** | Parties' intent to preserve protection and handling of communications | Communications should flow through counsel where privilege is intended |
| **Data protection and security** | Handling of personal data, cross-border transfers, retention, breach notification | GDPR and other regimes may apply. Specify data processing terms where required. |
| **Working papers and file ownership** | Who owns working papers, access, retention period | Often the practitioner retains working papers, subject to legal and professional requirements |
| **Document retention and return** | Retention periods and destruction of client data | Align with legal holds and regulatory requirements |
| **Use of work product and third-party reliance** | Restrictions on distribution and non-reliance by third parties | Draft reports may be marked as draft and not for external distribution |
| **Limitation of liability and indemnification** | Caps, exclusions, indemnity for client misrepresentation | Enforceability varies by jurisdiction and professional rules. Some jurisdictions restrict liability limitations for professionals. |
| **Dispute resolution and governing law** | Arbitration or courts, venue, governing law | Align with the client's and firm's risk policies |
| **Subpoenas and third-party requests** | Notification, cooperation, cost recovery | Common in litigation and regulatory contexts |
| **Termination and withdrawal** | Grounds and process for either party, fees due on termination | Include right to withdraw if the client is non-cooperative or conflicts arise |
| **Personnel and subcontractors** | Key personnel and use of specialists | State approval requirements for subcontractors |
| **Conflicts and consents** | Disclosed relationships and consent | Document disclosures and consents obtained |
| **Communications** | Authorized channels and format | Specify whether preliminary findings will be oral |
| **Duration and conclusion** | When the engagement ends | Prevents implied continuing obligations |
| **Entire agreement and amendments** | Integration and change requirements | Changes must be in writing |
| **Signatures** | Authorized signatories of both parties | Confirm authority to bind the client |

#### Fee Structures

| Structure | Description | Advantages | Risks and constraints |
| --- | --- | --- | --- |
| **Time and materials (hourly)** | Billing at hourly rates for time spent | Flexible for uncertain scope | Budget uncertainty. Client may require caps or estimates. |
| **Fixed fee** | Single price for defined scope | Predictability | Scope disputes. Underpricing risk if scope grows. |
| **Capped hourly** | Hourly billing up to a maximum | Cost certainty for the client | Cap exhaustion requires a renegotiation process. |
| **Retainer** | Advance deposit applied against fees | Reduces payment risk | Must be handled in accordance with trust-account rules where applicable |
| **Phased fees** | Fee estimates by phase | Aligns with decision points | Requires disciplined change control |
| **Contingent or success fee** | Fee depends on outcome | Aligns with client's cash constraints | Generally prohibited or restricted for attest clients under the AICPA contingent fee rule, and widely regarded as incompatible with independent expert testimony. In some jurisdictions and for some non-testifying roles, rules differ. Verify applicable law and professional rules. |

**Key Points**

- Fee terms must preserve objectivity. No fee component should depend on the content or outcome of conclusions where the role requires impartiality.
- Disclose compensation arrangements in expert reports when required by procedural rules.

#### Engagement Letter Skeleton

**Example**

The following skeleton is illustrative only and is not legal advice. Engagement letters should be reviewed by legal counsel for the relevant jurisdiction.



```
[Firm Letterhead]
[Date]

[Counsel Name]
[Law Firm]
[Address]

Re: Engagement to Provide Forensic Accounting Services
    [Matter Name]

Dear [Counsel]:

1. Engagement and Role
   [Firm] ("we") is engaged by [Law Firm], on behalf of [Client], to assist
   counsel in providing legal advice regarding [Matter]. We are engaged as a
   [consulting expert / testifying expert]. Any change in role requires a
   written amendment signed by both parties.

2. Scope of Services
   We will perform the procedures described in Schedule A, covering the period
   [start] to [end]. Deliverables are described in Schedule A.

3. Exclusions
   Our services do not include legal conclusions, an audit or review of
   financial statements, assurance of any kind, or a determination of any
   person's intent or credibility.

4. Assumptions and Reliance
   We will rely on information and instructions provided by you and [Client]
   without independent verification unless stated in Schedule A. [Client] is
   responsible for the accuracy and completeness of that information.

5. Objectivity
   Our fees are not contingent on our findings or the outcome of the matter.
   We will report our findings objectively, whether or not they support
   [Client]'s position. We may withdraw if we believe our objectivity is
   being compromised.

6. Fees and Expenses
   [Rates, retainer, billing, expenses, testimony rates.]

7. Privilege and Confidentiality
   [Communication protocol; work-product intent; permitted disclosures.]

8. Data Protection and Security
   [Handling, transfer, retention, and return or destruction.]

9. Working Papers and Retention
   [Ownership, retention period, access.]

10. Limitation of Liability and Indemnification
    [Subject to legal review and applicable professional rules.]

11. Term and Termination
    [Grounds, notice, fees due on termination.]

12. Governing Law and Dispute Resolution
    [Law, forum.]

13. Entire Agreement
    This letter and its schedules are the entire agreement. Amendments must
    be in writing.

Please confirm your agreement by signing below.

Sincerely,
[Partner Name, Firm]

Acknowledged and agreed:
[Counsel / Client Representative]     Date: ____________
```

#### Drafting Considerations

- Use precise, plain language. Ambiguity is typically construed against the drafter.
- Keep background statements neutral because the letter may be produced in discovery or reviewed by opposing counsel.
- Avoid statements that predict outcomes or suggest preconceived conclusions.
- Align the letter with firm risk-management policies, including any required use of standard terms.
- For cross-border engagements, verify enforceability of limitation of liability, governing law, and data transfer terms in each relevant jurisdiction.
- Where the client is a regulated entity or the matter involves a regulator, check for any prescribed engagement terms.

### Variations by Engagement Type

| Engagement type | Distinctive acceptance and scoping features |
| --- | --- |
| **Litigation support (damages, fraud tracing)** | Counsel-directed retention, *Kovel*-style structure where appropriate, phased work, testimony rate terms, rigorous protocol on drafts and communications |
| **Internal or special committee investigation** | Reporting line to independent directors, scope approved by the committee, independence from implicated management, privilege plan, regulator-sharing strategy, whistleblower and employee-interview protocols (for example, *Upjohn* warnings given by counsel) |
| **Regulatory or enforcement response** | Coordination with counsel on cooperation credit, scope negotiated with the regulator, data production formats, protective orders |
| **Insurance claims (forensic accounting for loss quantification)** | Policy terms define loss measurement. Clarify whether the practitioner acts for the insured or the insurer. |
| **Business valuation or damages in disputes** | Valuation standards, standard of value, valuation date, and assumptions specified in the letter |
| **Divorce and family disputes** | Role (joint neutral versus party-retained), lifestyle analysis, tracing of separate property, asset-hiding indicators |
| **Fraud risk assessment and compliance review** | Advisory in nature, possible interaction with audit independence if the firm audits the client |
| **Expert determination in purchase-price disputes** | Authority derived from the contract, limited scope defined by the dispute notice, finality provisions |
| **Bankruptcy and insolvency** | Court approval of retention may be required, disclosure of connections to parties in interest, fee applications subject to court review |
| **Criminal defense or prosecution support** | Strict privilege and discovery considerations, role definition, security of sensitive data |

### Implementation Example: Acceptance Checklist Automation

The following Python sketch illustrates a simple acceptance gate that requires completed checks and computes a weighted risk score. It is a conceptual illustration. Production systems integrate with conflict databases, document management, and approval workflows, and behavior varies with the data and policies of each firm.

```python
from dataclasses import dataclass, field

REQUIRED_CHECKS = [
    "conflict_screen_complete",
    "independence_analysis_documented",
    "role_defined",
    "scope_and_exclusions_defined",
    "fee_basis_non_contingent_or_approved",
    "privilege_structure_confirmed",
    "competence_and_capacity_confirmed",
    "sanctions_and_kyc_screen_complete",
]

WEIGHTS = {
    "client_integrity": 0.25,
    "pressure_on_conclusions": 0.20,
    "competence_capacity": 0.15,
    "data_access": 0.15,
    "payment_risk": 0.10,
    "legal_regulatory": 0.15,
}


@dataclass
class Engagement:
    name: str
    checks: dict = field(default_factory=dict)
    scores: dict = field(default_factory=dict)


def risk_score(scores: dict) -> float:
    return sum(WEIGHTS[k] * scores[k] for k in WEIGHTS)


def decide(e: Engagement) -> str:
    missing = [c for c in REQUIRED_CHECKS if not e.checks.get(c)]
    if missing:
        return f"HOLD: incomplete checks -> {missing}"
    if any(v == 5 for v in e.scores.values()):
        return "ESCALATE: critical factor scored 5"
    r = risk_score(e.scores)
    if r < 2.0:
        return f"ACCEPT (score {r:.2f})"
    if r <= 3.5:
        return f"ACCEPT WITH SAFEGUARDS AND PARTNER APPROVAL (score {r:.2f})"
    return f"DECLINE OR ESCALATE (score {r:.2f})"


e = Engagement(
    name="Project Harbor",
    checks={c: True for c in REQUIRED_CHECKS},
    scores={
        "client_integrity": 2,
        "pressure_on_conclusions": 4,
        "competence_capacity": 1,
        "data_access": 3,
        "payment_risk": 2,
        "legal_regulatory": 3,
    },
)
print(decide(e))
```

**Output**



```
ACCEPT WITH SAFEGUARDS AND PARTNER APPROVAL (score 2.55)
```

### Applied Scenarios

| Scenario | Issues | Recommended handling |
| --- | --- | --- |
| A company's CFO asks the firm to investigate suspected embezzlement in the finance department, but the CFO approved many of the transactions in question | Reporting-line conflict, possible implication of the client contact | Propose engagement by the audit committee or outside counsel. Decline to report to the CFO. |
| Counsel asks for a damages model and says the firm's fee will be paid "from the settlement" | Contingent fee, objectivity | Restructure to fixed or hourly fees payable regardless of outcome, or decline |
| A client wants a verbal preliminary view on fraud likelihood within 48 hours, with no written scope | Undefined scope, reliance risk, discoverability | Provide a short written scope and limitations, deliver oral findings with stated assumptions, and confirm role |
| A client asks the firm to "prove" an employee stole funds | Predetermined conclusion | Reframe the objective as an investigation of whether and how funds were diverted, and confirm objectivity in the letter |
| The matter expands from one entity to a network of affiliates in three countries | Scope creep, competence, data transfer, licensing | Issue a change order, add local specialists, review cross-border data and practice rules |
| An audit client of the firm requests a forensic investigation of a subsidiary's revenue practices | Independence, self-review | Conduct a documented independence analysis, seek audit committee pre-approval where required, and consider using a different firm |
| A consulting expert is later asked to testify | Role transition, privilege loss | Evaluate discovery exposure. Consider using a different individual to testify, and amend the letter if the role changes. |
| A client refuses to accept any limitation on the firm's reliance on client-provided data | Risk allocation | Negotiate assumptions clause or add verification procedures to scope at additional cost, or decline |

### Common Pitfalls

- Beginning work before the engagement letter is signed, which leaves terms undefined and may weaken privilege and fee recovery.
- Defining the client ambiguously, particularly in corporate matters where management may be implicated.
- Writing scope in terms of conclusions to be reached instead of questions to be answered.
- Omitting assumptions and limitations, which leaves the firm exposed if client-supplied data proves unreliable.
- Allowing scope drift without written change orders.
- Using generic audit-style engagement letters that omit forensic-specific issues such as testimony, privilege, subpoenas, and role transition.
- Including detailed factual narratives or conclusions in the letter that may later be discoverable.
- Ignoring data-protection and cross-border transfer obligations.
- Failing to rescreen conflicts as new parties, affiliates, or counsel emerge.
- Neglecting to document the decision to decline, leaving ambiguity about whether an engagement exists.

### Documentation and File Management

The acceptance file should contain:

1. Intake notes and the risk assessment with approver sign-offs.
2. Conflict and independence analysis, plus consents and safeguards.
3. Executed engagement letter and schedules, plus any amendments or change orders.
4. Team staffing and qualifications record.
5. Budget and fee estimates, and subsequent updates.
6. Evidence-preservation instructions provided to the client.
7. Communications protocol and privilege plan.
8. Records of declined engagements, including non-engagement letters.

Retention periods follow firm policy, professional standards, and legal requirements, and legal holds supersede routine destruction schedules.

### Conclusion

Engagement acceptance, scoping, and the engagement letter convert a client's request into a defensible professional undertaking. Thorough intake, risk assessment, and conflict screening decide whether to proceed. Precise scoping with explicit assumptions, exclusions, and phasing controls cost and liability. A carefully drafted engagement letter then allocates risk, preserves privilege and objectivity, and documents the agreement in a form that can withstand later scrutiny. Requirements vary by jurisdiction, role, and engagement type, and this material is educational and is not legal advice. Verify current professional standards and applicable law before relying on it.

**Related Topics**

- AICPA Statement on Standards for Forensic Services No. 1 and related consulting standards
- Attorney-client privilege, work-product doctrine, and *Kovel* arrangements
- Preservation of evidence, litigation holds, and chain of custody
- Special committee and internal investigation protocols, including *Upjohn* warnings
- Expert reports, disclosure obligations, and testimony preparation
- Forensic data analytics project planning and data acquisition
- Fee structures, billing practices, and budget management in litigation support
- Cross-border engagements: data protection, licensing, and enforcement of engagement terms
- Professional liability, insurance, and risk management for forensic practices
- Quality control, peer review, and engagement file documentation
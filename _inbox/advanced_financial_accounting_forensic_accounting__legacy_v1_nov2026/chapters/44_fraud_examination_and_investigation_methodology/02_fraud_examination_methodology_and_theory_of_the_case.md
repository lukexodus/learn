## Fraud Examination Methodology and Theory of the Case


### 1. Scope and Purpose

A fraud examination is a structured, hypothesis-driven process for resolving allegations or suspicions of fraud from inception to disposition. Its output must withstand scrutiny from management, audit committees, regulators, opposing counsel, and courts. Two ideas anchor the discipline:

- **Methodology**: a repeatable sequence of planning, evidence collection, analysis, interviewing, reporting, and remediation that protects evidentiary integrity and the rights of all parties.
- **Theory of the case**: a working, evidence-tested narrative of what happened, who did it, how, why, and with what consequence. It guides scope and resource allocation, and it is revised as evidence accumulates.

This reference covers the end-to-end examination lifecycle, the fraud theory approach, construction and testing of the theory of the case, evidence and analytic techniques, interviewing sequence, quantification of loss, privilege and legal guardrails, reporting, a worked example, pitfalls, and a checklist.

**Note:** This is an educational technical reference, not legal advice. Laws, professional standards, and benchmark statistics change, and behavior varies by jurisdiction and engagement. Items tagged [Unverified] should be confirmed against current primary sources. Weights, thresholds, and time limits shown are illustrative heuristics, not prescribed standards.

---

### 2. Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Fraud examination** | A methodology for resolving fraud allegations, including obtaining evidence, taking statements, writing reports, testifying, and assisting in detection and prevention. |
| **Forensic accounting** | Application of accounting, auditing, and investigative skills to matters intended for legal or dispute resolution use. |
| **Predication** | The totality of circumstances that would lead a reasonable, prudent, professionally trained person to believe fraud has occurred, is occurring, or will occur. |
| **Theory of the case** | The organizing explanation of the alleged scheme, tested against evidence: actors, mechanism, timeline, concealment, motive, and quantum. |
| **Hypothesis** | A testable proposition about the scheme. Competing hypotheses include benign and error-based explanations. |
| **Elements of fraud** | Typically (1) a material false statement or concealment, (2) knowledge of falsity, (3) reliance by the victim, and (4) damages. Definitions vary by jurisdiction and cause of action. |
| **Occupational fraud** | Use of one's occupation for personal enrichment through deliberate misuse or misapplication of the employing organization's resources or assets. |
| **Direct evidence** | Evidence that proves a fact without inference, such as an eyewitness account or a signed admission. |
| **Circumstantial evidence** | Evidence from which a fact is inferred, such as patterns in data or behavior. Often the backbone of fraud cases. |
| **Corroboration** | Independent evidence supporting another item of evidence. |
| **Chain of custody** | Documented, unbroken record of who handled evidence and when. |
| **Amount at risk versus loss** | Amount at risk is exposure identified before testing. Loss is the quantified damage after testing legitimacy, value received, and recoveries. |
| **Work product** | Materials prepared in anticipation of litigation. Protection depends on jurisdiction and facts. |

#### Classification taxonomies that frame theories

- **Fraud Tree (ACFE)**: asset misappropriation, corruption, financial statement fraud.
- **Fraud triangle (Cressey)**: pressure, opportunity, rationalization.
- **Fraud diamond (Wolfe and Hermanson)**: adds capability.
- **Fraud scale (Albrecht)**: weighs situational pressures, opportunities, and personal integrity.
- **Scheme descriptors**: who (perpetrators and collusion), what (assets or reports affected), how (mechanism and concealment), when (duration and trigger), where (systems, entities, accounts), and why (motive).

---

### 3. Examination Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 460" width="840" height="460" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="840" height="460" fill="#ffffff" />
<text x="420" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Fraud Examination Lifecycle (svg_diagram)</text>
<rect x="20" y="60" width="140" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="90" y="88" text-anchor="middle" font-weight="bold" fill="#111111">1. Predication</text>
<text x="90" y="106" text-anchor="middle" fill="#111111">and authorization</text>
<rect x="190" y="60" width="140" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="260" y="88" text-anchor="middle" font-weight="bold" fill="#111111">2. Planning</text>
<text x="260" y="106" text-anchor="middle" fill="#111111">team, scope, legal</text>
<rect x="360" y="60" width="140" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="430" y="88" text-anchor="middle" font-weight="bold" fill="#111111">3. Preservation</text>
<text x="430" y="106" text-anchor="middle" fill="#111111">hold and custody</text>
<rect x="530" y="60" width="140" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="600" y="88" text-anchor="middle" font-weight="bold" fill="#111111">4. Initial theory</text>
<text x="600" y="106" text-anchor="middle" fill="#111111">competing hypotheses</text>
<rect x="700" y="60" width="120" height="64" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="760" y="88" text-anchor="middle" font-weight="bold" fill="#111111">5. Evidence</text>
<text x="760" y="106" text-anchor="middle" fill="#111111">documents, data</text>
<rect x="190" y="200" width="200" height="90" rx="8" fill="#fff4e0" stroke="#bb7700" stroke-width="2" />
<text x="290" y="228" text-anchor="middle" font-weight="bold" fill="#111111">6. Test and refine theory</text>
<text x="290" y="250" text-anchor="middle" fill="#111111">analytics, tracing, corroboration</text>
<text x="290" y="270" text-anchor="middle" fill="#111111">discard, amend, or confirm</text>
<rect x="430" y="200" width="160" height="90" rx="8" fill="#eef7ee" stroke="#2d7a2d" stroke-width="2" />
<text x="510" y="228" text-anchor="middle" font-weight="bold" fill="#111111">7. Interviews</text>
<text x="510" y="250" text-anchor="middle" fill="#111111">neutral third parties,</text>
<text x="510" y="270" text-anchor="middle" fill="#111111">corroborators, subject last</text>
<rect x="630" y="200" width="190" height="90" rx="8" fill="#f3e8fd" stroke="#6633aa" />
<text x="725" y="228" text-anchor="middle" font-weight="bold" fill="#111111">8. Quantify</text>
<text x="725" y="250" text-anchor="middle" fill="#111111">loss, recovery, causation</text>
<text x="725" y="270" text-anchor="middle" fill="#111111">and reconstruct timeline</text>
<rect x="190" y="350" width="200" height="64" rx="6" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="290" y="378" text-anchor="middle" font-weight="bold" fill="#111111">9. Report and testimony</text>
<text x="290" y="396" text-anchor="middle" fill="#111111">facts, opinions, limits</text>
<rect x="430" y="350" width="200" height="64" rx="6" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="530" y="378" text-anchor="middle" font-weight="bold" fill="#111111">10. Disposition</text>
<text x="530" y="396" text-anchor="middle" fill="#111111">referral, recovery, discipline</text>
<rect x="670" y="350" width="150" height="64" rx="6" fill="#e6f4f1" stroke="#1f7a6d" />
<text x="745" y="378" text-anchor="middle" font-weight="bold" fill="#111111">11. Remediation</text>
<text x="745" y="396" text-anchor="middle" fill="#111111">control lessons</text>
<line x1="160" y1="92" x2="188" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="330" y1="92" x2="358" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="500" y1="92" x2="528" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="670" y1="92" x2="698" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="760" y1="124" x2="760" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="760" y1="160" x2="290" y2="160" stroke="#333333" stroke-width="1.5" />
<line x1="290" y1="160" x2="290" y2="198" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="390" y1="245" x2="428" y2="245" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="590" y1="245" x2="628" y2="245" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="725" y1="290" x2="725" y2="320" stroke="#333333" stroke-width="1.5" />
<line x1="725" y1="320" x2="290" y2="320" stroke="#333333" stroke-width="1.5" />
<line x1="290" y1="320" x2="290" y2="348" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="390" y1="382" x2="428" y2="382" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="630" y1="382" x2="668" y2="382" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="510" y1="200" x2="510" y2="170" stroke="#555555" stroke-width="1.2" stroke-dasharray="5,4" />
<text x="520" y="186" fill="#555555" font-size="10">new facts reopen theory</text>

<text x="420" y="445" text-anchor="middle" font-size="11" fill="`#333333`">The theory is revised at every stage. Interviews and quantification can send the team back to step 6.</text>

</svg>

---

### 4. Phase 1 and 2: Authorization and Planning

#### 4.1 Authorization and Engagement Structure

- Confirm predication and record it in a memo (see the separate topic on predication).
- Identify the authorizing party. Where senior management is implicated, authority should come from the audit committee or independent directors.
- **Engagement through counsel**: Retaining forensic accountants through legal counsel can support privilege and work-product claims. In the US, the *United States v. Kovel* structure (2d Cir. 1961) is the common reference. Protection is fact-specific, and labels alone do not create privilege.
- Define scope, objectives, deliverables, reporting lines, and escalation triggers in an engagement letter.
- Perform conflict and independence checks on every team member. Where the forensic firm also audits the entity, independence rules may bar the dual role [verify under applicable auditor independence rules].

#### 4.2 Examination Plan Components

| Component | Content |
| --- | --- |
| **Objectives** | Questions the examination must answer (what, who, how, how much, how long, what controls failed). |
| **Scope** | Entities, systems, custodians, time period, scheme types. Include a mechanism to expand scope when evidence warrants. |
| **Team and roles** | Lead examiner, forensic accountants, data analysts, digital forensics specialists, counsel, local-law advisers. |
| **Confidentiality protocol** | Need-to-know circle, secure workspace, communications rules. |
| **Evidence plan** | Sources, collection method, order of operations, preservation steps. |
| **Legal and regulatory review** | Employment law, data privacy and cross-border transfer limits, regulator notification, insurance notice, self-disclosure considerations. |
| **Work program** | Procedures, owners, deadlines, dependencies. |
| **Budget and reporting cadence** | Cost estimate, checkpoints, and decision gates. |
| **Contingencies** | Triggers for law enforcement referral, suspension of access, asset freezes, or media response. |

**Key Points**

- Plan the order of evidence collection from least intrusive and least alerting to most. Records and data usually come before interviews, and interviews of the subject come last.
- Plan for legal limits on monitoring, device access, and cross-border data movement before collection starts.
- Time-box phases and use decision gates so that scope expansion is deliberate.

---

### 5. Phase 3: Evidence Preservation and Collection

#### 5.1 Principles

- **Preserve first.** Once litigation or regulatory action is reasonably anticipated, issue a legal hold and suspend routine deletion. Destruction or alteration of records to impede an investigation is criminal in many jurisdictions (for example, 18 U.S.C. 1519 in the US).
- **Preserve without alerting.** Use IT, finance, or records staff on a need-to-know basis. Consider silent preservation of mailboxes, backups, access logs, and device images.
- **Collect forensically.** Use write-blocking tools or vendor-supported exports that preserve metadata. Record hash values (for example, SHA-256) at acquisition and at every transfer.
- **Prefer originals.** Where originals are unavailable, record why, and note the reliability of the copy.
- **Respect privacy and employment law.** Mailbox review, personal device access, and surveillance carry legal constraints that vary by jurisdiction.

#### 5.2 Common Evidence Sources

| Category | Examples |
| --- | --- |
| **Transactional records** | General ledger and subledger detail, journal entries, vendor and customer master data, bank statements, payment files, expense reports, payroll registers, inventory and fixed-asset records |
| **Control and system logs** | Access logs, user activity, change logs, approval workflow histories, privileged-user activity |
| **Communications** | Email, chat, collaboration tools, text messages, voicemail, calendar |
| **Contracts and procurement** | Bids, contracts, purchase orders, receiving reports, delivery proof, change orders |
| **Third-party and public records** | Corporate registries, property records, court filings, sanctions lists, bank confirmations, vendor and customer confirmations |
| **Physical evidence** | Original documents, signature samples, devices, badges, facility access logs |
| **Personal and lifestyle information** | Public records, social media within policy limits, asset records obtained by lawful process |

#### 5.3 Evidence Handling and Chain of Custody

**Example**

```yaml
evidence_log_entry:
  item_id: "EV-0042"
  case_id: "FX-2026-019"
  description: "Forensic image of finance manager laptop (serial redacted)"
  source_custodian: "Finance Department, Procurement Manager"
  collected_by: "Digital Forensics Analyst A"
  collected_at: "2026-11-12T14:05:00Z"
  method: "Write-blocked disk image, E01 format"
  hash_algorithm: "SHA-256"
  hash_at_collection: "<64 hex characters recorded here>"
  storage_location: "Secure evidence repository, encrypted, access-logged"
  custody_transfers:
    - from: "Analyst A"
      to: "Evidence Custodian"
      at: "2026-11-12T16:30:00Z"
      hash_verified: true
    - from: "Evidence Custodian"
      to: "Forensic Accountant B"
      at: "2026-11-14T09:10:00Z"
      hash_verified: true
  legal_hold_reference: "LH-2026-044"
  privilege_designation: "Prepared at the direction of counsel"
  notes: "Personal folders excluded per privacy protocol"
```

#### 5.4 Evidence Hierarchy and Weight

Evidentiary weight generally rises with independence, originality, contemporaneity, and corroboration.

| Stronger | Weaker |
| --- | --- |
| Original documents from third parties | Copies held by the subject |
| Contemporaneous records | Recollections after the fact |
| System-generated logs with integrity controls | Manually prepared summaries |
| Independent confirmations | Management representations |
| Multiple sources agreeing | Single uncorroborated source |

Admissibility depends on jurisdiction and rules of evidence, for example authentication, hearsay exceptions for business records, and rules on expert opinion. Examiners should consult counsel and should not assume that internal investigative materials are admissible in a form identical to their working papers.

---

### 6. The Fraud Theory Approach

The fraud theory approach is a classic structured method for resolving fraud allegations from limited initial facts. It runs as a loop.

```mermaid
flowchart TD
    A["1. Analyze available data: allegation, records, context"] --> B["2. Create hypotheses: scheme, actors, mechanism, benign alternatives"]
    B --> C["3. Test hypotheses: documents, data, interviews, analytics"]
    C --> D["4. Refine and amend: revise, discard, or add hypotheses"]
    D --> E{"Evidence supports one theory beyond reasonable alternatives?"}
    E -- No --> B
    E -- Yes --> F["Finalize theory of the case and quantify"]
    F --> G["Report with facts, limits, and alternative explanations considered"]
```

#### 6.1 Step Detail

| Step | Activities | Output |
| --- | --- | --- |
| **Analyze** | Review the allegation, available records, organizational context, and control design. Note facts versus assertions. | Fact base and open questions |
| **Hypothesize** | Draft a plausible scheme given the facts. Include who, how, concealment, and expected evidence if true. Always add competing benign hypotheses, such as error, undocumented process change, or legitimate business reason. | Hypothesis register |
| **Test** | Design tests that would confirm or disconfirm each hypothesis. Prefer tests that discriminate between hypotheses. Seek disconfirming evidence on purpose. | Test results |
| **Refine** | Update confidence, discard failed hypotheses, add new ones, and re-plan. | Revised theory and plan |

#### 6.2 Controlling Cognitive Bias

| Bias | Risk | Countermeasure |
| --- | --- | --- |
| **Confirmation bias** | Seeking only evidence that supports the favored theory | Define disconfirming tests in advance. Assign a devil's advocate reviewer. |
| **Anchoring** | Over-weighting the first piece of information | Re-evaluate the theory from scratch at checkpoints. |
| **Hindsight bias** | Treating outcomes as obvious after the fact | Record what was known at each decision point. |
| **Availability bias** | Over-weighting vivid cases from past experience | Use base rates and structured checklists. |
| **Groupthink** | Team converges prematurely | Independent review and rotation of reviewers. |
| **Authority bias** | Deferring to a senior opinion over data | Evidence-based challenge process. |

#### 6.3 Hypothesis Register and Evidence Matrix

A hypothesis register records every theory under consideration and how each item of evidence bears on it. A matrix makes disconfirming evidence visible.

| Evidence item | H1: Shell vendor | H2: Kickback with real vendor | H3: Legitimate recurring work |
| --- | --- | --- | --- |
| Vendor address matches employee address | Consistent | Consistent | Inconsistent unless benign explanation found |
| Only 5 of 14 invoices have receiving records | Consistent | Possible | Inconsistent |
| Vendor has a website, staff, and other customers | Inconsistent | Consistent | Consistent |
| Invoice amounts cluster just below approval limit | Consistent | Consistent | Weakly consistent |
| Prices exceed market by 35 percent | Possible | Consistent | Inconsistent |

The matrix shows which hypotheses survive. Each cell should cite evidence, and cells should be updated as evidence arrives.

#### 6.4 Quantifying the Weight of Evidence

Examiners sometimes reason in Bayesian terms to show how corroborating evidence compounds. Let $H$ be a hypothesis and $E_i$ independent evidence items with likelihood ratios $LR_i = P(E_i \mid H)/P(E_i \mid \neg H)$.

$$\frac{P(H \mid E)}{1 - P(H \mid E)} = \frac{P(H)}{1 - P(H)} \times \prod_i LR_i$$

**Example:** Suppose the prior for a kickback hypothesis is $P(H) = 0.20$, so prior odds are $0.25$. Three evidence items have judgmental likelihood ratios of $3$, $2.5$, and $4$.

$$\text{Posterior odds} = 0.25 \times 3 \times 2.5 \times 4 = 7.5$$



$$P(H \mid E) = \frac{7.5}{1 + 7.5} \approx 0.882$$

**Interpretation [Inference]:** The likelihood ratios are professional judgments and the independence assumption often fails when evidence items derive from the same underlying records. The calculation illustrates direction and magnitude, and it does not set a legal or professional threshold. Legal standards of proof (for example, preponderance of the evidence or beyond a reasonable doubt) are applied by decision-makers, not computed by examiners.

---

### 7. Theory of the Case

#### 7.1 Definition and Function

The theory of the case is the integrated explanation that the evidence best supports. It is also the organizing frame that counsel and prosecutors use to decide what to charge, plead, or settle. For the examiner, it provides a discipline: every procedure, interview, and exhibit should either test a part of the theory or help quantify it.

A sound theory is:

- **Evidence-based**: each element maps to identifiable evidence.
- **Complete**: it explains the who, what, when, where, how, why, and how much.
- **Falsifiable**: it identifies what evidence would contradict it.
- **Consistent with alternatives considered**: it explains why competing explanations were rejected.
- **Proportionate**: conclusions do not exceed what the evidence supports.
- **Revisable**: it changes when new evidence demands it.

#### 7.2 Components of the Theory of the Case

| Component | Questions answered | Typical evidence |
| --- | --- | --- |
| **Actors** | Who planned, executed, approved, benefited, and knew? Any collusion? | Access logs, approvals, communications, bank records, organization charts |
| **Scheme mechanism** | What was done, step by step? | Transaction flows, documents, system changes |
| **Concealment** | How was it hidden from controls and reviewers? | False documents, journal entry timing, reconciling items, override activity |
| **Motive and rationalization** | Why? What pressures existed? | Financial records, communications, performance targets, statements |
| **Opportunity and control failure** | Which controls were absent or bypassed? | Control documentation, walkthroughs, test results |
| **Timeline** | When did it start, escalate, and stop? | Chronology from dated records |
| **Quantum** | How much was taken or misstated? | Loss calculation, tracing |
| **Benefit flow** | Where did proceeds go? | Bank tracing, asset acquisition, third-party records |
| **Knowledge and intent** | Did the actor know the acts were wrongful? | Concealment behavior, communications, admissions |
| **Alternative explanations** | What else could explain the facts? | Documented tests that rejected alternatives |

#### 7.3 Building the Theory: Element Mapping

Legal elements vary by jurisdiction and cause of action, so counsel defines the elements. Examiners then map evidence to each element and record the strength and gaps.

**Example**

```yaml
theory_of_the_case:
  case_id: "FX-2026-019"
  version: 3
  last_updated: "2026-12-04"
  summary: >
    A procurement manager approved 14 sub-threshold invoices totaling
    137,200 USD from a facilities vendor controlled by a close relative,
    for services largely not delivered, and concealed the arrangement by
    splitting invoices below the second-approver limit.
  actors:
    primary: "Procurement manager"
    beneficiary: "Vendor owner (relative)"
    enablers_considered: "AP clerk; second approver (no evidence found)"
  mechanism:
    - "Vendor onboarded without independent verification"
    - "Invoices issued at 9,400 to 9,950 against a 10,000 limit"
    - "Manager approved as sole approver, no receiving report on 9 of 14"
    - "Payments to a bank account in the vendor owner's name"
  concealment:
    - "Invoice splitting to avoid second approval"
    - "Vague service descriptions"
  motive_and_pressure: "Personal debt evident in public records [unverified until confirmed]"
  elements_map:
    false_representation:
      evidence: ["EV-0011", "EV-0017"]
      strength: "strong"
    knowledge_of_falsity:
      evidence: ["EV-0023"]
      strength: "moderate"
      gap: "Subject interview pending"
    reliance_and_payment:
      evidence: ["EV-0030"]
      strength: "strong"
    damages:
      evidence: ["EV-0034"]
      strength: "moderate"
      gap: "Value of services actually delivered not yet established"
  alternatives_rejected:
    - hypothesis: "Shell vendor"
      reason: "Vendor has staff, website, and other customers"
  alternatives_open:
    - "Legitimate vendor, inflated prices, no personal benefit"
  disconfirming_evidence_to_seek:
    - "Documented contractual relationship disclosed to management"
    - "Proof of delivery for the 9 invoices lacking receiving reports"
  next_steps:
    - "Bank tracing of vendor account"
    - "Market pricing comparison"
    - "Interview of facilities staff and receiving personnel"
```

#### 7.4 Theory Evolution and Version Control

Maintain dated versions of the theory with a short change log explaining what changed and why. This protects the integrity of the process, prevents hindsight rewriting, and supports testimony about how conclusions were reached.

#### 7.5 Theory of the Case in Relation to Legal Process

- **Counsel owns legal theory.** Examiners provide factual and financial analysis. Legal characterization (for example, fraud, breach of fiduciary duty, bribery) is a legal conclusion.
- **Examiners should not opine on guilt or intent as legal conclusions.** They can report facts and patterns relevant to intent, such as concealment steps.
- **Expert testimony standards differ.** For example, in US federal courts Federal Rule of Evidence 702 and the *Daubert* line of cases govern expert admissibility, which requires reliable methods reliably applied. Other jurisdictions use different tests.

---

### 8. Phase 6: Testing and Analytics

#### 8.1 Analytic Techniques

| Technique | Use | Example |
| --- | --- | --- |
| **Document examination** | Authenticity, alteration, signatures | Compare invoices to vendor templates and sequential patterns |
| **Digital analytics** | Anomaly detection across populations | Duplicate payments, threshold clustering, weekend postings |
| **Benford's Law testing** | Screening for manipulated or fabricated amounts | First-digit and first-two-digit tests |
| **Ratio and trend analysis** | Financial statement anomalies | Days sales outstanding, gross margin, accruals |
| **Vertical and horizontal analysis** | Compare line items to totals and periods | Expense categories as share of revenue |
| **Master data matching** | Ghost employees, shell vendors, conflicts of interest | Address, bank account, phone, tax ID matching |
| **Gap and sequence analysis** | Missing documents or numbers | Missing check numbers or invoice sequences |
| **Link and network analysis** | Relationships among people, entities, accounts | Graph of vendors, employees, and payments |
| **Net worth and expenditures methods** | Indirect proof of unexplained income | Compare reported income to assets and spending |
| **Bank and funds tracing** | Follow proceeds | Source and application of funds |
| **Journal entry testing** | Management override | Unusual users, times, round amounts, rarely used accounts |
| **Text analytics and e-discovery** | Communications review | Keyword and concept search, thread analysis |
| **Timeline reconstruction** | Chronological coherence | Merge logs, transactions, and communications |

#### 8.2 Benford's Law

For a first digit $d$, the expected probability is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right)$$

| Digit | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $P(d)$ | 0.3010 | 0.1761 | 0.1249 | 0.0969 | 0.0792 | 0.0669 | 0.0580 | 0.0512 | 0.0458 |

Deviation can be measured with the chi-square statistic, with 8 degrees of freedom for first-digit tests:

$$\chi^2 = \sum_{d=1}^{9} \frac{(O_d - E_d)^2}{E_d}$$

where $O_d$ is the observed count and $E_d = n \cdot P(d)$. Another common measure is mean absolute deviation (MAD) of proportions, which is less sensitive to sample size.

**Cautions:** Benford tests suit data that spans several orders of magnitude and is not constrained by minimums, maximums, or assigned numbers. Large samples make small, harmless deviations statistically significant, so chi-square results should be interpreted with practical significance and MAD. A deviation is a lead for follow-up, not proof of fraud.

**Example**

```python
import math
from collections import Counter


def first_digit(x: float):
    """Leading non-zero digit of an amount, or None for zero."""
    x = abs(x)
    if x == 0:
        return None
    while x < 1:
        x *= 10
    while x >= 10:
        x /= 10
    return int(x)


def benford_report(amounts):
    digits = [d for d in (first_digit(a) for a in amounts) if d is not None]
    n = len(digits)
    counts = Counter(digits)
    chi2 = 0.0
    mad = 0.0
    rows = []
    for d in range(1, 10):
        expected_p = math.log10(1 + 1 / d)
        observed_p = counts.get(d, 0) / n
        expected_n = n * expected_p
        chi2 += (counts.get(d, 0) - expected_n) ** 2 / expected_n
        mad += abs(observed_p - expected_p)
        rows.append((d, counts.get(d, 0), round(expected_n, 1)))
    return n, chi2, mad / 9, rows


if __name__ == "__main__":
    # Synthetic payments clustered just below a 10,000 approval limit
    amounts = [9400 + (i * 37) % 560 for i in range(140)]
    n, chi2, mad, rows = benford_report(amounts)
    print(f"n={n}  chi2={chi2:.1f} (critical 15.51 at alpha=0.05, df=8)")
    print(f"MAD={mad:.4f}")
    for d, obs, exp in rows:
        print(f"digit={d} observed={obs} expected={exp}")
```

**Output** (approximate, deterministic for the synthetic list above):



```
n=140  chi2=1065.8 (critical 15.51 at alpha=0.05, df=8)
MAD=0.1111
digit=1 observed=0 expected=42.1
digit=2 observed=0 expected=24.7
digit=3 observed=0 expected=17.5
digit=4 observed=0 expected=13.6
digit=5 observed=0 expected=11.1
digit=6 observed=0 expected=9.4
digit=7 observed=0 expected=8.1
digit=8 observed=0 expected=7.2
digit=9 observed=140 expected=6.4
```

All 140 synthetic amounts start with the digit 9, so the observed first-digit pattern departs sharply from the Benford profile. This reflects the artificial clustering below a limit, which is an example of an anomaly that a first-digit test can surface. In real data, threshold clustering is better confirmed with a histogram of amounts near the limit.

#### 8.3 Threshold Clustering Test

Compare counts of transactions in a band just below an approval limit against the band just above.

$$\text{Clustering ratio} = \frac{N_{\text{just below}}}{N_{\text{just above}}}$$

**Example:** If 14 invoices fall between 9,400 and 9,999 and 1 falls between 10,000 and 10,599, the ratio is $14/1 = 14$. A ratio materially above 1 in an otherwise smooth distribution suggests deliberate structuring [Inference] and calls for follow-up on the specific approvers and vendors.

#### 8.4 Matching and Network Techniques

- Match vendor and employee master files on address, bank account, phone number, email domain, and tax ID, after normalizing formats.
- Use fuzzy matching (for example, edit distance) to catch typographic variations, and review matches manually.
- Build a graph linking approvers, vendors, bank accounts, and addresses. Unexpected hubs or tight cliques can indicate collusion, or may reflect legitimate shared services, so verify before concluding.

#### 8.5 Journal Entry Testing Criteria

Common criteria for identifying higher-risk entries include:

- Entries posted by users who do not usually post to the account
- Entries posted at unusual times or on weekends and holidays
- Round-dollar or repeated-digit amounts
- Entries to seldom-used accounts or with vague descriptions
- Entries posted near period end and reversed after
- Entries without supporting documents or approvals
- Manual entries to revenue, reserves, or accruals
- Entries made by senior management or by users with conflicting access rights

---

### 9. Phase 7: Interviews

#### 9.1 Sequence and Strategy

Interviews are sequenced from the periphery to the center, so that the examiner learns the facts from neutral sources before facing the subject.

1. Neutral third-party witnesses (for example, records custodians, staff with no apparent interest)
2. Corroborative witnesses
3. Possible co-conspirators
4. The subject, after evidence is analyzed and the strategy is set

Interviews should usually follow document and data analysis so that the examiner can test statements against records.

#### 9.2 Interview Types

| Type | Purpose | Style |
| --- | --- | --- |
| **Informational interview** | Gather facts from a cooperative witness | Open-ended, conversational |
| **Assessment (admission-seeking) interview** | Test the subject's account and seek an explanation or admission | Structured, evidence-informed, non-coercive |

#### 9.3 Interview Planning and Conduct

- Prepare an outline tied to open questions in the theory. Define what each answer would confirm or disconfirm.
- Choose time, place, and participants. Have a second person present as a witness where appropriate.
- Give appropriate warnings and notices. In corporate investigations conducted by or for counsel, the **Upjohn warning** (*Upjohn Co. v. United States*, 1981) tells employees that counsel represents the company, not the individual, that the conversation is privileged but the privilege belongs to the company, and that the company may waive it. Practice varies in other jurisdictions, and local advice is needed.
- Avoid coercion, threats, promises, and conduct that could create legal exposure. Follow local rules on employee rights, representation, and recording.
- Ask open questions first, then specific questions, then clarifying and confrontational questions only where appropriate. Seek details that can be verified.
- Document promptly and accurately. Memoranda should record substance without verbatim transcripts where counsel prefers to protect work product, and they should distinguish facts from the interviewer's impressions.
- Behavioral cues (such as verbal and nonverbal changes) are not reliable indicators of deception on their own. Rely on content and corroboration, not demeanor.

#### 9.4 Signed Statements and Admissions

Where a subject is willing to provide a written statement, it should be in the subject's own words, voluntary, and reviewed with counsel's guidance. Admissions must be corroborated with independent evidence where possible.

---

### 10. Phase 8: Quantification and Loss Measurement

#### 10.1 Concepts

| Concept | Definition |
| --- | --- |
| **Gross exposure** | Total amounts identified in suspicious transactions |
| **Loss** | Exposure adjusted for value received, legitimate portions, and amounts recovered |
| **Net economic damage** | Loss plus consequential costs where legally recoverable |
| **Ill-gotten gain** | Benefit received by the perpetrator, used in disgorgement and sentencing contexts |
| **Recoveries** | Amounts recovered through restitution, insurance, bond claims, or asset seizure |

$$\text{Net loss} = \text{Gross amount paid} - \text{Value of goods or services legitimately received} - \text{Recoveries}$$

#### 10.2 Methods

- **Specific identification**: loss tied to identified transactions.
- **Projection**: statistically valid sampling to estimate loss across a large population. Use a defensible sampling design and report confidence intervals.
- **Before-and-after or benchmark comparison**: compare outcomes with and without the scheme.
- **Net worth method**: unexplained increase in net worth plus expenditures minus known income.

$$\text{Unexplained income} = (\text{Ending net worth} - \text{Beginning net worth}) + \text{Living expenses} - \text{Known legitimate income}$$

#### 10.3 Worked Loss Calculation

**Scenario:** The 14 sub-threshold invoices total 137,200. Testing shows services were verified as delivered on 5 invoices totaling 49,000. Of the remaining 9 invoices totaling 88,200, an independent estimate shows that the work performed on 2 invoices (totaling 19,600) had a reasonable market value of 14,000. Recoveries to date are 10,000.

| Component | Amount |
| --- | --- |
| Gross paid | 137,200 |
| Less verified value on 5 delivered invoices | (49,000) |
| Less market value of partial delivery on 2 invoices | (14,000) |
| Gross loss before recoveries | 74,200 |
| Less recoveries | (10,000) |
| **Net loss** | **64,200** |

$$\text{Net loss} = 137{,}200 - 49{,}000 - 14{,}000 - 10{,}000 = 64{,}200$$

The remaining 7 invoices (totaling 68,600) have no evidence of delivery, so their full amount enters the loss. The partially delivered invoices contribute 19,600 minus 14,000, which is 5,600. The sum is 68,600 + 5,600 = 74,200, matching the gross loss line above.

#### 10.4 Sampling for Loss Projection

When the population is large, a statistically valid sample can estimate total loss. For an estimated mean loss per item $\bar{x}$ with sample standard deviation $s$, sample size $n$, and population size $N$, an approximate confidence interval for the total is:

$$\hat{T} \pm z \cdot N \cdot \frac{s}{\sqrt{n}} \sqrt{1 - \frac{n}{N}}$$

where the last factor is the finite population correction and $\hat{T} = N\bar{x}$.

**Example:** $N = 2{,}000$ invoices, a sample of $n = 200$ gives $\bar{x} = 120$ and $s = 300$. At 95 percent confidence ($z = 1.96$):

$$\hat{T} = 2000 \times 120 = 240{,}000$$



$$\text{Margin} = 1.96 \times 2000 \times \frac{300}{\sqrt{200}} \times \sqrt{1 - 0.1} \approx 1.96 \times 2000 \times 21.213 \times 0.9487 \approx 78{,}890$$

The interval is approximately 161,100 to 318,900. The width shows that sampling gives a range, and legal use may require a larger sample or complementary specific testing. Sampling design and extrapolation acceptability vary by forum [verify with counsel].

---

### 11. Phase 9: Reporting and Testimony

#### 11.1 Report Structure

| Section | Content |
| --- | --- |
| **Engagement and scope** | Who engaged the examiner, purpose, scope, limitations |
| **Executive summary** | Key findings, quantum, status |
| **Background** | Entity, process, relevant controls |
| **Methodology** | Procedures performed, tools, sampling, reliance on others |
| **Findings** | Facts established, evidence references, timeline |
| **Analysis** | Scheme mechanism, quantification, alternatives considered |
| **Control observations** | Control weaknesses and root causes |
| **Limitations** | Data gaps, unavailable witnesses, unverified items |
| **Exhibits and schedules** | Supporting documents and calculations |
| **Recommendations** | Remediation, recovery options, referral considerations (where in scope) |

#### 11.2 Reporting Principles

- **Accuracy and completeness**: include facts that cut against the theory, not only those that support it.
- **Neutrality**: describe, do not accuse. Avoid conclusions of guilt. Prefer phrases such as "the evidence is consistent with" where evidence is circumstantial.
- **Traceability**: every assertion links to an exhibit.
- **Separation of fact and opinion**: label opinions and their basis, and note assumptions.
- **Privilege and audience control**: consider whether to deliver oral reports, limited-circulation drafts, or separate factual and advisory deliverables. Decisions about written reports can affect privilege and waiver, and counsel should guide them.
- **Defamation risk**: avoid unsupported statements about individuals.
- **Consistency across documents**: align the report, exhibits, and testimony.

**Key Points**

- The report documents what the evidence establishes and what it does not.
- Any update to the theory should be reflected in version-controlled reports.
- A report that omits alternative explanations is vulnerable to cross-examination.

#### 11.3 Testimony

An examiner may testify as a fact witness or as an expert witness. Preparation includes reviewing the file, understanding the legal standard, rehearsing cross-examination topics, and being ready to explain methodology in plain language. Opinions should stay within expertise and within the evidence.

---

### 12. Phase 10 and 11: Disposition and Remediation

| Disposition path | Considerations |
| --- | --- |
| **Internal discipline or termination** | Employment law, consistency with prior cases, documentation standards |
| **Civil recovery** | Litigation, demand letters, settlement, asset freezing or attachment, bond and insurance claims |
| **Criminal referral** | Decision rests with the organization and counsel. Consider cooperation credit, reputational effects, and loss of control over the process. |
| **Regulatory self-reporting** | Obligations and credit depend on jurisdiction and regulator policy. Timing may matter [verify current policies]. |
| **Insurance and bond claims** | Notice requirements, proof of loss, cooperation clauses |
| **Disclosure to auditors and stakeholders** | Effects on financial statements, internal control reporting, and subsequent events |
| **No action / unsubstantiated** | Document reasons, restore reputations where appropriate, notify involved persons as policy and law require |

#### Remediation and root cause

- Perform root cause analysis: which controls failed, were absent, or were overridden?
- Update controls (segregation of duties, vendor onboarding verification, approval thresholds with aggregation rules, monitoring analytics, rotation and mandatory leave).
- Feed lessons into fraud risk assessment and training.
- Track remediation to completion and report to the audit committee.

---

### 13. Worked Example: Procurement Kickback Scheme

**Scenario:** A manufacturer's hotline receives an anonymous report that a procurement manager splits invoices from "Apex Facilities" to stay below a 10,000 second-approver limit, and that the vendor is personally connected to the manager. Predication was documented and counsel engaged the forensic team.

**Step 1: Initial theory and competing hypotheses**

| ID | Hypothesis | Predicted evidence if true |
| --- | --- | --- |
| H1 | Shell vendor fabricated by the manager | No real operations, no staff, no other customers, bank account controlled by manager or associate |
| H2 | Real vendor with kickbacks to the manager | Real operations, inflated or partly undelivered work, payments flowing back to the manager or relative |
| H3 | Legitimate recurring work with coincidental patterns | Delivery proof, market pricing, disclosed relationship, no benefit flow |

**Step 2: Evidence collection and tests**

| Test | Result |
| --- | --- |
| Invoice population | 14 invoices over 6 months, total 137,200, amounts between 9,400 and 9,950 |
| Clustering | 14 invoices below the limit and 1 above across all invoices from the same vendor category, ratio 14 to 1 |
| Master data matching | Vendor remittance address matches an employee master file address belonging to the manager's relative |
| Receiving evidence | Receiving reports exist for 5 of 14 invoices |
| Vendor existence | Registry shows an operating company with three staff and two other customers |
| Pricing benchmark | Billed rates exceed the median of three market quotes by about 35 percent |
| Bank tracing | Vendor account receives payments from three customers. Two transfers of 6,000 and 4,500 from the vendor account go to an account owned by the manager's spouse |

**Step 3: Theory revision**

The existence of staff and other customers reduces confidence in H1. The 35 percent pricing premium, missing delivery proof, address link, and transfers to the manager's spouse support H2. H3 loses support, because it cannot explain the transfers or the structuring.

**Step 4: Likelihood-ratio illustration [Inference]**

Prior $P(H2) = 0.20$ gives prior odds of $0.25$. Assign judgmental likelihood ratios: address link $2$, pricing premium and missing delivery $3$, transfers to spouse $12$.

$$\text{Posterior odds} = 0.25 \times 2 \times 3 \times 12 = 18$$



$$P(H2 \mid E) = \frac{18}{19} \approx 0.947$$

The likelihood ratios are subjective and the evidence items are not fully independent, so the figure illustrates relative strength, not a determination of liability.

**Step 5: Interviews**

The team interviews receiving staff (neutral), the AP clerk (corroborative), and the second approver (corroborative) before the subject. Receiving staff confirm that nobody was assigned to verify Apex deliveries. The AP clerk says the manager asked that Apex invoices be processed quickly. The subject is interviewed last with counsel's guidance and Upjohn warning. The subject says the relationship was known informally and denies any payments, and the transfer evidence is then reviewed with counsel.

**Step 6: Quantification**

Using the method in Section 10.3, net loss is 64,200 after verified value and recoveries. The related-party transfers of 10,500 (6,000 + 4,500) are tracked separately as potential ill-gotten gain.

**Step 7: Theory of the case (version 4, summarized)**

The procurement manager used authority over vendor selection and invoice approval to direct work to a vendor owned by a close relative, approved invoices as sole approver after splitting them below the second-approver limit, paid prices above market for partially or undelivered work, and received part of the proceeds through a family member's account. Controls that failed included related-party disclosure, vendor onboarding verification, aggregation of approvals by vendor, and receiving verification. Alternatives considered and rejected include the shell vendor theory and the legitimate-work theory. Open items include the full value of services delivered, the extent of any additional beneficiaries, and whether similar arrangements exist with other vendors.

**Step 8: Disposition and remediation**

Counsel advises on employment action, civil recovery against the vendor and manager, insurance notice, and criminal referral considerations. Remediation includes mandatory conflict-of-interest disclosures, vendor master verification, cumulative approval limits by vendor, receiving matching, and continuous analytics for threshold clustering.

---

### 14. Common Pitfalls

- Fixating on a single theory and ignoring disconfirming evidence
- Starting with the subject interview before analyzing records
- Failing to preserve evidence before the subject learns of the examination
- Treating red flags or Benford deviations as proof
- Presenting amount at risk as loss
- Overstating certainty or using accusatory language in reports
- Allowing the circle of knowledge to widen without need
- Conducting invasive steps without legal review of employment and privacy limits
- Leaving the theory undocumented, unversioned, or disconnected from evidence
- Failing to document why alternative explanations were rejected
- Giving legal conclusions on guilt or intent
- Mixing privileged and non-privileged work in ways that risk waiver
- Ignoring control root causes, so that fraud recurs
- Sampling without a defensible design and extrapolating beyond what the sample supports
- Neglecting to inform insurers or regulators within required timeframes

---

### 15. Engagement Checklist

1. Document predication and obtain authorization from an independent authority where management is implicated.
2. Engage through counsel where privilege is a consideration, and define scope in writing.
3. Run conflict and independence checks on every team member.
4. Assess legal limits (employment, privacy, cross-border transfers, regulator and insurer notices) before collection.
5. Preserve evidence early, without alerting, and record chain of custody and hash values.
6. Build a hypothesis register with competing benign explanations.
7. Define confirming and disconfirming tests, and run less intrusive procedures first.
8. Apply analytics with attention to statistical and practical significance.
9. Sequence interviews from neutral witnesses to the subject, and give required warnings.
10. Maintain a version-controlled theory of the case mapped to evidence and legal elements.
11. Quantify loss with transparent methods, recoveries, and sampling confidence where used.
12. Report facts, methods, limits, and alternatives considered, in neutral language.
13. Manage disposition options with counsel, and track remediation to completion.
14. Retain records according to policy and legal hold requirements.

---

**Conclusion**

Fraud examination methodology provides the discipline, and the theory of the case provides the direction. The method ensures that evidence is preserved, analyzed, and presented in a way that stands up to challenge. The theory of the case turns scattered facts into a falsifiable narrative of actors, mechanism, concealment, motive, timeline, and quantum, and it is revised whenever evidence demands. Competing hypotheses, deliberate disconfirming tests, neutral interview sequencing, transparent quantification, and version-controlled documentation protect the examination against bias and protect the organization and the individuals involved. When these elements work together, the examination yields conclusions that decision-makers can rely on to recover losses, discipline wrongdoing, satisfy regulators, and strengthen controls.

**Related Topics**

- Predication, allegation intake, and hotline triage
- Evidence preservation, legal hold, and chain of custody
- Interviewing techniques, Upjohn warnings, and admission-seeking interviews
- Forensic data analytics and Benford's Law testing
- Net worth, expenditures, and funds tracing methods
- Loss quantification and statistical sampling
- Expert witness standards and testimony preparation
- Privilege and work product in internal investigations
- Asset misappropriation, corruption, and financial statement fraud schemes
- Fraud risk assessment and control remediation
- Cross-border data privacy considerations in investigations
- Voluntary self-disclosure and cooperation with regulators
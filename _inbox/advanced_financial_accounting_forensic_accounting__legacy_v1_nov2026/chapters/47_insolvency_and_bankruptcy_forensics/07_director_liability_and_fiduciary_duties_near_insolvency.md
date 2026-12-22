## Director Liability and Fiduciary Duties near Insolvency


### Introduction and Scope

When a company approaches insolvency, the directors' decisions about continued trading, creditor payments, asset transfers, distributions and funding come under heavier legal and forensic scrutiny. Liquidators, trustees, creditors, regulators and D&O insurers examine whether directors breached fiduciary duties or incurred statutory liabilities. A forensic accountant reconstructs the financial position at each relevant date, establishes what the directors knew or should have known, and quantifies loss.

This reference covers the doctrinal framework (UK, US/Delaware, Australia, Germany, the EU and the Philippines), the head-by-head categories of liability, the insolvency-measurement toolkit, the forensic workflow and red flags, quantification methods, a worked numerical example, defences, D&O insurance and expert reporting standards.

Legal tests, section numbers and thresholds vary by jurisdiction, change over time, and are applied differently depending on the facts. This material is educational, not legal advice, and statutory citations should be verified against current texts before reliance.

**Key Points**

- Directors' fiduciary duties are owed to the company, not directly to creditors. Near insolvency, the **content** of those duties shifts so that creditors' interests must be weighed (UK, EU) or become the economic residual claimants who may sue derivatively (Delaware).
- Statutory liabilities (wrongful or insolvent trading, unlawful distributions, voidable transactions, fraudulent trading) can attach to directors personally even where no fiduciary claim would succeed.
- The decisive forensic questions are: **When** was the company insolvent or bordering on insolvency? **What** did each director know or ought to have known, and when? **What** loss flowed from the conduct, measured against a credible counterfactual?
- Hindsight bias is the main analytical risk. Conduct must be judged on information available at the time.
- Personal exposure is shaped by role (executive, finance director, non-executive), actual knowledge, reliance on advice, and the contemporaneous documentation.

---

### Core Concepts Refresher

#### Fiduciary Duties of Directors

Fiduciary duties are obligations of trust and confidence that directors owe to the company. The principal duties are:

- **Duty of care, skill and diligence**: acting with the care a reasonably prudent director would exercise. England & Wales uses a combined objective and subjective standard (Companies Act 2006 s174). Australia imposes a statutory care and diligence duty (Corporations Act 2001 s180). Delaware applies the business judgment rule (BJR), and director liability for care breaches typically requires gross negligence.
- **Duty of loyalty**: avoiding conflicts of interest, self-dealing and diversion of corporate opportunities. Insider-favouring conduct (repaying guaranteed debts, director loan accounts, related-party sales) is the central loyalty risk near insolvency.
- **Duty of good faith and oversight**: in Delaware, the *Caremark* line of cases (reinforced by *Marchand v. Barnhill*, 2019) requires directors to make a good-faith effort to implement and monitor reporting systems and to respond to red flags.
- **Duty to act within powers and for proper purposes**: powers must be exercised for the purposes for which they were conferred.
- **Duty to consider creditors' interests** (UK): preserved by Companies Act 2006 s172(3), which subordinates the duty to promote the company's success for members to any rule of law requiring directors to consider or act in creditors' interests.

#### Business Judgment Rule

The BJR is a presumption that directors acted on an informed basis, in good faith, and in the honest belief that the action served the company. It protects decisions, not the absence of decisions. It can be rebutted by evidence of conflict, bad faith, gross negligence or an uninformed process. Near insolvency, process evidence (board packs, advice obtained, alternatives considered) is what sustains the presumption.

#### Insolvency Tests

| Test | Description | Forensic evidence |
| --- | --- | --- |
| Balance sheet | Liabilities (including contingent and prospective, where the jurisdiction counts them) exceed the fair value of assets | Fair-value restatement of assets, completeness of liabilities |
| Cash flow | Inability to pay debts as they fall due | Aged payables, bank statements, cash forecasts, overdue statutory debts |
| Capital adequacy | Unreasonably small capital remaining to carry on the business | Projections, funding headroom, covenant compliance |

In England & Wales, the Insolvency Act 1986 s123 contains both a cash-flow and a balance-sheet test. For prospective liabilities, the Supreme Court in *BNY Corporate Trustee Services v Eurosail* (2013) required that the company has reached a "point of no return" [version- and fact-dependent]. In Delaware, *Quadrant Structured Products v. Vertin* (Del. Ch. 2015) treated insolvency as either a balance-sheet deficit or inability to pay debts as they come due.

#### Zone, Vicinity, and Imminence of Insolvency

"Zone of insolvency" originated in *Credit Lyonnais v. Pathe* (Del. Ch. 1991), footnote 55. Delaware later narrowed the doctrine: *North American Catholic Educational Programming Foundation v. Gheewalla* (Del. 2007) held that creditors of a company merely in the zone of insolvency have no direct fiduciary claim. Creditors of an *insolvent* corporation gain standing to sue derivatively. The UK uses "insolvent or bordering on insolvency" and "insolvent liquidation or administration probable" (*BTI 2014 LLC v Sequana SA* [2022] UKSC 25).

#### Incentive Distortions Near Insolvency

Equity can be viewed as a call option on firm value $V$ with strike equal to the face value of debt $D$. Equity holders (including shareholder-directors) therefore benefit from volatility when the company is deeply distressed, which encourages risk-shifting and "gambling for resurrection".

$$E = V_0\,N(d_1) - D\,e^{-rT}N(d_2)$$



$$d_1 = \frac{\ln(V_0/D) + \left(r + \tfrac{1}{2}\sigma_V^2\right)T}{\sigma_V\sqrt{T}}, \qquad d_2 = d_1 - \sigma_V\sqrt{T}$$

Here $N(\cdot)$ is the standard normal CDF, $r$ the risk-free rate, $T$ the debt maturity and $\sigma_V$ the asset volatility. Because $E$ increases with $\sigma_V$, directors with equity stakes or personal guarantees face conflicts that fiduciary and statutory rules are designed to police.

---

### Duty Shift Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img">
<title>Shift in Directors' Duty Focus as Solvency Deteriorates (svg_diagram)</title>
<rect x="0" y="0" width="760" height="310" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Shift in Directors' Duty Focus (svg_diagram)</text>
<rect x="20" y="50" width="170" height="130" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="105" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">1. Solvent</text>
<text x="105" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Promote success for</text>
<text x="105" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">members as a whole</text>
<text x="105" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Creditors protected by</text>
<text x="105" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">contract and capital rules</text>
<rect x="200" y="50" width="170" height="130" rx="8" fill="#fff3cd" stroke="#b8860b" stroke-width="2" />
<text x="285" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#7a5a00">2. Vicinity of insolvency</text>
<text x="285" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Creditor interests</text>
<text x="285" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">must be weighed (UK)</text>
<text x="285" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Delaware: BJR still</text>
<text x="285" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">applies, no direct claim</text>
<rect x="380" y="50" width="170" height="130" rx="8" fill="#ffd9b3" stroke="#d9622b" stroke-width="2" />
<text x="465" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#8a3a0a">3. Insolvent / inevitable</text>
<text x="465" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Creditors' interests</text>
<text x="465" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">paramount (UK)</text>
<text x="465" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Delaware: creditors may</text>
<text x="465" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">sue derivatively</text>
<rect x="560" y="50" width="180" height="130" rx="8" fill="#f8d0d0" stroke="#b71c1c" stroke-width="2" />
<text x="650" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#7f0000">4. Formal proceeding</text>
<text x="650" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Office-holder controls</text>
<text x="650" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">claims against directors</text>
<text x="650" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Wrongful trading, misfeasance,</text>
<text x="650" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">avoidance actions</text>
<line x1="20" y1="205" x2="740" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Deteriorating financial condition and increasing forensic scrutiny</text>

<text x="380" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Typical triggers: covenant breach, lender reservation of rights, going-concern doubt,</text>

<text x="380" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">statutory arrears, creditor stretching, failed refinancing, auditor emphasis of matter</text>

</svg>

The boundaries between stages are fact-sensitive and are usually established retrospectively by expert evidence, not observed in real time.

---

### Legal Framework by Jurisdiction

#### Comparative Summary

| Jurisdiction | Principal director exposures | Trigger / standard | Typical remedy |
| --- | --- | --- | --- |
| England & Wales | Wrongful trading (IA 1986 s214); fraudulent trading (s213); misfeasance (s212); breach of duty incl. creditor duty (CA 2006 s172(3)); disqualification (CDDA 1986) | Knew or ought to have concluded there was no reasonable prospect of avoiding insolvent liquidation or administration | Compensatory contribution to the insolvent estate; disqualification; criminal liability for fraud-type offences |
| US (Delaware) | Fiduciary breach (care, loyalty, good faith); unlawful dividends (8 Del. C. §174); fraudulent transfer and preference actions (Bankruptcy Code §§544, 547, 548, 550) | Insolvency gives creditors derivative standing; BJR rebutted by gross negligence, bad faith or conflict | Damages; disgorgement; director liability for unlawful distributions; avoidance and recovery |
| Australia | Insolvent trading (Corporations Act s588G); care and diligence (s180); good faith (s181); creditor-defeating dispositions (s588FDB); director penalty notices | Company insolvent when debts incurred and reasonable grounds to suspect insolvency | Compensation equal to loss from debts incurred while insolvent; civil penalties; personal liability for tax and super |
| Germany | Duty to file for insolvency (InsO §15a); payment ban after insolvency (InsO §15b) | Illiquidity (three weeks) or over-indebtedness (six weeks) | Personal liability to restore improper payments |
| EU (Directive 2019/1023, Art. 19) | Duties when insolvency is likely | Likelihood of insolvency | Member-state implementation varies |
| Philippines | Solidary liability for willful assent to unlawful acts, gross negligence or bad faith (RCC Sec. 31); self-dealing and disloyalty (RCC Secs. 32–34); trust fund doctrine; fraudulent insolvency (Revised Penal Code Art. 314); FRIA (RA 10142) avoidance and offences | Bad faith, gross negligence, patently unlawful acts | Damages (solidary); criminal penalties; rescission of transactions |

#### England and Wales

- **Wrongful trading (IA 1986 s214)**: liability arises where, after a point in time, the director knew or ought to have concluded there was no reasonable prospect of avoiding insolvent liquidation or administration. The "ought to have concluded" test uses the facts a reasonably diligent person with both the general knowledge, skill and experience reasonably expected of a person in that role and the director's **actual** knowledge, skill and experience would have known (s214(4)). The statutory defence is that the director took **every step** to minimise potential loss to creditors (s214(3)). The remedy is a contribution to the estate as the court thinks proper, and the courts treat it as compensatory, not penal (*Re Produce Marketing Consortium (No 2)*, 1989). See also *West Mercia Safetywear v Dodd* (1988) on the interaction with fiduciary duties and *Re Continental Assurance* (2001) on quantification via net-deficiency increase.
- **Fraudulent trading (s213)**: requires intent to defraud creditors, which is a dishonesty standard. It can yield a punitive element.
- **Misfeasance (s212)**: allows the office-holder to pursue directors for breach of fiduciary or other duty.
- **Creditor duty**: *BTI 2014 LLC v Sequana SA* [2022] UKSC 25 confirmed that directors must consider creditors' interests where the company is insolvent or bordering on insolvency, or where insolvent liquidation or administration is probable. The weight given to creditors increases as insolvency nears, and creditors' interests become paramount when insolvency is unavoidable. The duty is owed to the company, and the shareholders' ability to ratify is curtailed as creditors' interests become engaged.
- **Avoidance provisions**: transactions at an undervalue (s238), preferences (s239, with a "desire to prefer" requirement and a presumption for connected persons), transactions defrauding creditors (s423). *Re MC Bacon* (1990) is the leading authority on the "desire" element. A guarantor-director whose liability is reduced by a payment to a guaranteed creditor can be treated as a person to whom a preference was given, which engages the connected-person lookback and presumption.
- **Criminal offences**: IA 1986 ss206–211 (fraud in anticipation of winding up, transactions in fraud of creditors, misconduct in the course of winding up, falsification of books).
- **Attribution of director fraud**: *Bilta (UK) Ltd v Nazir (No 2)* [2015] UKSC 23 limited the use of illegality defences against a company's claims against its own rogue directors.
- **Disqualification**: Company Directors Disqualification Act 1986, with the insolvency practitioner required to report on director conduct.

#### United States (Delaware and Federal)

- **Creditors' standing**: *Gheewalla* (Del. 2007) confirmed no direct creditor claim in the zone of insolvency and derivative standing upon insolvency. *Quadrant* (Del. Ch. 2015) added that directors of an insolvent corporation do not owe creditors a duty to maximise creditor value or to shut the business down. The directors retain discretion to pursue risky strategies in good faith for the benefit of the company as a whole.
- **Deepening insolvency**: rejected as an independent cause of action in Delaware (*Trenwick America Litigation Trust v. Ernst & Young*, Del. Ch. 2006, aff'd 2007). Other courts differ [jurisdiction-dependent].
- **Residual claimants**: *In re Trados* (Del. Ch. 2013) holds directors owe duties to the corporation for the benefit of residual claimants (typically common stockholders) when solvent.
- **Exculpation**: 8 Del. C. §102(b)(7) can exculpate directors (and, since 2022, certain officers) from monetary liability for duty-of-care breaches, but not for loyalty breaches, bad faith or unlawful dividends.
- **Unlawful dividends and repurchases**: 8 Del. C. §174 imposes joint and several liability on directors who willfully or negligently approve them, subject to good-faith reliance defences (§141(e)).
- **Bankruptcy avoidance**: preferences (§547: 90 days, one year for insiders), constructive and actual fraudulent transfers (§548: two years; state UVTA often reaches back four years), recovery from transferees (§550).
- **Insider transactions**: reviewed for entire fairness (fair dealing and fair price).
- **Trust-fund taxes**: the IRC §6672 "responsible person" penalty can impose personal liability for unpaid withheld payroll taxes.

#### Australia

- **Insolvent trading (s588G)**: a director who fails to prevent the company incurring a debt while insolvent, where there are reasonable grounds to suspect insolvency, is liable for the loss. Statutory presumptions of insolvency apply where financial records were not properly kept (s588E).
- **Defences (s588H)**: reasonable grounds to expect solvency, reliance on a competent and reliable person, absence from management due to illness, and taking all reasonable steps to prevent the debt being incurred.
- **Safe harbour (s588GA)**: protects a director who develops a course of action reasonably likely to lead to a better outcome for the company than immediate administration or liquidation, provided conditions are met (including payment of employee entitlements and tax reporting compliance) [verify current conditions and any reform].
- **Creditor-defeating dispositions (s588FDB)** and **director penalty notices** (personal liability for PAYG withholding and superannuation guarantee amounts).

#### Germany and the EU

- **Germany**: InsO §15a obliges managing directors to file for insolvency without undue delay and within three weeks of illiquidity or six weeks of over-indebtedness. InsO §15b prohibits payments after insolvency except those compatible with the care of a prudent business manager. Directors must repay prohibited payments personally.
- **EU Directive 2019/1023 (Art. 19)**: where insolvency is likely, directors must have due regard to creditors', equity holders' and other stakeholders' interests, take reasonable steps to avoid insolvency, and avoid deliberate or grossly negligent conduct that threatens the viability of the business.

#### Philippines

- **Revised Corporation Code (RA 11232)**: directors who willfully and knowingly vote for or assent to patently unlawful acts, or are guilty of gross negligence or bad faith in directing the corporation's affairs, are solidarily liable for resulting damages (Sec. 31). Related provisions address dealings between directors and the corporation, interlocking directors, and disloyalty and corporate opportunities (Secs. 32–34) [section numbering to be verified against the current text].
- **Trust fund doctrine**: corporate assets are regarded as a trust fund for the benefit of creditors, restricting distributions to stockholders that impair capital. Dividends may be declared only out of unrestricted retained earnings.
- **FRIA (RA 10142)**: governs rehabilitation and liquidation, with avoidance and rescission of certain pre-commencement transactions and offences for fraudulent conduct.
- **Revised Penal Code Art. 314** penalises fraudulent insolvency (absconding with property to the prejudice of creditors).
- Whether Philippine courts would adopt a *Sequana*-style creditor-duty shift is [Inference: no settled authority identified]. Existing statutory and trust-fund principles already constrain insider-favouring conduct.

---

### Heads of Director Exposure

| Head | Core question | Typical forensic output |
| --- | --- | --- |
| Wrongful / insolvent trading | When did the director know or ought to have known? What was the loss from continuing? | Insolvency date opinion; net-deficiency increase vs counterfactual |
| Fraudulent trading / fraudulent conveyance | Was there intent to defraud or hinder creditors? | Tracing, intent indicators, badges of fraud |
| Breach of fiduciary duty (care, loyalty, good faith) | Was the decision-making process sound and conflict-free? | Board process review, conflict mapping, loss quantification |
| Unlawful distributions | Were dividends or buybacks lawful when paid? | Distributable-reserves recalculation from properly prepared accounts |
| Preferences | Did payments favour a creditor, especially insiders or guaranteed creditors? | Payment-pattern analysis, hypothetical liquidation dividend |
| Transactions at undervalue | Was consideration adequate? | Valuation of transferred assets at transaction date |
| Statutory personal liabilities | Tax, payroll, pension, environmental | Liability schedules, "responsible person" analysis |
| Criminal conduct | Concealment, falsification, fraud | Evidence preservation, referral protocols |
| Disqualification | Is conduct unfit for director office? | Conduct report support |

---

### Insolvency Measurement Toolkit

#### Balance-Sheet Net Position

$$NP_t = A^{FV}_t - L_t$$

Where $A^{FV}_t$ is the fair value of assets at date $t$ (restated from book values, for example inventory obsolescence, receivable impairment, intangible write-downs) and $L_t$ is total liabilities including contingent and prospective items as the jurisdiction requires. Insolvency on this test is $NP_t < 0$.

#### Cash-Flow Liquidity Gap

$$LG_t = \sum \text{Debts due at } t - \left(\text{Cash}_t + \text{Committed available facilities}_t\right)$$

A persistent $LG_t > 0$ that cannot be cured by reasonable means (asset sales, new committed funding) evidences cash-flow insolvency. Overdue statutory debts and supplier arrears beyond agreed terms are corroborating indicators.

#### Creditor Stretching: Days Payable Outstanding

$$DPO = \frac{AP}{COGS} \times 365$$

A sharp rise in $DPO$ without renegotiated terms suggests the company is financing operations with unpaid creditors, which is relevant to insolvent-trading and wrongful-trading analyses.

#### Altman Z''-Score (Non-Manufacturer / Private Firm Variant)

$$Z'' = 6.56X_1 + 3.26X_2 + 6.72X_3 + 1.05X_4$$

| Variable | Definition |
| --- | --- |
| $X_1$ | Working capital / total assets |
| $X_2$ | Retained earnings / total assets |
| $X_3$ | EBIT / total assets |
| $X_4$ | Book value of equity / total liabilities |

Commonly cited zones are $Z'' < 1.1$ (distress), $1.1 \le Z'' \le 2.6$ (grey) and $Z'' > 2.6$ (safe). The score is a screening aid and not a legal test of insolvency. It is based on book values and can lag fair-value insolvency.

#### Coverage and Leverage Metrics

$$ICR = \frac{EBIT}{\text{Interest expense}}, \qquad DSCR = \frac{\text{Cash flow available for debt service}}{\text{Scheduled principal and interest}}$$

#### Going-Concern Frameworks

- IFRS: management assesses going concern for at least twelve months from the reporting date (IAS 1).
- US GAAP: ASC 205-40 requires evaluating whether substantial doubt exists about the ability to continue as a going concern within one year after the financial statements are issued.
- Auditors apply ISA 570 (Revised). A material uncertainty paragraph, emphasis of matter or going-concern qualification is strong evidence of director knowledge from its date.

---

### Forensic Engagement Workflow

```mermaid
flowchart TD
    A["Engagement received: liquidator, creditors, insurer, regulator, or board"] --> B["Scope and legal framework: jurisdiction, claims, limitation periods"]
    B --> C["Collect records: ledgers, board packs, emails, bank statements, lender correspondence"]
    C --> D["Reconstruct financials and cash flow at each look-back date"]
    D --> E["Apply insolvency tests: balance sheet, cash flow, capital adequacy"]
    E --> F{"Insolvent or bordering on insolvency at date t?"}
    F -- "No" --> G["Document solvency evidence and exclude date t from the liability analysis"]
    F -- "Yes" --> H["Map director knowledge: what was known or ought to have been known"]
    H --> I["Test conduct: continued trading, payments, transfers, dividends, related-party deals"]
    I --> J["Quantify loss by head of claim and adjust for causation and overlap"]
    J --> K["Assess defences and mitigation steps actually taken"]
    K --> L["Report: findings, assumptions, sensitivities, limitations"]
```

#### Evidence Sources

- Statutory and management accounts, audit files and going-concern memoranda
- Board and committee minutes, board packs, and cash-flow forecasts (including 13-week cash-flow models)
- Lender correspondence: covenant compliance certificates, waiver requests, reservation-of-rights letters, default notices
- Bank statements and payment runs (for payment-pattern and preference analysis)
- Email and messaging data (subject to legal privilege and data-protection rules)
- Tax filings, payroll records, creditor statements and supplier correspondence
- Director loan account ledgers, related-party registers, guarantee documents
- Advisor reports (restructuring, legal, valuation) and evidence of advice acted on or ignored

#### Establishing the Insolvency Date and Knowledge Date

Two dates are analytically distinct:

1. **Objective insolvency date**: the first date on which a recognised test is failed on restated data.
2. **Knowledge date (per director)**: the first date on which the director knew, or in an objective standard ought to have concluded, that insolvent liquidation was unavoidable or that insolvency was probable.

The knowledge date can be later than the objective insolvency date and differs by role. A finance director with direct access to cash forecasts typically has an earlier knowledge date than a non-executive director relying on management reporting, although non-executives are not excused from inquiry when red flags arise.

---

### Red Flags and Forensic Procedures

| Indicator | Forensic procedure | Significance |
| --- | --- | --- |
| Rising DPO and aged payables beyond terms | Aged creditor trend analysis; supplier statements | Financing through unpaid creditors; insolvent-trading debts |
| Missed statutory payments (payroll tax, VAT/GST, pensions) | Tax authority account reconciliation | Cash-flow insolvency evidence; personal liability triggers |
| Covenant breaches, waiver requests, lender reservation of rights | Lender file review; covenant recomputation | Knowledge date evidence |
| Auditor going-concern emphasis or qualification | Audit file and management representation review | Strong knowledge evidence |
| Dividends, bonuses, or director-loan repayments shortly before failure | Distributable-reserves recalculation; DLA analysis | Unlawful distribution; preference; breach of loyalty |
| Sales of assets to related parties | Valuation at transaction date; market testing | Undervalue; creditor-defeating dispositions |
| Preferential payments to guaranteed or connected creditors | Payment-run analysis; hypothetical liquidation dividend | Preference; loyalty breach |
| Window dressing, revenue pull-forward, inventory inflation | Cut-off testing, credit-note analysis, stock counts | Misleading information to lenders and creditors |
| Late or missing statutory accounts and records | Record-keeping compliance review | Statutory insolvency presumptions (Australia); conduct reports |
| Departure of finance staff, advisers or auditors | HR and appointment records, resignation letters | Possible warning signals |
| Phoenix patterns: transfer of business to a new entity | Asset and contract migration trace; valuation | Creditor-defeating transfers; disqualification |

#### Analytical Techniques

- **Look-back balance-sheet reconstruction** at monthly or quarterly intervals, restating to fair value and, separately, to break-up (liquidation) value.
- **Cash-flow reconstruction** from bank data, identifying payment sequencing and payee categories.
- **Payment-pattern analytics**: timing, amounts, and payee concentration; comparison of payments to related versus unrelated creditors; Benford-style screening for anomalous payment amounts [screening aid only, not proof].
- **Related-party mapping** of counterparties against director and shareholder interests.
- **Counterfactual modelling**: what the estate would have looked like had trading ceased, a formal process begun, or a lawful alternative (e.g., a restructuring) been pursued.

---

### Quantifying Exposure

#### Wrongful Trading: Net-Deficiency Method

Net deficiency $ND$ is liabilities minus asset realisable value ($ND = L - A$). The measure of loss is the increase in net deficiency compared to the position that would have existed had the company ceased trading at the knowledge date $T_0$:

$$C_{WT} = ND_{\text{actual}}(T_1) - \left[ND_{BU}(T_0) + W\right]$$

Where $T_1$ is the date of formal insolvency, $ND_{BU}(T_0)$ is net deficiency at $T_0$ on a **break-up** basis (so that both sides of the comparison use consistent bases) and $W$ is the cost of winding down at $T_0$ (redundancies, onerous contract exits, premises costs). Courts retain discretion over the final contribution figure, and the expert's number is an input to that discretion.

#### Insolvent Trading (Australian-style): Debts Incurred While Insolvent

$$C_{IT} = \sum_{i} d_i \cdot \mathbf{1}\left[t_i > t_{ins}\right]$$

Where $d_i$ is the amount of unsecured debt incurred at time $t_i$, and $t_{ins}$ is the insolvency date. Loss calculations in practice consider the creditor's net loss after any dividend.

#### Unlawful Distribution

$$E = \max\left(0,\; \text{Dividend} - RE_{\text{distributable}}\right)$$

Where $RE_{\text{distributable}}$ is the lawful distributable amount (for example realised profits less realised losses in the UK, unrestricted retained earnings in the Philippines) measured from properly prepared accounts at the relevant date. Solvency at payment is a separate question from legality of distribution.

#### Preference Benefit

$$B = R - \theta R$$

Where $R$ is the amount received by the preferred creditor and $\theta$ is the expected liquidation dividend rate for unsecured creditors. $B$ approximates the advantage gained over what the creditor would have received in an orderly liquidation.

#### Causation, Overlap and Mitigation

- Isolate losses attributable to external shocks (market prices, regulatory change) from those flowing from the conduct under review.
- Avoid double counting across heads (for example, a payment that is both a preference and a breach of loyalty).
- Credit new value, profitable trading contribution and steps genuinely taken to minimise creditor loss.
- Present sensitivity ranges, particularly for the knowledge date, which is usually the most influential assumption.

---

### Worked Example

**Example**

Meridian Components Ltd (hypothetical) is a manufacturer with a 30 September year-end for management reporting. Amounts are in $000. Three directors served throughout: Director A (CEO and 60% shareholder, personal guarantor of the Northgate Bank overdraft), Director B (CFO) and Director C (non-executive, resigned 20 January 2026). The company entered creditors' voluntary liquidation on 15 April 2026. The liquidator instructs a forensic accountant.

#### Fair-Value Balance Sheet Test

| Date | Fair-value assets | Liabilities | Net position |
| --- | --- | --- | --- |
| 31 Mar 2025 | 12,400 | 9,800 | +2,600 |
| 30 Jun 2025 | 11,900 | 10,900 | +1,000 |
| 30 Sep 2025 | 10,700 | 11,600 | -900 |
| 31 Dec 2025 | 9,300 | 12,100 | -2,800 |
| 31 Mar 2026 | 7,900 | 12,500 | -4,600 |

The first balance-sheet insolvency date on a fair-value basis is 30 September 2025. Book equity at that date was still positive (+200) because book assets (11,800) exceeded fair-value assets (10,700) by 1,100 of unrecognised impairments (obsolete inventory and doubtful receivables). This is a typical pattern: book solvency masking fair-value insolvency.

#### Distress Scoring and Creditor Stretching

```python
def altman_z_double_prime(wc, re, ebit, equity, ta, tl):
    x1, x2, x3, x4 = wc / ta, re / ta, ebit / ta, equity / tl
    return 6.56 * x1 + 3.26 * x2 + 6.72 * x3 + 1.05 * x4

def zone(z):
    return "distress" if z < 1.1 else "grey" if z <= 2.6 else "safe"

snapshots = {
    "2025-03-31": dict(wc=1800, re=1900, ebit=1200, equity=3400, ta=13200, tl=9800),
    "2025-09-30": dict(wc=-500, re=-1300, ebit=-600, equity=200, ta=11800, tl=11600),
}
for d, s in snapshots.items():
    z = altman_z_double_prime(**s)
    print(d, round(z, 2), zone(z))

# Wrongful trading quantum (net-deficiency method, break-up basis)
actual_nd_end = 5400          # net deficiency at 15 Apr 2026 (break-up)
nd_breakup_t0 = 2100          # net deficiency at 31 Oct 2025 (break-up)
wind_down_costs = 650
hyp_nd_t0 = nd_breakup_t0 + wind_down_costs
print("Wrongful trading quantum:", actual_nd_end - hyp_nd_t0)
```

**Output**



```
2025-03-31 2.34 grey
2025-09-30 -0.96 distress
Wrongful trading quantum: 2650
```

Days payable outstanding rose from about 48 days at 31 March 2025 (AP 2,000; trailing COGS 15,200) to about 97 days at 31 March 2026 (AP 3,700; trailing COGS 13,900), indicating the company was funding itself from unpaid creditors during the decline.

#### Event Timeline

| Date | Event | Forensic relevance |
| --- | --- | --- |
| 31 Dec 2024 | Retained earnings 1,800 | Baseline distributable reserves |
| 15 Jun 2025 | Dividend of 1,500 paid; interim accounts show distributable reserves of 1,100 | Unlawful distribution of 400 |
| 30 Sep 2025 | First fair-value insolvency; Z'' of -0.96 | Objective insolvency date |
| 14 Oct 2025 | Board minute records covenant breach, lender reservation of rights and a forecast funding shortfall from December | Knowledge date for Directors A and B |
| 20 Jan 2026 | Director C resigns | Relevant to duration of Director C's exposure; resignation alone is not a defence for prior conduct |
| 12 Feb 2026 | 400 repaid to Northgate Bank (unsecured overdraft guaranteed by Director A) while trade creditors were aged beyond 90 days | Potential preference benefiting a guarantor-director |
| 15 Apr 2026 | Creditors' voluntary liquidation | Formal insolvency date $T_1$ |

#### Quantification by Head

**1. Unlawful dividend**

$$E = \max(0,\; 1500 - 1100) = 400$$

The dividend passed a cash-based solvency check at 30 June 2025 (fair-value net position remained positive at +1,000), but it exceeded distributable reserves at the date of payment. Legality and solvency are separate tests. Recovery routes depend on jurisdiction: director liability for the breach, and in some jurisdictions recovery from shareholders who knew or had reason to know of the contravention. Director A received 60% of the dividend.

**2. Preference (Northgate Bank repayment)**

With an assumed unsecured liquidation dividend rate $\theta = 7\%$:

$$B = 400 - 0.07 \times 400 = 372$$

Director A's personal guarantee was reduced by the payment, which raises the question of desire to prefer and, in the UK, engages the connected-person presumption. The estate's primary remedy is recovery from the preferred person. Director A's exposure is for the benefit received up to the guarantee reduction (up to 400).

**3. Wrongful trading: knowledge-date sensitivity**

| Assumed knowledge date $T_0$ | $ND_{BU}(T_0)$ | Wind-down cost $W$ | Hypothetical $ND$ | Actual $ND(T_1)$ | $C_{WT}$ |
| --- | --- | --- | --- | --- | --- |
| 30 Sep 2025 (first insolvency) | 1,500 | 700 | 2,200 | 5,400 | 3,200 |
| 31 Oct 2025 (board minute of 14 Oct) | 2,100 | 650 | 2,750 | 5,400 | 2,650 |
| 31 Jan 2026 (lender default notice) | 3,900 | 600 | 4,500 | 5,400 | 900 |

The central case is 2,650. The range from 900 to 3,200 shows that the knowledge date drives the quantum, so it must be supported by contemporaneous evidence and explicit assumptions.

#### Exposure Summary and Insurance Context

| Head | Central estimate | Principal directors exposed | Notes |
| --- | --- | --- | --- |
| Wrongful trading | 2,650 | A, B (C to 20 Jan 2026 depending on knowledge and reliance) | Court discretion; defence of every step taken to minimise loss |
| Unlawful dividend | 400 | Directors who approved; A as primary recipient | Independent of the wrongful-trading period |
| Preference benefit | 372 to 400 | A | Preference does not change net deficiency; it redistributes among creditors |

Headline exposure is approximately 3,450 before defences, against a D&O policy limit of 3,000 that is eroded by defence costs. The heads are largely distinct in quantum, though courts avoid double recovery. Intentional-misconduct and insolvency-related exclusions may restrict cover for some heads.

**Conclusion**

The forensic analysis supports an insolvency-date opinion of 30 September 2025 and a central knowledge date of 14 October 2025 for the executive directors. It supports a wrongful-trading quantum of 2,650 (sensitivity range 900 to 3,200), a 400 unlawful distribution and a preference benefit of 372 to 400. These figures are inputs to legal advice and judicial discretion, not determinations of liability.

---

### Defences and Mitigation

| Defence or mitigation | Mechanism | Evidence required |
| --- | --- | --- |
| Reasonable prospect of avoiding insolvency | Rebuts the knowledge element for wrongful trading | Credible forecasts, committed financing, bona fide restructuring plans |
| Every step to minimise loss to creditors (UK s214(3)) | Statutory defence | Board decisions to curtail spending, secure advice, preserve assets, engage creditors |
| Business judgment rule (Delaware) | Presumption of good-faith, informed decision | Informed process, disinterestedness, documented deliberation |
| Good-faith reliance on experts and officers (8 Del. C. §141(e); Aus s588H(2)) | Statutory protection for reliance on competent advice | Competence of adviser, scope of information provided, reasonableness of reliance |
| Safe harbour (Aus s588GA) | Protection for a course of action reasonably likely to produce a better outcome | Documented plan, adviser involvement, compliance with employee entitlements and tax reporting conditions |
| Exculpation (8 Del. C. §102(b)(7)) | Bars monetary liability for duty-of-care breaches | Charter provision; not available for loyalty, bad faith or unlawful dividends |
| Relief for honest and reasonable conduct (e.g., UK CA 2006 s1157) | Court discretion to excuse | Honesty and reasonableness; fairness in all the circumstances |
| Causation and counterfactual challenge | Reduces quantum | Expert evidence that loss would have occurred in any event or that cessation would not have improved the outcome |
| Limitation | Time bar | Jurisdiction-specific periods; commencement and accrual issues |
| Illegality / in pari delicto (US) | Argued against trustee claims where the company participated in the wrongdoing | Highly jurisdiction-dependent, subject to adverse-domination and rogue-director exceptions |

Resignation does not extinguish liability for earlier conduct, and may itself be scrutinised if it appears designed to avoid responsibility while problems remained unresolved.

---

### D&O Insurance and Indemnification

- **Coverage structure**: Side A covers directors personally where the company cannot or will not indemnify (the key protection in insolvency). Side B reimburses the company for indemnification. Side C covers the entity for securities claims.
- **Common limitations**: exclusions for deliberate fraud (usually with final-adjudication wording), insured-versus-insured exclusions (with carve-outs for insolvency office-holder claims in many policies), insolvency exclusions, and notification deadlines. Policy wording governs.
- **Defence cost erosion**: most policies pay defence costs within the limit, reducing funds available for settlement.
- **Priority of payments and estate ownership**: in some jurisdictions, disputes arise over whether policy proceeds belong to the bankruptcy estate or are reserved for individual directors [jurisdiction-dependent].
- **Run-off cover**: should be assessed before or at insolvency to preserve cover for claims made after the formal process begins.
- **Corporate indemnities**: company indemnities to directors are of limited practical value against an insolvent estate, and statutory restrictions often prohibit indemnifying certain liabilities.

---

### Evidence, Reporting and Expert Standards

- **Independence and duty to the tribunal**: in England & Wales, expert evidence is governed by CPR Part 35 and Practice Direction 35, which establish an overriding duty to the court. In the US, Federal Rule of Evidence 702 and the *Daubert* standard govern admissibility. Australian Federal Court practice is set by its Expert Evidence Practice Note.
- **Professional standards**: the AICPA Statement on Standards for Forensic Services (SSFS No. 1), ACFE guidance, and in the UK the R3/insolvency profession's Statement of Insolvency Practice 2 (SIP 2) on office-holder investigations.
- **Report content**: instructions received, documents reviewed, assumptions, methodology, tests applied at each date, sensitivities, limitations, and any matters outside expertise (legal conclusions on duty or breach are for the court).
- **Evidence integrity**: preserve forensic images of email and accounting systems, maintain chain of custody, and respect privilege and data-protection restrictions.
- **Distinguishing fact, inference and opinion**: clearly label restated figures, estimates and assumptions. Cash-flow reconstruction from bank data is factual. A fair-value restatement or a hypothetical liquidation dividend rate is an opinion or estimate.

---

### Director Protocol for Financially Distressed Companies

1. **Obtain a current, reliable financial picture**: rolling 13-week cash flow, fair-value balance sheet, covenant headroom, creditor ageing, statutory-payment status.
2. **Define triggers and escalate**: set board-level triggers (for example, forecast breach within 8 weeks, statutory arrears, lender default notice) that mandate meetings and professional advice.
3. **Take independent legal and restructuring advice early**, and record what was asked, what was advised and how the board responded.
4. **Hold frequent, minuted board meetings** that record information considered, alternatives assessed, creditor-interest analysis and reasons for decisions.
5. **Stop or tightly control value leakage**: dividends, bonuses, management fees, director loan repayments, related-party transactions, asset transfers.
6. **Treat creditors even-handedly**: avoid favouring guaranteed, connected or personally important creditors. Maintain a payment-prioritisation policy that can be justified to a liquidator.
7. **Keep statutory compliance current**: tax, payroll, pension and filing obligations, and accurate books and records.
8. **Communicate honestly** with lenders, key suppliers and employees. Avoid statements or accounting treatments that may mislead.
9. **Consider formal options in time**: restructuring plans, safe-harbour processes, administration or liquidation, rather than defaulting to continued trading.
10. **Non-executive directors**: demand information, test management assurances and record challenge. Resigning does not remove accountability for earlier decisions.

---

### Common Pitfalls

- **Hindsight bias**: judging decisions by outcomes. The correct frame is information available when the decision was made.
- **Conflating legality of a dividend with solvency at payment** (they are separate tests).
- **Using book equity as a proxy for solvency**, ignoring fair-value impairments and unrecorded liabilities.
- **Mixing valuation bases** (going-concern for one date, break-up for another) in net-deficiency comparisons.
- **Single-date insolvency conclusions** without sensitivity analysis on the knowledge date.
- **Ignoring role differentiation**: applying one knowledge date to all directors.
- **Overlooking connected-party effects** (guarantees, director loan accounts, shareholder-director incentives).
- **Treating Z-scores or ratios as legal proof** of insolvency.
- **Double counting** loss across overlapping heads of claim.
- **Presenting legal conclusions as expert findings** when they are reserved for the court.

**Conclusion**

Near insolvency, directors face a shifting duty structure and a set of overlapping statutory liabilities. The forensic accountant's contribution is to establish, on restated financial data, when the company crossed key insolvency thresholds, what each director knew and when, what conduct followed, and what loss resulted against a defensible counterfactual. Sound outcomes depend on rigorous date-by-date reconstruction, consistent valuation bases, role-specific knowledge analysis, transparent sensitivities and clear separation of factual findings from legal conclusions.

**Related Topics**

- Wrongful trading and insolvent trading quantum models in depth
- Preference, undervalue and fraudulent transfer (voidable transaction) analysis
- Going-concern assessment under IAS 1, ASC 205-40 and ISA 570
- Asset tracing, phoenix companies and creditor-defeating dispositions
- Director disqualification and conduct reporting
- D&O insurance claims in insolvency and coverage disputes
- Forensic valuation: break-up versus going-concern bases
- Capital maintenance, distributable reserves and unlawful distributions
- Restructuring frameworks and safe-harbour regimes
- Expert witness practice and report writing in insolvency litigation
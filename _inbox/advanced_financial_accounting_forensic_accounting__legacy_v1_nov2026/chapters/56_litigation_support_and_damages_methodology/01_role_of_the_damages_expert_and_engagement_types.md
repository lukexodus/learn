## Role of the Damages Expert and Engagement Types


A damages expert converts a legal theory of harm into a defensible financial figure. The expert is usually a forensic accountant, valuation specialist, or economist. The expert's task is to estimate what a claimant's financial position would have been absent the alleged wrong (the "but-for" world) and compare it with the actual position. The expert does not decide who is liable, and the expert's value depends on independence, transparent method, and reliable data.

This reference covers the expert's function, the legal and professional frameworks that govern it, the main engagement types (consulting, testifying, court-appointed, joint, and expert determination), the engagement lifecycle, and the risks that decide whether an opinion is admitted or excluded. It is written for US federal practice, England and Wales, and international arbitration, with US and UK rules compared throughout. Rules and court practice vary by jurisdiction and change over time, and this is educational content, not legal advice. The position is stated as of 17 November 2026.

**Key Points**

- The expert quantifies loss under assumptions supplied by counsel (typically that liability exists) and the legal damages measure. The expert should not advocate.
- The same professional may play very different roles. Consulting experts are generally protected from disclosure, testifying experts are heavily disclosed, and neutral experts owe duties to the court or tribunal or to both parties.
- Engagement terms, such as who retains the expert, how communications are handled, and how AI tools may be used, determine privilege, discoverability, and credibility.
- Admissibility turns on reliable method and data, not on the credentials of the expert alone.
- Expert use of generative AI is now an active area of court scrutiny in both the US and the UK.

### The Function of a Damages Expert

**Core tasks**

1. **Define the loss scenario.** Identify the actual world (what happened) and the but-for world (what would have happened without the alleged wrongful act).
2. **Select a damages measure consistent with the legal claim.** Examples include lost profits, diminution in value, reliance damages, disgorgement of the defendant's profits, and reasonable royalties.
3. **Gather and test data.** Use financial statements, management accounts, contracts, industry data, and projections, and test them for reliability.
4. **Build the model.** Estimate the but-for cash flows, adjust for avoided costs and mitigation, discount or compound to a valuation date, and add interest where legally permitted.
5. **Test sensitivity.** Show how the result varies with key assumptions.
6. **Communicate.** Prepare reports, support depositions and hearings, and explain the work to non-specialists.

**General model.** For lost profits, the loss in period $t$ can be written:

$$L_t = \left(R^{BF}_t - R^{A}_t\right) \times m - M_t$$

where $R^{BF}_t$ is but-for revenue, $R^{A}_t$ is actual revenue, $m$ is the incremental (contribution) margin on the lost revenue, and $M_t$ is any mitigation benefit not already reflected in actual results. The present value at the valuation date is:

$$PV = \sum_{t=1}^{T} \frac{L_t}{(1+r)^t}$$

where $r$ reflects the risk of the lost cash flows. Past losses are typically brought forward with interest rather than discounted. Whether and how interest is awarded is a legal question.

**What the expert does not do**

- Decide liability or causation as a legal conclusion. Counsel supplies the liability assumption, and the expert may need to test whether the damage claimed is consistent with the causal theory.
- Advise on the law. The expert should obtain the legal framework (damages measure, certainty standard, mitigation duty) from counsel and state it as an assumption.
- Act as an advocate. The expert's role is to assist the trier of fact, and persuasion comes from method, not from tone.

### Legal and Professional Frameworks

#### United States

| Source | Relevance |
| --- | --- |
| Federal Rule of Evidence (FRE) 702 | Governs admissibility of expert opinion. The 2023 amendment clarified that the proponent must show it is more likely than not that the requirements are met, and that the opinion reflects a reliable application of method to the facts. The amendment took effect on 1 December 2023. |
| *Daubert v. Merrell Dow* (1993); *General Electric v. Joiner* (1997); *Kumho Tire v. Carmichael* (1999) | Judge as gatekeeper. *Kumho Tire* extends gatekeeping to technical and other specialised (non-scientific) knowledge, which includes accounting and finance. *Joiner* allows exclusion where there is too great an analytical gap between data and opinion. |
| *Frye* standard | Some states require general acceptance in the relevant field. California's *Sargon Enterprises v. USC* (2012) applies gatekeeping to lost-profits experts. |
| FRE 703, 704, 705 | Reliance on facts or data experts reasonably rely on in the field, ultimate-issue opinions, and disclosure of bases. |
| FRE 706 | Court-appointed experts. |
| Federal Rule of Civil Procedure (FRCP) 26(a)(2) | Disclosure of retained experts, with a written report covering opinions and their bases, facts or data considered, exhibits, qualifications, publications from the previous 10 years, testimony list for the previous four years, and compensation. Non-retained experts disclose under 26(a)(2)(C). |
| FRCP 26(b)(4) | Drafts of reports are protected (B). Attorney-expert communications are protected except for compensation, facts or data counsel provided that the expert considered, and assumptions counsel provided that the expert relied on (C). Consulting experts who are not expected to testify are protected absent exceptional circumstances (D). |
| *Comcast Corp. v. Behrend* (2013) | In class actions, the damages model must be consistent with the liability theory. [jlellis](https://jlellis.net/wp-content/uploads/2026/05/AI_Expert_Witness_Handout-.pdf) |

Disclosure timing under FRCP 26(a)(2)(D), absent a stipulation or court order, is generally at least 90 days before trial, with rebuttal expert disclosures within 30 days after the other side's disclosure.

#### England and Wales

- **CPR Part 35 and Practice Direction 35.** Expert evidence is restricted to what is reasonably required to resolve the proceedings, and permission is needed (CPR 35.1, 35.4). The expert's overriding duty is to the court. Practice Direction 35 states that expert evidence should be the independent product of the expert, uninfluenced by the pressures of litigation, and should be objective and unbiased. [fenwickelliott](https://fenwickelliott.com/sites/default/files/insight_issue_39.pdf)
- **Report form.** Reports must contain a statement of truth and a declaration of understanding of the duty to the court. Instructions are not privileged, but disclosure of the substance of instructions is ordered only where there are reasonable grounds to consider the statement of instructions inaccurate or incomplete (CPR 35.10(4)).
- **Single joint expert (SJE).** The court can direct that one expert be instructed by both sides (CPR 35.7).
- **Pre-hearing mechanisms.** Written questions to experts (CPR 35.6), meetings and joint statements (CPR 35.12), and concurrent evidence, where opposing experts give their evidence concurrently under section 11 of Practice Direction 35. [ewi](https://www.ewi.org.uk/News/update-on-the-20-page-limit-for-expert-reports-on-the-intermediate-track)
- **Guidance.** The Civil Justice Council's Guidance for the instruction of experts in civil claims applies from 1 December 2014 and sets best-practice expectations for those instructing experts. The *Ikarian Reefer* principles (1993) state the classic duties of independence and objectivity. *Kennedy v Cordia Services* [2016] UKSC 6 addresses the admissibility of expert evidence. [lexisnexis](https://www.lexisnexis.com/en-gb/legal/guidance/checklist-letter-of-instruction-to-expert)
- **Proportionality.** For example, the Intermediate Track introduced a 20-page limit on expert reports. [ewi](https://www.ewi.org.uk/News/update-on-the-20-page-limit-for-expert-reports-on-the-intermediate-track)

#### Arbitration

International arbitration usually applies the IBA Rules on the Taking of Evidence (2020 edition), under which party-appointed experts must provide a statement of independence (Article 5) and tribunals may appoint their own experts (Article 6). Witness conferencing ("hot-tubbing") is common. In investment treaty arbitration, damages are often framed by the "full reparation" standard from the *Chorzów Factory* case, and fair market value approaches are used heavily.

#### Professional Standards

- **AICPA Statement on Standards for Forensic Services (SSFS) No. 1** applies to AICPA members performing forensic services, including litigation services and investigations. It sets requirements around professional competence, due professional care, planning and supervision, and sufficient relevant data.
- **AICPA Statement on Standards for Valuation Services (SSVS) No. 1** applies when the work includes a valuation engagement or calculation engagement.
- **Independence.** Independence rules for attest clients can limit certain litigation services and prohibit contingent fees for some services. Separately, contingent compensation tied to the outcome of an expert's opinion is widely considered improper and is prohibited or discouraged by court decisions and professional rules.

### Engagement Types

```mermaid
flowchart TD
    A["Inquiry from counsel or client"] --> B{"Nature of mandate"}
    B -->|"Advice only, case strategy"| C["Consulting expert"]
    B -->|"Opinion to be presented to tribunal"| D["Testifying expert"]
    B -->|"Tribunal decides need for neutral"| E["Court or tribunal appointed expert or single joint expert"]
    B -->|"Contract refers accounting dispute to expert"| F["Expert determination under contract"]
    B -->|"Critique opposing report"| G["Rebuttal expert"]
    C -->|"Counsel decides to disclose"| D
    D --> H["Report, rebuttal, deposition or hearing"]
    E --> H
    F --> I["Binding determination within contractual remit"]
    G --> H
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" width="780" height="260" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Expert Role Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="780" height="260" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Expert Role Spectrum (svg_diagram)</text>
<line x1="40" y1="70" x2="740" y2="70" stroke="#444444" stroke-width="2" />
<polygon points="740,70 730,64 730,76" fill="#444444" />
<text x="40" y="58" font-size="12" fill="#111111">Closer to party</text>
<text x="740" y="58" text-anchor="end" font-size="12" fill="#111111">Closer to neutrality</text>
<rect x="30" y="95" width="160" height="120" rx="8" fill="#e8f0fb" stroke="#3b5b92" />
<text x="110" y="118" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Consulting expert</text>
<text x="110" y="142" text-anchor="middle" font-size="11" fill="#111111">Advises counsel</text>
<text x="110" y="160" text-anchor="middle" font-size="11" fill="#111111">Protected from</text>
<text x="110" y="176" text-anchor="middle" font-size="11" fill="#111111">disclosure</text>
<text x="110" y="198" text-anchor="middle" font-size="11" fill="#111111">No report served</text>
<rect x="210" y="95" width="160" height="120" rx="8" fill="#e9f6ec" stroke="#2f7a45" />
<text x="290" y="118" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Testifying expert</text>
<text x="290" y="142" text-anchor="middle" font-size="11" fill="#111111">Report and testimony</text>
<text x="290" y="160" text-anchor="middle" font-size="11" fill="#111111">Duty to court</text>
<text x="290" y="176" text-anchor="middle" font-size="11" fill="#111111">Disclosure obligations</text>
<text x="290" y="198" text-anchor="middle" font-size="11" fill="#111111">Admissibility tested</text>
<rect x="390" y="95" width="160" height="120" rx="8" fill="#fff4d6" stroke="#8a6d00" />
<text x="470" y="118" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Joint or appointed</text>
<text x="470" y="142" text-anchor="middle" font-size="11" fill="#111111">Single joint expert</text>
<text x="470" y="160" text-anchor="middle" font-size="11" fill="#111111">Court or tribunal</text>
<text x="470" y="176" text-anchor="middle" font-size="11" fill="#111111">appointed expert</text>
<text x="470" y="198" text-anchor="middle" font-size="11" fill="#111111">Serves both sides</text>
<rect x="570" y="95" width="180" height="120" rx="8" fill="#fbeaf0" stroke="#a03a63" />
<text x="660" y="118" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Expert determination</text>
<text x="660" y="142" text-anchor="middle" font-size="11" fill="#111111">Decides within</text>
<text x="660" y="160" text-anchor="middle" font-size="11" fill="#111111">contractual remit</text>
<text x="660" y="176" text-anchor="middle" font-size="11" fill="#111111">Not a witness</text>
<text x="660" y="198" text-anchor="middle" font-size="11" fill="#111111">Typically binding</text>
<text x="390" y="245" text-anchor="middle" font-size="11" fill="#555555">Illustrative spectrum only; actual duties depend on jurisdiction and terms of appointment.</text>
</svg>

| Engagement type | Retained by | Primary duty | Disclosure and protection | Typical deliverables | Key risks |
| --- | --- | --- | --- | --- | --- |
| **Consulting (non-testifying) expert** | Counsel (often under counsel's direction) | To counsel, within privilege | In the US, protected under FRCP 26(b)(4)(D) absent exceptional circumstances. In the UK, advice and drafts can attract litigation privilege. | Early case assessment, damages modelling, critique of opposing theories, deposition support | Conversion to testifying role can expose prior work. Poor separation of roles can cause waiver. |
| **Testifying (retained) expert** | Party, via counsel | To the court (UK expressly), independence in practice in the US | Report and bases disclosed. Communications partly protected in the US, instructions generally not privileged in the UK. | Expert report, supplemental report, deposition and trial testimony | Admissibility challenge, cross-examination on bias, discoverable bases |
| **Rebuttal or critique expert** | Party | As testifying expert | As testifying expert. Rebuttal timing is short. | Rebuttal report, critique of opposing assumptions and methods | Tight deadlines, risk of narrow scope exclusion |
| **Non-retained expert (hybrid fact witness)** | Not retained for litigation, for example a company's CFO or treasurer | Duty as a fact witness who also provides opinion from experience | Summary disclosure under FRCP 26(a)(2)(C) | Testimony on company records and practices | Blurring fact and opinion, limited disclosure can trigger exclusion |
| **Court- or tribunal-appointed expert** | Court or tribunal (FRE 706, IBA Rules Art 6) | To the tribunal | Reports disclosed to parties, parties may question | Independent quantification or review | Parties may challenge neutrality. Costs allocation. |
| **Single joint expert (SJE)** | Both parties jointly (England and Wales) | To the court | Instructions from both sides disclosed to each | Single report on agreed or directed issues | Limited ability to test the report. Both sides must agree instructions. |
| **Expert determination (independent accountant)** | Both parties under a contract (such as a share purchase agreement purchase-price adjustment) | To the contract | Governed by contract, not procedural rules | Determination of disputed closing accounts items | Narrow remit, limited challenge, scope disputes |
| **Pre-litigation or claim-preparation consultant** | Claimant or insured, or insurer | To client | Often not privileged unless prepared for anticipated litigation | Business interruption claim, damages sizing, settlement valuation | Work may later be sought in discovery. Role confusion if the same person later testifies. |
| **Mediation or settlement expert** | Party or mediator | To client or neutral | Confidentiality under mediation terms | Settlement ranges, scenario analysis | Opinions given in confidence may still shape later positions. |

#### Consulting Versus Testifying

The distinction drives work-product protection. Consulting experts can explore weaknesses candidly without creating a discoverable record. Testifying experts must expect that their facts, data, and assumptions can be examined. Best practice:

- Decide the role at the outset and document it in the engagement letter.
- Keep consulting work separate from testifying work, including staff, files, and communications.
- Avoid having one individual perform both roles on the same issue unless counsel has weighed the disclosure consequences.
- If a consultant becomes a testifier, assume prior work may be examined and manage documents accordingly. Preserve, do not destroy.

#### Expert Determination Versus Expert Witness

An independent accountant resolving a purchase-price dispute usually acts as an "expert, not an arbitrator" under the contract. The scope is set by the contract language. Courts in Delaware, for example in *Chicago Bridge & Iron v. Westinghouse* (Del. 2017), have enforced limits on what an independent accountant may decide, such as whether the closing statement was prepared consistently with accounting principles versus whether the accounting principles themselves were correct. In England and Wales, expert determinations are generally final and binding if the expert answered the question asked and acted within the instructions (for example *Jones v Sherwood Computer Services* [1992]; *Barclays Bank v Nylon Capital* [2011] EWCA Civ 826). Expert determination is not subject to the rules that govern expert witnesses, so due-process protections must come from the contract.

### Engagement Lifecycle

1. **Intake and conflict checks.** Identify all parties, affiliates, counsel, and key witnesses. Check the firm's relationships and any prior confidential information from an opposing party. Courts may disqualify an expert who received confidential information from the opponent in a related matter (the test in *Wang Laboratories v. Toshiba* is commonly cited).
2. **Engagement letter.** Retention through counsel, role definition, scope, fee basis, staffing, data security, document retention, conflict representations, and AI provisions (see below).
3. **Scope and legal assumptions.** Obtain from counsel in writing the damages period, damages measure, and liability assumptions. Record them in the report.
4. **Data gathering and verification.** Request documents, interview management, review depositions and pleadings, and obtain third-party data. Test reliability of management information instead of accepting it uncritically.
5. **Analysis and sensitivity testing.** Build the but-for model, reconcile to financial statements, and test assumptions.
6. **Reporting.** Prepare a report that complies with the governing rules and a defensible exhibit set.
7. **Rebuttal and supplementation.** Respond to opposing reports within the court's schedule.
8. **Deposition, hearing, or trial.** Prepare to explain method, assumptions, and limitations clearly.
9. **Closure.** Retain files per retention policy and litigation hold, return or destroy confidential data as agreed.

**Engagement letter contents (illustrative checklist)**

| Clause | Purpose |
| --- | --- |
| Parties and role (consulting or testifying) | Establishes privilege and disclosure expectations |
| Scope, issues, and timetable | Prevents scope creep and sets expectations |
| Independence and objectivity | Confirms the opinions are the expert's own |
| Compensation (hourly or fixed, no contingency) | Avoids bias attack |
| Staffing and supervision | Identifies who does the work and who is responsible |
| Data handling and protective orders | Meets confidentiality, privacy, and security obligations |
| Document retention and litigation hold | Prevents spoliation |
| Communications protocol | Helps manage discoverability |
| AI and technology use | Controls disclosure and verification of AI tools |
| Conflicts and termination | Provides exit routes and conflict management |

### Generative AI in Expert Work

Courts and rule-makers are focusing on expert use of generative AI.

- **US rulemaking.** The proposed Federal Rule of Evidence 707 would have applied the Rule 702 reliability requirements to machine-generated evidence offered without an expert. On 7 May 2026 the Advisory Committee on Evidence Rules declined to advance the proposed rule to the Standing Committee. Existing Rules 702 and 901 therefore continue to govern. [mondaq](https://www.mondaq.com/unitedstates/court-procedure/1803862/federal-evidence-rulemaking-on-ai-hits-pause-an-edva-update)
- **Exclusion for unverified AI output.** Courts have begun excluding expert testimony and striking declarations where experts used generative AI without adequate verification or disclosure. In *Matter of Weber*, a damages expert used a chatbot to cross-check calculations, and the court found his gen AI-assisted calculations unreliable under the *Frye* standard and imposed an affirmative duty on counsel to disclose AI use before such evidence is introduced. [ktslaw](https://ktslaw.com/insights/alert/2026/8/%7B0D80558E-A158-4F9D-910E-0E7E81598DC6%7D?pdf=1)[ktslaw](https://ktslaw.com/insights/alert/2026/8/expert-engagement-agreements-in-the-age-of-generative-ai)
- **Discovery of prompts.** On 18 May 2026 a Connecticut magistrate judge in *Conservation Law Foundation v. Shell* ordered production of an expert's AI prompts, reasoning that an expert's methodology is fair ground for discovery. The order was stayed by the district judge pending resolution of an objection, so the law is unsettled. Commentators observe that AI interactions may be treated as part of the expert's methodology or facts considered rather than as protected drafts. [mayerbrown](https://www.mayerbrown.com/de/insights/publications/2026/06/court-orders-disclosure-of-expert-witnesss-ai-prompts-what-litigators-need-to-know)[mayerbrown](https://www.mayerbrown.com/de/insights/publications/2026/06/court-orders-disclosure-of-expert-witnesss-ai-prompts-what-litigators-need-to-know)
- **UK.** The Academy of Experts published guidance on AI for expert witnesses on 30 January 2026. A Civil Justice Council working group's second report on AI in preparing court documents recommends amending the Civil Procedure Rules for expert evidence. As of May 2026, CPR Part 35 and Practice Direction 35 had no AI-specific provisions. [AI and the expectations for expert witnesses – part 2 +2](https://www.kennedyslaw.com/en/thought-leadership/article/2026/ai-and-the-expectations-for-expert-witnesses-part-2)

**Practical controls**

- Require written disclosure of any AI use before reports are finalised.
- Require independent verification of every figure, citation, and factual assertion that an AI tool produced or influenced.
- Keep an audit trail (tool, version, purpose, inputs, outputs) and assume that prompts could be discoverable.
- Ensure the expert can explain and reproduce the method without the tool.
- Do not upload confidential or protected data to tools that do not meet confidentiality and security requirements.
- Comply with court orders and standing orders on AI use as they develop.

### Admissibility and Reliability

Courts commonly exclude or limit damages opinions that show one or more of these defects:

| Defect | Example | Mitigation |
| --- | --- | --- |
| Unsupported assumptions (*ipse dixit*) | Growth rate adopted without market evidence | Document evidence for each driver |
| Analytical gap | Method does not follow from the data (*Joiner*) | Show the logical chain from data to opinion |
| Failure to isolate harm from the wrongful act | Claimed loss includes other causes (market decline, plaintiff's own decisions) | Apportion, control for confounders, test alternative causes |
| Damages model inconsistent with liability theory | Model measures harm that the legal theory does not support (*Comcast*) | Align model to the claim as framed |
| Speculative projections | Projections prepared for litigation or unsupported hockey-stick forecasts | Use contemporaneous forecasts and track record |
| Ignoring mitigation or avoided costs | Treating all lost revenue as lost profit | Subtract avoided variable costs and mitigation |
| Cherry-picking | Selecting a favourable comparator or period | Disclose selection criteria and test alternatives |
| Reliance on unverified information | Taking management data at face value | Test consistency with source records |
| Unqualified or out-of-field opinion | Opining on industry practice without expertise | Stay within demonstrable expertise |

In England and Wales, equivalent concerns arise through the court's control over expert evidence, the requirement that experts stay within their expertise, and the weight given to reasoned versus unreasoned opinion. Courts also expect the expert to identify matters outside their expertise and where the data are inadequate.

### Worked Example: Lost Profits Engagement

A manufacturer alleges that a supplier's breach of a supply contract reduced its sales for three years. Liability is assumed. The expert builds a but-for revenue forecast and compares it with actual results (USD millions).

| Year | But-for revenue | Actual revenue | Lost revenue | Lost profit at 35% incremental margin |
| --- | --- | --- | --- | --- |
| 1 | 12.0 | 9.0 | 3.0 | 1.050 |
| 2 | 13.2 | 9.5 | 3.7 | 1.295 |
| 3 | 14.5 | 10.0 | 4.5 | 1.575 |

The 35% margin reflects revenue minus avoided variable costs. Actual revenue already reflects the claimant's mitigation efforts. The present value at a 10% discount rate:

$$PV = \frac{1.050}{1.10} + \frac{1.295}{1.10^2} + \frac{1.575}{1.10^3} \approx 0.955 + 1.070 + 1.183 = 3.208$$

```python
def pv_lost_profits(but_for, actual, margin, rate):
    total = 0.0
    for t, (b, a) in enumerate(zip(but_for, actual), start=1):
        lost_profit = (b - a) * margin
        total += lost_profit / (1 + rate) ** t
    return total

but_for = [12.0, 13.2, 14.5]
actual  = [9.0, 9.5, 10.0]
for r in (0.08, 0.10, 0.12):
    print(f"discount rate {r:.0%}: PV = {pv_lost_profits(but_for, actual, 0.35, r):.2f}")
```

**Output**

```text
discount rate 8%: PV = 3.33
discount rate 10%: PV = 3.21
discount rate 12%: PV = 3.09
```

Figures are in USD millions and are illustrative only. The expert would present this sensitivity range, explain why the base-case discount rate matches the risk of the lost cash flows (not the claimant's borrowing cost), and state the assumptions about revenue forecast, margin, and period. A rebuttal expert might challenge each driver, for example arguing that the but-for forecast ignores a market downturn or that incremental margin is higher.

### Reports and Testimony

**Report structure (typical)**

1. Engagement, instructions, and assumptions (including the legal framework supplied by counsel)
2. Qualifications, compensation, and prior testimony and publications (US disclosure items)
3. Materials considered and information relied upon
4. Summary of opinions
5. Background facts relevant to the quantification
6. Methodology and justification
7. Calculations, exhibits, and sensitivities
8. Limitations, reservations of right to supplement
9. Statement of truth and declaration of duty (England and Wales), signature (US)

**Testimony preparation.** Prepare to explain the method simply, to distinguish facts from assumptions, to concede reasonable alternatives, and to avoid adopting counsel's role. In England and Wales, experts may be asked to participate in meetings and to produce joint statements recording agreed and disputed points. Concurrent evidence requires familiarity with the opposing expert's analysis.

**Cross-examination themes.** Compensation and repeat work for the retaining party, prior opinions that conflict with current positions, past exclusions, the degree of delegation to staff, data not reviewed, and sensitivity of the result to a small number of assumptions.

### Selecting an Engagement Type

| Scenario | Likely role | Reasoning |
| --- | --- | --- |
| Early case assessment, no pleading yet | Consulting expert | Candid analysis under protection, flexible scope |
| Dispute likely to go to hearing, damages in issue | Testifying expert, with separate consulting team if needed | Admissible opinion required, separate consulting work reduces disclosure risk |
| Opposing expert's report served | Rebuttal expert | Tight timeline, focused critique |
| Court wants proportionate, neutral evidence (for example in lower-value claims) | Single joint or court-appointed expert | Cost-efficient, but little ability to tailor |
| Purchase-price adjustment dispute under contract | Independent accountant (expert determination) and party advisers | Contract defines process and finality |
| Insurance business-interruption claim | Claim-preparation consultant, possibly later testifying | Claim support first, litigation possibility second |
| Settlement or mediation | Consulting expert, possibly mediation presenter | Scenario analysis under confidentiality |

### Common Pitfalls

- **Unclear role.** Allowing a consulting engagement to drift into testifying without considering the disclosure effects.
- **Unstated legal assumptions.** Failing to record the damages measure, the period, and the liability assumptions received from counsel.
- **Over-delegation.** Signing a report that relies on staff work the expert cannot explain.
- **Unverified management data.** Using projections or records without testing against independent sources.
- **Advocacy creep.** Adopting counsel's narrative, selecting data to support it, or ignoring contrary evidence.
- **Contingent or outcome-linked compensation.** Creates an immediate credibility and, in some places, ethical problem.
- **Treating communications as private.** Assuming all emails and drafts are protected. Protection differs by jurisdiction and exceptions apply.
- **Unmanaged AI use.** Using tools without verification, disclosure, or an audit trail.
- **Ignoring other causes.** Failing to separate the loss caused by the alleged wrong from market, plaintiff, or third-party factors.
- **Late rebuttal planning.** Failing to reserve capacity for tight rebuttal deadlines.

### Conclusion

The damages expert is a quantifier of loss within a legal framework, not a decision-maker on liability and not an advocate. The engagement type determines duties, protection, and exposure. A consulting expert supports strategy under protection. A testifying expert gives opinion evidence that must satisfy reliability rules and be tested through disclosure and cross-examination. Neutral roles (joint, court-appointed, expert determination) change whom the expert serves and what process applies. Strong engagements share the same features: a clear role, documented assumptions, verified data, transparent and reproducible methods, controlled communications, and disciplined use of new technology such as generative AI.

**Related Topics**

- Lost profits methodologies (before-and-after, yardstick, but-for forecast)
- Business valuation approaches for damages (income, market, asset)
- Discount rates, prejudgment interest, and present value in damages
- Disgorgement, unjust enrichment, and reasonable royalty measures
- Securities damages and event studies
- Admissibility standards: *Daubert*, *Frye*, and CPR 35 in practice
- Expert reports, depositions, and cross-examination technique
- Rebuttal reports and critique methodology
- Expert determination and purchase-price adjustment disputes
- Generative AI governance in forensic and litigation work
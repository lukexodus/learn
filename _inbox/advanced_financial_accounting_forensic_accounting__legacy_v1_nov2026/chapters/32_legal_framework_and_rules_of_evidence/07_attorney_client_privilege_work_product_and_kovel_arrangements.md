## Attorney Client Privilege, Work Product, and Kovel Arrangements

### Overview

Forensic accountants often work on matters where the most sensitive analysis happens before any testimony is planned: tracing suspect transactions, quantifying exposure, or reconstructing records at counsel's request. Whether that work and the related communications can be shielded from an adversary, a regulator, or a court depends on three overlapping doctrines:

1. The **attorney-client privilege**, which protects confidential communications made to obtain or give legal advice.
2. The **work product doctrine**, which protects materials prepared in anticipation of litigation.
3. The **Kovel doctrine**, which extends the attorney-client privilege to certain non-lawyer agents, such as accountants, who help a lawyer provide legal advice.

Courts apply these doctrines narrowly. An accountant cannot be made "privileged" by labeling, and a retention letter does not substitute for the substantive requirements.

**Key Points**

- Federal law recognizes no general accountant-client privilege. Protection for accountants' work comes from the lawyer's privilege (through *Kovel*) or from work product.
- The privilege protects **communications**, not underlying facts. Bank records, ledgers, and transactions remain discoverable even if a privileged analysis of them is not.
- *Kovel* protection turns on function: the accountant must help the lawyer understand information to give legal advice, rather than provide the accountant's own accounting, tax, audit, or business advice.
- Work product protects documents prepared "because of" anticipated litigation but typically not documents that would have been created in substantially the same form for business or regulatory reasons.
- Waiver is the main practical risk: disclosure to auditors, regulators, lenders, insurers, or consumer technology tools, and designating the consultant as a testifying expert, can each forfeit protection.
- Recent decisions (2026) show courts scrutinizing *Kovel* claims closely, including claims involving generative AI tools.

---

### Attorney-Client Privilege

#### Core Elements

Courts commonly describe the privilege as protecting a communication when:

1. It is between a client (or prospective client) and a lawyer, or the lawyer's agent.
2. It is made in confidence.
3. It is made for the purpose of obtaining or providing legal advice.
4. The privilege has not been waived.

The party asserting the privilege bears the burden of establishing each element. Under Federal Rule of Evidence 501, federal common law governs privilege in federal-question cases, and state law governs privilege for claims or defenses where state law supplies the rule of decision, so the forum matters.

#### Corporate Clients and Internal Investigations

In *Upjohn Co. v. United States*, 449 U.S. 383 (1981), the Supreme Court held that communications from corporate employees to counsel, made at the direction of corporate superiors to enable counsel to give legal advice to the company, can be privileged. *Upjohn* also stands for the principle that the privilege shields the communication and not the underlying facts. An employee cannot refuse to disclose facts merely because they told them to a lawyer.

#### Dual-Purpose Communications

Forensic work often serves legal and business purposes at once, for example an investigation that informs both legal advice and a financial restatement. Courts have taken different tests:

- The D.C. Circuit in *In re Kellogg Brown & Root, Inc.*, 756 F.3d 754 (D.C. Cir. 2014), held that privilege can apply to an internal investigation if obtaining legal advice was one of the significant purposes.
- Other courts, including the Ninth Circuit in *In re Grand Jury*, 23 F.4th 1088 (9th Cir. 2021), use a "primary purpose" test. The Supreme Court granted review in that case and later dismissed it without deciding the question, leaving the split in place. [Unverified: confirm the current status of the split before relying on either test.]

#### No General Accountant-Client Privilege

- *Couch v. United States*, 409 U.S. 322 (1973), declined to recognize a federal accountant-client privilege.
- *United States v. Arthur Young & Co.*, 465 U.S. 805 (1984), refused to create an accountant work-product immunity for tax accrual workpapers.
- 26 U.S.C. § 7525 provides a limited privilege for confidential communications with federally authorized tax practitioners about tax advice, but only in noncriminal tax matters before the IRS or in federal proceedings brought by or against the United States, and not for communications in connection with the promotion of tax shelters.

A recent state bar summary underscores that no accountant-client privilege applies under federal law, and any extension of the lawyer's privilege or work product protection to accountants under *Kovel* is necessarily limited. [dcatalog](https://loubar.dcatalog.com/v/2025-08-August/?page=7)

#### Exceptions and Limits

- **Crime-fraud exception.** Communications made in furtherance of an ongoing or future crime or fraud are not protected. A court may review documents in camera to decide whether a sufficient showing exists (*United States v. Zolin*, 491 U.S. 554 (1989)). This is directly relevant when forensic work concerns suspected fraud by the client itself.
- **At-issue waiver.** A party that relies on advice of counsel as a claim or defense typically waives privilege over related communications.
- **Voluntary disclosure.** Sharing privileged content with outsiders usually waives the privilege, subject to common-interest doctrines.

---

### Work Product Doctrine

#### Source and Scope

*Hickman v. Taylor*, 329 U.S. 495 (1947), established protection for materials prepared by an attorney in anticipation of litigation. Federal Rule of Civil Procedure 26(b)(3) codifies and extends it to documents and tangible things prepared in anticipation of litigation or for trial by or for a party or its **representative**, including a consultant or agent, not only attorneys. That is why work product can protect a forensic accountant's analysis even without a *Kovel* agreement.

| Category | Examples in a Forensic Accounting Matter | Level of Protection |
| --- | --- | --- |
| Fact work product | Transaction schedules, tracing workpapers, damages scenarios prepared because of the dispute | Discoverable on a showing of substantial need and inability to obtain the substantial equivalent without undue hardship |
| Opinion work product | Counsel's or the consultant's mental impressions, conclusions, and legal theories, such as an assessment of case strengths | Courts must protect against disclosure; many courts treat it as nearly absolute, though some permit disclosure in rare circumstances |

#### The "Anticipation of Litigation" Requirement

Most circuits ask whether the document was prepared "because of" anticipated litigation, and not whether it would have been created in substantially similar form regardless of the litigation (*United States v. Adlman*, 134 F.3d 1194 (2d Cir. 1998)). The Fifth Circuit has used a "primary motivating purpose" formulation. Courts denied protection to materials created for ordinary financial reporting or business reasons, for example tax accrual workpapers prepared to support financial statements (*United States v. Textron Inc.*, 577 F.3d 21 (1st Cir. 2009) (en banc)).

The same logic has repeatedly defeated claims over forensic reports commissioned after a business event. One commentary reviewing breach-investigation rulings reports that of nine rulings discussed, seven ordered the forensic work produced. That is a rate of $7/9 \approx 0.78$. The commentary also notes that for attorney-client privilege, courts ask whether the primary purpose of the communication was legal advice, and forensic reports usually fail because they describe facts and technical fixes. Forensic accountants face the same dynamic when a report doubles as a management or compliance tool. [bdemerson](https://www.bdemerson.com/article/kovel-agreement)[bdemerson](https://www.bdemerson.com/article/kovel-agreement)

#### Criminal Matters

Work product applies in criminal cases (*United States v. Nobles*, 422 U.S. 225 (1975)). *Nobles* also teaches a waiver rule that matters for investigators and accountants alike: when a party calls an investigator as a witness, the opponent can obtain the investigator's relevant report. Federal Rule of Criminal Procedure 16(a)(2) and 16(b)(2) protect internal government and defense documents from reciprocal discovery.

#### Waiver of Work Product

Work product is waived by disclosure to an adversary or in a way that substantially increases the likelihood that an adversary will obtain it. Courts have held that disclosure to an independent auditor did not waive work product because the auditor was not an adversary (*United States v. Deloitte LLP*, 610 F.3d 129 (D.C. Cir. 2010)). Disclosure to regulators or prosecutors is riskier. Most circuits have rejected "selective waiver" for privileged material voluntarily shared with the government (for example *In re Pacific Pictures Corp.*, 679 F.3d 1121 (9th Cir. 2012), and *In re Qwest Communications International Inc.*, 450 F.3d 1179 (10th Cir. 2006)), although the Eighth Circuit accepted it in *Diversified Industries, Inc. v. Meredith*, 572 F.2d 596 (8th Cir. 1978) (en banc). Confirm the current law in the relevant circuit.

---

### The *Kovel* Doctrine

#### Origin

In *United States v. Kovel*, 296 F.2d 918 (2d Cir. 1961), Kovel was an accountant, a former IRS agent, employed by a tax law firm. He refused to answer grand jury questions about a firm client, and the district judge held that no privilege could ever attach to an accountant and held him in contempt. Kovel was held in contempt on the theory that a non-lawyer accountant could never fall within the attorney-client privilege. Judge Friendly, writing for the Second Circuit, rejected that absolute view. The court analogized the accountant to an interpreter: an accountant used to interpret complex financial information is comparable to an interpreter translating a foreign language, and privilege may extend to a nonlawyer whose participation is necessary or at least highly useful to facilitate legal advice. [cpapracticeadvisor](https://www.cpapracticeadvisor.com/2026/08/11/protecting-privilege-in-the-age-of-ai-what-two-new-federal-rulings-mean-for-tax-professionals/188297/)[kwikcourt](https://www.kwikcourt.com/cases/united_states_v_kovel/)

The court also set the boundary: where the client seeks only accounting service rather than legal advice, or seeks the accountant's advice rather than the lawyer's, no privilege exists. [newyorklegalethics](https://www.newyorklegalethics.com/the-attorney-client-privilege-and-third-party-consultants-an-update/)

#### The Working Conditions

Courts and commentators generally frame *Kovel* protection around these conditions:

| Condition | Meaning in Practice |
| --- | --- |
| Engagement by or at the direction of counsel | The lawyer, not the client directly, retains and directs the accountant. Counsel manages scope and receives the work |
| Purpose of assisting legal advice | The accountant's role is to help counsel understand complex financial information well enough to render legal advice |
| Necessity | The accountant's help must be necessary, or at least highly useful, to the legal consultation |
| Confidentiality | Communications are made and kept in confidence, with no disclosure to outsiders |
| Not independent accounting advice | The accountant provides no tax, audit, bookkeeping, valuation, or business advice that the client could have obtained from any accountant |

Commentators summarize the three core requirements as: the accountant is engaged by or at the direction of the attorney rather than the client directly, and the accountant's role is to help the attorney understand the subject matter in order to give legal advice. The privilege belongs to the client, who has the burden of proving that it applies. [cpapracticeadvisor](https://www.cpapracticeadvisor.com/?p=188297)[cpajournal](https://www.cpajournal.com/2018/02/08/icymi-united-states-v-adelman/)

#### Judicial Limits

The doctrine's boundaries are sharp:

- **Direct advice to the client.** In *United States v. Adlman*, 68 F.3d 1495 (2d Cir. 1995), memoranda from Arthur Andersen about a proposed merger did not qualify because the accounting firm was advising the client directly. The court's denial turned largely on the absence of proof that Andersen worked under an arrangement different from its ordinary engagement for the client. [cpajournal](https://www.cpajournal.com/2018/02/08/icymi-united-states-v-adelman/)
- **Information flowing to the lawyer.** In *United States v. Ackert*, 169 F.3d 136 (2d Cir. 1999), communications with a third-party investment banker were not protected where the banker supplied information to the lawyer instead of helping translate the client's own communications.
- **Documentation matters.** In *Cavallaro v. United States*, 284 F.2d 236 (1st Cir. 2002) (see the citation caution below), the court examined the accountant's role through the engagement letter and invoices. A commentary notes that engagement letters, confidentiality agreements, and billing invoices may all be evidence clarifying whether an accountant acted as an adviser or an interpreter. [taxconnections](https://taxconnections.com/taxblog/tag/kovel)
- **Disclosure to the IRS.** In *United States v. Barrett* (M.D. La. 2023), the court refused to block accountant testimony about tax return preparation. It held that in the Fifth Circuit, unless the accountant is translating complex tax terms into a form intelligible to a lawyer or acting at the lawyer's behest, communications are not privileged, even with a *Kovel* agreement, when disclosure to the IRS is contemplated. [mondaq](https://www.mondaq.com/unitedstates/trials-appeals-compensation/1385704/attempts-to-block-accountant-testimony-through-privilege-and-work-product-doctrine-denied-by-trial-court-in-tax-evasion-case)
- **Pre-retention communications.** Communications with the accountant before a *Kovel* engagement begins are generally not privileged, and the privilege does not arise for communications the accountant had with the client before retention. [marquette](https://scholarship.law.marquette.edu/cgi/viewcontent.cgi?httpsredir=1&article=1299&context=mulr)
- **Successful claims.** Courts have upheld *Kovel* protection where the facts fit, such as in *United States v. Adams* (D. Minn. 2018), where communications between a taxpayer and accountants retained by his tax counsel under a *Kovel* arrangement were held protected by the attorney-client privilege. [scarincihollenbeck](https://scarincihollenbeck.com/firm-news/amended-tax-return-attorney-client-privilege)

*Citation caution:* the *Cavallaro* citation above is given for orientation. Verify the reporter citation, holding, and subsequent history before use.

#### Recent Developments (2026)

- **Skepticism of labels.** A September 2026 commentary describes a Southern District of New York magistrate judge's decision, *Sun v. Geffen*, as reflecting an especially restrictive reading of *Kovel*, noting that most courts ignore self-serving *Kovel* agreements and extend privilege only to client agents necessary to transmit communications and to lawyer agents who are nearly indispensable to the lawyer's provision of legal advice. [Inference] Courts in New York and elsewhere may increasingly demand evidence of actual function rather than the retention letter alone. [mcguirewoods](https://www.mcguirewoods.com/client-resources/privilege-ethics/privilege-points/2026/9/new-york-lawyers-beware-s-d-n-y-applies-especially-restrictive-view-of-kovel-doctrine/)
- **Generative AI.** In *United States v. Heppner* (S.D.N.Y. Feb. 2026), Judge Rakoff held that a criminal defendant's exchanges with a consumer generative AI platform were not protected by attorney-client privilege or work product. One commentary reports the court's view that it could have been a different story if counsel had directed the defendant to use the platform, in which case the tool might have functioned as a lawyer's highly trained agent under *Kovel*. Commentary stresses the ruling does not create a generative AI exception and applies settled doctrine, with confidentiality and attorney direction remaining central. A federal magistrate in Michigan reached a different result on other facts in *Warner v. Gilbarco, Inc.*, and commentators advise that practitioners update *Kovel* templates to address AI use. The decisions are first-instance rulings, and how courts will treat enterprise AI tools used under counsel's direction remains unsettled. [United States v. Heppner  Harvard Law Review +2](https://harvardlawreview.org/blog/2026/03/united-states-v-heppner/)

---

### Visualizing the Protected Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="100%" role="img">
<title>Kovel Relationship and Confidentiality Perimeter (svg_diagram)</title>
<text x="410" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Kovel Relationship and Confidentiality Perimeter (svg_diagram)</text>
<rect x="15" y="32" width="790" height="255" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="7 5" />
<text x="30" y="52" font-size="11" fill="currentColor">confidentiality perimeter</text>
<rect x="310" y="60" width="200" height="55" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="410" y="84" text-anchor="middle" font-size="13" fill="currentColor">Counsel</text>
<text x="410" y="102" text-anchor="middle" font-size="11" fill="currentColor">gives legal advice</text>
<rect x="40" y="200" width="200" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="225" text-anchor="middle" font-size="13" fill="currentColor">Client</text>
<text x="140" y="243" text-anchor="middle" font-size="11" fill="currentColor">holds the privilege</text>
<rect x="580" y="200" width="200" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="680" y="225" text-anchor="middle" font-size="13" fill="currentColor">Forensic Accountant</text>
<text x="680" y="243" text-anchor="middle" font-size="11" fill="currentColor">interprets for counsel</text>
<line x1="150" y1="198" x2="320" y2="117" stroke="currentColor" stroke-width="1.5" marker-start="url(#kv)" marker-end="url(#kv)" />
<text x="170" y="150" text-anchor="middle" font-size="11" fill="currentColor">advice and</text>
<text x="170" y="164" text-anchor="middle" font-size="11" fill="currentColor">confidential facts</text>
<line x1="500" y1="117" x2="670" y2="198" stroke="currentColor" stroke-width="1.5" marker-start="url(#kv)" marker-end="url(#kv)" />
<text x="640" y="150" text-anchor="middle" font-size="11" fill="currentColor">retains, directs,</text>
<text x="640" y="164" text-anchor="middle" font-size="11" fill="currentColor">receives analysis</text>
<line x1="242" y1="230" x2="578" y2="230" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 4" marker-end="url(#kv)" />
<text x="410" y="222" text-anchor="middle" font-size="11" fill="currentColor">records, at counsel's direction</text>
<text x="410" y="312" text-anchor="middle" font-size="11" fill="currentColor">Outside the perimeter: auditors, regulators, lenders, insurers, consumer AI tools (disclosure risks waiver)</text>
</svg>

```mermaid
flowchart TD
    A["Communication or document involving a forensic accountant"] --> B{"Underlying fact or pre-existing business record?"}
    B -- Yes --> C["Not protected: facts and records are discoverable"]
    B -- No --> D{"Confidential, for legal advice, and accountant retained by or at direction of counsel?"}
    D -- Yes --> E{"Accountant interpreting for counsel, not giving independent accounting advice?"}
    E -- Yes --> F["Likely Kovel attorney-client privilege"]
    E -- No --> G{"Prepared because of anticipated litigation?"}
    D -- No --> G
    G -- Yes --> H["Work product: fact or opinion level"]
    G -- No --> I["Likely no protection: ordinary business or regulatory work"]
    F --> J{"Waiver, at-issue use, testifying designation, or crime-fraud exception?"}
    H --> J
    J -- Yes --> K["Protection lost or limited"]
    J -- No --> L["Withhold and log under Rule 26(b)(5)(A)"]
```

---

### Applying the Doctrines to Forensic Accounting Functions

| Function | Likely Treatment | Reasoning |
| --- | --- | --- |
| Translating the client's financial records for counsel so counsel can advise on exposure | Strongest *Kovel* case | Matches the translator role |
| Analysis at counsel's direction to assess legal exposure in a threatened dispute | Often work product; possible *Kovel* privilege | Depends on purpose, direction, and documentation |
| Tracing and damages scenarios built for counsel's strategy | Work product (fact or opinion) | Prepared because of the dispute; may become discoverable if a testifying expert considers it |
| Regular audit, review, or compliance forensic work | Generally unprotected | Would exist regardless of litigation |
| Tax return preparation | Generally unprotected | Accountant's own services, and disclosure to the IRS is contemplated |
| Restatement and financial reporting work | Generally unprotected | Business and regulatory purpose |
| Opinions of a designated testifying expert | Disclosed under Rule 26(a)(2) | Expert disclosure rules govern (see below) |

#### Interplay with Expert Disclosure Rules

Under Federal Rule of Civil Procedure 26(b)(4)(D), a party ordinarily may not discover facts known or opinions held by a consulting expert who is not expected to testify, absent exceptional circumstances. Rule 26(a)(2) and Rule 26(b)(4)(B) and (C) govern testifying experts: drafts and most attorney communications are protected, except communications about compensation, facts or data counsel provided and the expert considered, and assumptions counsel provided and the expert relied on. If a *Kovel* accountant is later designated to testify, privileged and work-product material the expert considered may become discoverable. [Inference] Courts differ on how far earlier consulting work loses protection after re-designation, so plan for the risk that it will.

---

### Structuring a *Kovel* Arrangement

#### Engagement Letter Essentials

An illustrative outline of clauses (customize with counsel; not a form to adopt unreviewed):

```text
1. Parties and direction: Law firm retains the accountant on behalf of its client
   to assist the firm in rendering legal advice concerning [matter].
2. Purpose: Accountant will help counsel understand financial information
   necessary to provide legal advice. Accountant will not provide independent
   accounting, tax, audit, or business advice to the client.
3. Reporting line: Accountant communicates findings to counsel; communications
   with the client occur only at counsel's direction or in counsel's presence.
4. Confidentiality: All information and work product are confidential and
   held for counsel; no disclosure to third parties without counsel's consent.
5. Anticipation of litigation: Engagement is undertaken in anticipation of
   [litigation/investigation/proceeding].
6. Fees: Law firm is billed and responsible for payment (may pass through).
7. Scope separation: No work for the client in the ordinary course of business
   under this engagement; any non-legal work is separately engaged.
8. Records: Workpapers maintained in a segregated file marked as prepared at
   the direction of counsel; return or destruction at counsel's instruction.
9. Technology: Use of AI or cloud tools limited to approved, confidential
   enterprise environments with contractual confidentiality terms.
10. Testimony: Accountant is not expected to testify; any change in role
    requires a new written engagement and a privilege review.
```

#### Operating Practices

1. **Choose the right firm.** Avoid using the client's external auditor or regular tax preparer. Their ordinary work is discoverable, independence constraints can conflict with a counsel-directed role, and *Arthur Young* weighs against protection for audit-related material.
2. **Route communications through counsel.** Label materials, but treat labels as supportive evidence rather than determinative.
3. **Keep roles separate.** Use different teams, files, and engagement letters for privileged work and for ordinary accounting or regulatory work.
4. **Start before the relevant work begins.** Pre-retention communications are not protected.
5. **Control distribution.** Limit recipients to those who need the information, and track who received what.
6. **Prefer oral or counsel-authored reporting** for the most sensitive conclusions, with written work product kept narrow.
7. **Manage technology.** Do not use consumer AI tools or unvetted cloud services with privileged material. Any AI use should occur at counsel's direction in a confidential environment.
8. **Preserve evidence of function.** Retain engagement letters, invoices, and instructions that show the accountant acted as counsel's interpreter.

---

### Waiver and Loss of Protection

| Event | Effect | Notes |
| --- | --- | --- |
| Disclosure to independent auditor | Attorney-client privilege likely waived; work product may survive | See *Deloitte* (D.C. Cir. 2010); circuits vary |
| Voluntary disclosure to regulators or prosecutors | Typically waives privilege and often work product | Selective waiver widely rejected |
| Disclosure to lenders, insurers, or investors | Risk of waiver unless a recognized common interest exists | Common-interest doctrine is narrow and varies by jurisdiction |
| Designating the consultant as a testifying expert | Materials considered are discoverable | See Rule 26(a)(2) and (b)(4) |
| Advice-of-counsel or reliance defense | At-issue waiver | Scope can extend to related communications |
| Use of consumer AI tools by a client or accountant | Possible loss of confidentiality | *Heppner* (S.D.N.Y. 2026) |
| Crime-fraud showing | Protection removed for communications in furtherance of fraud | In camera review may be ordered |
| Inadvertent production | Governed by Federal Rule of Evidence 502(b) and clawback procedures | Requires reasonable precautions and prompt action |

**Federal Rule of Evidence 502.**

- **502(a):** an intentional disclosure in a federal proceeding or to a federal office or agency waives protection as to the disclosed material, and extends to undisclosed material only where the waiver is intentional, the material concerns the same subject matter, and fairness requires considering them together.
- **502(b):** an inadvertent disclosure does not waive if the holder took reasonable steps to prevent it and promptly took reasonable steps to rectify it.
- **502(d):** a court order can provide that disclosure in the litigation does not waive protection in that or any other proceeding.
- **502(e):** party agreements bind only the parties unless made part of a court order.

Request a 502(d) order early in litigation involving forensic data productions.

---

### Asserting Protection in Litigation

- **Privilege log.** Rule 26(b)(5)(A) requires a party withholding information as privileged or work product to expressly claim the protection and describe the withheld material in a manner that lets others assess the claim without revealing protected content. Categorical logs are sometimes accepted by agreement or order.
- **Clawback.** Rule 26(b)(5)(B) sets a procedure for notifying parties of produced privileged material.
- **Evidence supporting a *Kovel* claim.** Courts expect competent evidence, typically declarations from counsel and the accountant, the engagement letter, instructions to the accountant, and invoices, as in the engagement-letter-and-invoice review in *Cavallaro*.
- **In camera review.** Courts may inspect documents privately, particularly in crime-fraud disputes.
- **Local practice.** Judges and local rules differ on log format, timing, and the treatment of communications with consulting experts.
- **Non-U.S. proceedings.** Many legal systems recognize narrower or different protections for accountants and investigators. Obtain local counsel advice before sharing privileged work internationally.

---

### Worked Examples

#### Example 1: Dual-Purpose Fraud Investigation

**Facts.** A company's audit committee suspects procurement fraud. Outside counsel retains Firm F by letter to analyze vendor payments. The findings will inform (a) legal advice on exposure, discipline, and recovery, (b) a possible restatement, and (c) the external auditor's work. The company may also self-report to a regulator.

**Analysis.**

1. **Facts are not privileged.** Vendor files, bank records, and ledgers remain discoverable.
2. **Counsel-directed legal analysis.** Firm F's analysis translating the records so counsel can assess legal exposure is the best candidate for *Kovel* privilege and work product.
3. **Restatement support.** Work that supports the financial statements serves a business and regulatory purpose, is likely unprotected, and should be performed under a separate engagement and team.
4. **Auditor sharing.** Giving privileged analysis to the auditor may waive attorney-client privilege, though work product may survive under *Deloitte*-type reasoning in some courts.
5. **Regulator cooperation.** Voluntary disclosure to the regulator likely waives protection as to what is shared, and selective waiver is widely rejected.

**Recommended structure.** Two tracks:

| Track | Purpose | Retention | Privilege Position | Disclosure Plan |
| --- | --- | --- | --- | --- |
| A | Legal exposure and strategy | Counsel retains Firm F under a *Kovel* letter | Privilege and work product asserted | Withheld unless a deliberate waiver is decided |
| B | Restatement and auditor support | Company retains a separate team | None asserted | Shared with the auditor as ordinary business material |

#### Example 2: Evaluating a *Kovel* Claim

A law firm's client says its accountant prepared and submitted returns, and the government subpoenas the accountant. The client points to a *Kovel* letter. Applying the framework:

- The accountant's function was return preparation, an ordinary accounting service. That falls outside *Kovel*.
- The returns were disseminated to the IRS, so the content was not kept confidential.
- If the client defends by blaming the accountant's errors, at-issue waiver arguments arise.
- A court following *Barrett*-type reasoning would likely deny protection.

**Outcome.** The label did not substitute for function. Protection might be stronger for a separate counsel-directed workstream, such as the accountant's analysis explaining the client's financial position to counsel for legal advice, if truly separate and documented.

#### Example 3: Communication Drafting

| Weaker for Privilege | Stronger for Privilege |
| --- | --- |
| "Attached are our findings. We recommend management book a $1.2 million adjustment." (accounting advice to the client) | "At your request, I analyzed the vendor-payment records so that you can advise the committee on its legal exposure. My analysis is for your use in providing legal advice." (to counsel) |
| Email sent directly to the CFO, copied to counsel | Email sent to counsel, shared with the client only at counsel's direction |
| Report distributed to the auditor and the board | Report held by counsel, with an oral briefing to the board |

---

### Best Practices Checklist

- Decide at the outset whether the work is legal-advice support, litigation preparation, ordinary accounting, or all three, and separate the workstreams.
- Retain through counsel, in writing, before work begins.
- Describe the accountant's role as interpretive support for counsel, and avoid independent advice to the client.
- Use a different firm from the company's auditor or regular tax preparer.
- Limit and log distribution, including drafts and data extracts.
- Keep facts and business records separate from privileged analysis.
- Evaluate waiver consequences before sharing with auditors, regulators, insurers, or lenders.
- Seek a Rule 502(d) order, and manage privilege logs and clawback procedures.
- Review the *Kovel* template for AI and cloud-tool provisions.
- Reassess protection before designating any consultant as a testifying expert.

### Common Pitfalls

- Assuming a *Kovel* letter protects all work regardless of function
- Using the company's auditor or accountant of record as the consultant
- Letting the accountant communicate directly with management about business decisions
- Mixing privileged analysis with documents prepared for regulators, auditors, or financial reporting
- Disclosing privileged reports to third parties without a waiver analysis
- Using consumer AI tools with privileged or work-product content
- Treating privilege labels as conclusive
- Overlooking that underlying facts and records remain discoverable
- Late retention, since pre-retention communications are unprotected

---

### Conclusion

Attorney-client privilege, work product, and *Kovel* arrangements work together but have different foundations and limits. The privilege protects confidential communications for legal advice and reaches accountants only when they function as the lawyer's interpreter. Work product protects materials prepared because of anticipated litigation and can cover consultants directly, but it yields to substantial need for fact material and is lost through disclosure to adversaries. Courts, including those issuing recent decisions in 2026, look past labels to function, confidentiality, and counsel's direction. Forensic accountants and counsel should structure engagements early, separate legal-advice work from business and regulatory work, control distribution, and plan for waiver and testifying-expert transitions from the start.

**Disclaimer**

This material is an educational reference, not legal advice. Privilege and work product rules vary by jurisdiction and change over time, and recent decisions may be reversed or limited. Verify case citations, holdings, and subsequent history, and consult a licensed attorney, before relying on any authority discussed here.

**Related Topics**

- Consulting versus Testifying Experts and Rule 26(b)(4)
- Federal Rule of Evidence 502 and Privilege Waiver Management
- Internal Investigations: *Upjohn* Warnings, Audit Committee Engagements, and Privilege
- Crime-Fraud Exception and Its Application to Financial Investigations
- Common-Interest and Joint-Defense Doctrines
- Privilege Logs, In Camera Review, and Clawback Procedures
- Tax Practitioner Privilege Under 26 U.S.C. § 7525
- Disclosure to Auditors and Regulators: Waiver and Selective Disclosure
- Generative AI, Confidentiality, and Privilege in Expert Workflows
- Auditor Independence and Conflicts in Counsel-Directed Engagements
- Engagement Letters for Forensic Accountants
- Rule 702 Admissibility of Forensic Accounting Opinions
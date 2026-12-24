## Contributions, Conditional Promises, and Donor Restrictions


### Overview and Authoritative Framework

Contribution accounting is the core revenue-recognition problem for not-for-profit (NFP) entities. A **contribution** is an unconditional transfer of cash or other assets (or a settlement or cancellation of liabilities) made voluntarily and without commensurate value received in return, by an entity that is not acting as an owner. Three questions drive the accounting:

1. **Is it a contribution at all?** The alternative is an exchange transaction, which falls under ASC 606 or other applicable guidance.
2. **Is it conditional or unconditional?** This determines *when* revenue is recognized.
3. **Is it donor-restricted?** This determines the *net asset class* in which revenue is reported and when it is released.

**Key Points**

- **Governing U.S. GAAP:**
  - ASC 958-605: revenue recognition, contributions, conditional versus unconditional, restrictions.
  - ASC 958-310: promises to give (receivables, discounting, allowances).
  - ASC 958-205: net asset classes and release from restrictions.
  - ASC 958-360: long-lived assets received.
  - ASC 820: fair value measurement.
- **Key standards:**
  - ASU 2018-08 clarified the contribution versus exchange distinction and the conditional versus unconditional test.
  - ASU 2016-14 established the two net asset classes.
  - ASU 2020-07 required contributed nonfinancial assets to be a separate line item with disclosures.
  - ASU 2019-03 addressed collections and deaccessioning.
- **Related but distinct:** Government grantors and recipients that are governmental entities follow GASB standards (for example GASB 33 for nonexchange transactions, and GASB 65 and 84 where relevant), which use different terminology and recognition rules.
- **IFRS:** [Inference] IFRS has no dedicated NFP contribution standard. Entities typically apply IAS 20 (government grants) or IFRS 15 by analogy, and results can differ from ASC 958-605.
- **Verification note:** Application varies by entity type, Codification version, and jurisdiction. Confirm against the current Codification and applicable law.

### Step 1: Contribution Versus Exchange Transaction

The first classification step examines whether the resource provider receives **commensurate value** in return. Under ASU 2018-08, the analysis focuses on whether the *resource provider* receives value, not on whether the *general public* benefits.

| Characteristic | Contribution (ASC 958-605) | Exchange Transaction (ASC 606 or other) |
| --- | --- | --- |
| Direction of value | Largely one-way | Reciprocal, commensurate |
| Public benefit | Does not itself constitute commensurate value | Not relevant by itself |
| Resource provider's benefit | None, or incidental | Direct, specific, and measurable |
| Typical examples | Donations, grants for NFP programs, pledges, bequests | Fees for service, memberships with substantive benefits, cost-reimbursement contracts where the funder receives the output |
| Revenue timing | Unconditional: when received or promised. Conditional: when barrier overcome | As performance obligations are satisfied (ASC 606) |

**Indicators that value is received by the provider (exchange):**

- The provider receives specific deliverables or rights, such as a report, a license, or the right to use a product.
- The contract states the provider's entitlement to the output or results.
- The provider can direct how the work is performed or accept or reject the output.

**Mixed (partial exchange) transactions:** When a transfer includes both a contribution and an exchange, the two components are separated.

**Example**

A donor pays $1,000 for a gala table. The fair value of dinner and entertainment for ten guests is $400.

- Exchange revenue (ASC 606 or comparable guidance): $400
- Contribution revenue: $1{,}000 - 400 = 600$

**Government grants:** Many government awards are contributions to the NFP when the government is not receiving commensurate value. Awards that reimburse the NFP for services delivered directly to the government itself, or that are procurement-style contracts, are generally exchange transactions.

### Step 2: Conditional Versus Unconditional Contributions

#### The Two-Part Test

Under ASC 958-605, a contribution is **conditional** only if the agreement contains **both**:

1. **A barrier** that the recipient must overcome to be entitled to the assets, **and**
2. **A right of return** of assets transferred, or **a right of release** of the promisor's obligation to transfer assets.

If either element is missing, the contribution is **unconditional**.

#### Indicators of a Barrier

The recipient evaluates the following indicators together. No single indicator is automatically determinative, and the judgment depends on the specific agreement.

| Indicator | Description | Example |
| --- | --- | --- |
| Measurable performance-related barrier or other measurable barrier | A specified level of service, outputs, or units delivered; a matching requirement; a specified event | "Funds are released upon enrolling 200 students" |
| Limited discretion on conducting the activity | The agreement restricts how the recipient may carry out the activity, such as prescriptive budgets or staffing | Funder approval needed for each subcontractor or major change |
| Stipulation related to the purpose of the agreement | The stipulation is more than administrative, and ties to the donor's purpose | Requirement to deliver a specified training program |

**Administrative stipulations** (such as routine reporting or tracking funds) do not by themselves create a barrier.

#### Right of Return or Release

- **Right of return:** The resource provider can require repayment of transferred assets if the barrier is not overcome.
- **Right of release:** The resource provider is released from its obligation to transfer assets if the barrier is not overcome.
- A stated right must be substantive. A right that is remote or merely implied may not be enough, and judgment is required.

#### Decision Flow

```mermaid
flowchart TD
    A["Transfer received or promised"] --> B{"Commensurate value<br/>received by provider?"}
    B -->|Yes| C["Exchange transaction<br/>ASC 606 or other guidance"]
    B -->|No| D{"Barrier present?"}
    D -->|No| U["UNCONDITIONAL<br/>Recognize now at fair value"]
    D -->|Yes| E{"Right of return OR<br/>right of release?"}
    E -->|No| U
    E -->|Yes| F["CONDITIONAL<br/>Do not recognize revenue yet"]
    F --> G{"Cash or assets<br/>received?"}
    G -->|Yes| H["Refundable advance (liability)"]
    G -->|No| I["Disclose only (no receivable)"]
    H --> J["Barrier overcome"]
    I --> J
    J --> K["Recognize contribution revenue"]
    U --> L{"Donor restriction?"}
    K --> L
    L -->|Yes| M["Net assets WITH donor restrictions"]
    L -->|No| N["Net assets WITHOUT donor restrictions"]
```

#### Accounting Consequences

| Event | Unconditional | Conditional |
| --- | --- | --- |
| Promise made, no cash yet | Recognize receivable and revenue at fair value | Do not recognize; disclose |
| Cash received before barrier overcome | Recognize revenue | Record **refundable advance** (liability) |
| Barrier overcome | No further action | Recognize revenue (or reduce refundable advance) |
| Barrier unlikely to be overcome | Evaluate collectibility only | See "Barriers Remote" below |

**Barriers Remote Practical Expedient:** An NFP may elect to recognize a conditional contribution as revenue in the period received when the likelihood that the barrier will not be met is **remote** at the date of the contribution. This election is an accounting policy. It should be applied consistently and disclosed, and it requires careful judgment. [Inference] Entities should document the basis for concluding that failure is remote, since auditors typically scrutinize this assertion.

#### Recipient Treatment of Conditional Contributions with Payments in Advance

Cash received on a conditional agreement is not revenue. It is reported as a **refundable advance**. It is then relieved in proportion to the barrier being overcome. For cost-reimbursement grants, the barrier is commonly overcome as qualifying costs are incurred, so revenue is recognized as allowable costs are incurred (up to the award amount).

#### Illustrative Classification Table

| Scenario | Barrier? | Return or Release Right? | Classification |
| --- | --- | --- | --- |
| Donor pledges $100,000 to the annual fund with no stipulations | No | No | Unconditional |
| Foundation grants $500,000 if the NFP raises $500,000 in matching funds; unspent funds returned if match not met | Yes (match) | Yes | Conditional |
| Government cost-reimbursement grant of $800,000; unspent funds returned; allowable costs defined | Yes (qualifying expenses) | Yes | Conditional |
| Donor requires an annual report on use of funds; no return right | Administrative only | No | Unconditional |
| Donor pledge payable if the capital campaign reaches $5 million; pledge cancelled otherwise | Yes (measurable target) | Yes (release) | Conditional |
| Donor says "I intend to include the NFP in my will" | N/A | N/A | Not a promise; no recognition (intention to give) |
| Donor revocable bequest | Revocable | N/A | Not recognized until the will is irrevocable (typically on death and probate) |

### Step 3: Promises to Give

#### Recognition

An **unconditional promise to give** is recognized as revenue and a receivable when the promise is made and communicated, at fair value. A promise requires:

- Evidence of the promise (written or oral, though written is far preferable for audit support).
- Communication to the recipient.
- Intent and ability to follow through [Inference, judgment-based].

#### Measurement

| Term | Measurement |
| --- | --- |
| Due within one year | Net realizable value (undiscounted), less allowance for uncollectible amounts |
| Due beyond one year | Fair value, commonly present value of future cash flows |

The present value technique discounts expected cash flows:

$$PV = \sum_{t=1}^{n} \frac{CF_t}{(1+r)^t}$$

**Discount rate requirements (ASC 958-310):**

- Under the **expected cash flow approach** (preferred), the rate is risk-free, and uncertainty is reflected in the cash flows.
- Under the **traditional approach**, a risk-adjusted rate that includes credit risk is used.
- Per standard practice, the discount rate is set at the date the promise is initially recognized and is not updated for subsequent changes in market rates (the rate is "locked in" for that promise) [Inference: confirm against current guidance for the specific measurement approach used].

#### Subsequent Accretion

Accretion of the discount is recognized as **contribution revenue**, not interest income, and takes the same donor restriction classification as the original promise.

**Example**

On January 1, Year 1, a donor makes an unconditional, unrestricted-purpose pledge of $100,000 payable in three annual installments of $40,000 (Dec 31 of Year 1, 2, and 3, totaling $120,000). The NFP discounts at 5%, and the pledge carries no purpose restriction, though the time pattern creates a time restriction.

$$PV = \frac{40{,}000}{1.05} + \frac{40{,}000}{1.05^2} + \frac{40{,}000}{1.05^3} \approx 38{,}095 + 36{,}281 + 34{,}554 = 108{,}930$$

| Date | Account | Debit | Credit | Class |
| --- | --- | --- | --- | --- |
| Jan 1, Year 1 | Contributions receivable | $120,000 |  |  |
|  | Discount on contributions receivable |  | $11,070 |  |
|  | Contribution revenue |  | $108,930 | With donor restrictions (time) |
| Dec 31, Year 1 (accretion) | Discount on contributions receivable | $5,447 |  |  |
|  | Contribution revenue (accretion) |  | $5,447 | With donor restrictions (time) |
| Dec 31, Year 1 (cash) | Cash | $40,000 |  |  |
|  | Contributions receivable |  | $40,000 |  |
| Dec 31, Year 1 (release) | Net assets released from restrictions (with donor restrictions) | $40,000 |  |  |
|  | Net assets released from restrictions (without donor restrictions) |  | $40,000 |  |

The Year 1 accretion is $108{,}930 \times 0.05 \approx 5{,}447$.

[Note: Time-restricted net assets are released as each installment becomes due and the time restriction lapses. Entities may release the installment due at year end in that same year, with disclosure. Practice varies on presentation timing for amounts that become due within the period.]

#### Allowance for Uncollectible Promises

Entities estimate uncollectible amounts using historical collection experience, aging, donor-specific information, and economic conditions. Under the current expected credit loss framework (ASC 326), **contributions receivable are excluded from the scope of CECL** because they are not within the financial asset categories covered. Entities continue to use the ASC 958-310 approach.

#### Disclosures for Promises to Give

- Amounts expected to be collected in less than one year, in one to five years, and in more than five years.
- Allowance for uncollectible promises and discount.
- Unconditional promises: nature, composition, and any donor restrictions.
- Conditional promises: total amounts and a description of the nature of the conditions (barrier and right of return or release), including the amounts received in advance.

### Step 4: Donor Restrictions

#### Definition and Sources

A **donor-imposed restriction** is a stipulation that limits the use of contributed assets and meets the definition of a donor restriction (for purpose, time, or perpetual holding). The stipulation must come from the donor or grantor, not from the NFP's own board, management, or from a contractual commitment unrelated to the donor's gift.

| Type of Restriction | Description | Release Trigger |
| --- | --- | --- |
| **Purpose** | Use limited to a specific program or activity | Qualifying expense incurred or program purpose fulfilled |
| **Time** | Use limited to a future period or date | Passage of time or occurrence of a stated date |
| **Perpetual** | Principal must be held in perpetuity | Never released (endowment corpus) |
| **Combined** | For example, "for scholarships beginning next year" | Both purpose and time conditions satisfied |

#### Restrictions Versus Conditions

| Feature | Restriction | Condition |
| --- | --- | --- |
| Question answered | **How or when may the assets be used?** | **Is the NFP entitled to the assets at all?** |
| Effect on recognition | Revenue recognized now | Revenue deferred until barrier overcome |
| Effect on classification | Net assets with donor restrictions | None until recognized |
| Consequence of failure | Typically may need to return or use for alternative purpose only if the donor agreement specifies | Assets returned or obligation released |

A single agreement may contain both: a **conditional and restricted** grant is recognized when the barrier is overcome, and then classified as with donor restrictions until the restriction is also met.

#### Determining Whether a Donor Restriction Exists

| Situation | Typical Analysis |
| --- | --- |
| Gift letter says "for the youth literacy program" | Purpose restriction |
| Donation to a general annual fund | No donor restriction |
| Board designates funds for a reserve | No donor restriction (board designation only) |
| Solicitation says "your gift will fund clean-water wells," and the donor responds without more | Facts and circumstances judgment; assess whether the appeal created a stipulation. Legal counsel often advised for ambiguous cases. [Inference] |
| Grant states "for general operations" | No restriction by purpose; check time stipulations |
| Gift received for a future period | Time restriction |
| Donor requires use for fundraising shortfall only if needed | Review for specificity |

**Key Points**

- The mere fact that an NFP's mission is narrow does not create a donor restriction.
- General stipulations that limit use to a broad class of activities consistent with the NFP's mission (such as "to support the NFP's work") do not typically create restrictions.
- Restrictions may be **clarified by the donor** after the gift. If the donor and NFP modify a restriction in a way that is a change in the stipulation, the modified restriction governs and the net asset reporting is updated accordingly.
- A **donor may release a restriction** or a court may modify it under applicable law, such as the cy pres doctrine or UPMIFA procedures for endowments.

#### Release from Restrictions

When a restriction is met, the NFP reports **net assets released from restrictions**. In the statement of activities, this is shown as an increase in net assets without donor restrictions and a decrease in net assets with donor restrictions.

**Simultaneous release option:** An NFP may report a donor-restricted contribution as without donor restrictions when the restriction is met in the same reporting period as the contribution is recognized. This must be a **consistently applied accounting policy** and be disclosed.

**Long-lived assets:** Contributions of cash restricted for acquiring or constructing long-lived assets, and gifts of long-lived assets themselves, are reported as with donor restrictions until the asset is **placed in service**, unless the donor explicitly stipulates a period of use. If the donor stipulates how long the asset must be used, the restriction is released over that period.

#### Release Illustration

**Example**

A donor gives $200,000 restricted for a nutrition outreach program. In the same year, the NFP spends $150,000 on qualifying costs and the remaining $50,000 is unspent at year end.

| Policy | With donor restrictions | Without donor restrictions |
| --- | --- | --- |
| **Without simultaneous release election** | Revenue +$200,000; release ($150,000); ending $50,000 | Release +$150,000 less expenses ($150,000) |
| **With simultaneous release election** | Revenue +$50,000 (the portion not released in the same period) | Revenue +$150,000 (the portion met in-period) less expenses ($150,000) |

Under either policy, ending net assets with donor restrictions total $50,000, and total change in net assets is the same. Only the presentation differs.

### Special Contribution Topics

#### Contributed Services

An NFP recognizes contributed services at fair value **only if** they:

1. **Create or enhance nonfinancial assets** (for example, volunteers building a facility), **or**
2. **Require specialized skills**, are **provided by individuals possessing those skills**, and would **typically need to be purchased** if not provided by donation.

Examples that typically qualify: pro bono legal, accounting, or medical services. Examples that typically do not: general volunteer labor, unskilled event help.

**Example**

An attorney donates 100 hours of legal services. The NFP would typically pay $300 per hour for those services.

| Account | Debit | Credit |
| --- | --- | --- |
| Legal expense (program or management, based on function) | $30,000 |  |
| Contributed nonfinancial assets (revenue) |  | $30,000 |

#### Contributed Nonfinancial Assets

Gifts-in-kind such as supplies, equipment, real estate, and use of facilities are recognized at fair value on the date of the gift. Under ASU 2020-07, NFPs report these as a **separate line item** in the statement of activities. Disclosures include:

- Amounts by category (for example, services, supplies, securities, use of facilities).
- Whether the assets were monetized or used in programs, and which programs.
- Any donor-imposed restrictions.
- Valuation techniques and inputs for fair value.
- Principal markets used.

#### Gifts of Securities and Other Assets

- Marketable securities: recognized at fair value on the gift date. The donor's holding period or basis does not matter for the NFP's accounting.
- Real estate or other illiquid assets: recognized at fair value, typically supported by an independent appraisal.
- Unique assets: collections items may be exempt from capitalization if policy criteria are met.

#### Gifts of Use of Facilities and Free Rent

- An unconditional promise to give the use of facilities for a period can be reported as a contribution (rent-free use). The accounting depends on whether the arrangement is a promise to give the use of property (revenue and related expense) or a lease.
- [Inference] Distinguishing a lease from a donation of use of property can require analysis under ASC 842 and ASC 958-605.

#### Split-Interest Agreements (Overview)

Charitable gift annuities, charitable remainder trusts, and charitable lead trusts involve a donor transferring assets for the benefit of a beneficiary and the NFP. The NFP's contribution revenue equals the fair value of assets received less the present value of obligations to other beneficiaries. Detailed treatment requires separate coverage.

#### Agency, Trust, and Intermediary Transactions

When an NFP receives assets as an **agent, trustee, or intermediary** and the donor has not granted **variance power** (the power to redirect the assets to another beneficiary), the NFP records a liability to the specified beneficiary and does not recognize contribution revenue. If the NFP has variance power, or if the NFP and beneficiary are financially interrelated, the accounting differs. Community foundations and federated fundraising entities often face this analysis.

| Feature | Agent or intermediary (no variance power) | Principal recipient (variance power or no named beneficiary) |
| --- | --- | --- |
| Revenue | Not recognized | Recognized as contribution |
| Liability | Recorded to the named beneficiary | None |
| Typical entities | Pass-through funds, donor-designated funds | Discretionary funds |

#### Conditional and Restricted Government Grants

Government cost-reimbursement grants typically follow the conditional test. A representative treatment:

| Stage | Entry |
| --- | --- |
| Award signed, no cash | Disclose conditional award; no recognition |
| Qualifying costs incurred | Debit grant receivable, credit grant revenue (or release refundable advance) |
| Cash drawn in advance | Debit cash, credit refundable advance |
| Final close-out with return of excess funds | Debit refundable advance, credit cash |

### Integrated Worked Example

**Example**

*Riverbend Literacy Alliance* is a hypothetical NFP with a December 31 year end. All data are fictional.

**Transactions during Year 1:**

1. **Unconditional unrestricted pledge:** Donor A pledges $60,000, payable in the next 6 months. Discounting is immaterial.
2. **Time-restricted multi-year pledge:** Donor B pledges $90,000, payable $30,000 annually over three years starting December 31 of Year 1. The discount rate is 4%.
3. **Conditional matching grant:** Foundation C offers up to $150,000 if the NFP raises $150,000 from other donors by June 30, Year 2. Foundation C may rescind the grant if the match is not met. Foundation C paid $50,000 in advance in November Year 1.
4. **Purpose-restricted gift:** Donor D gives $80,000 cash for a tutoring program. The NFP spends $55,000 on tutoring costs in Year 1.
5. **Gala:** 200 guests each pay $250 for tickets. The fair value of the dinner is $90 per ticket.
6. **Contributed legal services:** An attorney donates services with a fair value of $20,000, meeting the specialized skills criteria.
7. **Revocable bequest:** Donor E informs the NFP that the donor's will includes a $100,000 gift to the NFP.

#### Analysis and Entries

| # | Analysis | Recognition | Net Asset Class |
| --- | --- | --- | --- |
| 1 | Unconditional, no restriction | Revenue $60,000 | Without donor restrictions |
| 2 | Unconditional; time restriction | PV of 3 payments of $30,000 at 4% | With donor restrictions (time) |
| 3 | Barrier (match) and right of return or release: conditional | $50,000 refundable advance; no revenue | None (liability) |
| 4 | Unconditional; purpose restriction | Revenue $80,000, then release of $55,000 | With donor restrictions, then partial release |
| 5 | Mixed transaction | Exchange $18,000; contribution $32,000 | Without donor restrictions |
| 6 | Contributed service meeting criteria | Revenue and expense $20,000 | Without donor restrictions |
| 7 | Revocable intention | Not recognized | Disclosure only if material or relevant |

**Calculations**

Pledge B present value:

$$PV = \frac{30{,}000}{1.04} + \frac{30{,}000}{1.04^2} + \frac{30{,}000}{1.04^3} \approx 28{,}846 + 27{,}736 + 26{,}669 = 83{,}251$$

Gala split:

- Exchange component: $200 \times 90 = 18{,}000$
- Contribution component: $200 \times (250 - 90) = 32{,}000$

**Journal Entries**

| Item | Account | Debit | Credit |
| --- | --- | --- | --- |
| 1 | Contributions receivable | $60,000 |  |
|  | Contribution revenue (without donor restrictions) |  | $60,000 |
| 2 | Contributions receivable | $90,000 |  |
|  | Discount on contributions receivable |  | $6,749 |
|  | Contribution revenue (with donor restrictions, time) |  | $83,251 |
| 3 | Cash | $50,000 |  |
|  | Refundable advance |  | $50,000 |
| 4a | Cash | $80,000 |  |
|  | Contribution revenue (with donor restrictions, purpose) |  | $80,000 |
| 4b | Program expense | $55,000 |  |
|  | Cash |  | $55,000 |
| 4c | Net assets released from restrictions (with donor restrictions) | $55,000 |  |
|  | Net assets released from restrictions (without donor restrictions) |  | $55,000 |
| 5 | Cash | $50,000 |  |
|  | Special events revenue: exchange component |  | $18,000 |
|  | Contribution revenue (without donor restrictions) |  | $32,000 |
| 6 | Professional fees | $20,000 |  |
|  | Contributed nonfinancial assets revenue |  | $20,000 |

#### Year-End Summary of Net Asset Effects

| Item | Without Donor Restrictions | With Donor Restrictions |
| --- | --- | --- |
| Pledge A | 60,000 |  |
| Pledge B (PV) |  | 83,251 |
| Purpose gift (Donor D) |  | 80,000 |
| Gala (contribution portion) | 32,000 |  |
| Contributed legal services | 20,000 |  |
| Release of purpose restriction | 55,000 | (55,000) |
| Release of Year 1 time restriction (assumes installment due 12/31 is released in Year 1, $30,000 collected) | 30,000 | (30,000) |
| **Net effect on net assets (before expenses)** | **197,000** | **78,251** |

**Output**

- Total contribution revenue recognized before releases: $60{,}000 + 83{,}251 + 80{,}000 + 32{,}000 + 20{,}000 = 275{,}251$ (excluding exchange revenue of $18,000).
- Refundable advance of $50,000 appears as a liability and is **not** included in revenue.
- The $100,000 revocable bequest is not recognized.
- Ending net assets with donor restrictions (before accretion): $83{,}251 + 80{,}000 - 55{,}000 - 30{,}000 = 78{,}251$, composed of time-restricted $53,251 and purpose-restricted $25,000. Accretion on pledge B for the remainder of the year is not included in this simplified illustration.

### Presentation and Disclosure Requirements

**Statement of financial position**

- Contributions receivable, net of allowance and discount, presented separately or in notes.
- Refundable advances as liabilities.
- Net assets by class, with donor-restricted amounts described on the face or in notes.

**Statement of activities**

- Contribution revenue by class, with contributed nonfinancial assets as a separate line.
- Net assets released from restrictions, shown as a reclassification.

**Notes**

- Nature and amounts of donor restrictions by purpose, time, and perpetual nature.
- Accounting policy for simultaneous release and, if elected, for barriers considered remote.
- Maturity analysis of unconditional promises and a description of conditional promises.
- Contributed nonfinancial assets by category and valuation methodology.

### Forensic Accounting Perspectives

Contribution accounting depends on judgments about donor intent, timing, and valuation, and these create opportunities for manipulation or error.

| Risk | Scheme or Error | Forensic Test |
| --- | --- | --- |
| Premature revenue recognition | Recognizing conditional grants or revocable bequests as revenue to meet budget or covenant targets | Read grant agreements for barrier and right of return or release; review subsequent events and subsequent receipts |
| Inflated or fictitious pledges | Recording pledges unsupported by donor communication, or with unrealistic collectibility | Confirm pledges directly with donors; trace collections after year end; analyze write-off history and allowance adequacy |
| Misclassification of restrictions | Reporting donor-restricted gifts as without donor restrictions to mask overspending | Compare gift instruments, solicitations, and grant terms to net asset coding; test for patterns of unrestricted classification at year end |
| Early or unsupported releases | Releasing restrictions without qualifying expenditures | Trace each release to eligible costs and dates; test whether the expense actually relates to the stated purpose |
| Diversion of restricted cash | Using restricted gifts for operating shortfalls | Compare cash and investments held for restricted purposes to net assets with donor restrictions; review interfund borrowing |
| Related-party gifts and round-tripping | Donor is paid back through contracts or inflated purchases, creating circular flows that inflate revenue | Match donor names to vendor and board records; examine unusual contracts near large gifts |
| Overvalued in-kind gifts | Inflated appraisal values, sometimes with donor-influenced appraisers | Obtain independent valuations; test donor relationships with appraisers; evaluate whether the asset is used or sold |
| Mischaracterized exchange transactions | Treating exchange revenue as contributions to improve donor-support ratios, or the reverse | Evaluate commensurate value; analyze contract deliverables |
| Grant compliance violations | Charging unallowable costs to grants; failing to return unused conditional funds | Test grant expenditures against allowable cost rules (for U.S. federal awards, 2 CFR 200 Uniform Guidance); examine refundable advances for aging |
| Inadequate cut-off | Recording year-end gifts in the wrong period | Review pledge dates, deposit dates, and postmarks around year end |

**Key Points**

- **Red flags:** Sudden growth in contributions receivable without matching cash receipts, large year-end pledges, restricted net assets that grow while qualifying spending is absent, frequent write-offs of older pledges, and heavy reliance on estimated in-kind values.
- **Evidence standards:** Grant agreements, pledge cards, donor correspondence, board minutes, and gift acceptance policies are primary evidence for classification decisions.
- **Controls:** Gift acceptance policy, central gift registry, restricted fund tracking by project code, segregation between development staff and accounting, periodic donor confirmations, and board or audit committee review of unusual gifts.

### Common Pitfalls

- Treating every restricted gift as conditional, or treating every conditional grant as restricted. Conditions affect *recognition*, while restrictions affect *classification*.
- Recognizing a conditional grant in full when signed, rather than as the barrier is overcome.
- Ignoring the right of return or release element and classifying an agreement as conditional on a barrier alone.
- Classifying a board designation or contractual limit as a donor restriction.
- Failing to discount unconditional multi-year pledges, or recording the accretion as interest income.
- Reporting an expectation or revocable bequest as a receivable.
- Omitting conditional promises from the notes.
- Releasing long-lived asset restrictions over the useful life without an explicit donor stipulation, instead of at placed-in-service.
- Mixing up exchange revenue and contributions, particularly for government awards and fundraising events.
- Overlooking variance power and recording agency transactions as revenue.

**Conclusion**

Contribution accounting rests on three sequential judgments: whether value was exchanged, whether the agreement is conditional, and whether a donor restriction applies. Conditions govern *when* revenue is recognized, restrictions govern *where* it is classified, and releases track *how* donor stipulations are satisfied. For accountants and forensic examiners, the controlling evidence is the underlying agreement: the barrier, the right of return or release, the source of any limitation, and the actual pattern of spending against restricted funds.

**Related Topics**

- Net Asset Classes and Release Mechanics
- Endowment Accounting and UPMIFA
- Split-Interest Agreements and Beneficial Interests in Trusts
- Contributed Nonfinancial Assets and Valuation
- Government Grants and Cost-Reimbursement Awards (2 CFR 200)
- Agency, Trust, and Intermediary Transactions
- Functional Expense Allocation and Joint Costs
- Fraud Examination in Not-for-Profit Entities
- GASB Nonexchange Transactions (GASB 33 and Related Standards)
- Statement of Cash Flows Classification of Restricted Contributions
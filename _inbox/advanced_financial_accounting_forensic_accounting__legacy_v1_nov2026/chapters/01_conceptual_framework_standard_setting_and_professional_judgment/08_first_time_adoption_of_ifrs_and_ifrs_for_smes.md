## First Time Adoption of IFRS and IFRS for SMEs


Two related but distinct transition regimes govern an entity's move to International Financial Reporting Standards. IFRS 1 *First-time Adoption of International Financial Reporting Standards* governs the move to full IFRS Accounting Standards. Section 35 *Transition to the IFRS for SMEs* governs the move to the *IFRS for SMEs Accounting Standard*, a separate, simplified standard for entities without public accountability. Both aim to produce opening balances and comparatives that are transparent, comparable across periods, and affordable to produce. Both also create unusual risks, because transition adjustments are normally recognised directly in equity and bypass profit or loss.

### Scope and Framework Selection

An entity's choice of framework depends on its public accountability and on the requirements of its jurisdiction, which decides which entities must, may, or may not use each framework.

| Question | Full IFRS (IFRS 1 applies on first adoption) | IFRS for SMEs (Section 35 applies on first adoption) |
| --- | --- | --- |
| Who uses it? | Typically listed entities and entities with public accountability, plus other entities permitted or required by local law | Entities without public accountability that publish general purpose financial statements for external users |
| Public accountability test | Not applicable as an eligibility test | Entity is ineligible if its debt or equity instruments trade (or are in the process of being issued) in a public market, or if holding assets in a fiduciary capacity for a broad group of outsiders is one of its primary businesses (for example banks, insurers, brokers, pension funds, mutual funds) |
| Who decides? | Local law, securities regulator, or stock exchange | Local law or regulator decides who may or must use it. The IASB does not mandate its use |
| Disclosure burden | Full | Substantially reduced |

```mermaid
flowchart TD
    A["Entity prepares general purpose financial statements"] --> B{"Public accountability?"}
    B -- "Yes" --> C["Full IFRS Accounting Standards required or expected"]
    B -- "No" --> D{"Jurisdiction permits IFRS for SMEs and entity elects it?"}
    D -- "Yes" --> E["IFRS for SMEs"]
    D -- "No" --> F["Full IFRS, or local GAAP where allowed"]
    C --> G{"Previously reported under IFRS?"}
    F --> G
    G -- "No, previous GAAP was local GAAP or IFRS for SMEs" --> H["IFRS 1 applies"]
    G -- "Yes, continuous application" --> I["Not a first-time adopter: apply IFRS and IAS 8 directly"]
    G -- "Yes, but stopped and is now returning" --> J["Choice: apply IFRS 1, or restate retrospectively as if never stopped"]
    E --> K{"Previous framework?"}
    K -- "Local GAAP or full IFRS" --> L["Section 35 applies"]
    K -- "Previously applied IFRS for SMEs, stopped, returning" --> M["Choice: apply Section 35, or retrospective application under Section 10"]
```

### Part 1: IFRS 1 First-time Adoption of IFRS

#### Core Definitions

- **First IFRS financial statements:** The first annual financial statements in which the entity makes an explicit and unreserved statement of compliance with IFRS Accounting Standards.
- **Previous GAAP:** The basis of accounting the entity used immediately before adopting IFRS (local GAAP, US GAAP, or IFRS for SMEs, among others). The IFRS for SMEs counts as previous GAAP for IFRS 1 purposes.
- **Date of transition:** The beginning of the earliest period for which the entity presents full comparative information under IFRS.
- **Reporting date:** The end of the latest period covered by the first IFRS financial statements.
- **Opening IFRS statement of financial position:** The statement of financial position prepared at the date of transition, which is the starting point for IFRS accounting.

#### When an Entity Is (and Is Not) a First-time Adopter

An entity is a first-time adopter if its most recent previous financial statements:

- Were prepared under national requirements that are not consistent with IFRS in all respects.
- Were prepared in conformity with IFRS in all respects except that they lacked an explicit and unreserved statement of compliance.
- Contained an explicit statement of compliance with some, but not all, IFRS.
- Followed national requirements and used some individual IFRS for items without national guidance.
- Were prepared under national requirements and reconciled some amounts to IFRS.
- Were prepared for internal use only, without being given to owners or external parties.
- Were not prepared at all (a new reporting requirement or a newly formed reporting entity).

An entity that previously stated unreserved compliance with IFRS, stopped, and now returns to IFRS may either apply IFRS 1 or apply IFRS retrospectively as if it had never stopped (using IAS 8 principles). An entity that has published IFRS financial statements and simply continues is not a first-time adopter.

#### Timeline of the First IFRS Financial Statements

IFRS 1 requires at least one year of comparative information. A first-time adopter therefore presents at least three statements of financial position: the reporting date, the end of the comparative period, and the opening position at the date of transition.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" width="720" height="250" role="img" aria-label="First-time Adoption Timeline (svg_diagram)">
<title>First-time Adoption Timeline (svg_diagram)</title>
<rect x="0" y="0" width="720" height="250" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">First-time Adoption Timeline (svg_diagram)</text>
<text x="20" y="46" font-family="Arial, sans-serif" font-size="11" fill="#555555">Illustrative: one comparative year, calendar year-end</text>
<line x1="60" y1="130" x2="660" y2="130" stroke="#444444" stroke-width="3" />
<circle cx="80" cy="130" r="9" fill="#1f4e79" />
<circle cx="360" cy="130" r="9" fill="#2e75b6" />
<circle cx="640" cy="130" r="9" fill="#1f4e79" />
<text x="80" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Date of transition</text>
<text x="80" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">1 Jan 20X1</text>
<text x="80" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Opening IFRS balance sheet</text>
<text x="360" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">End of comparative period</text>
<text x="360" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">31 Dec 20X1</text>
<text x="360" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Comparative statements</text>
<text x="640" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Reporting date</text>
<text x="640" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">31 Dec 20X2</text>
<text x="640" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">First IFRS financial statements</text>
<text x="220" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Comparative period</text>
<text x="500" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">First IFRS reporting period</text>
<text x="360" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Same IFRS versions applied to all periods presented</text>
</svg>

#### Core Principles of IFRS 1

1. **Single set of policies:** The entity uses accounting policies based on the IFRS in force at the end of its first IFRS reporting period, and applies them consistently to the opening statement of financial position and all periods presented. A standard that is not yet mandatory may be applied early if it permits early application, but the entity may not mix different versions of one standard across the periods presented.
2. **Opening balance sheet steps:** The entity recognises all assets and liabilities IFRS requires, derecognises items IFRS does not permit, reclassifies items classified differently under previous GAAP, and applies IFRS measurement to all recognised items.
3. **Retrospective default:** The transitional provisions in other IFRS generally do not apply to first-time adopters. IFRS 1 contains its own mandatory exceptions and optional exemptions.
4. **Equity recognition:** Adjustments arising from the transition are recognised directly in retained earnings (or another category of equity where appropriate) at the date of transition.
5. **Estimates:** Estimates at the date of transition and at the end of the comparative period must be consistent with estimates made at those dates under previous GAAP, unless there is objective evidence the previous estimates were in error or the previous GAAP policy differs from IFRS. Information received after the date of transition is treated as a non-adjusting event in the period received, which prevents the use of hindsight. Estimates needed under IFRS but not required under previous GAAP (for example a provision or fair value) must reflect conditions existing at the date of transition.

#### Mandatory Exceptions (Appendix B)

These areas prohibit full retrospective application, mainly because hindsight would be unavoidable.

| Area | Requirement (summary) |
| --- | --- |
| Derecognition of financial assets and liabilities | Apply the IFRS 9 derecognition requirements prospectively to transactions occurring on or after the date of transition. Retrospective application from an earlier date is allowed only if the needed information was obtained at initial accounting. |
| Hedge accounting | Measure all derivatives at fair value and eliminate deferred gains and losses arising on derivatives previously reported as assets or liabilities. A hedging relationship cannot be reflected in the opening statement of financial position unless it qualifies for hedge accounting under IFRS 9 at the date of transition. Documentation must exist at that date. |
| Non-controlling interests | Specified IFRS 10 requirements (allocating total comprehensive income to owners and non-controlling interests, accounting for changes in ownership without loss of control, and accounting for loss of control) apply prospectively from the date of transition. |
| Classification and measurement of financial assets | Assess business model and contractual cash flow characteristics on the basis of facts and circumstances at the date of transition. |
| Impairment of financial assets | Apply the IFRS 9 impairment requirements retrospectively, subject to relief permitting reasonable and supportable information obtainable without undue cost or effort when determining credit risk at initial recognition. |
| Embedded derivatives | Assess whether an embedded derivative must be separated on the basis of conditions existing at the later of when the entity first became party to the contract and when a reassessment is required. |
| Government loans | Apply IFRS 9 and IAS 20 prospectively to loans existing at the date of transition. The benefit of a below-market rate is not recognised retrospectively unless the information was available at initial recognition. |

#### Optional Exemptions (Appendices C and D)

The exemptions reduce cost where full retrospective application would be impracticable or disproportionate. They are elective, but some are all-or-nothing within a category.

| Exemption | Key content |
| --- | --- |
| Business combinations (Appendix C) | The entity may elect not to restate business combinations before the date of transition. If it elects this, it must follow prescribed rules on classification, recognition, deemed cost of goodwill (previous GAAP carrying amount), and a mandatory goodwill impairment test at the date of transition. The election can also apply to acquisitions of associates and joint venture interests. If the entity restates one past combination, it must restate all later ones. |
| Deemed cost (D5 to D8B) | Property, plant and equipment, investment property (under the cost model), and certain intangible assets may be carried at fair value at the date of transition, at a previous GAAP revaluation that approximated cost or fair value, or at an event-driven fair value (for example from a privatisation or an IPO). |
| Leases (D9 to D9D) | A lessee may assess whether a contract contains a lease on the basis of facts at the date of transition, measure the lease liability at the present value of remaining payments using the incremental borrowing rate at that date, and measure the right-of-use asset at an amount equal to the liability (adjusted for prepaid or accrued payments). |
| Share-based payment | The entity need not apply IFRS 2 to equity instruments that vested before the date of transition (and before specified earlier dates for older grants). |
| Cumulative translation differences | The cumulative translation reserve may be set to zero at the date of transition (with the amount reclassified into retained earnings), avoiding reconstruction of historical translation. |
| Compound financial instruments | If the liability component is no longer outstanding at the date of transition, the entity need not separate the original equity component. |
| Investments in subsidiaries, joint ventures and associates (separate financial statements) | Cost can be measured at deemed cost (fair value or previous GAAP carrying amount). |
| Subsidiary or parent adopting at a different date | A subsidiary that adopts IFRS later than its parent may measure assets and liabilities at the amounts in the parent's consolidated financial statements (excluding consolidation adjustments), or at the amounts from its own date of transition. A parent adopting later than a subsidiary measures the subsidiary's assets and liabilities at the same carrying amounts as in the subsidiary's financial statements. |
| Decommissioning liabilities included in the cost of property, plant and equipment | Simplified measurement at the date of transition, avoiding the reconstruction of historical discount rates. |
| Designation of previously recognised financial instruments | Designation as at fair value through profit or loss, or at fair value through OCI for equity instruments, may be made at the date of transition. |
| Severe hyperinflation | When the functional currency was subject to severe hyperinflation and has normalised, fair value may be used as deemed cost. |
| Revenue, borrowing costs, transfers of assets from customers, stripping costs, service concessions | Targeted relief to limit retrospective effort. |

The list of exemptions is long and amended periodically, so check the version of IFRS 1 in force for the transition date.

#### Presentation and Disclosure

- **Explanation of transition:** The entity explains how the transition from previous GAAP to IFRS affected its reported financial position, financial performance, and cash flows.
- **Reconciliations (IFRS 1.24):** The entity reconciles equity under previous GAAP to equity under IFRS at the date of transition and at the end of the latest period presented under previous GAAP. It also reconciles total comprehensive income for the latest period presented under previous GAAP.
- **Error corrections:** Reconciliations must distinguish corrections of errors from changes in accounting policies.
- **Impairment:** The entity discloses impairment losses recognised or reversed in the opening statement of financial position.
- **Deemed cost disclosures:** If fair value or a revaluation is used as deemed cost, the entity discloses aggregate fair values and aggregate adjustments to previous carrying amounts.
- **Additional comparatives:** If the entity presents comparatives beyond the minimum, the extra periods under previous GAAP must be labelled as such, with an explanation of the principal adjustments needed to make them comply with IFRS.
- **Interim financial reports:** If the entity presents an IAS 34 interim report for part of the period covered by its first IFRS financial statements, additional reconciliations apply.

#### Alternative Disclosure Framework for Eligible Subsidiaries

IFRS 19 *Subsidiaries without Public Accountability: Disclosures* is a separate standard that permits eligible subsidiaries (those without public accountability whose parent produces IFRS consolidated financial statements for public use) to apply reduced disclosures while still applying full IFRS recognition and measurement. It is expected to be effective for annual periods beginning on or after 1 January 2027, with early application permitted. An eligible first-time adopter can combine IFRS 1 with IFRS 19. Eligibility and the interaction with IFRS 1 disclosures should be confirmed against the current text.

### Worked Example: Opening Balance Sheet Under IFRS 1

**Example**

Alpha Manufacturing Ltd (hypothetical) previously reported under local GAAP. Its date of transition is 1 January 20X1, its first IFRS reporting date is 31 December 20X2, and its tax rate is 25%. Amounts are in CU thousands.

| # | Previous GAAP treatment | IFRS treatment | Pre-tax effect on equity |
| --- | --- | --- | --- |
| 1 | Plant carried at depreciated cost of 800 | Fair value at the date of transition of 950 elected as deemed cost | +150 |
| 2 | Development costs of 120 expensed | Capitalised under IAS 38 because all recognition criteria were demonstrably met when the costs were incurred | +120 |
| 3 | Three-year office lease expensed as paid (annual payment 100) | Lease liability and right-of-use asset recognised (IFRS 16 with the D9 exemptions), discount rate 6% | 0 |
| 4 | Constructive obligation for site restoration not recognised | Provision recognised under IAS 37 | -40 |
| 5 | Dividend of 50 declared after the reporting date, accrued as a liability | Reversed, since no liability exists until declaration (IAS 10) | +50 |

**Step 1: Measure the lease liability.**

$$L = \sum_{t=1}^{3} \frac{100}{(1.06)^t} = 100 \times \frac{1 - (1.06)^{-3}}{0.06} \approx 267.3$$

The right-of-use asset is set equal to the liability (no prepayments or accruals), so the equity effect is zero. The statement of financial position grosses up by 267.3 on both sides, which affects leverage and EBITDA-based ratios.

**Step 2: Compute deferred tax.**

- Item 1: deferred tax liability of $0.25 \times 150 = 37.5$
- Item 2: deferred tax liability of $0.25 \times 120 = 30.0$
- Item 4: deferred tax asset of $0.25 \times 40 = 10.0$

Net deferred tax liability: $37.5 + 30.0 - 10.0 = 57.5$ (before any offsetting permitted by IAS 12). The dividend reversal has no tax effect.

**Step 3: Compute the net equity adjustment.**

$$\Delta E = (150 + 120 + 0 - 40 + 50) - 57.5 = 280 - 57.5 = 222.5$$

**Output**

| Line item | Previous GAAP | Adjustment | IFRS |
| --- | --- | --- | --- |
| Property, plant and equipment | 800.0 | +150.0 | 950.0 |
| Capitalised development costs | 0.0 | +120.0 | 120.0 |
| Right-of-use asset | 0.0 | +267.3 | 267.3 |
| Deferred tax asset | 0.0 | +10.0 | 10.0 |
| Other assets | 1,400.0 | 0.0 | 1,400.0 |
| **Total assets** | **2,200.0** | **+427.3** | **2,627.3** |
| Lease liability | 0.0 | +267.3 | 267.3 |
| Provisions | 0.0 | +40.0 | 40.0 |
| Deferred tax liability | 0.0 | +67.5 | 67.5 |
| Dividend payable | 50.0 | -50.0 | 0.0 |
| Other liabilities | 650.0 | 0.0 | 650.0 |
| **Total liabilities** | **700.0** | **+324.8** | **1,024.8** |
| **Equity** | **1,500.0** | **+222.5** | **1,722.5** |

Check: total assets of 2,627.3 equal total liabilities of 1,024.8 plus equity of 1,722.5.

The disclosed reconciliation would present equity of 1,500.0 under previous GAAP, the itemised adjustments totalling +222.5, and equity of 1,722.5 under IFRS, together with the required explanations.

**Key Points**

- Every adjustment above goes to opening retained earnings, not to profit or loss, which is why the opening position is a high-risk area.
- Item 2 requires contemporaneous evidence that the IAS 38 criteria were met when the costs were incurred. Hindsight cannot be used to justify capitalisation.
- Item 3 changes no equity but alters leverage, interest cover, and EBITDA, which may trigger covenant consequences.

### Part 2: IFRS for SMEs and Section 35

#### Purpose and Design

The *IFRS for SMEs Accounting Standard* is a self-contained standard, issued by the IASB, that provides recognition and measurement requirements for entities without public accountability. It is derived from full IFRS but simplified by:

- Omitting topics irrelevant to smaller entities (for example earnings per share, segment reporting, and interim financial reporting).
- Offering fewer accounting policy choices and simplified recognition and measurement rules.
- Reducing disclosure requirements substantially.
- Using relief concepts such as "undue cost or effort."
- Revising principles only periodically, through comprehensive reviews rather than each time full IFRS changes.

#### Editions and Timing

- The original standard was issued in 2009, and the second edition (with 2015 amendments) was effective from 2017.
- The IASB issued the third edition in 2025, effective for annual periods beginning on or after 1 January 2027, with earlier application permitted. [Version-dependent: confirm effective date and jurisdictional adoption status before relying on either.]
- The third edition aligns several sections with more recent IFRS Accounting Standards, including fair value measurement, consolidated financial statements, business combinations, and revenue from contracts with customers. Its approach to leases and financial instruments differs from IFRS 16 and IFRS 9, so section-level comparisons must be checked against the edition applied. [Unverified: the extent of financial instrument and lease alignment should be confirmed against the published text.]

#### Section 35 Transition to the IFRS for SMEs

Section 35 sets out how an entity moves to the IFRS for SMEs and is structured similarly to IFRS 1 but with fewer exceptions and exemptions.

- **Who is a first-time adopter:** An entity presenting its first annual financial statements that conform to the IFRS for SMEs, regardless of whether the previous framework was full IFRS, local GAAP, or something else. An entity that applied the IFRS for SMEs, stopped, and returns may choose Section 35 or retrospective application under Section 10.
- **Date of transition:** The beginning of the earliest period for which full comparative information is presented in accordance with the IFRS for SMEs.
- **General requirement:** The entity applies the IFRS for SMEs in effect at the end of its first reporting period to the opening statement of financial position and to all periods presented, recognising, derecognising, reclassifying, and remeasuring in accordance with the standard.
- **Equity recognition:** Adjustments are recognised directly in retained earnings (or another category of equity) at the date of transition.
- **Mandatory exceptions (summary):** Derecognition of financial assets and liabilities, hedge accounting, accounting estimates, and in some editions non-controlling interests and discontinued operations. The scope is narrower than IFRS 1 Appendix B.
- **Optional exemptions (representative):** Business combinations, share-based payment, fair value or revaluation as deemed cost, cumulative translation differences, compound financial instruments, separate financial statements, deferred income tax, service concession arrangements, extractive activities, arrangements containing a lease, decommissioning liabilities, designation of previously recognised financial instruments, and severe hyperinflation. [Verify the exact list in the edition applied.]
- **Impracticability:** If it is impracticable to make one or more required adjustments, relief is available, with prescribed disclosure.
- **Disclosures:** Explanation of how the transition affected financial position and performance, and reconciliations of equity at the date of transition and at the end of the latest period under the previous framework, and of profit or loss for the latest period under the previous framework, with error corrections distinguished.

#### Principal Differences Between Full IFRS and the IFRS for SMEs

| Area | Full IFRS | IFRS for SMEs (second edition unless noted) |
| --- | --- | --- |
| Disclosure volume | Extensive | Substantially reduced |
| Segment reporting, EPS, interim reporting | Required for entities in scope | Not required by the standard |
| Borrowing costs | Qualifying borrowing costs capitalised (IAS 23) | Expensed |
| Goodwill and intangibles with indefinite lives | Not amortised; annual impairment test for goodwill | Amortised over useful life, with a default period (commonly 10 years) when a reliable estimate is not possible |
| Development costs | Capitalised when IAS 38 criteria are met | Expensed [version-dependent: verify for the edition applied] |
| Investment property | Cost or fair value policy choice | Fair value through profit or loss when measurable without undue cost or effort, otherwise cost model |
| Financial instruments | IFRS 9 classification, expected credit loss, extensive hedge accounting | Basic instruments at amortised cost, others at fair value through profit or loss, simplified hedge accounting. Third edition changes should be verified |
| Leases | IFRS 16 single lessee model | Finance and operating lease classification retained in the second edition. Verify third edition treatment |
| Defined benefit plans | Projected unit credit method with full requirements | Simplifications available where undue cost or effort would otherwise result |
| Fallback guidance | IAS 8 hierarchy | Section 10 hierarchy, where an entity may (not must) consider the requirements of full IFRS for similar issues |

#### Moving Between the Two Frameworks

- **Full IFRS to IFRS for SMEs:** Section 35 applies. The entity must reconsider recognition and measurement choices that the SMEs standard prohibits (for example capitalised borrowing costs or non-amortised goodwill).
- **IFRS for SMEs to full IFRS:** IFRS 1 applies, because the IFRS for SMEs is previous GAAP for IFRS 1 purposes. Typical adjustments include capitalising borrowing costs, reversing goodwill amortisation, and applying IFRS 8, IAS 33, and the full disclosure set.
- **Group alignment:** A subsidiary using the IFRS for SMEs within a group reporting under full IFRS must supply information in full IFRS form for consolidation, and the group-level transition rules (parent earlier or later than subsidiary) must be considered.

### Forensic Accounting and Professional Judgment Considerations

Because transition adjustments hit equity rather than profit or loss, the opening position is a recognised area of manipulation risk. The reasons include its reduced visibility, its influence on later earnings, and its effect on covenants, tax, dividends, and compensation.

| Risk | How it arises | Forensic or audit response |
| --- | --- | --- |
| Inflated deemed cost | Valuations of property, plant and equipment or investment property chosen to raise equity or borrowing capacity, using unsupported assumptions or related-party appraisers | Evaluate valuer independence, competence, and methodology, compare to market evidence, and test depreciation consequences |
| "Big bath" at transition | Excess provisions or impairments booked directly to equity, then released to profit later | Compare provisions to IAS 37 criteria and to historical estimates, then trace subsequent releases |
| Hindsight in estimates | Estimates revised using information that emerged after the date of transition | Compare estimates with those made at the date of transition under previous GAAP and with contemporaneous documentation |
| Selective exemptions | Choosing exemptions only where they enhance reported equity or ratios | Obtain the entity's exemption rationale and recompute results under alternative elections |
| Unsupported capitalisation | Costs capitalised retrospectively without contemporaneous evidence of criteria | Require documentation dated at or near the time costs were incurred |
| Hedge accounting reconstruction | Relationships designated retrospectively | Confirm documentation existed at the date of transition |
| Covenant and tax effects | Debt agreements tied to previous GAAP or to specific ratios, deferred tax errors in the opening position | Review covenant definitions (including frozen GAAP clauses), recompute deferred tax on every adjustment |
| Concealed prior-period errors | Errors corrected inside "transition adjustments" without disclosure | Require the reconciliation to separate error corrections from policy changes |
| Weak reconciliation | Equity reconciliation does not tie to ledgers or the audited previous GAAP statements | Reperform the reconciliation from ledger and trial balance level |

Professional judgment is required in several areas: whether the entity is a first-time adopter, which exemptions to elect and their consistency across categories, estimating fair values without hindsight, determining qualification for hedge accounting at the date of transition, and for the IFRS for SMEs, applying the "undue cost or effort" relief appropriately and consistently.

**Transition Project Phases**

1. **Scoping and gap analysis:** Identify differences between previous GAAP and the target framework.
2. **Policy selection:** Choose accounting policies and exemptions and document the rationale.
3. **Opening balance sheet:** Prepare, review, and approve the opening position, including valuations and tax.
4. **Parallel run:** Maintain both bases for the comparative period to support reconciliations.
5. **Systems and controls:** Update charts of accounts, data capture, and review controls.
6. **Stakeholder impact:** Assess effects on covenants, taxes, dividends, bonuses, and investor communication.
7. **Disclosure drafting:** Prepare the explanation of transition and the required reconciliations.

### Common Pitfalls

1. **Mixing versions of a standard:** Applying different versions to different periods presented.
2. **Hindsight:** Revising estimates at the date of transition using later information.
3. **Misreading the exemptions:** Applying an optional exemption outside its permitted scope, or ignoring the all-or-nothing nature of some elections.
4. **Omitted deferred tax:** Failing to recognise deferred tax on each transition adjustment.
5. **Hedge accounting without documentation:** Assuming relationships carry over from previous GAAP.
6. **Reconciliation gaps:** Not separating error corrections from policy changes, or not tying the reconciliation to the ledger.
7. **Wrong framework assumption:** Treating the move from IFRS for SMEs to full IFRS as a normal change in accounting policy rather than as a first-time adoption.
8. **Neglecting side effects:** Ignoring covenants, tax, regulatory capital, and compensation arrangements.

**Key Points**

- IFRS 1 and Section 35 both provide a defined, equity-based transition method with a small number of mandatory exceptions and optional exemptions.
- IFRS 1 requires at least one year of comparative information, which means at least three statements of financial position are presented.
- Estimates must reflect conditions at the date of transition and must not use hindsight, and exceptions cover areas where hindsight would otherwise be unavoidable.
- The IFRS for SMEs is previous GAAP for IFRS 1 purposes, while Section 35 applies when moving from full IFRS to the IFRS for SMEs.
- Transition adjustments bypass profit or loss, so the opening balance sheet needs independent scrutiny from auditors, lenders, and forensic examiners.
- Standards and effective dates change (including the third edition of the IFRS for SMEs, IFRS 18, and IFRS 19), so confirm requirements against the versions in force and the local regulatory regime.

**Conclusion**

First-time adoption is a one-time conversion that determines the comparability and credibility of an entity's financial reporting for years afterwards. IFRS 1 balances full retrospective application against practical relief, and Section 35 of the IFRS for SMEs follows the same philosophy at a lower complexity. Professionals who document the opening balance sheet rigorously, apply exemptions consistently, avoid hindsight, and scrutinise the equity adjustments produce transition statements that withstand audit, regulatory, and investor review. Because behaviour and requirements vary by jurisdiction and standard version, the current text and local adoption status should always be confirmed.

**Related Topics**

- IAS 8 and the correction of prior-period errors versus changes in accounting policy
- IFRS 16 transition and lessee exemption mechanics
- IFRS 9 classification, impairment, and hedge accounting at transition
- IFRS 3 business combinations and goodwill at transition
- IAS 12 deferred tax on transition adjustments
- IFRS 18 *Presentation and Disclosure in Financial Statements* and its effect on first-time adopters
- IFRS 19 reduced disclosures for subsidiaries without public accountability
- Fair value measurement under IFRS 13 and valuation governance
- Jurisdictional adoption of the IFRS for SMEs and local legal reporting frameworks
- Forensic review of opening balance sheets, earnings management, and covenant manipulation
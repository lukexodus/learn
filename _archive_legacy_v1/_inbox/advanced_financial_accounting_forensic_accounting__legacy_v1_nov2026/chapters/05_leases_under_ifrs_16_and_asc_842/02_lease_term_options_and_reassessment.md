## Lease Term, Options, and Reassessment


### Purpose and Overview

The **lease term** is the single most influential judgment in lessee accounting under IFRS 16 *Leases* and ASC 842 *Leases*. It determines:

- how many lease payments enter the lease liability
- the period over which the right-of-use (ROU) asset is depreciated or amortized
- whether the short-term lease exemption is available
- the classification of the lease (ASC 842 lessee and both lessor models)
- the useful-life consistency of related leasehold improvements

Options to extend, terminate, or purchase, and the rules for *reassessing* the lease term after commencement, determine how this judgment is made and updated.

**Key Points**

- Both frameworks define the lease term as the **non-cancellable period** plus option periods that the lessee is **reasonably certain** to exercise (extension) or **reasonably certain not** to exercise (termination).
- The lease term is determined at **commencement** and reassessed only on specified events, not whenever estimates change.
- A change in lease term triggers remeasurement of the lease liability with a **revised discount rate**, with an offsetting adjustment to the ROU asset.
- The judgment is auditable and, in practice, a frequent source of inconsistency and manipulation.

### Regulatory Framework

| Topic | IFRS 16 | ASC 842 (US GAAP) |
| --- | --- | --- |
| Lease term definition | Appendix A; paragraph 18 | Master Glossary; ASC 842-10-30-1 |
| Economic incentive factors | Paragraph 19; B37 | ASC 842-10-55-26 |
| Enforceable period and penalties | B34–B36 | Glossary definition and related implementation guidance |
| Reassessment of lease term | Paragraphs 20–21; B40 | ASC 842-10-35-1 |
| Remeasurement of lease liability | Paragraphs 39–43 | ASC 842-20-35-4 and 35-5 |
| Short-term lease re-test | Paragraph 7 | ASC 842-20-25-2 and related guidance |
| Leasehold improvement useful life | IAS 16.56–57 (with IFRIC agenda decision) | ASC 842-20-35-12 |
| Option disclosures | Paragraph 59 | ASC 842-20-50-3 |

Paragraph references are provided for orientation. Verify against the current IFRS Accounting Standards and the FASB Codification, because jurisdictional endorsement and amendments can change the text that applies.

**Citation note:** the short-term lease re-test sits in IFRS 16 paragraph 7, whereas B34 addresses the enforceable period of a lease.

### Core Definitions

#### Lease Term

**IFRS 16** defines the lease term as the non-cancellable period for which the lessee has the right to use the underlying asset, together with:

- periods covered by an option to extend, if the lessee is reasonably certain to exercise it
- periods covered by an option to terminate, if the lessee is reasonably certain not to exercise it

**ASC 842** uses the same two lessee-option components and adds a third: periods covered by an option to extend, or not to terminate, that is **controlled by the lessor**.

$$T=T_{nc}+\sum_{k}T_{ext,k}\cdot\mathbb{1}\left[RC_{ext,k}\right]+\sum_{j}T_{term,j}\cdot\mathbb{1}\left[RCN_{term,j}\right]$$

where $T_{nc}$ is the non-cancellable period, $T_{ext,k}$ and $T_{term,j}$ are the periods covered by extension option $k$ and termination option $j$, $RC_{ext,k}$ means the lessee is reasonably certain to exercise extension option $k$, and $RCN_{term,j}$ means the lessee is reasonably certain *not* to exercise termination option $j$.

#### Related Concepts

- **Commencement date:** the date the lessor makes the underlying asset available for use. The lease term begins here and includes any rent-free periods provided by the lessor.
- **Enforceable period:** the period over which enforceable rights and obligations exist between lessee and lessor. It sets the **maximum** lease term (IFRS 16.B34).
- **Penalty:** an amount, cost, or consequence of terminating. A lease is no longer enforceable when both lessee and lessor can terminate without the other's permission and with no more than an insignificant penalty.
- **Lessor-only termination right (IFRS 16.B35):** the non-cancellable period includes the period covered by the lessor's option to terminate. A lessee-only termination right is treated as a lessee option to terminate.

### Determining the Lease Term

#### Three-Step Approach

1. **Non-cancellable period (minimum).** Identify the period during which the lessee cannot terminate without more than an insignificant penalty.
2. **Enforceable period (maximum).** Apply the definition of a contract and decide how long the contract is enforceable, considering penalties on both sides.
3. **Lease term within the range.** Within the boundaries set by steps 1 and 2, assess options using all relevant facts and circumstances that create an economic incentive.

The IFRS Interpretations Committee's agenda decision describes this approach, with the lease term falling between the non-cancellable period (minimum) and the enforceable period (maximum). The Committee observed that the lease term cannot be shorter than the non-cancellable period or longer than the period for which the contract is enforceable. [ifrs](https://cdn.ifrs.org/content/dam/ifrs/meetings/2019/november/ifric/ap4-ifrs-16-lease-term-and-useful-life-of-leasehold-improvements.pdf)[kpmg](https://kpmg.com/us/en/articles/2023/recent-clarifications-of-new-leases-standard.html)

```mermaid
flowchart TD
    A["Commencement date"] --> B["Step 1: identify non-cancellable period"]
    B --> C{"Do both parties have termination rights with no more than insignificant penalty?"}
    C -->|Yes| D["Enforceable period ends at earliest such termination point"]
    C -->|No| E["Enforceable period extends to end of contractual term, including lessor-only termination periods"]
    D --> F["Step 2: set maximum lease term = enforceable period"]
    E --> F
    F --> G["Step 3: evaluate each extension and termination option"]
    G --> H{"Reasonably certain: extend, or not terminate?"}
    H -->|Yes| I["Include optional period in lease term"]
    H -->|No| J["Exclude optional period"]
    I --> K["Lease term = minimum plus included periods, capped at enforceable period"]
    J --> K
```

#### Visual: Lease Term Range

The diagram shows an example with a 3-year non-cancellable period, a first extension option judged reasonably certain, and a second option judged not reasonably certain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 315" width="700" height="315" role="img">
<title>Lease Term Range: Non-Cancellable, Lease Term, and Enforceable Period (svg_diagram)</title>
<rect x="0" y="0" width="700" height="315" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Lease Term Range: Non-Cancellable, Lease Term, and Enforceable Period (svg_diagram)</text>
<rect x="60" y="50" width="180" height="36" fill="#1f6feb" />
<rect x="240" y="50" width="180" height="36" fill="#2da44e" />
<rect x="420" y="50" width="180" height="36" fill="#e9ecef" stroke="#888888" stroke-dasharray="5 3" />
<text x="150" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Non-cancellable</text>
<text x="330" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Option 1 (included)</text>
<text x="510" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Option 2 (excluded)</text>
<line x1="60" y1="115" x2="240" y2="115" stroke="#1f6feb" stroke-width="3" />
<line x1="60" y1="108" x2="60" y2="122" stroke="#1f6feb" stroke-width="2" />
<line x1="240" y1="108" x2="240" y2="122" stroke="#1f6feb" stroke-width="2" />
<text x="60" y="137" font-family="Arial, sans-serif" font-size="12" fill="#111111">Minimum: non-cancellable period (3 years)</text>
<line x1="60" y1="165" x2="420" y2="165" stroke="#2da44e" stroke-width="3" />
<line x1="60" y1="158" x2="60" y2="172" stroke="#2da44e" stroke-width="2" />
<line x1="420" y1="158" x2="420" y2="172" stroke="#2da44e" stroke-width="2" />
<text x="60" y="187" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lease term: non-cancellable plus reasonably certain option (6 years)</text>
<line x1="60" y1="215" x2="600" y2="215" stroke="#555555" stroke-width="3" />
<line x1="60" y1="208" x2="60" y2="222" stroke="#555555" stroke-width="2" />
<line x1="600" y1="208" x2="600" y2="222" stroke="#555555" stroke-width="2" />
<text x="60" y="237" font-family="Arial, sans-serif" font-size="12" fill="#111111">Maximum: enforceable period (9 years)</text>
<line x1="60" y1="262" x2="600" y2="262" stroke="#888888" stroke-width="1.5" />
<g stroke="#888888" stroke-width="1.5">
<line x1="60" y1="258" x2="60" y2="266" />
<line x1="120" y1="258" x2="120" y2="266" />
<line x1="180" y1="258" x2="180" y2="266" />
<line x1="240" y1="258" x2="240" y2="266" />
<line x1="300" y1="258" x2="300" y2="266" />
<line x1="360" y1="258" x2="360" y2="266" />
<line x1="420" y1="258" x2="420" y2="266" />
<line x1="480" y1="258" x2="480" y2="266" />
<line x1="540" y1="258" x2="540" y2="266" />
<line x1="600" y1="258" x2="600" y2="266" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#333333" text-anchor="middle">
<text x="60" y="280">0</text>
<text x="120" y="280">1</text>
<text x="180" y="280">2</text>
<text x="240" y="280">3</text>
<text x="300" y="280">4</text>
<text x="360" y="280">5</text>
<text x="420" y="280">6</text>
<text x="480" y="280">7</text>
<text x="540" y="280">8</text>
<text x="600" y="280">9</text>
<text x="330" y="300">Years from commencement</text>
</g>
</svg>

### Options in Detail

#### Types of Options

| Option type | Effect on lease accounting |
| --- | --- |
| Extension (renewal) option | Optional period included in lease term if the lessee is reasonably certain to exercise |
| Termination option (lessee) | Period after the termination date is included in lease term if the lessee is reasonably certain *not* to exercise the option |
| Mutual termination right with insignificant penalty | Contract is no longer enforceable beyond that point, which sets the enforceable-period cap |
| Lessor-only termination right | Non-cancellable period includes the period covered (IFRS 16.B35) |
| Lessor-controlled extension | Included in lease term under ASC 842's third component |
| Purchase option | Exercise price included in lease payments if reasonably certain to exercise (affects measurement, classification, and depreciation period) |
| Automatic renewal or evergreen clause | Assessed through the enforceable period and the lease term judgment |

#### Economic Incentive Factors

Both frameworks require consideration of **all relevant facts and circumstances** that create an economic incentive to exercise (or not exercise) an option. The factors fall into the following groups.

| Factor group | Examples |
| --- | --- |
| Contract-based | Rent for optional periods compared with market rents; variable payments; termination penalties; residual value guarantees; costs of returning the asset in a specified condition |
| Asset-based | Significant leasehold improvements expected to have significant economic benefit when the option becomes exercisable; importance of the asset to operations (specialized asset, location, availability of alternatives) |
| Termination costs | Negotiation, relocation, search, and integration costs for a replacement asset; termination penalties |
| Entity-based | Past practice on how long the lessee uses similar assets, and business strategy and plans |
| Market-based | Comparable market rents, location, and availability of alternatives |

IFRS 16.B37 lists four factors (option terms versus market, significant leasehold improvements, termination costs, importance of the asset). ASC 842-10-55-26 organizes factors into contract-based, asset-based, entity-based, and market-based groups. Neither is a checklist: the assessment is holistic.

#### The "Reasonably Certain" Threshold

- Neither framework provides a numeric probability. Both treat the threshold as **high**.
- [Inference] Practitioners commonly regard it as higher than "probable", which is also higher than "more likely than not". The practical result is that exercise can be plausible or even likely without being reasonably certain.
- The IASB's post-implementation review feedback indicates that entities interpret the reasonably certain threshold differently even in similar circumstances. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/january/iasb/ap7b-feedback-summary-usefulness.pdf)
- The assessment is made **option by option** at commencement, using evidence available at that date.

#### Purchase Options

If the lessee is reasonably certain to exercise a purchase option:

- the exercise price is included in lease payments
- under ASC 842, the lease is a finance lease
- the ROU asset is depreciated over the **useful life** of the underlying asset, not the lease term

A change in the assessment of a purchase option triggers remeasurement with a revised discount rate, in the same way as a change in lease term.

### Evergreen, Rolling, and Cancellable Contracts

Month-to-month and evergreen contracts are among the most contested areas.

- **Contractual notice period is not the answer by itself.** The IFRS Interpretations Committee's agenda decision stresses that the enforceable period depends on the broader economics of the contract and not only on contractual termination payments, and that a short notice period alone does not justify the short-term lease exemption. [ifrscommunity](https://ifrscommunity.com/forum/viewtopic.php?p=3734)
- **Penalty includes economic consequences.** Non-removable leasehold improvements, specialized fit-outs, or severe operational disruption can make a termination penalty more than insignificant even when no contractual payment applies.
- **Linkage to leasehold improvements.** The Committee linked the lease term judgment to the useful life of non-removable leasehold improvements under IAS 16.56–57, so the two should rest on consistent assumptions.
- [Inference] US GAAP does not have a direct equivalent of the IFRIC agenda decision. Entities still assess whether termination rights are substantive and consider economic factors under ASC 842-10-55-26. Confirm current practice with the Codification and technical guidance.
- PIR feedback also points to evergreen leases as challenging, because entities may anchor the lease term to the minimum notice period. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/january/iasb/ap7b-feedback-summary-usefulness.pdf)

### Reassessment of Lease Term and Purchase Options

#### IFRS 16 Triggers (Lessee)

The lessee reassesses whether it is reasonably certain to exercise an extension option, or not to exercise a termination option, **only** on:

- a **significant event or significant change in circumstances** that is **within the lessee's control** and affects the assessment (paragraph 20)
- a **change in the non-cancellable period** (paragraph 21), for example the lessee exercises an option not previously included, does not exercise an option previously included, or an event contractually obliges or prohibits exercise

Examples of qualifying events within the lessee's control (B40) include:

- significant leasehold improvements not anticipated at commencement
- significant modification or customization of the asset
- a sublease of the asset beyond the end of the previously determined lease term
- a business decision directly relevant to the option, such as extending the lease of a complementary asset or disposing of a business unit that uses the asset

#### ASC 842 Triggers (Lessee)

A lessee reassesses the lease term or a purchase option **only** upon:

- a significant event or change in circumstances within the lessee's control that directly affects whether it is reasonably certain to exercise or not exercise the option
- an event specified in the contract that obliges the lessee to exercise (or not exercise) an option
- the lessee electing to exercise an option it previously concluded it was not reasonably certain to exercise
- the lessee electing not to exercise an option it previously concluded it was reasonably certain to exercise

#### What Is Not a Trigger

- Changes in **market conditions** or market rents alone, because they are outside the lessee's control.
- Passage of time on its own.
- A mere change in management's intent without a qualifying event.

#### Lessor Position

Lessors do not reassess the lease term based on events within the lessee's control. Under IFRS 16, a lessor revises the lease term only if the non-cancellable period changes. Lessor classification is reassessed only on a lease modification.

```mermaid
flowchart TD
    A["Event after commencement"] --> B{"Change in non-cancellable period, or contractual event, or lessee exercises or declines an option contrary to prior assessment?"}
    B -->|Yes| C["Revise lease term"]
    B -->|No| D{"Significant event or change in circumstances within lessee control that affects exercise assessment?"}
    D -->|No| E["No reassessment: keep existing lease term"]
    D -->|Yes| F["Reassess reasonably certain assessment"]
    F --> G{"Assessment changed?"}
    G -->|No| E
    G -->|Yes| C
    C --> H["Remeasure lease liability using revised discount rate"]
    H --> I["Adjust ROU asset by the remeasurement amount"]
    I --> J{"US GAAP lessee?"}
    J -->|Yes| K["Reassess lease classification"]
    J -->|No| L["Continue single lessee model"]
```

### Measurement Consequences of Reassessment

#### Remeasuring the Lease Liability

When the lease term (or the purchase option assessment) changes, the lessee remeasures the lease liability by discounting the **revised lease payments** with a **revised discount rate**:

$$LL_{new}=\sum_{t=1}^{n'}\frac{P_t'}{(1+r')^t}$$

where $n'$ is the number of remaining payments under the revised term, $P_t'$ are the revised payments, and $r'$ is the revised discount rate.

- **IFRS 16.41:** the revised rate is the interest rate implicit in the lease for the remainder of the lease term if readily determinable, otherwise the lessee's incremental borrowing rate at the **date of reassessment**.
- **ASC 842-20-35-5:** the discount rate is redetermined as of the remeasurement date. Private companies may elect the risk-free rate by class of asset, subject to specific conditions.

#### Adjusting the ROU Asset

The remeasurement amount adjusts the ROU asset:

$$\Delta ROU=LL_{new}-LL_{old}$$

- An increase in liability increases the ROU asset.
- A decrease reduces the ROU asset. If the ROU asset reaches zero, the remaining reduction is recognized in profit or loss (IFRS 16.39 and ASC 842-20-35 equivalent).
- After remeasurement, depreciation (or amortization) is applied prospectively over the revised remaining term, or over the useful life where a purchase option is reasonably certain.

#### Classification Effects

- **IFRS 16 lessee:** single model, so no reclassification.
- **ASC 842 lessee:** classification (operating or finance) is reassessed when the lease term or purchase option assessment changes, using the revised term and discount rate.
- **Lessors:** do not reassess classification on lease term reassessment, only on modification.

#### Reassessment Versus Modification

| Event | Treatment | Effective date |
| --- | --- | --- |
| Exercise of an existing option not previously included | Change in lease term (reassessment) | Date of event or exercise |
| Business decision within control that changes the exercise assessment | Reassessment | Date of the triggering event |
| Contract amendment extending term beyond the original options | Lease modification (separate contract if it grants additional ROU at standalone price, otherwise remeasure) | Modification effective date |
| Amendment adding underlying assets at standalone price | Separate lease | Modification effective date |
| Market rent changes only | No reassessment | Not applicable |

### Comparison of IFRS 16 and ASC 842

| Dimension | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Lease term components | Non-cancellable period; reasonably certain extension; reasonably certain non-termination | Same, plus periods covered by lessor-controlled options |
| Threshold | "Reasonably certain" (high threshold) | "Reasonably certain" (high threshold) |
| Lessor-only termination rights | Included in non-cancellable period (B35) | Treated through lessor-controlled option component |
| Penalty and enforceability | IFRIC agenda decision stresses broader economics beyond contractual payments | No direct equivalent identified; substantive-right analysis with economic factors |
| Reassessment trigger wording | Event or circumstance within lessee's control that **affects** the assessment | Event or circumstance within lessee's control that **directly affects** the assessment |
| Contractual and exercise events | Change in non-cancellable period | Explicit triggers for contractual events and for exercise or non-exercise contrary to prior assessment |
| Lessor reassessment | Only if non-cancellable period changes | Not reassessed, with limited exceptions |
| Discount rate on remeasurement | Revised rate (implicit rate if readily determinable, else IBR at reassessment) | Rate redetermined at remeasurement date; private company risk-free rate election |
| Classification after reassessment | Not applicable for lessees | Lessee reassesses operating versus finance |
| Remeasurement for index or rate changes | Yes, when the cash flow change takes effect (unchanged rate, except floating rates) | Index measured at commencement; later changes are variable lease cost |
| Residual value guarantee changes | Remeasure with unchanged rate | Remeasure when amounts become probable of being owed |
| Leasehold improvement life | IAS 16 expected use, informed by the agenda decision | Amortize over the shorter of useful life and remaining lease term (ASC 842-20-35-12) |
| Short-term exemption | Purchase option of any kind disqualifies; change in lease term retests as new lease | Disqualified only if purchase option is reasonably certain to be exercised |
| Disclosure of options | Paragraph 59 | ASC 842-20-50-3 |

**Key Points**

- The two frameworks agree on the architecture of lease term and reassessment. The practical differences lie in lessor-controlled options, classification reassessment, index-driven remeasurement, and the strength of the IFRS enforceability guidance.
- ASC 842 amortizes leasehold improvements over the shorter of useful life and remaining lease term, with an exception for common-control arrangements introduced by ASU 2023-01.

### Worked Examples

#### Example 1: Sensitivity of the Lease Liability to Lease Term

**Example**

A lessee pays 100,000 CU annually in arrears. The discount rate is 6%.

$$LL_0=100{,}000\times\frac{1-1.06^{-n}}{0.06}$$

**Output**

| Lease term (years) | Annuity factor | Lease liability (CU) | Increase versus 5 years |
| --- | --- | --- | --- |
| 5 | 4.2124 | 421,236 | n/a |
| 8 | 6.2098 | 620,979 | +47.4% |
| 10 | 7.3601 | 736,009 | +74.7% |
| 15 | 9.7122 | 971,225 | +130.6% |

The term judgment alone can more than double the recognized liability.

#### Example 2: Extension Becomes Reasonably Certain

**Example**

A 5-year office lease requires 100,000 CU annually in arrears. The lessee has two 3-year renewal options at the same rent. At commencement the incremental borrowing rate is 6%, and the lessee is not reasonably certain to renew, so the lease term is 5 years.

- Initial liability: 100,000 × 4.2124 = **421,236 CU**, with an equal ROU asset (no other costs assumed), depreciated straight-line over 5 years.
- Liability after three annual payments: 183,339 CU (two remaining payments at 6%).
- Carrying amount of the ROU asset after 3 years: 421,236 × 2/5 = 168,495 CU.

At the end of year 3 the lessee approves significant, non-removable fit-out works that were not anticipated at commencement. This is an event within its control, and it is now reasonably certain to exercise the first renewal option. The remaining term becomes 2 + 3 = **5 years**. The revised incremental borrowing rate at that date is 7%.

$$LL_{new}=100{,}000\times\frac{1-1.07^{-5}}{0.07}=410{,}020$$



$$\Delta ROU=410{,}020-183{,}339=226{,}681$$

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| ROU asset | 226,681 |  |
| Lease liability |  | 226,681 |

The ROU asset becomes 168,495 + 226,681 = 395,176 CU, depreciated over the revised 5-year remaining term at about 79,035 CU per year. Under ASC 842 the lessee also reassesses classification using the revised term and rate.

#### Example 3: Option Previously Included No Longer Reasonably Certain

**Example**

A lessee has a 10-year lease with a 5-year extension option, which it was reasonably certain to exercise at commencement, so the lease term was 15 years. Payments are 200,000 CU annually in arrears, and the incremental borrowing rate at commencement was 4%.

- Initial liability: 200,000 × 11.1184 = **2,223,678 CU**, with an equal ROU asset.
- After 8 years, remaining payments: 7. Liability at the original rate: 200,000 × 6.0021 = **1,200,411 CU**.
- ROU asset after 8 years: 2,223,678 × 7/15 = **1,037,717 CU**.

At the end of year 8 the lessee decides to relocate its operations. This is a business decision within its control, and it is no longer reasonably certain to exercise the extension. The remaining term is now 2 years, and the revised rate is 5%.

$$LL_{new}=200{,}000\times1.8594=371{,}882$$



$$\Delta ROU=371{,}882-1{,}200{,}411=-828{,}529$$

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Lease liability | 828,529 |  |
| ROU asset |  | 828,529 |

The ROU asset falls to 1,037,717 − 828,529 = **209,188 CU**, depreciated over 2 years at 104,594 CU per year. No profit or loss arises because the ROU asset is not reduced to zero. If the reduction had exceeded the carrying amount of the ROU asset, the excess would be recognized in profit or loss.

#### Example 4: Evergreen Premises Contract

**Example**

A lessee occupies premises under a rolling monthly contract at 20,000 CU per month. Either party may terminate on one month's notice with no contractual penalty. The lessee has installed non-removable leasehold improvements costing 800,000 CU with an expected useful life of 10 years, and the location is critical to its operations.

**Analysis**

1. **Non-cancellable period:** one month.
2. **Enforceable period:** assess the penalty broadly. The loss of the improvements and the operational disruption are economic penalties that are more than insignificant, so the contract is enforceable for longer than the notice period.
3. **Lease term:** within the range, the lessee is likely to use the premises for a period consistent with the expected utility of the improvements, which must be reconciled with their useful life.

The swing in outcomes is large. At a monthly rate of 0.5%:

- one-month term: 20,000 / 1.005 ≈ **19,900 CU**, which would normally be expensed under the short-term exemption
- five-year term: 20,000 × 51.7256 = **1,034,512 CU**

Treating the contract as short-term merely because of the notice period would be inconsistent with the improvements' life and the location's importance.

### Interactions With Other Areas

- **Short-term lease exemption:** under IFRS 16.7, a lessee that applies the exemption treats a lease as a new lease on a modification or on any change in lease term, such as exercising an option not previously included. The exemption and the lease term judgment must be consistent.
- **Leasehold improvements:** IFRS entities align useful life with expected use; ASC 842 mandates the shorter-of rule. Inconsistent lives are a red flag under both.
- **Impairment and forecasting:** cash flow forecasts assuming occupancy beyond the lease term, or store-closure plans inconsistent with lease terms, signal an unreliable judgment.
- **Subleases:** a sublease beyond the previously determined term is a reassessment trigger.
- **Lessor classification:** the lease term feeds the major-part-of-economic-life and present-value-of-payments tests (ASC 842) and the substantially-all-risks-and-rewards assessment (IFRS 16).
- **Disclosure:** both frameworks require qualitative information about extension and termination options, particularly where they affect the lease liability, and about significant judgments.

### Forensic Accounting Perspective

#### Common Risks and Schemes

| Risk | Description |
| --- | --- |
| Understated lease terms | Concluding options are not reasonably certain despite significant improvements, to reduce lease liabilities and leverage |
| Short-term mischaracterization | Treating evergreen or month-to-month arrangements as short-term based on notice periods |
| Missed reassessments | Failing to reassess after improvements, subleases, or strategic decisions |
| Inconsistent assumptions | Lease terms that conflict with budgets, store roll-out plans, impairment forecasts, or useful lives of improvements |
| Timing manipulation | Dating a reassessment to a favorable period, or delaying one that would increase liabilities near covenant tests |
| Illusory penalties | Termination rights drafted with penalties that are insignificant in substance |
| Related-party arrangements | Tailored termination or renewal rights to shape the lease term |
| Selective option exercise | Exercising or declining options in ways that contradict the stated assessment |

#### Detection Procedures

- **Consistency testing:** compare lease terms with capital expenditure approvals, budgets, strategic plans, store opening and closing schedules, and impairment forecasts.
- **Improvement alignment:** reconcile the useful lives of leasehold improvements to the lease terms, and investigate improvements with lives longer than the lease term.
- **Back-testing:** compare the assumed inclusion of options with historical exercise rates. An illustrative screening metric is the realized exercise rate:

$$ER=\frac{\text{Options exercised}}{\text{Options reaching their exercise date}}$$

A large gap between $ER$ and the proportion of options treated as reasonably certain suggests bias.

- **Event scanning:** review board minutes, capital approvals, subleases, and disposal decisions for reassessment triggers, and confirm that they were assessed.
- **Contract review:** read termination and penalty clauses, notice periods, and evergreen provisions, and test the economic penalty narrative.
- **Exemption analytics:** track growth in short-term lease expense and in the number of rolling contracts renewed repeatedly.
- **Peer benchmarking:** compare weighted-average remaining lease term and the proportion of leases with options included against peers.
- **Timing review:** inspect journals recording reassessments for unusual timing, users, or round amounts near period end.

The investigator chooses screening thresholds, since no standard sets them.

### Recent and Emerging Developments

- The IASB published the Request for Information on the post-implementation review of IFRS 16 on 17 June 2025, with comments open until 15 October 2025. [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/post-implementation-review-of-ifrs-16-leases.html)
- Feedback summarized for the IASB in January 2026 highlighted differing interpretations of the reasonably certain threshold, challenges with evergreen leases, the notion of insignificant penalty, and determining the non-cancellable period, and noted that some stakeholders found the explanatory material in the leasehold improvements agenda decision insufficiently clear. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/january/iasb/ap7b-feedback-summary-usefulness.pdf)
- The IASB decided that sufficient work has been completed to conclude the post-implementation review and to prepare a project summary and feedback statement. The IASB expects to publish its report and feedback statement before the end of 2026. [ifrs](https://www.ifrs.org/projects/work-plan/post-implementation-review-of-ifrs-16-leases)[ifrs](https://www.ifrs.org/news-and-events/updates/iasb/2026/iasb-update-january-2026/)
- In June 2026 the IASB discussed adding a narrow-scope project on how a lessee applies IFRS 16 and IFRS 9 to a rent concession, to be undertaken with a research project on cost-reduction measures that it tentatively decided in March 2026 to pursue. [ifrs](https://www.ifrs.org/news-and-events/updates/iasb/2026/iasb-update-june-2026/)
- The most recent formal update to ASC 842 identified in the sources reviewed is ASU 2023-01, issued in January 2023, which addressed leases under common control. [crunchafi](https://www.crunchafi.com/leasepedia)

[Inference] Based on the sources reviewed, neither board is currently proposing to change the definition of lease term or the reasonably certain threshold. Any changes are more likely to arise from the IASB's research on reducing costs of applying IFRS 16. Verify the current status before relying on this.

### Common Pitfalls

- Equating the contractual notice period with the lease term for rolling contracts.
- Considering only contractual penalties and ignoring economic penalties such as non-removable improvements.
- Treating the reasonably certain threshold as equivalent to "probable" or "likely".
- Failing to reassess after qualifying events, or reassessing because of market changes alone.
- Using the original discount rate when remeasuring for a change in lease term.
- Forgetting that a change in lease term under the short-term election creates a new lease.
- Depreciating the ROU asset over the lease term when a purchase option is reasonably certain to be exercised.
- Misclassifying an extension through renegotiation as an exercise of an existing option, or the reverse.
- Applying IFRS lessee logic to US GAAP classification, which must be reassessed.
- Inconsistency between lease term, leasehold improvement life, and internal forecasts.

### Practice Problems

**Problem 1.** A retailer signs a 3-year non-cancellable store lease with an option to renew for 2 years at a rent 20% below expected market rent. In year 1 it plans to install 500,000 CU of non-removable fit-out with a useful life of 7 years. What is the likely lease term, and what other consideration arises?

**Solution.** The below-market renewal rent and significant, non-removable improvements create a strong economic incentive, so the retailer is likely reasonably certain to renew, giving a **5-year** lease term (subject to other facts and judgment). The 7-year useful life of the fit-out exceeds the 5-year term, which is inconsistent. Under ASC 842 the improvements are amortized over the shorter of useful life and remaining lease term. Under IFRS the mismatch should prompt reconsideration of whether further renewals are expected, so that lease term and useful life rest on consistent assumptions.

**Problem 2.** Which of the following is a reassessment trigger? (a) Market rents for comparable space fall 15%. (b) Management approves a plan to close the store when the current lease term ends. (c) The lessee subleases the premises for a period extending beyond the current lease term. (d) The lessee elects to exercise a renewal option it previously judged not reasonably certain.

**Solution.** (a) No, because it is a market change outside the lessee's control. (b) Yes, because it is a business decision within the lessee's control directly relevant to the option. (c) Yes, because a sublease beyond the term is an event within the lessee's control. (d) Yes, because exercising an option previously not included changes the non-cancellable period (IFRS) and is an explicit trigger under ASC 842.

**Problem 3.** A lessee has three remaining payments of 50,000 CU in arrears, discounted at 5%. It reassesses and now includes a 2-year extension at the same payment, so five payments remain. The revised rate is 6%. Compute the adjustment.

**Solution.** Old liability: 50,000 × 2.7232 = 136,162 CU. New liability: 50,000 × 4.2124 = 210,618 CU. Increase: **74,456 CU**. Dr ROU asset 74,456; Cr lease liability 74,456.

### Conclusion

The lease term is determined at commencement as the non-cancellable period plus option periods the lessee is reasonably certain to exercise or not terminate, capped by the enforceable period. Options are assessed holistically using contract, asset, entity, and market factors, and the reasonably certain threshold is high. After commencement, the term is reassessed only on defined events, with remeasurement of the liability at a revised discount rate and an offsetting ROU asset adjustment. The frameworks align on architecture but differ on lessor-controlled options, classification reassessment, index-driven remeasurement, and the strength of the IFRS enforceability guidance. Because the term judgment can move reported liabilities substantially, consistency with operational evidence is the central test for preparers, auditors, and forensic examiners.

**Related Topics**

- Lease modifications: separate contracts versus remeasurement
- Incremental borrowing rate determination and revised discount rates
- Variable lease payments, index-linked payments, and residual value guarantees
- Lessee initial and subsequent measurement of the ROU asset and lease liability
- Lease classification for lessors and ASC 842 lessees
- Sale and leaseback transactions and lease term assumptions
- Leasehold improvements: useful life, amortization, and common-control leases
- Short-term and low-value lease exemptions
- Lease disclosures: significant judgments and option information
- Forensic analytics for lease term bias and missed reassessments
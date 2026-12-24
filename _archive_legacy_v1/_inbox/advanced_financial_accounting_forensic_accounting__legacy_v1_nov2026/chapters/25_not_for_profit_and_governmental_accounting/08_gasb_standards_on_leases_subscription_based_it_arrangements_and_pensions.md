## GASB Standards on Leases, Subscription Based IT Arrangements, and Pensions


### Overview

State and local governments in the United States follow standards issued by the Governmental Accounting Standards Board (GASB). Three families of standards govern long-term contractual and benefit obligations that are material for most governments:

- **GASB Statement No. 87, Leases**, which applies a single model in which leases are financings of the right to use an underlying asset.
- **GASB Statement No. 96, Subscription-Based Information Technology Arrangements (SBITAs)**, which extends the Statement 87 model to cloud and subscription software.
- **Pension standards**: GASB Statements No. 67 (plan reporting), 68 (employer reporting), and 73 (pensions outside qualifying trusts), with amendments in Statements No. 71, 78, 82, and 97.

Statements 87 and 96 move arrangements that were previously operating expense or off-balance-sheet commitments onto the statement of net position as liabilities with matching right-to-use assets. The pension standards require employers to recognize a **net pension liability** and defer certain measurement differences as deferred outflows and inflows of resources.

Effective dates, amendments (including Statements No. 92, 93, 99, 101, 103, and 104), and Implementation Guide interpretations change over time. Treatment may vary by fiscal year, plan structure, and jurisdiction, so verify against the current GASB Codification and the Implementation Guides.

**Key Points**

- **Leases (Statement 87)**: lessees recognize a lease liability and an intangible lease asset. Lessors recognize a lease receivable and a deferred inflow of resources and continue to report the underlying asset.
- **SBITAs (Statement 96)**: governments as customers recognize a subscription liability and a subscription asset. Capitalizable implementation costs are added to the asset.
- **Short-term** arrangements (maximum possible term of 12 months or less, including options, regardless of the probability of exercise) are expensed as incurred.
- **Pensions**: net pension liability = total pension liability − plan fiduciary net position.
- Pension differences between expected and actual experience and changes of assumptions are deferred over the **average expected remaining service lives**. Investment earnings differences are deferred over a **closed five-year period**.
- **Governmental funds** (modified accrual) report lease, subscription, and pension items very differently from the government-wide statements (full accrual).

### Standards Map

| Standard | Subject | Effective for fiscal years beginning after (as issued, including postponements) |
| --- | --- | --- |
| GASB 87 | Leases (lessee and lessor) | June 15, 2021 |
| GASB 96 | SBITAs (customer side only) | June 15, 2022 |
| GASB 67 | Financial reporting for pension plans | June 15, 2013 |
| GASB 68 | Accounting and financial reporting for pensions (employers) | June 15, 2014 |
| GASB 71 | Pension transition for contributions made after the measurement date | June 15, 2014 |
| GASB 73 | Pensions and related assets not within the scope of 67 and 68 | June 15, 2015 (some provisions June 15, 2016) |
| GASB 78 | Pensions provided through certain multiple-employer plans | December 15, 2015 |
| GASB 82 | Pension issues (covered payroll, assumptions, employer-paid employee contributions) | June 15, 2016 |
| GASB 75 | OPEB (parallel model to Statement 68) | June 15, 2017 |

### Common Analytical Framework: Right-to-Use Models

Statements 87 and 96 share the same architecture, which keeps their mechanics aligned.

```mermaid
flowchart TD
    A["Contract identified"] --> B{"Does the contract convey control of the right to use another party's asset?"}
    B -->|No| C["Not a lease or SBITA: account for as a service or other contract"]
    B -->|Yes| D{"Underlying asset type"}
    D -->|"Nonfinancial asset such as land, buildings, equipment"| E["Lease analysis under GASB 87"]
    D -->|"IT software, alone or with underlying IT assets"| F["SBITA analysis under GASB 96"]
    E --> G{"Maximum possible term 12 months or less, including options?"}
    F --> G
    G -->|Yes| H["Short-term: recognize payments as outflows or expenses per the contract"]
    G -->|No| I{"Government is the lessee or SBITA customer?"}
    I -->|Yes| J["Recognize liability at present value and a right-to-use asset"]
    I -->|"No, government is a lessor (GASB 87 only)"| K["Recognize lease receivable and deferred inflow of resources"]
```

Control means the right to obtain the present service capacity from use of the asset and the right to determine the nature and manner of its use.

### Part 1: Leases (GASB Statement No. 87)

#### Definition and Scope

A **lease** is a contract that conveys control of the right to use another entity's nonfinancial asset (the underlying asset) as specified in the contract for a period of time, in an exchange or exchange-like transaction.

| Included | Excluded or addressed elsewhere |
| --- | --- |
| Leases of land, buildings, vehicles, and equipment | Leases of intangible assets (except the right to use an intangible underlying asset in the lease of a tangible asset) |
| Subleases | Leases of biological assets (such as timber and living plants) |
| Leases of lessee-owned assets under sale-leaseback | Leases of inventory |
| Contracts that include a lease component among other components | Service concession arrangements and public-private partnerships (GASB Statement 94) |
| Leases with fiscal funding clauses (evaluated as described below) | Leases of assets financed with conduit debt obligations |
|  | Short-term leases (special treatment, not exclusion from the standard) |

An arrangement can be a lease even if the contract does not use the word "lease." Embedded leases (for example, a services contract that dedicates specific equipment to the government) require analysis of the control criteria. Contracts with multiple components (lease and nonlease) require allocation of the price among components.

#### Lease Term

The **lease term** is the period during which the lessee has a noncancelable right to use the underlying asset, plus:

1. Periods covered by a lessee option to extend, if the lessee is **reasonably certain** to exercise it.
2. Periods covered by a lessee option to terminate, if the lessee is reasonably certain **not** to exercise it.
3. Periods covered by a lessor option to extend, if the lessor is reasonably certain to exercise it.
4. Periods covered by a lessor option to terminate, if the lessor is reasonably certain not to exercise it.

A **fiscal funding clause** or cancellation clause affects the lease term only if it is reasonably certain the clause will be exercised. The "reasonably certain" threshold is a judgment area. Factors include significant economic incentives, the specialized nature of the asset, leasehold improvements, history of exercising options, and the cost of replacing the asset. For leases cancelable by both parties with no more than an insignificant penalty, evaluate the Statement 87 provisions and Implementation Guide carefully. [Unverified] Exact treatment depends on the contract wording.

A **short-term lease** has a maximum possible term under the contract of 12 months or less, including options to extend, regardless of the probability of exercise.

#### Lease Payments and Discount Rate

**Included in the lease liability or receivable:**

- Fixed payments, and variable payments that are fixed in substance.
- Variable payments based on an index or rate, measured using the index or rate at commencement.
- Amounts for residual value guarantees that are probable of being owed (lessee).
- The exercise price of a purchase option if reasonably certain of exercise.
- Payments for termination penalties if the lease term reflects exercise of a termination option.
- Less any lease incentives receivable from the lessor.

**Excluded (expensed or recognized when incurred):**

- Variable payments based on future performance of the lessee or usage of the asset.
- Payments for nonlease components (such as separately priced services).

**Discount rate:** the lessee uses the interest rate the lessor charges (which may be the implicit rate). If not readily determinable, the lessee uses its estimated **incremental borrowing rate**. The lessor uses the rate it charges the lessee.

#### Lessee Accounting

**Initial measurement**

$$LL_0=\sum_{t=1}^{n}\frac{P_t}{(1+i)^t}$$

where $LL_0$ is the initial lease liability, $P_t$ is the payment in period $t$, and $i$ is the discount rate. For level payments in arrears:

$$LL_0=P\times\frac{1-(1+i)^{-n}}{i}$$



$$LA_0=LL_0+PP+IDC-LI$$

where $LA_0$ is the initial lease asset, $PP$ is payments made at or before commencement, $IDC$ is initial direct costs necessary to place the asset into service, and $LI$ is lease incentives received at or before commencement.

**Subsequent measurement**

- **Liability**: reduced by the principal portion of payments. Interest each period is $\text{Interest}_t=i\times LL_{t-1}$.
- **Asset**: amortized over the shorter of the lease term or the useful life of the underlying asset, unless a purchase option is reasonably certain to be exercised, in which case the useful life of the underlying asset is used:

$$\text{Annual amortization}=\frac{LA_0}{\min(\text{lease term},\text{useful life})}$$

- Lease assets are reported by major class of underlying asset (separately from owned capital assets or in the notes). Impairment is evaluated under GASB Statement 42.

**Remeasurement** is required when certain events occur, such as a change in the lease term, a change in the assessment of a purchase option, the resolution of contingencies that make variable payments fixed, or changes in expected residual value guarantees. The liability is remeasured and the lease asset is adjusted by the same amount. A modification that is not a separate lease is also accounted for by remeasuring the liability, generally using a revised discount rate.

**Governmental funds (modified accrual):**

- At commencement, report **capital outlay expenditure** for the lease asset and an equal **other financing source** for the lease liability issued.
- Payments are reported as **debt-service-type expenditures** (principal and interest).
- The lease asset and liability appear only in the government-wide statements.

#### Lessor Accounting

- **Lease receivable**: present value of lease payments expected to be received during the lease term, using the rate charged to the lessee.
- **Deferred inflow of resources**: initially the lease receivable plus any payments received at or before commencement that relate to future periods. It is recognized as inflow (lease revenue) in a **systematic and rational manner** over the lease term.
- Interest revenue accrues on the lease receivable.
- The lessor **does not derecognize the underlying asset** and continues to depreciate it.
- **Regulated leases** (for example, certain airport and port leases subject to external rate regulation) have special provisions. [Unverified] Confirm eligibility and treatment against Statement 87.

#### Special Topics

| Topic | Treatment summary |
| --- | --- |
| Short-term leases | Lessee expense and lessor revenue recognized based on the payment provisions of the contract |
| Subleases | The government that subleases accounts for the head lease (as lessee) and the sublease (as lessor) as two separate transactions |
| Sale-leaseback | The sale is accounted for as a sale. The leaseback is a lease. The difference between carrying value and net proceeds is reported as a deferred inflow or outflow recognized over the lease term |
| Lease modifications | A modification that adds an asset or term at a commensurate price may be a separate lease. Otherwise, remeasure the liability or receivable |
| Contracts with multiple components | Allocate consideration between lease and nonlease components |
| Termination | Derecognize the asset and liability, with any difference recognized as gain or loss |
| Capitalization threshold | Governments may adopt a materiality-based policy for recognizing lease assets and liabilities |

#### Disclosures

**Lessee**: description of leasing arrangements; total lease assets and accumulated amortization by major class; amounts of variable and other payments not included in the liability; principal and interest requirements to maturity (five-year increments after the first five years); commitments before commencement; impairment losses; sublease and sale-leaseback information.

**Lessor**: description of arrangements; total inflows recognized (lease revenue, interest revenue, and other lease-related inflows not previously included); variable and other payments not included in the receivable; and other required lease-specific disclosures.

#### Worked Example: Lease

**Example**

The County of Millbrook (fiscal year ending June 30, 2026) leases equipment under a 5-year lease starting July 1, 2025. The equipment has a 10-year useful life. Payments are $20,000 annually in arrears. The implicit rate is not readily determinable, so the county uses its incremental borrowing rate of 5%. There is no purchase option, no variable payment, and no initial direct costs.

$$LL_0=20{,}000\times\frac{1-(1.05)^{-5}}{0.05}=20{,}000\times4.329477\approx 86{,}590$$

**Amortization schedule (rounded to dollars)**

| Year | Beginning liability | Interest at 5% | Payment | Principal | Ending liability |
| --- | --- | --- | --- | --- | --- |
| 1 (FY2026) | $86,590 | $4,330 | $20,000 | $15,670 | $70,920 |
| 2 (FY2027) | $70,920 | $3,546 | $20,000 | $16,454 | $54,466 |
| 3 (FY2028) | $54,466 | $2,723 | $20,000 | $17,277 | $37,189 |
| 4 (FY2029) | $37,189 | $1,859 | $20,000 | $18,141 | $19,048 |
| 5 (FY2030) | $19,048 | $952 | $20,000 | $19,048 | $0 |

Total interest is $13,410 ($100,000 of payments less $86,590 of principal). Annual amortization of the lease asset is $86{,}590/5=17{,}318$.

**Lessee journal entries, government-wide statements (full accrual)**

```text
Commencement (July 1, 2025):
    Dr Lease Asset - Equipment                          86,590
        Cr Lease Liability                                          86,590

Year 1 payment (June 30, 2026):
    Dr Interest Expense                                  4,330
    Dr Lease Liability                                  15,670
        Cr Cash                                                     20,000

Year 1 amortization:
    Dr Amortization Expense                             17,318
        Cr Accumulated Amortization - Lease Asset                   17,318
```

**Lessee journal entries, General Fund (modified accrual)**

```text
Commencement:
    Dr Expenditures - Capital Outlay (Lease)            86,590
        Cr Other Financing Source - Lease Issued                    86,590

Year 1 payment:
    Dr Expenditures - Lease Principal                   15,670
    Dr Expenditures - Lease Interest                     4,330
        Cr Cash                                                     20,000
```

**Lessor journal entries (assume the lessor is a government with the same terms)**

```text
Commencement:
    Dr Lease Receivable                                 86,590
        Cr Deferred Inflow of Resources - Leases                    86,590

Year 1 cash receipt:
    Dr Cash                                             20,000
        Cr Lease Receivable                                         15,670
        Cr Interest Revenue                                          4,330

Year 1 recognition of deferred inflow (straight-line, 86,590 / 5):
    Dr Deferred Inflow of Resources - Leases            17,318
        Cr Lease Revenue                                            17,318
```

**Output**

*Year 1 comparison*

| Item | Lessee fund statements | Lessee government-wide | Lessor |
| --- | --- | --- | --- |
| Expenditure / expense | $86,590 capital outlay plus $20,000 payment expenditures, offset by $86,590 other financing source | Interest $4,330 plus amortization $17,318 = $21,648 | Not applicable |
| Revenue / inflow | Not applicable | Not applicable | Interest $4,330 plus lease revenue $17,318 = $21,648 |
| Net change | ($20,000) change in fund balance | ($21,648) change in net position | +$21,648 before depreciation of the underlying asset |

*Reconciliation of governmental fund net change to government-wide change in net position (lessee, Year 1)*

| Reconciling item | Amount |
| --- | --- |
| Capital outlay expenditure, capitalized as lease asset | +$86,590 |
| Amortization of lease asset | ($17,318) |
| Lease issuance reported as other financing source, recorded as a liability | ($86,590) |
| Principal payments reported as expenditures, reduce the liability | +$15,670 |
| **Net adjustment** | **($1,648)** |

$$\Delta NP=\Delta FB-1{,}648=-20{,}000-1{,}648=-21{,}648$$

*Principal and interest requirements to maturity (remaining at June 30, 2026)*

| Fiscal year | Principal | Interest | Total |
| --- | --- | --- | --- |
| 2027 | $16,454 | $3,546 | $20,000 |
| 2028 | $17,277 | $2,723 | $20,000 |
| 2029 | $18,141 | $1,859 | $20,000 |
| 2030 | $19,048 | $952 | $20,000 |
| **Total** | **$70,920** | **$9,080** | **$80,000** |

### Part 2: Subscription-Based Information Technology Arrangements (GASB Statement No. 96)

#### Definition and Scope

A **SBITA** is a contract that conveys control of the right to use another party's (the SBITA vendor's) IT software, alone or in combination with tangible capital assets (the underlying IT assets), as specified in the contract for a period of time in an exchange or exchange-like transaction.

| Within scope | Outside scope or accounted for elsewhere |
| --- | --- |
| Software-as-a-service arrangements where the government controls the right to use the software | Perpetual software licenses (intangible assets under GASB Statement 51) |
| Software with vendor-hosted underlying IT assets | Contracts that meet the definition of a lease of tangible assets (GASB 87), or a PPP or service concession arrangement (GASB 94) |
| Multiyear subscription renewals above the short-term threshold | Short-term SBITAs (maximum possible term of 12 months or less, including options) |
|  | Arrangements that provide only services without a right to control the software [Inference] |
|  | Governments acting as SBITA vendors (not addressed by Statement 96) |

Contracts that include both software and tangible capital assets require evaluation of the primary component. Contracts for tangible assets only are leases.

#### Measurement

**Subscription term** is determined on the same basis as the lease term: the noncancelable period plus extension periods reasonably certain to be exercised and termination periods reasonably certain not to be exercised.

**Subscription payments** include fixed payments, variable payments fixed in substance, variable payments based on an index or rate (measured at commencement), and termination penalties if the term reflects exercise of a termination option, less incentives receivable. Variable payments based on usage or performance are excluded and expensed as incurred. Payments for nonsubscription components (such as separately priced support or consulting) are excluded and allocated.

**Discount rate**: the rate the SBITA vendor charges, if readily determinable, or the government's estimated incremental borrowing rate.

$$SL_0=\sum_{t=1}^{n}\frac{P_t}{(1+i)^t}$$



$$SA_0=SL_0+PP+CIC$$

where $SL_0$ is the initial subscription liability, $SA_0$ is the initial subscription asset, $PP$ is payments made to the vendor at or before commencement (net of incentives), and $CIC$ is capitalizable implementation costs.

#### Implementation Cost Stages

| Stage | Examples | Treatment |
| --- | --- | --- |
| Preliminary project stage | Conceptual formulation, evaluation of alternatives, selection of vendor | Expense as incurred |
| Initial implementation stage | Ancillary charges necessary to place the subscription asset into service, such as installation and configuration | Capitalize as part of the subscription asset |
| Operation and additional implementation stage | Maintenance, ongoing support, additional modules | Expense as incurred, unless specified criteria for capitalizing modifications are met |

Training costs are generally expensed as incurred. [Unverified] Confirm the stage classification of items such as data conversion against Statement 96 and the Implementation Guide.

#### Subsequent Measurement and Fund Treatment

- The **subscription asset** is amortized over the shorter of the subscription term or the useful life of the underlying IT assets, and is reported by major class of underlying asset or in the notes.
- The **subscription liability** accrues interest at the discount rate and is reduced by principal payments.
- **Remeasurement** follows the same triggers as leases, such as changes in the subscription term or the resolution of contingencies on variable payments.
- **Governmental funds**: capital outlay expenditure for the subscription asset and an other financing source for the subscription liability at commencement, then debt-service-type expenditures for payments. Short-term SBITA payments are expenditures as incurred.

#### Disclosures

Description of SBITAs; total subscription assets and accumulated amortization by major class of underlying asset; amortization expense; amounts of outflows for variable payments and other payments not included in the liability; principal and interest requirements to maturity; commitments before commencement; impairment losses; and short-term SBITA expense. [Unverified] Confirm the exact disclosure list against Statement 96.

#### Worked Example: SBITA

**Example**

The City of Ridgefield (fiscal year ending June 30, 2026) signs a 3-year cloud permit-management subscription commencing July 1, 2025. Fixed fees are $150,000 annually in arrears, and the city's incremental borrowing rate is 4%. There are no extension options or variable payments. The city incurs these related costs:

- Vendor selection (preliminary project stage): $15,000.
- Configuration and testing before go-live (initial implementation stage): $40,000.
- Staff training: $10,000.

$$SL_0=150{,}000\times\frac{1-(1.04)^{-3}}{0.04}=150{,}000\times2.775091\approx416{,}264$$



$$SA_0=416{,}264+40{,}000=456{,}264$$

Annual amortization is $456{,}264/3=152{,}088$.

| Year | Beginning liability | Interest at 4% | Payment | Principal | Ending liability |
| --- | --- | --- | --- | --- | --- |
| 1 (FY2026) | $416,264 | $16,651 | $150,000 | $133,349 | $282,915 |
| 2 (FY2027) | $282,915 | $11,317 | $150,000 | $138,683 | $144,232 |
| 3 (FY2028) | $144,232 | $5,768 | $150,000 | $144,232 | $0 |

Year 3 interest is adjusted for rounding so the liability retires exactly.

**General Fund journal entries (modified accrual)**

```text
Preliminary project stage costs:
    Dr Expenditures - Information Technology            15,000
        Cr Cash                                                     15,000

Commencement (including capitalizable implementation costs of 40,000):
    Dr Expenditures - Capital Outlay (Subscription Asset)   456,264
        Cr Other Financing Source - Subscription Liability Issued   416,264
        Cr Cash                                                      40,000

Training:
    Dr Expenditures - Training                          10,000
        Cr Cash                                                     10,000

Year 1 payment:
    Dr Expenditures - Subscription Principal           133,349
    Dr Expenditures - Subscription Interest             16,651
        Cr Cash                                                    150,000
```

**Government-wide journal entries (full accrual)**

```text
Commencement:
    Dr Subscription Asset                              456,264
        Cr Subscription Liability                                  416,264
        Cr Cash                                                     40,000

Expensed costs (preliminary stage and training):
    Dr IT and Training Expense                          25,000
        Cr Cash                                                     25,000

Year 1 payment:
    Dr Interest Expense                                 16,651
    Dr Subscription Liability                          133,349
        Cr Cash                                                    150,000

Year 1 amortization:
    Dr Amortization Expense                            152,088
        Cr Accumulated Amortization - Subscription Asset           152,088
```

**Output**

| Measure, Year 1 | Fund statements | Government-wide |
| --- | --- | --- |
| Expenditures / expenses | $631,264 (capital outlay $456,264, other $25,000, principal $133,349, interest $16,651) | $193,739 (other $25,000, interest $16,651, amortization $152,088) |
| Other financing source | $416,264 | Not applicable (liability recorded) |
| Net change | ($215,000) change in fund balance | ($193,739) change in net position |

| Reconciling item | Amount |
| --- | --- |
| Capital outlay capitalized as subscription asset | +$456,264 |
| Amortization of subscription asset | ($152,088) |
| Subscription liability issued, reported as other financing source | ($416,264) |
| Principal payments reduce the liability | +$133,349 |
| **Net adjustment** | **+$21,261** |

$$\Delta NP=-215{,}000+21{,}261=-193{,}739$$

### Part 3: Pensions (GASB Statements No. 67, 68, and 73)

#### Framework

```mermaid
flowchart TD
    A["Employer participates in a defined benefit pension plan"] --> B{"Plan administered through a qualifying trust?"}
    B -->|Yes| C["GASB 67 plan reporting and GASB 68 employer reporting"]
    B -->|No| D["GASB 73: employer reports total pension liability; assets outside a qualifying trust are not netted"]
    C --> E{"Plan type"}
    E -->|"Single-employer"| F["Employer recognizes the full net pension liability and expense"]
    E -->|"Agent multiple-employer"| G["Employer recognizes its own net pension liability and expense"]
    E -->|"Cost-sharing multiple-employer"| H["Employer recognizes its proportionate share"]
    F --> I["Measure total pension liability with entry age normal and the single discount rate; subtract fiduciary net position"]
    G --> I
    H --> I
    I --> J["Recognize pension expense; defer experience, assumption, and investment differences"]
    J --> K{"Reporting level"}
    K -->|"Government-wide and proprietary funds"| L["Full accrual: net pension liability, deferred outflows and inflows, pension expense"]
    K -->|"Governmental funds"| M["Modified accrual: expenditure for contributions due; liability only for amounts due and unpaid"]
```

A **qualifying trust** meets three criteria: (a) contributions from employers and nonemployer contributing entities, and earnings on them, are irrevocable; (b) plan assets are dedicated to providing pensions to plan members; and (c) plan assets are legally protected from the creditors of employers, nonemployer contributing entities, and the plan administrator.

**Plan types**

| Plan type | Employer recognition |
| --- | --- |
| Single-employer | Employer recognizes the full net pension liability, deferred flows, and expense |
| Agent multiple-employer | Pooled for investment and administration, but each employer's liability is tracked separately. Each recognizes its own amounts |
| Cost-sharing multiple-employer | Obligations are pooled. Each employer recognizes its proportionate share of the collective net pension liability, deferred flows, and expense |
| Defined contribution | Expense equals required contributions (or credits to employee accounts, net of forfeitures). A liability exists for unpaid required contributions |
| Special funding situation | A nonemployer entity (for example, a state) is legally responsible for contributions to the plan of another government. The employer recognizes its share plus related support revenue |

#### Key Measurements

**Net pension liability**

$$NPL=TPL-FNP$$



$$\text{Funded ratio}=\frac{FNP}{TPL}$$

where $TPL$ is the total pension liability and $FNP$ is the plan fiduciary net position.

- **Total pension liability**: the actuarial present value of projected benefit payments attributed to past periods of employee service using the **entry age normal** actuarial cost method, with each period's service cost determined as a level percentage of payroll.
- **Plan fiduciary net position**: plan assets (at fair value), less plan liabilities, plus related deferred flows.

**Single discount rate.** Projected benefit payments for current active and inactive plan members are discounted using a single equivalent rate that reflects:

- the **long-term expected rate of return** on plan investments, for the period in which the plan's fiduciary net position is projected to be sufficient to make projected benefit payments; and
- a **20-year, tax-exempt general obligation municipal bond index rate** (high-quality, average rating of AA/Aa or higher), for payments after the "crossover" date at which projected fiduciary net position is depleted.

$$TPL=\sum_{t=1}^{T}\frac{B_t}{(1+r_t)^t}$$

where $B_t$ is the projected benefit payment in period $t$ and $r_t$ is the applicable rate for that period. The single equivalent rate produces the same present value.

The long-term expected rate of return is commonly built from best-estimate ranges of expected future real returns by asset class, weighted by target allocation and adjusted for inflation (often called the building-block method).

**Timing requirements**

- The **measurement date** must be no earlier than the end of the employer's prior fiscal year and applied consistently.
- Actuarial valuations are required at least every two years. The valuation date must be no earlier than 30 months and 1 day before the end of the employer's reporting period. Update (roll-forward) procedures bridge the gap to the measurement date.
- An **Alternative Measurement Method** is available for plans with fewer than 100 members.

#### Pension Measurement and Deferral Rules

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 350" width="860" height="350" role="img" aria-labelledby="pens">
<title id="pens">Net Pension Liability Measurement and Deferral Periods (svg_diagram)</title>
<rect x="0" y="0" width="860" height="350" fill="#ffffff" stroke="#999999" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Net Pension Liability Measurement and Deferral Periods (svg_diagram)</text>
<rect x="30" y="55" width="240" height="100" rx="8" fill="#eef3fb" stroke="#3a5fa0" stroke-width="2" />
<text x="150" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Total Pension Liability (TPL)</text>
<text x="150" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Entry age normal; single rate</text>
<text x="150" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Benefits attributed to past service</text>
<text x="290" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="32" font-weight="bold" fill="#1a1a1a">-</text>
<rect x="310" y="55" width="240" height="100" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="430" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Fiduciary Net Position (FNP)</text>
<text x="430" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Fair value of plan assets</text>
<text x="430" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">held in a qualifying trust</text>
<text x="570" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="32" font-weight="bold" fill="#1a1a1a">=</text>
<rect x="590" y="55" width="240" height="100" rx="8" fill="#fdf1e3" stroke="#b86a14" stroke-width="2" />
<text x="710" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Net Pension Liability (NPL)</text>
<text x="710" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Reported by the employer in</text>
<text x="710" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">full accrual statements</text>
<text x="430" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Pension expense recognition rules</text>
<rect x="30" y="198" width="250" height="110" rx="8" fill="#f3ecfa" stroke="#6b3fa0" stroke-width="2" />
<text x="155" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Recognized immediately</text>
<text x="155" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Service cost, interest on TPL,</text>
<text x="155" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">benefit changes, plan</text>
<text x="155" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">administrative expense</text>
<rect x="305" y="198" width="250" height="110" rx="8" fill="#eef3fb" stroke="#3a5fa0" stroke-width="2" />
<text x="430" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Deferred over AERSL</text>
<text x="430" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Expected vs actual experience;</text>
<text x="430" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">changes of assumptions</text>
<text x="430" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">(active and inactive members)</text>
<rect x="580" y="198" width="250" height="110" rx="8" fill="#e9f6ec" stroke="#2e7d46" stroke-width="2" />
<text x="705" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Deferred over 5 years</text>
<text x="705" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Projected vs actual investment</text>
<text x="705" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">earnings; closed period,</text>
<text x="705" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">straight-line</text>
<text x="430" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Contributions made after the measurement date are a deferred outflow of resources</text>
</svg>

**Employer pension expense** for a defined benefit plan within the scope of Statement 68:

$$PE=SC+I+BC-EC-PI+AE+OC+R$$

where:

- $SC$ is service cost,
- $I$ is interest on the total pension liability,
- $BC$ is the effect of benefit changes,
- $EC$ is employee contributions,
- $PI$ is projected earnings on plan investments,
- $AE$ is plan administrative expense,
- $OC$ is other changes in fiduciary net position, and
- $R$ is the recognition (amortization) of deferred outflows and inflows.

**Deferral and recognition periods**

| Source | Recognition |
| --- | --- |
| Differences between expected and actual experience | Over the average expected remaining service lives (AERSL) of all active and inactive members (inactive members count as zero years) |
| Changes of assumptions | Same AERSL period |
| Differences between projected and actual investment earnings | Closed five-year period, straight-line |
| Changes in benefit terms | Immediately in the period of change (including effects on retirees) |
| Employer contributions after the measurement date, before fiscal year-end | Deferred outflow of resources, which reduces the net pension liability in the next measurement |
| Changes in proportion and contribution differences (cost-sharing) | Over the AERSL of the plan |

**Plan roll-forwards**

$$TPL_{end}=TPL_{beg}+SC+I+BC+EXP+ASM-B$$



$$FNP_{end}=FNP_{beg}+C_{er}+C_{ee}+NII-B-AE$$

where $EXP$ is experience differences, $ASM$ is changes of assumptions, $B$ is benefit payments (including refunds), $C_{er}$ and $C_{ee}$ are employer and employee contributions, and $NII$ is net investment income.

#### Plan-Level Reporting (GASB Statement 67)

- **Statements**: statement of fiduciary net position and statement of changes in fiduciary net position, with investments at fair value.
- **Notes**: plan description, benefits, contributions, investment policy and target allocations, long-term expected real rates of return by asset class, discount rate and its derivation, net pension liability components, actuarial assumptions, and sensitivity of the net pension liability to a one-percentage-point change in the discount rate.
- **Required supplementary information (10-year schedules)**: changes in the net pension liability and related ratios, employer contributions (actuarially determined or statutorily required versus actual), and money-weighted rate of return on investments.

#### Employer Reporting (GASB Statement 68)

**Government-wide and proprietary fund statements**

- Report the net pension liability, deferred outflows and inflows by source, and pension expense. Allocate expense to functions or programs consistently with other personnel costs.
- Notes include the plan description, assumptions, discount rate, sensitivity of the net pension liability to a one-percentage-point change in the discount rate, components of the deferred flows, and the **net amounts to be recognized in future pension expense** (next five years individually, then in aggregate).
- Required supplementary information:
  - Single and agent employers: 10-year schedules of changes in the net pension liability and related ratios, and of contributions.
  - Cost-sharing employers: 10-year schedules of the employer's proportionate share of the collective net pension liability and of contributions.

**Governmental funds (modified accrual)**

- Report pension **expenditures** equal to legally required contributions paid or due during the period.
- Recognize a **liability** only for legally required contributions due and unpaid at year-end.
- The net pension liability is **not** reported in the fund statements. It is reported only in the government-wide statements.

**Plans outside qualifying trusts (GASB Statement 73).** The employer reports the total pension liability without netting plan assets that do not meet the qualifying trust criteria. The discount rate is the municipal bond index rate for the entire liability when no assets are projected to be available. The employer discloses the assets accumulated for pensions outside a qualifying trust.

**Related amendments**

- **Statement 71** requires recognition of a deferred outflow for employer contributions made after the measurement date in the transition year.
- **Statement 78** limits recognition of net pension liability for employers in certain cost-sharing plans that include employers outside the state and local government sector with no predominant governmental employer. Pension expense equals contractually required contributions.
- **Statement 82** clarifies covered payroll (payroll on which contributions are based), selection of assumptions in conformity with actuarial standards, and the treatment of employee contributions made by employers on behalf of employees.

#### Worked Example: Pensions

**Example**

The City of Lakeshore (fiscal year ending June 30, 2026) participates in a **single-employer** defined benefit plan administered through a qualifying trust. The measurement date is June 30, 2026, equal to fiscal year-end, so there are no contributions after the measurement date. For illustration:

- No deferred amounts exist at the beginning of the year.
- Interest on the TPL and projected investment earnings are computed on beginning balances without timing adjustments. In practice, the actuary adjusts for the timing of cash flows.
- The discount rate and the expected return on investments are both 7.0%.
- The average expected remaining service life (AERSL) is 6 years.
- Covered payroll is $30,000,000.

| Beginning balances (July 1, 2025) | Amount |
| --- | --- |
| Total pension liability | $100,000,000 |
| Plan fiduciary net position | $80,000,000 |
| Net pension liability | $20,000,000 |

| Plan activity for the year | Amount |
| --- | --- |
| Service cost | $3,000,000 |
| Interest on TPL (7.0% of $100,000,000) | $7,000,000 |
| Benefit changes | $0 |
| Experience loss (increases TPL) | $600,000 |
| Changes of assumptions (decrease TPL) | $1,200,000 |
| Benefit payments | $5,000,000 |
| Employer contributions | $3,500,000 |
| Employee contributions | $1,500,000 |
| Actual net investment income | $4,000,000 |
| Projected earnings (7.0% of $80,000,000) | $5,600,000 |
| Administrative expense | $300,000 |

**Roll-forward**

$$TPL_{end}=100{,}000{,}000+3{,}000{,}000+7{,}000{,}000+0+600{,}000-1{,}200{,}000-5{,}000{,}000=104{,}400{,}000$$



$$FNP_{end}=80{,}000{,}000+3{,}500{,}000+1{,}500{,}000+4{,}000{,}000-5{,}000{,}000-300{,}000=83{,}700{,}000$$



$$NPL_{end}=104{,}400{,}000-83{,}700{,}000=20{,}700{,}000$$

**Deferred amounts created and recognized in Year 1**

| Layer | Amount | Period | Year 1 recognition | Unrecognized balance |
| --- | --- | --- | --- | --- |
| Experience loss (deferred outflow) | $600,000 | 6 years | $100,000 expense | $500,000 outflow |
| Changes of assumptions (deferred inflow) | $1,200,000 | 6 years | ($200,000) reduces expense | $1,000,000 inflow |
| Investment earnings shortfall ($5,600,000 projected − $4,000,000 actual) (deferred outflow) | $1,600,000 | 5 years | $320,000 expense | $1,280,000 outflow |

**Pension expense**

$$PE=3{,}000{,}000+7{,}000{,}000+0-1{,}500{,}000-5{,}600{,}000+300{,}000+0+(100{,}000-200{,}000+320{,}000)=3{,}420{,}000$$

**Government-wide journal entry (governmental activities)**

```text
Record pension expense, contributions, deferred flows, and change in NPL:
    Dr Pension Expense                                        3,420,000
    Dr Deferred Outflows - Experience Differences               500,000
    Dr Deferred Outflows - Investment Earnings Differences    1,280,000
        Cr Deferred Inflows - Changes of Assumptions                  1,000,000
        Cr Cash (employer contributions)                              3,500,000
        Cr Net Pension Liability                                        700,000
```

**General Fund entry (modified accrual)**

```text
    Dr Expenditures - Pension Contributions                   3,500,000
        Cr Cash                                                       3,500,000
```

**Output**

| Measure | Result |
| --- | --- |
| Ending net pension liability | $20,700,000 (up $700,000) |
| Funded ratio, beginning | 80.0% ($80,000,000 / $100,000,000) |
| Funded ratio, ending | 80.2% ($83,700,000 / $104,400,000) |
| NPL as a percentage of covered payroll | 69.0% ($20,700,000 / $30,000,000) |
| Pension expense | $3,420,000 |
| Employer contributions | $3,500,000 |
| Net deferred outflows at year-end | $780,000 ($500,000 + $1,280,000 − $1,000,000) |

*Reconciliation of fund statements to government-wide statements*

| Item | Amount |
| --- | --- |
| Pension contributions reported as expenditures in the fund statements | +$3,500,000 |
| Pension expense reported in the government-wide statements | ($3,420,000) |
| **Net adjustment** (increase to change in net position relative to change in fund balance) | **+$80,000** |

*Net amounts to be recognized in future pension expense (disclosure)*

| Fiscal year | Net amount |
| --- | --- |
| 2027 | $220,000 |
| 2028 | $220,000 |
| 2029 | $220,000 |
| 2030 | $220,000 |
| 2031 | ($100,000) |
| **Total** | **$780,000** |

*Sensitivity of the NPL to the discount rate (illustrative)*

Assume an effective duration of 12 years for the TPL. A linear approximation of the TPL change for a one-percentage-point change in the rate is:

$$\Delta TPL\approx -D\times\Delta r\times TPL$$



$$104{,}400{,}000\times0.12=12{,}528{,}000$$

| Discount rate | Approximate NPL |
| --- | --- |
| 6.0% (1% lower) | about $33,228,000 |
| 7.0% (current) | $20,700,000 |
| 8.0% (1% higher) | about $8,172,000 |

[Inference] The linear approximation understates the increase for a rate decrease because liability sensitivity is convex. The disclosed figures come from the actuary's recalculation.

*Cost-sharing proportionate share (illustrative)*

If the collective net pension liability is $5,000,000,000 and the employer's contributions are $20,000,000 of $1,000,000,000 total, the employer's proportion is 2.0%:

$$NPL_{emp}=0.02\times5{,}000{,}000{,}000=100{,}000{,}000$$

Changes in the employer's proportion between measurement dates create deferred outflows or inflows recognized over the AERSL.

### Comparison of the Three Standards

| Dimension | Leases (87) | SBITAs (96) | Pensions (67, 68, 73) |
| --- | --- | --- | --- |
| Underlying principle | Financing of the right to use a nonfinancial asset | Financing of the right to use IT software | Employer obligation for benefits earned through employee service |
| Liability measure | Present value of lease payments over the lease term | Present value of subscription payments over the subscription term | TPL (entry age normal, single discount rate) less fiduciary net position |
| Discount rate | Lessor rate or incremental borrowing rate | Vendor rate or incremental borrowing rate | Expected return, then municipal bond index after crossover |
| Asset recognized | Lease asset (lessee) | Subscription asset, plus capitalizable implementation costs | None (net liability only) |
| Deferred flows | Lessor deferred inflow; sale-leaseback deferrals | None typical | Deferred outflows and inflows by source |
| Short-term exception | 12 months or less, including options | 12 months or less, including options | Not applicable |
| Governmental fund treatment | Capital outlay expenditure and other financing source; debt service expenditures | Same as leases | Expenditure for contributions due; liability only for amounts due and unpaid |
| Remeasurement trigger | Term, option, contingency changes, certain modifications | Similar to leases | Annual (measurement date) and valuations at least every two years |
| Key judgments | Reasonably certain assessments, discount rate, embedded leases | Contract scope, implementation cost stages, term | Discount rate, return assumption, mortality, salary growth, census data |

### Analytical Measures

**Lease and subscription burden**

$$\text{Lease and SBITA liability ratio}=\frac{LL+SL}{\text{Total long-term liabilities}}$$

Governments often disclose these liabilities separately from bonds. [Inference] Whether lease and subscription liabilities count toward statutory debt limits or covenant tests varies by state law and by debt agreement, so check the governing documents.

**Pension indicators**

| Indicator | Formula or description |
| --- | --- |
| Funded ratio | $FNP/TPL$ |
| NPL to covered payroll | $NPL/\text{covered payroll}$ |
| Contribution adequacy | Actual employer contributions divided by the actuarially determined contribution (ADC) |
| NPL per capita | NPL divided by population served |
| Investment performance vs assumption | Money-weighted rate of return compared with the assumed long-term return |
| Pension cost burden | Pension expense or contributions as a share of total expenditures |
| Discount rate relative to peers | The employer's rate compared with similar plans |

### Forensic Accounting Considerations

These standards rely on judgment, estimates, and complete contract inventories, which creates opportunities for error and manipulation.

#### Leases and SBITAs

| Risk or scheme | Mechanism | Red flags and procedures |
| --- | --- | --- |
| Unrecorded or embedded leases | Equipment or space dedicated to the government inside service contracts or purchase orders, never evaluated | Analyze accounts payable for recurring fixed payments, review rent, equipment rental, and vehicle accounts, and scan contracts for asset-specific language |
| Contract structuring to meet the short-term exception | Contracts drafted at 12 months with automatic or repeated renewals | Look for repeated back-to-back renewals of the same asset, since the exception depends on the maximum possible term including options |
| Lease term manipulation | Unsupported "reasonably certain" assessments to shorten or lengthen the term | Compare to past behavior on renewals and the significance of leasehold improvements |
| Discount rate manipulation | Low incremental borrowing rate documented without support | Reperform the present value, compare to the government's recent borrowing rates, and review rate memoranda |
| Variable versus fixed-in-substance payments | Minimum payments labeled variable to exclude them from the liability | Read payment terms, test for effective floors, and recompute |
| Shadow IT subscriptions | Departments buy software through purchasing cards or expense reimbursements, so contracts never reach finance | Review purchasing-card merchant data, vendor lists of known SaaS providers, and IT asset inventories against the contract register |
| Implementation cost misclassification | Operating costs capitalized, or capitalizable costs expensed, to manage results | Test project cost allocation by stage and compare vendor invoices to stage definitions |
| Related-party or below-market leases (lessor) | Public property leased to favored parties at nominal rent | Compare rent to market, review approvals, tie rent rolls to the lease receivable, and check conflicts of interest |
| Lessor revenue errors | Missing deferred inflow, or incorrect pattern of recognition | Reperform the receivable and deferred inflow, and tie to cash receipts |
| Side agreements and incentives | Undisclosed concessions that alter payments or the term | Confirm terms directly with counterparties and review amendments |

#### Pensions

| Risk or scheme | Mechanism | Red flags and procedures |
| --- | --- | --- |
| Aggressive actuarial assumptions | Optimistic return, discount rate, or mortality assumptions that lower the liability | Compare to experience studies, peer plans, and capital market assumptions, and use an actuarial or valuation specialist |
| Census data integrity | Incorrect, incomplete, or stale payroll, hire, termination, and retirement data | Reconcile census to payroll and HR records, test sample records, and review data cleaning adjustments |
| Pension spiking and benefit manipulation | Inflated final-average pay through overtime, leave payouts, or bonuses | Compare final-year pay to prior years, review pay components, and test benefit calculations |
| Ghost retirees and beneficiaries | Benefits paid to deceased or nonexistent members | Match benefit rolls to death records and confirm payee existence |
| Investment valuation | Overstated fair value for illiquid or alternative assets | Obtain independent valuations, test Level 3 inputs, and confirm custodian balances |
| Related-party or pay-to-play investments | Investment decisions influenced by relationships or kickbacks | Review manager selection files, fee arrangements, and placement agent disclosures |
| Contribution timing | Contributions shifted around the measurement date to affect deferred outflows or reported funding | Test timing and authorization of contributions near the measurement date |
| Contribution holidays and underfunding | Skipped or reduced contributions below the ADC | Trend contributions versus the ADC and examine the legal basis for any reduction |
| Pension obligation bonds | Borrowing to fund the plan, which converts one liability into another | Review interest rate arbitrage assumptions and the effect on total obligations |
| Cost-sharing allocation errors | Misstated proportions or missed changes in proportion | Recompute proportions from the plan's schedules and reconcile to contribution records |
| Disclosure omission | Understated pension obligations in debt offering documents | Compare disclosed pension data to the financial statements and the actuarial report |

Publicly reported SEC enforcement actions against municipal issuers for misleading pension funding disclosures in bond offerings include proceedings involving the State of New Jersey and the City of San Diego. [Unverified] Confirm the specifics before citing them.

**Analytical tests commonly applied**

- Reperform the TPL and FNP roll-forwards and tie each line to the actuarial report and the plan's audited financial statements.
- Recompute pension expense and the deferred flow amortization schedules by layer.
- Compare the government's assumed rate of return and discount rate with plan peers and with realized returns.
- For leases and SBITAs, build the contract population from multiple sources (vendor master, general ledger, purchasing cards, contract register) and test completeness.
- Reperform the present value and amortization calculations for a sample of agreements.

### Common Errors

- Treating a lease or SBITA as an operating expense without testing the control criteria and the short-term exception.
- Including variable usage-based payments in the lease or subscription liability, or excluding payments that are fixed in substance.
- Using the wrong discount rate, or failing to document the incremental borrowing rate.
- Failing to remeasure after a change in term, option assessment, or contingency resolution.
- Recording a lessor lease without the deferred inflow of resources, or derecognizing the underlying asset.
- Capitalizing preliminary-stage SBITA costs or expensing initial implementation costs.
- Reporting lease, subscription, or net pension liabilities as fund liabilities in governmental funds instead of in the government-wide statements.
- Deferring all pension experience and investment differences over the same period instead of using AERSL and five years respectively.
- Counting inactive members at their remaining life rather than zero when computing the AERSL.
- Omitting the deferred outflow for employer contributions made after the measurement date.
- Applying the wrong discount rate approach when projected plan assets are not sufficient to pay benefits.
- Failing to provide the required 10-year schedules, discount rate sensitivity, or future amortization disclosures.

**Conclusion**

Statements 87 and 96 bring contractual rights to use assets and software onto the statement of net position through a shared model: present value of payments, a matching right-to-use asset, and a short-term exception. The pension standards bring the net pension liability onto the statement of net position using actuarial measurement, a blended discount rate, and a structured deferral of measurement differences. In governmental funds, all three produce expenditures and other financing sources or amounts due rather than the full liabilities, which makes the reconciliation to the government-wide statements essential. The areas with the most judgment, namely contract identification, lease term and implementation cost classification, discount rates, actuarial assumptions, and census data, are also where examiners should concentrate substantive and forensic procedures.

**Related Topics**

- Public-private partnerships and availability payment arrangements under GASB Statement 94
- Other postemployment benefits under GASB Statements 74 and 75
- Compensated absences under GASB Statement 101
- Financial reporting model improvements under GASB Statement 103 and capital asset disclosures under GASB Statement 104
- Capital asset impairment under GASB Statement 42
- Modified accrual basis and the current financial resources measurement focus
- Governmental, proprietary, and fiduciary funds
- Pension plan investment valuation and fair value measurement
- Actuarial cost methods and assumption setting for public plans
- Debt disclosure, municipal securities disclosure, and enforcement actions
- Fraud risk assessment and data analytics in governmental audits
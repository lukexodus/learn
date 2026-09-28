## Government and Nonprofit Accounting Considerations


### Overview

Government and nonprofit entities apply distinct accounting frameworks from for-profit corporations, with different standard-setting bodies, financial statement structures, and reporting objectives — creating meaningful differences in how Make-or-Buy and TCO analyses should be constructed and communicated for these organization types. Because government entities generally do not pay income tax and use fund-based accounting rather than standard corporate financial statements, several of the tax-driven analytical techniques covered in this chapter (depreciation tax shields, after-tax cash flow analysis) require modification or exclusion when applied to public sector or nonprofit Make-or-Buy decisions.

**Key Points**

- U.S. state and local governments follow standards issued by the Governmental Accounting Standards Board (GASB), a distinct standard-setting body from the Financial Accounting Standards Board (FASB), which governs both for-profit and (with some modifications) nonprofit entities.
- Because governments and most nonprofits are generally tax-exempt, the depreciation tax shield and after-tax cash flow framework central to for-profit Make-or-Buy analysis (see Depreciation Tax Shield and After Tax Cash Flow Analysis) does not apply in the same way — pre-tax cash flows are typically the relevant basis for these entities' Make-or-Buy comparisons.
- The appropriate discount rate for government Make-or-Buy analysis follows the public-sector and social discount rate frameworks discussed in Public Sector and Social Discount Rates, rather than WACC-based approaches.

### GASB Statement No. 87: Government Lease Accounting

GASB Statement No. 87 establishes a single reporting model for lease accounting for state and local governments, eliminating the traditional operating/capital lease distinction and requiring lessees to recognize a lease liability and an intangible right-to-use lease asset for virtually all leases (with an exception for short-term leases of 12 months or less). This differs structurally from ASC 842's dual operating/finance lease model for U.S. corporate GAAP reporting, more closely resembling IFRS 16's single-model approach.

GASB 87 applies to all state and local governments, including public colleges and universities, public hospitals, special purpose governments, and school districts. The standard also requires identifying lease components embedded within broader service contracts or supply contracts, and requires similar considerations for information technology arrangements.

**Key Points**

- Because GASB 87 treats nearly all leases as financings (similar to a capital/finance lease under prior standards), a government entity evaluating a lease-based Buy option should generally expect balance sheet recognition treatment closer to the IFRS 16 single-model approach described in Lease Accounting Under IFRS 16 and ASC 842, rather than the dual-model treatment available to non-governmental ASC 842 reporters.
- Governments implementing GASB 87 must also address lease components embedded in service concession arrangements and supply contracts — a specific complexity relevant when a government Make-or-Buy analysis involves a bundled contract combining a lease element (e.g., equipment) with a service element (e.g., maintenance), requiring separation of the two components for accounting purposes.

### Fund Accounting and Its Effect on Make-or-Buy Presentation

Unlike for-profit corporate accounting, which centers on a single set of consolidated financial statements, government accounting typically employs **fund accounting** — segregating resources into distinct funds (general fund, capital projects fund, enterprise fund, etc.) each with its own accounting basis and reporting objectives.

**Key Points**

- A government Make-or-Buy decision's financial presentation depends significantly on which fund the expenditure is recorded in — a capital-intensive Make option may be recorded through a capital projects fund (often using modified accrual or budgetary basis accounting) while operating-expense Buy options flow through a general or enterprise fund — creating a parallel dynamic to the CapEx/OpEx budgeting process differences discussed in Budgeting Implications of Capital vs Operating Spend, but with additional fund-accounting-specific rules governing what can be recorded where.
- Certain government funds (e.g., enterprise funds for utilities or other business-type activities) use full accrual accounting similar to for-profit entities, while governmental funds (general fund, special revenue funds) traditionally use modified accrual accounting — this distinction affects how and when Make-or-Buy cash flows are recognized in the government's financial statements, though it should not change the underlying economic NPV/TCO analysis used to inform the decision itself.

### Nonprofit Accounting: ASC 958 and Net Asset Classification

U.S. nonprofit entities generally follow FASB's ASC 958 (Not-for-Profit Entities) guidance, which shares many similarities with for-profit ASC accounting (including ASC 842 for leases) but introduces nonprofit-specific concepts such as net asset classification (with and without donor restrictions) that can affect how Make-or-Buy funding sources are tracked and reported.

**Key Points**

- Because many nonprofits are tax-exempt for federal income tax purposes, the tax shield mechanisms central to for-profit Make-or-Buy analysis generally do not apply — a nonprofit's Make-or-Buy comparison should typically be conducted on a pre-tax (or, more precisely, tax-neutral) cash flow basis rather than incorporating depreciation and interest tax shields.
- Donor-restricted funding sources can materially affect a nonprofit's practical Make-or-Buy decision even when the underlying NPV comparison favors one option — a Make investment funded by a restricted capital campaign donation, for example, may face different flexibility constraints than an operating expense funded from unrestricted general operating revenue, echoing the budgeting process considerations discussed in Budgeting Implications of Capital vs Operating Spend but layered with donor-restriction legal considerations specific to nonprofits. [Unverified — specific nonprofit accounting and donor restriction rules should be verified against current ASC 958 guidance and any applicable state nonprofit law for the specific organization's jurisdiction.]

### Decision Framework for Government/Nonprofit Make-or-Buy Analysis

```mermaid
flowchart TD
    A[Government or nonprofit
entity Make-or-Buy decision] --> B{Entity type?}
    B -- State/local government --> C[Apply GASB standards;
consider fund accounting
structure for presentation]
    B -- Nonprofit --> D[Apply ASC 958 and
related FASB guidance;
consider net asset
restrictions on funding]
    C --> E[Use pre-tax cash flows
no income tax shield applies]
    D --> E
    E --> F[Apply public sector/social
discount rate or organization-
specific hurdle rate, not
corporate WACC]
    F --> G[If lease-structured Buy
option, apply GASB 87
or ASC 842 as applicable
for balance sheet treatment]
    G --> H[Present Make-or-Buy NPV/TCO
comparison on pre-tax basis,
noting fund/restriction
constraints separately]
```

### Key Differences from For-Profit Make-or-Buy Analysis

| Element | For-Profit Corporate | Government | Nonprofit |
| --- | --- | --- | --- |
| Standard-setting body | FASB (US GAAP) / IASB (IFRS) | GASB | FASB (ASC 958) |
| Income tax applicability | Generally taxable | Generally tax-exempt | Generally tax-exempt (federal income tax) |
| Depreciation tax shield relevance | Central to after-tax NPV analysis | Not applicable (no tax shield) | Not applicable (no tax shield) |
| Appropriate discount rate basis | WACC / risk-adjusted hurdle rate | Social discount rate / public guidance | Often a specified hurdle rate or cost of capital proxy, sometimes informed by grant/endowment return assumptions |
| Lease accounting standard | ASC 842 (dual model) or IFRS 16 (single model) | GASB 87 (single model) | ASC 842 (as a nonprofit reporting under FASB standards) |
| Financial statement structure | Consolidated income statement, balance sheet, cash flow statement | Fund-based statements; government-wide statements | Statement of financial position, statement of activities, net asset classification |

**Key Points**

- The absence of a tax shield for government and nonprofit entities means the entire tax-driven modeling apparatus covered in Depreciation Tax Shield, Accelerated Depreciation and Tax Schemes, and After Tax Cash Flow Analysis does not apply — these entities should build their Make-or-Buy cash flow models on a pre-tax basis throughout.
- Despite the absence of tax considerations, the core time-value-of-money techniques (NPV, EAC, discount rate selection per Public Sector and Social Discount Rates) remain fully applicable and indeed become the primary analytical tools, since the tax-shield complexity that applies to for-profit analysis is simply absent rather than replaced by an equivalent government/nonprofit-specific mechanism.

### Common Pitfalls

- **Applying for-profit tax shield concepts (depreciation tax shield, after-tax cash flow analysis) to a government or nonprofit Make-or-Buy analysis**, when these entities are generally tax-exempt and such adjustments do not apply.
- **Using corporate WACC instead of the appropriate public-sector social discount rate or organization-specific hurdle rate** for a government entity's Make-or-Buy comparison (see Public Sector and Social Discount Rates).
- **Applying ASC 842's dual operating/finance lease model to a government entity**, when GASB 87 instead requires a single-model approach for state and local governments.
- **Overlooking fund accounting structure or donor restriction constraints** that may affect a government or nonprofit entity's practical ability to implement an NPV-favorable Make-or-Buy decision, even when the underlying economic analysis is sound.
- **Assuming nonprofit and government accounting rules are interchangeable**, when GASB (governments) and FASB/ASC 958 (nonprofits) are distinct standard-setting frameworks with different specific requirements.

### Conclusion

Government and nonprofit Make-or-Buy analysis requires adapting the core financial mathematics techniques covered throughout this chapter to reflect these entities' distinct accounting frameworks (GASB for governments, ASC 958 for nonprofits), generally tax-exempt status, and fund-based or net-asset-restricted financial structures. While the fundamental NPV, EAC, and discount rate selection principles remain applicable, practitioners must remove the tax-shield-driven adjustments central to for-profit analysis, apply the appropriate public-sector or organization-specific discount rate, and account for the practical budgeting and funding-source constraints — including fund accounting segregation for governments and donor restrictions for nonprofits — that can affect implementation independent of the underlying economic comparison.

**Related Topics**

- Public Sector and Social Discount Rates
- Lease Accounting Under IFRS 16 and ASC 842
- Budgeting Implications of Capital vs Operating Spend
- After Tax Cash Flow Analysis
- Net Present Value (NPV) as Primary Decision Criterion
- Operating vs Finance Leases
- Effects on Balance Sheet, EBITDA, and Financial Ratios
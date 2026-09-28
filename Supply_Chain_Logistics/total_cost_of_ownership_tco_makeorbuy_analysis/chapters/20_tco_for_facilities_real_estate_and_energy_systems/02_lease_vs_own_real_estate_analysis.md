## Lease vs Own Real Estate Analysis


### Definition and Purpose

Lease versus Own Real Estate Analysis is a structured financial comparison of leasing occupied space from a third-party landlord against purchasing/constructing and owning the equivalent facility, applying discounted cash flow and Total Cost of Ownership principles to determine which acquisition structure delivers lower total cost and/or better strategic fit over a defined occupancy horizon. It is the real-estate-specific application of the general Make-or-Buy decision framework, where "Make" corresponds to Own and "Buy" corresponds to Lease.

### Key Points

- The decision is rarely purely financial — real estate strategy also weighs balance sheet impact, capital allocation priorities, operational control, and flexibility to relocate or scale
- A valid comparison requires discounting all cash flows (lease payments and ownership costs alike) to present value over an identical analysis period, since lease and own cash flow timing profiles differ substantially
- Ownership shifts cost timing toward large upfront capital outlay with lower recurring cost; leasing shifts cost toward smaller, predictable recurring payments with limited long-term capital exposure

### Core Analytical Framework

#### 1. Own Scenario Cash Flows

- Land and construction/acquisition cost (initial capital outlay)
- Financing cost (mortgage interest, if debt-financed) or opportunity cost of equity capital if self-funded
- Property taxes
- Building insurance
- Full operating and maintenance costs (see Building Life Cycle Cost Components)
- Capital renewal/replacement costs across the analysis period
- Depreciation tax shield (in jurisdictions where building depreciation is tax-deductible)
- Residual/resale value at end of analysis period (a benefit unique to ownership)

#### 2. Lease Scenario Cash Flows

- Base rent payments (fixed or escalating per lease terms)
- Operating expense pass-throughs, which vary significantly by lease structure:
  - **Full-service/gross lease**: Landlord bears most operating costs; tenant pays a single inclusive rent
  - **Modified gross lease**: Costs are split between landlord and tenant per negotiated terms
  - **Triple net (NNN) lease**: Tenant bears property taxes, insurance, and maintenance in addition to base rent
- Tenant improvement (TI) allowance amortization, if tenant-funded improvements exceed landlord-provided allowance
- Lease renewal risk and potential rent escalation at renewal
- Security deposit (typically a minor, largely recoverable cost)
- Rent expense tax deductibility (generally fully deductible as an operating expense)

#### 3. Present Value Comparison

$$PV_{own} = C_{initial} + \sum_{t=1}^{n} \frac{C_{o\&m,t} + C_{tax,t} + C_{insurance,t} - TaxShield_t}{(1+d)^t} - \frac{V_{residual}}{(1+d)^n}$$



$$PV_{lease} = \sum_{t=1}^{n} \frac{Rent_t + C_{passthrough,t} - TaxShield_{rent,t}}{(1+d)^t} + TI_{unamortized}$$

Where $d$ is the discount rate (commonly the organization's after-tax cost of capital or incremental borrowing rate) and $n$ is the analysis period, typically matched to the anticipated occupancy horizon or lease term under consideration.

**Example**

20-year analysis period, 7% discount rate, 50,000 sq ft facility:

|  | Own | Lease (NNN) |
| --- | --- | --- |
| Initial/TI Capital Outlay | $8,000,000 | $500,000 (TI allowance shortfall) |
| Annual Rent/Debt Service (approx.) | $650,000 (financing) | $1,100,000 (rent + pass-throughs) |
| PV of 20-yr Recurring Costs (approx.) | $6,900,000 | $11,650,000 |
| PV of Residual Value | −$2,200,000 | $0 |
| **Total PV Cost (approx.)** | **$12,700,000** | **$12,150,000** |

Results are highly sensitive to the discount rate, anticipated holding period, and assumed residual value — a shorter holding period or higher discount rate typically favors leasing, while a longer holding period and lower discount rate typically favor ownership. [Inference — the specific crossover point is scenario-dependent and must be recalculated for each facility and market context rather than assumed from a general rule]

### Qualitative and Strategic Factors

#### Factors Favoring Ownership

- Long-term, stable space requirement with low likelihood of relocation
- Desire to capture long-term appreciation and build real estate equity
- Operational need for building customization beyond what typical landlords permit
- Strategic value of the property location (e.g., proximity to critical infrastructure or supply chain nodes)

#### Factors Favoring Leasing

- Need for operational flexibility to scale space up or down, or relocate, on a shorter time horizon
- Preference to preserve capital for core business investment rather than tying it up in real estate
- Avoidance of real estate market risk and property management burden
- Faster time-to-occupancy, since leased space (especially existing build-out) can typically be occupied faster than ground-up construction

### Decision Framework

```mermaid
flowchart TD
    A[Define Analysis Period and Discount Rate] --> B[Model Own Scenario Cash Flows]
    A --> C[Model Lease Scenario Cash Flows]
    B --> D[Compute PV of Total Own Cost]
    C --> E[Compute PV of Total Lease Cost]
    D --> F[Compare PV Cost: Own vs Lease]
    E --> F
    F --> G[Overlay Qualitative Factors: Flexibility, Control, Capital Strategy]
    G --> H{Financial and Strategic Case Aligned?}
    H -- Yes --> I[Proceed with Favored Option]
    H -- No --> J[Weight Strategic Priorities Against Financial Gap]
    J --> I
```

### Hybrid and Intermediate Structures

- **Sale-leaseback**: An organization sells an owned property to an investor and simultaneously leases it back, converting an illiquid asset into capital while retaining occupancy — used to unlock capital without relocating
- **Build-to-suit lease**: A developer constructs a facility to the tenant's specifications and leases it back under a long-term lease, combining some customization benefit of ownership with the capital-preservation benefit of leasing
- **Ground lease**: An organization leases the underlying land but owns the building constructed on it, splitting the ownership structure between land and improvements

### Financial Statement and Capital Considerations

- Under modern lease accounting standards (e.g., ASC 842, IFRS 16), most operating leases must be capitalized on the balance sheet as a right-of-use asset and corresponding lease liability, which has narrowed — though not eliminated — the historical balance-sheet advantage that leasing held over ownership under older accounting rules [Unverified — specific accounting treatment depends on the applicable standard and jurisdiction and should be confirmed with qualified accounting guidance for the entity in question]
- Ownership typically requires debt financing or capital allocation that may affect the organization's borrowing capacity and capital availability for other strategic investments
- Leasing payments are generally treated as an operating expense, while ownership involves capitalized asset value, depreciation, and (if debt-financed) interest expense — with materially different impacts on reported financial ratios

### Limitations

- Long analysis periods compound forecast uncertainty in rent escalation, property appreciation, interest rates, and operating cost inflation, making sensitivity analysis on these assumptions a standard companion step
- Residual value assumptions for the Own scenario carry meaningful uncertainty and can significantly swing the comparison outcome depending on the assumed disposition value at the end of the analysis period
- The analysis assumes the organization can access financing or capital on comparable terms in both scenarios, which may not hold in practice depending on the organization's credit profile and capital structure

### Related Topics

- Building Life Cycle Cost Components
- Sensitivity Analysis
- Net Present Value and Discounted Cash Flow Methods
- Sale-Leaseback and Build-to-Suit Structures
- Corporate Real Estate Portfolio Strategy
- Make-or-Buy Decision Framework (General)
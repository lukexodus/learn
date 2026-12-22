## Licensing, Warranties, Options, and Loyalty Programs


### Foundations and Scope

Four recurring contract features create specialized revenue recognition questions under IFRS 15 and ASC 606 (the converged revenue standards): **licenses of intellectual property (IP)**, **warranties**, **customer options for additional goods or services** (including **material rights**), and **customer loyalty programs** (a common application of material rights).

A **performance obligation (PO)** is a promise to transfer a distinct good or service to a customer. The **transaction price** is the consideration an entity expects to be entitled to in exchange for transferring promised goods or services, and it is allocated to POs on a relative **standalone selling price (SSP)** basis. **Control** is the ability to direct the use of, and obtain substantially all the remaining benefits from, an asset. Revenue is recognized when (or as) a PO is satisfied by transferring control, either **over time** or at a **point in time**.

Primary references (section level; confirm exact wording against the current text):

| Topic | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Licensing | B52–B63B | 606-10-55-54 to 55-65B |
| Warranties | B28–B33 | 606-10-55-30 to 55-35 |
| Options and material rights | B39–B43 | 606-10-55-41 to 55-45 |
| Customer loyalty programs (illustrative) | IE Example 52 | 606-10-55-363 to 55-366 |
| Breakage | B44–B47 | 606-10-55-46 to 55-49 |

**Key Points**

- Each feature requires a judgment about whether the promise is a **separate PO** or part of another PO, and then about **timing**.
- Licenses split into a **right to access** (over time) and a **right to use** (point in time). The classification rules differ between IFRS and US GAAP.
- Warranties split into **assurance-type** (cost accrual under the provisions standard) and **service-type** (separate PO, revenue deferred).
- Options give rise to a PO only when they provide a **material right** the customer would not receive without entering the contract.
- Loyalty points are typically material rights. Revenue allocated to points is deferred until redemption or expiry, with **breakage** estimated subject to the constraint.
- These areas rely heavily on estimates (SSP of points, redemption rates, claim rates, usage-based royalties), which makes them recurring forensic targets.

```mermaid
flowchart TD
    A["Contract includes IP license, warranty, option, or loyalty feature"] --> B{"Which feature?"}
    B --> L["License of IP"]
    B --> W["Warranty"]
    B --> O["Customer option"]
    B --> P["Loyalty program"]
    L --> L1{"Distinct from other promises?"}
    L1 -- No --> L2["Combine into single PO and measure progress for the bundle"]
    L1 -- Yes --> L3{"Right to access or right to use?"}
    L3 -- Access --> L4["Recognize over time"]
    L3 -- Use --> L5["Recognize at a point in time, not before the use period begins"]
    W --> W1{"Customer can buy warranty separately, or warranty provides a service beyond assurance?"}
    W1 -- Yes --> W2["Service-type: separate PO, allocate price, recognize over coverage period"]
    W1 -- No --> W3["Assurance-type: accrue expected repair cost under the provisions standard"]
    O --> O1{"Option gives a material right?"}
    O1 -- Yes --> O2["Separate PO: allocate price, defer until exercise or expiry"]
    O1 -- No --> O3["Marketing offer: no PO until the customer exercises"]
    P --> O1
    O2 --> BR["Estimate breakage subject to the constraint"]
```

### Licensing of Intellectual Property

#### Step 1: Is the License Distinct?

A license is a promise to grant a customer rights to an entity's IP, such as software, technology, media and entertainment content, franchises, patents, trademarks, and copyrights. The first question is whether the license is **distinct** from other promised goods or services, using the standard distinctness criteria (capable of being distinct, and distinct within the context of the contract).

A license is generally **not distinct** when it is combined with another good or service such that the two are significantly integrated or highly interdependent. Examples:

- A license that forms a component of a tangible good and is integral to its functionality (for example, embedded firmware without which a device does not work).
- A license the customer can benefit from only in conjunction with a related service (for example, an online hosting service that is essential to the customer's use of the licensed content).

When the license is not distinct, it is combined with the other goods or services into a single PO, and the entity determines whether that combined PO is satisfied over time or at a point in time under the general criteria.

#### Step 2: Classify a Distinct License

**IFRS 15 approach.** A license is a **right to access** the entity's IP as it exists throughout the license period if **all** of the following are met (IFRS 15.B58):

1. The contract requires, or the customer reasonably expects, that the entity will undertake activities that significantly affect the IP to which the customer has rights.
2. The rights granted directly expose the customer to the positive or negative effects of those activities.
3. Those activities do not result in the transfer of a good or service to the customer as those activities occur.

If any of the three is not met, the license is a **right to use** the IP as it exists at the point in time the license is granted. A right-to-access license is satisfied **over time** and a right-to-use license is satisfied **at a point in time** (IFRS 15.B56–B57, B61).

**US GAAP approach.** ASC 606 classifies IP as **functional** or **symbolic** (ASC 606-10-55-59 to 55-60):

| Feature | Functional IP | Symbolic IP |
| --- | --- | --- |
| Definition | Has significant standalone functionality, such as the ability to process a transaction, perform a function, or be played, aired, or otherwise exploited | Does not have significant standalone functionality. Utility is derived substantially from the entity's ongoing activities. |
| Examples | Software, biological compounds or drug formulas, completed media content (films, music, television) | Brands, team names, logos, franchise rights, character names and images |
| Default timing | Point in time (right to use) | Over time (right to access) |
| Ongoing activities | Generally do not significantly change form or functionality, so they do not shift the classification | Ongoing activities that support or maintain the brand are expected to affect the IP significantly |

Functional IP can be treated as over time only when the licensor's activities are expected to significantly change the form or functionality of the IP (for example, continual updates that change what the software does), or when the customer's ability to benefit from the IP depends substantially on those activities.

The two frameworks usually reach the same conclusion for common fact patterns, but the analysis path and wording differ, and they can diverge in edge cases. The classification should be documented under whichever framework applies.

#### Timing: When Control of a Right-to-Use License Transfers

Revenue for a right-to-use license cannot be recognized **before both** of the following have occurred (IFRS 15.B61; ASC 606-10-55-58C):

- The entity has provided (or otherwise made available) a copy of the IP to the customer, and
- The beginning of the period during which the customer is able to use and benefit from the license.

Consequence: if a software license is signed in December but the customer's use period begins in January, revenue is recognized in January, even if the key has been delivered earlier. This is a recurring cutoff issue in licensing.

#### Sales-Based and Usage-Based Royalties

The **royalty exception** applies to licenses of IP (IFRS 15.B63; ASC 606-10-55-65). For consideration in the form of a sales-based or usage-based royalty promised in exchange for a license, the entity recognizes revenue only when (or as) the **later** of the following occurs:

- The customer's subsequent sales or usage occurs, and
- The PO to which some or all of the royalty has been allocated has been satisfied (or partially satisfied).

The exception applies to the royalty as a whole when the license is the **predominant** item to which the royalty relates (ASC 606-10-55-65A). The exception overrides the general variable consideration estimation and constraint guidance for those royalties. It does not apply to royalties on non-license promises or to fixed minimum guarantees, which are treated as fixed consideration.

#### Other Licensing Points

| Issue | Treatment |
| --- | --- |
| Renewals | A license renewal is not recognized before the beginning of the renewal period, because the customer cannot use and benefit from the renewed right until then (IFRS 15.B61; ASC 606-10-55-58B). |
| Restrictions of time, geography, or use | These define the attributes of the license and do not by themselves create separate POs. |
| Guarantees of the IP's validity | Promises to defend a patent from unauthorized use are not separate POs (IFRS 15.B62; ASC 606-10-55-64). |
| Contractual restrictions versus additional licenses | Attributes of a single license versus a promise of additional licenses require judgment. |
| Sale of IP versus license of IP | An outright sale of IP is outside the licensing guidance and follows the general timing criteria. Whether a transaction is a sale or a license is a judgment. |
| Mixed licenses and services | A license combined with significant customization may be one PO recognized over time. |

#### Worked Example: Software License with Support (Point in Time)

**Example**

An entity licenses on-premise accounting software to a customer for a 3-year term for $900,000 and promises 3 years of post-contract support (PCS) with bug fixes and unspecified updates. The customer can run the software on its own servers, and the entity's updates do not significantly change functionality. Observable SSPs are $800,000 for the license and $300,000 for the support.

Assessment:

- The license is distinct (the customer can use it on its own hardware without the support).
- It is functional IP (IFRS: right to use, because the entity's ongoing activities do not significantly affect the IP to which the customer has rights in the sense of B58).
- Support is a stand-ready service satisfied over time.

Allocation of the $900,000 on a relative SSP basis:

$$\text{Allocated to license} = 900{,}000 \times \frac{800{,}000}{1{,}100{,}000} = \$654{,}545$$



$$\text{Allocated to support} = 900{,}000 \times \frac{300{,}000}{1{,}100{,}000} = \$245{,}455$$

**Output**

- License revenue of $654,545 is recognized at the point in time the customer can use the software (the later of delivery and the start of the license term).
- Support revenue of $245,455 is recognized ratably, $81,818 per year over 3 years.

#### Worked Example: Franchise License with Sales-Based Royalty (Over Time)

**Example**

A franchisor grants a franchisee the right to use its brand and operating system at one location for 10 years. The franchisee pays a $200,000 initial fee and a royalty of 5% of monthly sales. The franchisor is expected to continue advertising, brand maintenance, and product development that affect the brand, and the franchisee is exposed to the effects of those activities.

- The franchise right is symbolic IP (US GAAP) and a right to access (IFRS). It is satisfied **over time**.
- If the initial fee relates to the same license PO, it is recognized over the 10-year term, for example $20,000 per year on a straight-line basis (assuming time elapsed is the best measure of progress). Any distinct start-up services, such as site selection or training, are separate POs.
- The 5% royalty is recognized as the franchisee's sales occur under the royalty exception.

**Output**

Year 1 revenue from the initial fee is $20,000. If franchisee sales in a month are $80,000, royalty revenue for the month is $0.05 \times 80{,}000 = \$4{,}000$.

#### Worked Example: Film License with Fixed Fee and Overage Royalty

**Example**

A studio licenses a completed film to a broadcaster for a 2-year window for $5,000,000 fixed, plus 10% of advertising revenue above $20,000,000. The license window begins on January 1, and the master copy was delivered on December 10.

- The film is functional IP (completed content), so the license is a right to use and is recognized at a point in time.
- Control transfers on **January 1**, the later of delivery and the start of the use period. Delivery on December 10 does not allow earlier recognition.
- The fixed $5,000,000 is recognized on January 1 (subject to any significant financing component).
- The overage royalty is recognized when the broadcaster's advertising revenue exceeds the threshold, under the royalty exception.

#### Accounting Pitfalls in Licensing

- Treating a symbolic or access license as point in time because "a copy was delivered."
- Recognizing renewals or extensions before the renewal period starts.
- Applying the variable consideration estimate to sales-based royalties on licenses, which the exception prohibits.
- Missing that a license is not distinct because of an embedded integration with a service.
- Ignoring the interaction between the royalty exception and minimum guarantees.

### Warranties

#### Classification

Warranties are assessed to determine whether they are **assurance-type** or **service-type** (IFRS 15.B28–B33; ASC 606-10-55-30 to 55-35).

| Feature | Assurance-type warranty | Service-type warranty |
| --- | --- | --- |
| What it provides | Assurance that the product complies with agreed-upon specifications | A service in addition to the assurance that the product meets specifications |
| Purchased separately? | No | Yes, if the customer has the option to buy it separately, it is a distinct service |
| Accounting | Cost accrual under IAS 37 or ASC 460 | Separate PO, with transaction price allocated and revenue recognized over the coverage period |
| Revenue effect | No deferral. Cost is accrued when the sale is recognized. | Revenue deferred and recognized over time |

#### Factors in Determining Whether a Warranty Provides a Service

| Factor | Indicates service-type when |
| --- | --- |
| Required by law | Not required by law (a legal requirement indicates assurance, because the law protects customers from defective products) |
| Length of coverage period | The coverage period is long, because a longer period makes it more likely that the warranty provides a service |
| Nature of tasks promised | The entity promises to perform tasks beyond remedying defects (for example, routine maintenance, extended coverage for damage caused by the customer) |

When a customer has the option to purchase the warranty separately, the warranty is a distinct service and is a separate PO. An entity cannot account for a warranty that is a separate PO as a cost accrual.

#### Combined Assurance and Service Warranties

If a customer cannot reasonably determine which portion is assurance and which is service, the entity accounts for both together as a **single PO** (IFRS 15.B32; ASC 606-10-55-35). Judgment is required, and the standards provide a practical test: if the entity cannot reasonably separate the two, the combined warranty is accounted for as a PO.

#### Other Warranty Topics

- **Product liability and damages.** A promise to compensate customers for damage caused by the product (for example, a product's harm to people or property) is not a PO. It is evaluated under the provisions and contingencies standard (IFRS 15.B33; ASC 606-10-55-35).
- **Pricing of service-type warranties.** The warranty's SSP is based on the price the entity charges when sold separately, or an estimate using an adjusted market or expected-cost-plus-margin approach.
- **Pattern of recognition.** Service-type warranties are generally recognized over the coverage period. If costs to fulfill are expected to be incurred unevenly (for example, repairs more likely late in the period), the entity may consider whether straight-line recognition faithfully depicts the transfer of the service. [Judgment] Many entities use straight-line recognition as a reasonable proxy, with supporting evidence.
- **Extended warranties sold by an agent.** If a retailer sells a third-party extended warranty, the principal-versus-agent assessment determines whether it records revenue gross or only its commission.
- **Disclosure.** Entities disclose the nature of warranties, whether they are assurance-type, and for service-type, the related contract liability balances.

#### Worked Example: Standard and Extended Warranty

**Example**

A manufacturer sells a machine for $100,000, including a standard 1-year warranty that repairs defects (assurance-type). The customer can also purchase an extended 3-year coverage separately for $6,000, which covers wear and tear and annual servicing. The SSP of the machine without any extended coverage is $100,000. The manufacturer expects repair costs under the standard warranty to be $2,000.

- The standard warranty is assurance-type. At the sale, the manufacturer recognizes revenue of $100,000 and accrues an expected warranty cost of $2,000.
- The extended coverage, sold separately for $6,000, is service-type and is a separate PO.

```text
At sale of machine
Dr Cash                                100,000
   Cr Revenue                                  100,000
Dr Warranty expense                      2,000
   Cr Warranty provision (liability)             2,000

At sale of extended coverage
Dr Cash                                  6,000
   Cr Contract liability                         6,000

Each year of extended coverage (straight-line)
Dr Contract liability                    2,000
   Cr Warranty service revenue                   2,000
```

**Output**

Machine revenue is $100,000 at the point of transfer, and extended coverage revenue is $2,000 per year for 3 years. The $2,000 provision is separate from revenue and is reduced as repair costs are incurred.

#### Worked Example: Warranty Bundled in a Single Price with a Service Component

**Example**

A vehicle manufacturer sells a car for $40,000 that includes (a) a 3-year or 36,000-mile defect warranty and (b) 3 years of free scheduled maintenance. The maintenance is not required to fix defects and could be sold separately for an SSP of $2,400.

- The defect warranty is assurance-type (accrue costs).
- The scheduled maintenance is a **service-type** promise. It is a distinct PO, because it provides a service beyond remedying defects.

Allocation uses SSPs. Assume the car SSP is $39,000.

$$\text{Allocated to maintenance} = 40{,}000 \times \frac{2{,}400}{39{,}000 + 2{,}400} \approx \$2{,}319$$

**Output**

About $2,319 is deferred and recognized as maintenance services are delivered. Approximately $37,681 is recognized when control of the car transfers.

#### Accounting Pitfalls in Warranties

- Treating all warranties as assurance-type simply because the entity has always accrued warranty cost.
- Failing to identify a separately priced extended warranty as a PO.
- Omitting scheduled maintenance or similar services that are bundled in the price.
- Ignoring combined assurance and service warranties when the portions cannot be separated.
- Using a pattern of recognition that does not match how the service is delivered.

### Customer Options for Additional Goods or Services and Material Rights

#### When an Option Is a Performance Obligation

A customer option to acquire additional goods or services (such as a sales incentive, customer award credit, contract renewal option, or other discount on future goods or services) gives rise to a PO **only if it provides a material right to the customer that the customer would not receive without entering into that contract** (IFRS 15.B40; ASC 606-10-55-42).

Examples of a material right:

- An incremental discount beyond the range of discounts typically given for those goods or services to that class of customer in that geographical area or market.
- A renewal option at a price that is significantly below the price the customer would pay otherwise (not a standard renewal).

A right that reflects the standalone selling price the customer would pay absent the contract is a **marketing offer** and not a PO until the customer exercises it, at which point it is accounted for as a new sale or a contract modification.

#### Measuring a Material Right

The transaction price is allocated to the material right in proportion to the relative SSP of all POs. Because an option typically has no observable SSP, the entity estimates it (IFRS 15.B42; ASC 606-10-55-44):

$$SSP_{\text{option}} = \text{Discount} \times P(\text{exercise}) \ \ \text{where discount is incremental to discounts available to others}$$

More precisely, the estimate should reflect:

1. Any discount the customer would receive without exercising the option (this is deducted), and
2. The likelihood that the option will be exercised.

**Practical alternative for options on similar goods or services.** When the goods or services underlying the option are **similar** to the original goods or services in the contract and are provided in accordance with the terms of the original contract (for example, a renewal option), the entity may allocate the transaction price to the optional goods or services by reference to the **expected goods or services and the corresponding expected consideration** (IFRS 15.B43; ASC 606-10-55-45). This avoids a separate SSP estimate for the option.

#### Timing

Revenue allocated to a material right is deferred as a contract liability and recognized when:

- The customer exercises the option and the underlying goods or services are transferred, or
- The right expires (for unexercised options, subject to breakage guidance).

#### Worked Example: Material Right in a Discount Voucher

**Example**

An entity sells a product for $100. On purchase, the customer receives a voucher for 40% off any future purchase within 30 days. The entity normally offers a 10% discount to customers in the market. Average future purchase is $50, and the entity expects 80% of customers to redeem.

Estimating the SSP of the voucher:

- Incremental discount: $40\% - 10\% = 30\%$
- Average discount value per voucher: $0.30 \times 50 = \$15$
- Expected redemption: 80%
- Estimated SSP of the voucher: $15 \times 0.80 = \$12$

Allocation of $100 transaction price:

$$\text{Allocated to product} = 100 \times \frac{100}{100 + 12} = \$89.29$$



$$\text{Allocated to voucher} = 100 \times \frac{12}{100 + 12} = \$10.71$$

**Output**

Product revenue of $89.29 is recognized when control transfers, and $10.71 is recorded as a contract liability. It is recognized as revenue when the voucher is redeemed (or when it expires).

#### Worked Example: Renewal Option and the Practical Alternative

**Example**

A customer signs a 1-year service contract at $1,000 per year with an option to renew for each of two additional years at $1,000 per year. The entity expects customers to renew on average for 2 years total, and the original price represents a standard discount-free price.

- Because the renewal price equals the standard price, the renewal option does not give a material right.
- If the renewal were instead $600 per year, a discount of $400 (40%) would exist. The renewal goods are similar to the original service, so the entity could apply the practical alternative and allocate the total expected consideration over the expected service period: for example, expected total consideration of $1,000 + $600 + $600 = $2,200 allocated across 3 expected service years.

**Output**

Under the practical alternative, annual revenue is approximately $\frac{2{,}200}{3} = \$733$ if the customer is expected to stay three years. [Inference] Variations in expected renewal and the estimate's revision affect the result, and the entity updates estimates in line with the change-in-estimate guidance.

#### Other Option Issues

| Issue | Treatment |
| --- | --- |
| Options that are not material rights | Not a PO. Treated as marketing offers. Exercise is a new contract. |
| Options for a free or discounted good that is offered to all customers | Generally not a material right. |
| Volume-discount options | A retrospective volume discount may be variable consideration. A prospective discount applicable only to future purchases may be a material right. |
| Customer's right to buy goods at a price in a master agreement | Evaluate whether the pricing is a material right or is within the customer's ordinary range of discounts. |
| Contract modification or option exercise | Exercise may be accounted for as a contract modification or a continuation of the original contract (for material rights). |
| Option for goods whose price is variable | Estimate based on expected price. |

### Customer Loyalty Programs

#### Why Loyalty Programs Are Material Rights

Loyalty programs (airline miles, retail points, hotel nights, and credit card rewards) typically give customers free or discounted future goods or services in return for current purchases. The points give a **material right** because customers receive them only by purchasing, so a portion of the transaction price is allocated to the points and deferred.

#### Accounting Steps

1. Identify whether the points give a material right (typically yes).
2. Estimate the **SSP of a point**, considering the value of the reward, the redemption likelihood, and any discount available without the loyalty program.
3. Allocate the transaction price between the products sold and the points on a relative SSP basis.
4. Defer the amount allocated to the points as a contract liability.
5. Recognize revenue as points are redeemed, based on the **proportion redeemed to total expected redemptions** (the breakage-adjusted approach), or when the points expire.
6. Update the estimate of total expected redemptions at each reporting date.

$$\text{Revenue recognized on redemption}_t = \frac{\text{Points redeemed}_t}{\text{Total points expected to be redeemed}} \times \text{Amount allocated to points}$$

#### Worked Example: Retail Loyalty Points

**Example**

A retailer awards 1 point for every $1 spent, and each point can be redeemed for $0.05 of merchandise. During the year, customers spend $1,000,000 and the retailer awards 1,000,000 points. The retailer expects 90% of points to be redeemed.

- Estimated SSP of one point: $0.05 \times 0.90 = \$0.045$
- SSP of all points: $1{,}000{,}000 \times 0.045 = \$45{,}000$
- SSP of the goods sold: $1,000,000

Allocation of the $1,000,000 transaction price:

$$\text{Allocated to points} = 1{,}000{,}000 \times \frac{45{,}000}{1{,}045{,}000} \approx \$43{,}062$$



$$\text{Allocated to goods} = 1{,}000{,}000 \times \frac{1{,}000{,}000}{1{,}045{,}000} \approx \$956{,}938$$

Redemption pattern (illustrative):

- Year 1: 400,000 points redeemed, and total expected redemptions remain 900,000 points
- Year 2: 350,000 points redeemed, and total expected redemptions are revised to 880,000

Year 1 revenue from points: $\frac{400{,}000}{900{,}000} \times 43{,}062 = \$19{,}139$

Year 2 cumulative revenue from points: $\frac{750{,}000}{880{,}000} \times 43{,}062 = \$36{,}701$, so Year 2 revenue is $36{,}701 - 19{,}139 = \$17{,}562$.

**Output**

Revenue of $956,938 is recognized at the time of sale. The contract liability of $43,062 is released at $19,139 in Year 1 and $17,562 in Year 2. The remaining balance of $6,361 at the end of Year 2 reflects points still expected to be redeemed or expire. The revision in expected redemptions is a change in estimate, so cumulative catch-up is applied through current-period revenue and prior periods are not restated.

```text
At sale (year 1)
Dr Cash                              1,000,000
   Cr Revenue (goods)                           956,938
   Cr Contract liability (points)                43,062

Year 1 redemption
Dr Contract liability                   19,139
   Cr Revenue (loyalty)                          19,139
```

#### Principal versus Agent in Third-Party Loyalty Programs

If a third party (such as an airline or a coalition program) fulfils the rewards, the entity assesses whether it is a principal or an agent for the reward (IFRS 15.IE Example 52; ASC 606-10-55-363 to 55-366):

- **Agent.** The entity collects consideration on behalf of the reward provider. At the time the third party provides the reward, the entity recognizes revenue as **net** (the fee or commission).
- **Principal.** The entity controls the reward before it is transferred and recognizes gross revenue when it fulfils its obligation.

The assessment uses the control approach, with indicators such as primary responsibility, inventory risk, and pricing discretion. Timing of the agent's revenue is when the third party becomes obliged to supply the reward and the entity's PO is complete.

#### Coalition and Co-Brand Programs

In co-branded credit card programs, the issuing bank pays the program operator for points (or miles). The operator often provides multiple items for the combined consideration, such as the **points** (a deferred material right or a good), **brand licensing and marketing access**, and **other services**. The allocation across these items uses relative SSP and relies on estimates of the points' value. [Judgment] Preparers often disclose the key assumptions and the significant estimates because the amounts can be large. These arrangements involve material judgments, and forensic review should cover the SSP model, the allocation, and the timing.

### Breakage

**Breakage** is the portion of a customer's right that the customer does not exercise (for example, unredeemed points or unused gift card balances).

The accounting follows (IFRS 15.B44–B47; ASC 606-10-55-46 to 55-49):

- If the entity expects to be entitled to a breakage amount, it recognizes the expected breakage as revenue **in proportion to the pattern of rights exercised by the customer**.
- If the entity does not expect to be entitled to breakage, it recognizes the expected breakage when the likelihood of the customer exercising its remaining rights becomes remote.
- The estimate is subject to the **constraint on variable consideration** (it is included only to the extent a significant reversal of cumulative revenue is not probable for US GAAP, or highly probable not to occur for IFRS).
- If the entity is required to remit unclaimed amounts to a government authority (for example, under unclaimed property or escheat laws), the unclaimed amount is a liability and is not breakage revenue.

The proportional breakage formula can be written as:

$$\text{Revenue}_t = \text{Liability} \times \frac{\text{Redeemed}_t}{\text{Expected total redemptions}}$$

Where the denominator is the number of rights expected to be redeemed (not the number issued), which causes the expected breakage to be recognized proportionately as rights are exercised.

#### Worked Example: Gift Card Breakage

**Example**

An entity sells $1,000,000 of gift cards in a year. Experience shows that 8% of the card value is never redeemed, and no unclaimed property law requires remittance. The entity expects breakage of $80,000 and redemptions of $920,000. In Year 1, customers redeem $600,000.

- Revenue on redemptions: $600,000
- Breakage recognized in proportion to redemptions: $80{,}000 \times \frac{600{,}000}{920{,}000} \approx \$52{,}174$

**Output**

Year 1 revenue is $600{,}000 + 52{,}174 = \$652{,}174$. The remaining contract liability is $1{,}000{,}000 - 652{,}174 = \$347{,}826$. If the entity is required to remit the unclaimed amounts, no breakage revenue is recognized, and the unredeemed balance remains a liability to the government.

### Interactions Among the Four Topics

| Interaction | Consideration |
| --- | --- |
| License plus support or hosting | Distinctness assessment and whether the combined PO is over time |
| License plus warranty | Assurance-type warranty on a licensed product (for example, defect assurance in software) is accrued, while extended support is a service |
| License renewal option | Material right assessment versus renewal being a new license |
| Loyalty points within a bundled sale | Points are allocated a share of the bundled price |
| Options in a license (additional licenses at a discount) | Assess for material rights, and apply the royalty exception where relevant |
| Warranty options on a subscription | Test whether the warranty is a service-type and whether a material right exists |
| Material right and significant financing component | A long deferral to redemption might raise financing considerations when the benefit is in effect financing |
| Contract modification | Adding a license or extending a warranty may be a separate contract or modification |

### IFRS 15 versus ASC 606

| Area | IFRS 15 | ASC 606 |
| --- | --- | --- |
| License classification | Access versus use, using significant-effect activities (B58) | Functional versus symbolic IP (606-10-55-59 to 55-60) |
| Licensing distinctness | Includes illustrative examples | Includes additional licensing implementation guidance and examples |
| Royalty exception | Present (B63) | Present, with a predominance clarification (55-65A) |
| Immaterial promised goods | No explicit election | Election to treat immaterial promised goods or services as not POs |
| Warranty accounting | Assurance-type uses IAS 37 | Assurance-type uses ASC 460 |
| Shipping and handling | No specific election | Policy election to treat as a fulfilment cost after control transfers |
| Breakage | B44–B47 | 55-46 to 55-49, with unclaimed property considerations |
| Material rights | B39–B43 | 55-41 to 55-45 |

The frameworks are largely converged on options, warranties, and breakage. The main differences are in the classification of licenses and some elections and implementation points. Confirm the current standard text and local guidance.

### Disclosure Requirements

- **Significant judgments** regarding the timing and measurement of licensing revenue, SSP of material rights and service-type warranties, and breakage estimates (IFRS 15.123–126; ASC 606-10-50-17 to 50-20).
- **Nature of POs**, including the nature of the goods or services, warranty obligations, and returns.
- **Contract balances**, including the opening and closing contract liabilities, and revenue recognized in the period that was in the opening contract liability (such as loyalty and deferred warranty revenue).
- **Remaining performance obligations**, subject to the practical expedients.
- **Disaggregation of revenue**, including by timing (over time versus point in time).
- **Warranty provisions** under the provisions and contingencies guidance, including a reconciliation of changes (IAS 37.84; ASC 460-10-50-8).
- **Royalty arrangements and the application of the royalty exception**, as part of significant judgments.

### Forensic Accounting Perspective

These four areas rely on estimates and classification choices that can shift revenue between periods, which creates manipulation opportunities.

#### Manipulation Schemes

**Licensing**

- **Premature recognition of right-to-use licenses** by recognizing revenue at signing or delivery while the use period starts later, or by delivering a key before the customer can use the software.
- **Mislabeling symbolic or access licenses as point-in-time** (or the reverse) to accelerate or defer revenue.
- **Side agreements and undisclosed obligations** such as free upgrades, extended acceptance rights, or refunds that undermine the conclusion that control transferred.
- **Round-trip licensing**, where the entity licenses IP to a counterparty while buying goods or services from it in similar amounts.
- **Backdated or period-end contracts** to capture a license in the current quarter.
- **Misuse of the royalty exception** by shifting fixed fees into usage-based royalties, or the reverse.
- **Channel-driven license sales**, such as sales to resellers who have no real end demand, when the reseller's payment depends on the end sale.

**Warranties**

- **Misclassifying service-type warranties as assurance-type** to recognize revenue upfront.
- **Understating warranty provisions** (using unsupported claim rates) to inflate current profit, then releasing excess provisions into income later ("cookie jar" reserves).
- **Bundling service coverage within the price** and failing to defer revenue.

**Options and loyalty programs**

- **Ignoring material rights**, which recognizes all the revenue at the point of sale.
- **Overestimating breakage** (understating expected redemptions) to release deferred revenue early.
- **Lowering the SSP of points** or options so that less revenue is deferred.
- **Changing redemption assumptions at period end** to produce catch-up revenue.
- **Releasing breakage before the likelihood of redemption is remote**, and failing to reflect unclaimed property obligations.

Securities enforcement matters have addressed premature software license revenue, side agreements, and reserve manipulation. Verify any specific matter against the primary SEC releases before relying on it.

#### Worked Forensic Example: Aggressive Breakage

**Example**

A loyalty program has a $43,062 contract liability on 1,000,000 points issued. Historical redemption is 90% (900,000 points), and the company has recently begun an expiration policy. Management revises its estimate at year-end to 70% (700,000 points), citing "changed customer behavior" without supporting data. Cumulative redemptions to date are 400,000 points.

- Original cumulative revenue on points: $\frac{400{,}000}{900{,}000} \times 43{,}062 = \$19{,}139$
- Revised cumulative revenue on points: $\frac{400{,}000}{700{,}000} \times 43{,}062 = \$24{,}607$
- Catch-up revenue recognized in the period: $24{,}607 - 19{,}139 = \$5{,}468$

**Output**

The estimate change moves $5,468 of revenue into the current period. The amount is small in this illustration but would scale with program size. Forensic procedures should test the support for the revision (cohort redemption curves, expiry data, and communications), compare estimates to actual outcomes in prior periods, and check the timing of the change near reporting dates or covenant tests.

#### Worked Forensic Example: Premature License Revenue

**Example**

A software vendor signs a $3,000,000 term license on December 28 and delivers the software key the same day. The contract states that the customer's use period begins on January 15 and gives the customer a right to cancel without penalty if a pilot is not satisfactory. The vendor recognizes all $3,000,000 in December.

**Output**

Two issues arise. First, a right-to-use license cannot be recognized before the use period begins (January 15), so December revenue is a cutoff error. Second, the cancellation right affects whether a contract with enforceable rights exists and whether control has transferred. Revenue of $3,000,000 is overstated in the year-end period, and a forensic reviewer would compare signing dates, key generation logs, and use-period start dates.

#### Red Flags and Analytical Procedures

| Indicator | Why it matters |
| --- | --- |
| License revenue concentrated in the last days of a quarter | Cutoff manipulation |
| Use-period start dates after revenue recognition dates | Premature right-to-use recognition |
| Receivables or unbilled amounts growing faster than license revenue | Aggressive or fictitious recognition |
| Warranty provision falling as a percentage of sales without product quality improvement | Under-accrual or reserve release |
| Warranty claims rising while provisions stay flat | Under-reserving |
| Sudden reversal of warranty reserves | Cookie jar reserve use |
| Contract liabilities for loyalty or deferred services declining while sales grow | Under-deferral or aggressive breakage |
| Redemption rate assumptions that diverge from historical actuals | Estimate management |
| Breakage revenue that is unusually high or timed near targets | Aggressive breakage |
| Unusual side letters, free upgrade clauses, or cancellation rights | Control or enforceability not transferred |
| Minimum guarantees reclassified as usage-based royalties | Misapplication of the royalty exception |
| Distributor or reseller inventory building with extended payment terms | Channel stuffing of license sales |

#### Audit and Investigation Procedures

1. **Contract review.** Read license agreements, order forms, side letters, and amendments to identify delivery terms, use periods, cancellation or acceptance rights, and ongoing obligations.
2. **Cutoff testing.** Compare signing dates, key delivery logs, and use-period start dates with the revenue date.
3. **IP classification.** Evaluate whether the licensor's ongoing activities significantly affect the IP, and obtain evidence on product roadmaps and update practices.
4. **Warranty provision testing.** Recompute the provision from claim history, failure rates, and cost per claim. Perform a retrospective review of the prior provision against actual claims.
5. **Separation of warranty types.** Review product literature and price lists to confirm whether warranties are offered separately and whether bundled maintenance services exist.
6. **Material right and breakage models.** Obtain the model, test input data, compare estimates with cohort-level redemption histories, and test for reasonableness against expiry terms.
7. **Reconciliation of contract liabilities.** Roll forward the loyalty or deferred balance (opening, additions, redemptions, breakage, closing) and tie it to the subledger.
8. **Unclaimed property.** Check legal requirements for remitting unclaimed amounts and whether breakage revenue has been recognized inappropriately.
9. **Third-party confirmations.** Confirm contract terms, side agreements, and fulfilment obligations with customers, distributors, and reward providers.
10. **Communications review.** Search email and messaging for phrases such as "pull in the deal," "side letter," "cancel clause," "release the reserve," and "adjust redemption rate."

#### Data Analytics Illustration

The following Python sketch recomputes loyalty-point revenue under management's redemption assumption and an independent assumption, and flags significant differences. Behavior depends on the data structure and should be adapted to the engagement's data.

```python
import pandas as pd

def loyalty_revenue(df: pd.DataFrame, tolerance: float = 0.01) -> pd.DataFrame:
    """
    Expected columns:
      period, cum_redeemed, mgmt_expected_total, indep_expected_total,
      points_liability, reported_cum_revenue
    """
    df = df.sort_values("period").copy()

    df["mgmt_cum_rev"] = (
        df["cum_redeemed"] / df["mgmt_expected_total"]
    ).clip(upper=1.0) * df["points_liability"]

    df["indep_cum_rev"] = (
        df["cum_redeemed"] / df["indep_expected_total"]
    ).clip(upper=1.0) * df["points_liability"]

    df["variance"] = df["reported_cum_revenue"] - df["indep_cum_rev"]
    df["variance_pct_of_liability"] = df["variance"] / df["points_liability"]
    df["flag"] = df["variance_pct_of_liability"].abs() > tolerance
    return df

data = pd.DataFrame({
    "period": [1, 2],
    "cum_redeemed": [400_000, 400_000],
    "mgmt_expected_total": [900_000, 700_000],
    "indep_expected_total": [900_000, 900_000],
    "points_liability": [43_062, 43_062],
    "reported_cum_revenue": [19_139, 24_607],
})

print(loyalty_revenue(data)[["period", "indep_cum_rev", "reported_cum_revenue", "variance", "flag"]])
```

**Output** (illustrative): period 2 shows a variance of about $5,468 (12.7% of the liability), which exceeds the 1% tolerance and is flagged for follow-up.

### Practical Expedients and Policy Elections

- **Alternative for optional goods or services** that are similar to the original goods or services and provided under the original contract terms (allocating by reference to expected goods and consideration).
- **Royalty exception** for sales-based and usage-based royalties on licenses of IP, which is a required exception and not an election.
- **Immaterial promised goods or services** (US GAAP election to disregard promises that are immaterial in the context of the contract).
- **Significant financing component expedient** when the interval between transfer and payment is one year or less.
- **Incremental costs of obtaining a contract** can be expensed when the amortization period would be one year or less.
- **Remaining performance obligation disclosure expedients**, including for royalty-based arrangements where the exception applies.
- **Shipping and handling election** (US GAAP) for activities after control transfers.

### Common Errors

- Classifying every software license as point in time without testing for ongoing activities that significantly change functionality or for integration with services.
- Recognizing license revenue before the use period begins, including on renewals.
- Applying the royalty exception to fixed minimums or to royalties that do not relate predominantly to a license.
- Treating all warranties as cost accruals, or treating a separately priced warranty as a provision.
- Ignoring scheduled maintenance or similar services bundled with a product.
- Not testing whether an option, discount, or loyalty point provides a material right.
- Estimating the SSP of a material right without deducting discounts available to everyone or without applying the likelihood of exercise.
- Recognizing breakage revenue upfront or recognizing it when the likelihood of redemption is not yet remote.
- Failing to consider unclaimed property laws.
- Applying inconsistent redemption or claims assumptions between internal planning and accounting estimates.

**Conclusion**

Licenses, warranties, options, and loyalty programs each require the entity to identify the promise, decide whether it is a separate PO, and determine the pattern of recognition. Licenses depend on distinctness and on the access versus use (IFRS) or symbolic versus functional (US GAAP) classification, with timing limited by the start of the use period and special rules for sales-based and usage-based royalties. Warranties depend on whether they provide a service beyond assurance. Options and loyalty programs create POs only when they give a material right, and their revenue is deferred and recognized on redemption or expiry with breakage estimated under the constraint. From a forensic standpoint, risks concentrate in cutoff and side terms (licenses), reserve estimates (warranties), and SSP, redemption, and breakage assumptions (options and loyalty). Effective review combines contract analysis, cutoff testing, independent recomputation of estimates, roll-forwards of contract liabilities, and analysis of communications and unusual period-end adjustments.

**Related Topics**

- Identifying performance obligations and distinct goods or services
- Allocation of transaction price and standalone selling prices
- Variable consideration and the constraint
- Principal versus agent assessment
- Over time versus point in time recognition
- Contract modifications and combinations
- Significant financing components
- Contract assets, contract liabilities, and receivables presentation
- Software revenue recognition and SaaS arrangements
- Provisions, contingencies, and warranty reserve accounting
- Unclaimed property and escheat
- Earnings quality models and reserve-manipulation indicators
- SEC enforcement patterns in revenue recognition fraud
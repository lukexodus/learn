## Five Step Revenue Model and Scope


IFRS 15 *Revenue from Contracts with Customers* and its US GAAP counterpart, FASB ASC Topic 606, set out a single, principles-based framework for revenue from contracts with customers. The two standards were developed jointly and are largely converged. IFRS 15 applied to annual periods beginning on or after 1 January 2018. ASC 606 applied to public business entities for annual periods beginning after 15 December 2017, and one year later for most other US entities, subject to deferrals [version-dependent: confirm for the reporting entity]. The framework replaced industry-specific and transaction-specific revenue rules with one model built on the transfer of control. Because revenue is the most common area of financial statement fraud and error, the model also anchors forensic analysis of timing, measurement, and presentation.

### Core Principle and Defined Terms

The core principle is that an entity recognises revenue to depict the transfer of promised goods or services to customers, in an amount that reflects the consideration to which the entity expects to be entitled in exchange for those goods or services.

| Term | Definition (summary) |
| --- | --- |
| Contract | An agreement between two or more parties that creates enforceable rights and obligations |
| Customer | A party that has contracted with an entity to obtain goods or services that are an output of the entity's ordinary activities in exchange for consideration |
| Performance obligation | A promise to transfer to a customer either a distinct good or service (or bundle), or a series of distinct goods or services that are substantially the same and have the same pattern of transfer |
| Transaction price | The amount of consideration to which an entity expects to be entitled in exchange for transferring promised goods or services, excluding amounts collected on behalf of third parties |
| Standalone selling price (SSP) | The price at which an entity would sell a promised good or service separately to a customer |
| Contract asset | An entity's right to consideration in exchange for goods or services already transferred, when that right is conditional on something other than the passage of time |
| Receivable | An unconditional right to consideration (only the passage of time is required before payment is due) |
| Contract liability | An obligation to transfer goods or services to a customer for which the entity has received consideration (or the amount is due) |
| Revenue | Income arising in the course of an entity's ordinary activities |
| Control (of an asset) | The ability to direct the use of, and obtain substantially all of the remaining benefits from, the asset, including the ability to prevent others from doing so |

### Scope

#### Contracts Within Scope

The standard applies to all contracts with customers, with the exceptions listed below. Two tests determine whether a contract is in scope:

1. **A contract exists** that meets the Step 1 criteria (described later).
2. **The counterparty is a customer.** The counterparty must have contracted to obtain an output of the entity's ordinary activities in exchange for consideration. A counterparty that shares in the risks and benefits of a joint activity (a collaborator or partner) is not a customer, even though the arrangement may include customer-like elements. Judgment is required because the label used in the contract does not decide the matter.

#### Scope Exclusions

| Excluded area | Governing guidance (IFRS / US GAAP) |
| --- | --- |
| Lease contracts | IFRS 16 / ASC 842 |
| Insurance contracts | IFRS 17 / ASC 944 |
| Financial instruments and other contractual rights or obligations (including interest, dividends, and fair value changes) | IFRS 9, IFRS 10, IFRS 11, IAS 27, IAS 28 / ASC 310, 320, 321, 323, 325, 405, 470, 815, 825, 860 |
| Non-monetary exchanges between entities in the same line of business to facilitate sales to customers or potential customers | Excluded under both frameworks |
| Guarantees other than product or service warranties | US GAAP only: ASC 460 |
| Not-for-profit contributions and government grants | US GAAP: ASC 958-605 / IFRS: IAS 20 |

**Key Points**

- Interest income and dividend income are not revenue from contracts with customers. Entities may still present them as income under other standards.
- A contract partly within scope is separated. The entity first applies the separation and measurement requirements of the other standard to the excluded portion, then applies IFRS 15 or ASC 606 to the remainder. If the other standard gives no separation guidance, the entity applies the revenue standard to the whole contract.
- Sales of non-financial assets that are not an output of ordinary activities (such as disposals of property, plant and equipment) are outside the revenue standard. Under IFRS, IAS 16, IAS 38, and IAS 40 point to the revenue standard's control-transfer and measurement principles for the gain or loss. Under US GAAP, ASC 610-20 provides parallel treatment.
- Collaborative arrangements require a unit-of-account analysis. Some components may be customer relationships and others not [judgment-based].

```mermaid
flowchart TD
    A["Contract or portion of a contract"] --> B{"Covered by an excluded standard? (lease, insurance, financial instrument, same-line non-monetary exchange)"}
    B -- "Wholly" --> C["Apply the other standard"]
    B -- "Partly" --> D["Apply other standard to excluded part first; apply revenue standard to the remainder"]
    B -- "No" --> E{"Is the counterparty a customer? (output of ordinary activities for consideration)"}
    D --> E
    E -- "No: collaborator or partner" --> F["Not within the revenue standard; consider other guidance or analogy"]
    E -- "Yes" --> G{"Step 1 contract criteria met?"}
    G -- "Yes" --> H["Apply Steps 2 to 5"]
    G -- "No" --> I["No contract: consideration received held as a liability until the criteria are met or specified events occur"]
```

### The Five-Step Model

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img" aria-label="Five Step Revenue Model (svg_diagram)">
<title>Five Step Revenue Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="230" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Five Step Revenue Model (svg_diagram)</text>
<text x="20" y="46" font-family="Arial, sans-serif" font-size="11" fill="#555555">Steps 1 to 4 determine what and how much; Step 5 determines when</text>
<rect x="20" y="70" width="130" height="90" rx="6" fill="#1f4e79" />
<text x="85" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Step 1</text>
<text x="85" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Identify the</text>
<text x="85" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">contract</text>
<rect x="165" y="70" width="130" height="90" rx="6" fill="#2e75b6" />
<text x="230" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Step 2</text>
<text x="230" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Identify performance</text>
<text x="230" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">obligations</text>
<rect x="310" y="70" width="130" height="90" rx="6" fill="#1f4e79" />
<text x="375" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Step 3</text>
<text x="375" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Determine the</text>
<text x="375" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">transaction price</text>
<rect x="455" y="70" width="130" height="90" rx="6" fill="#2e75b6" />
<text x="520" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Step 4</text>
<text x="520" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Allocate price to</text>
<text x="520" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">obligations</text>
<rect x="600" y="70" width="130" height="90" rx="6" fill="#1f4e79" />
<text x="665" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Step 5</text>
<text x="665" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Recognise revenue</text>
<text x="665" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">when satisfied</text>
<line x1="150" y1="115" x2="163" y2="115" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="295" y1="115" x2="308" y2="115" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="440" y1="115" x2="453" y2="115" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="585" y1="115" x2="598" y2="115" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="85" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Existence, term,</text>
<text x="85" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">combination, modification</text>
<text x="230" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Distinct goods or services,</text>
<text x="230" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">principal vs agent</text>
<text x="375" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Variable consideration,</text>
<text x="375" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">financing, non-cash</text>
<text x="520" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Relative standalone</text>
<text x="520" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">selling price</text>
<text x="665" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Over time or at a</text>
<text x="665" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">point in time</text>
</svg>

### Step 1: Identify the Contract

#### Recognition Criteria

A contract with a customer is within the model only when all of the following are met (IFRS 15.9; ASC 606-10-25-1):

1. The parties have approved the contract (in writing, orally, or by customary business practice) and are committed to perform their obligations.
2. The entity can identify each party's rights regarding the goods or services to be transferred.
3. The entity can identify the payment terms.
4. The contract has commercial substance (the risk, timing, or amount of future cash flows is expected to change).
5. It is probable that the entity will collect the consideration to which it will be entitled. The assessment considers the customer's ability and intention to pay, and the consideration the entity expects to be entitled to may be less than the stated price if the entity may offer a price concession.

The collectibility threshold differs in practice between the frameworks. "Probable" under IFRS is generally interpreted as "more likely than not." Under US GAAP it means "likely to occur," which is a higher bar [practice-dependent interpretation].

#### Contract Term and Enforceability

- Enforceability is a matter of law, and it varies by jurisdiction. Customary business practice and implied terms can create enforceable rights.
- The contract term is the period during which the parties have present enforceable rights and obligations. A contract does not exist for revenue purposes if each party can unilaterally terminate a wholly unperformed contract without compensating the other.
- Termination penalties, substantive renewal options, and cancellation rights affect the period over which the model applies.

#### When Criteria Are Not Met

If the criteria are not met, the entity continues to assess them. Consideration received is recognised as revenue only when one of the following occurs:

- The entity has no remaining obligations to transfer goods or services and all, or substantially all, consideration has been received and is non-refundable.
- The contract has been terminated and the consideration received is non-refundable.

Until then, consideration received is recognised as a liability.

#### Combining Contracts

The entity combines two or more contracts entered into at or near the same time with the same customer (or related parties) if any of the following applies:

- They are negotiated as a package with a single commercial objective.
- The consideration in one depends on the price or performance of another.
- The goods or services are a single performance obligation.

#### Contract Modifications

A modification is a change in the scope or price (or both) of a contract that the parties approve.

| Modification type | Accounting |
| --- | --- |
| Adds distinct goods or services, and price increases by an amount reflecting their SSP (adjusted for circumstances) | A separate contract (prospective) |
| Remaining goods or services are distinct from those already transferred | Treated as termination of the old contract and creation of a new one (prospective): the remaining consideration is reallocated to remaining obligations |
| Remaining goods or services are not distinct and are part of a partially satisfied obligation | Cumulative catch-up adjustment to revenue at the modification date |
| Mixed | Apply the above to the separable portions |

If the price change is unapproved, the entity estimates the change in transaction price under the variable consideration requirements (including the constraint, described in Step 3).

### Step 2: Identify the Performance Obligations

#### Promised Goods or Services

An entity identifies all promises in the contract, whether explicit or implied by customary practice, published policy, or specific statements, if they create a valid expectation that the entity will transfer a good or service. Activities that do not transfer a good or service to the customer (such as internal setup or administrative tasks) are not performance obligations.

#### The Distinct Test

A promised good or service is distinct if both conditions hold:

- **Capable of being distinct:** The customer can benefit from it on its own or together with readily available resources (those sold separately by the entity or others, or already obtained from the entity).
- **Distinct in the context of the contract (separately identifiable):** The promise is separable from other promises. Indicators of non-separability include:
  - The entity provides a significant service of integrating the items into a combined output.
  - One or more items significantly modify or customise another.
  - The items are highly interdependent or interrelated.

Goods or services that are not distinct are combined with others until a distinct bundle results.

#### Series of Distinct Goods or Services

Promises that are substantially the same and have the same pattern of transfer (such as daily cleaning services or monthly data processing) are accounted for as a single performance obligation if each increment would meet the criteria for satisfaction over time and the same progress measure applies. This conclusion has consequences for allocating variable consideration and for contract modifications.

#### Specific Application Topics Affecting Step 2

| Topic | Key treatment |
| --- | --- |
| Customer options for additional goods or services | An option that gives the customer a material right (one it would not receive without entering the contract, such as a discount beyond normal discounts) is a separate performance obligation. Revenue for it is deferred until the option is exercised or expires. |
| Warranties | An assurance-type warranty (the product meets agreed specifications) is accounted for under the provisions standard (IAS 37 / ASC 460). A service-type warranty (a service beyond assurance, or a separately priced warranty) is a performance obligation. |
| Principal versus agent | The entity is a principal if it controls the specified good or service before transfer to the customer, and then recognises revenue gross. Otherwise, it is an agent and recognises only its fee or commission (net). Indicators of control include primary responsibility for fulfilment, inventory risk, and pricing discretion. Under IFRS 15, these are indicators, not a checklist. |
| Shipping and handling | After control passes, an IFRS entity assesses whether shipping is a separate promised service. A US GAAP entity may elect to treat shipping and handling activities performed after control transfers as fulfilment costs. |
| Immaterial promised goods or services | US GAAP provides an explicit relief that allows an entity not to assess promises that are immaterial in the context of the contract. IFRS relies on the general materiality principle. |
| Licences of intellectual property | A licence is a separate performance obligation if distinct. A right to access functional or symbolic IP that changes over time is satisfied over time. A right to use IP as it exists at the grant date is satisfied at a point in time. Sales-based and usage-based royalties are recognised when the later of the sale or usage and the satisfaction of the related obligation occurs. |
| Non-refundable upfront fees | Generally an advance payment for future goods or services, unless the fee relates to a distinct activity that transfers a good or service. |

### Step 3: Determine the Transaction Price

The transaction price reflects what the entity expects to be entitled to, not what it expects to collect. Credit risk is generally an impairment matter, not a revenue measurement matter, except where the entity expects to grant a price concession.

#### Variable Consideration

Variable consideration arises from discounts, rebates, refunds, credits, incentives, performance bonuses, penalties, price concessions, rights of return, and contingent outcomes. The entity estimates it using whichever method better predicts the amount it will be entitled to:

- **Expected value:** The sum of probability-weighted amounts, suited to a large population of similar contracts.
- **Most likely amount:** The single most likely outcome, suited to contracts with binary outcomes.

$$EV = \sum_{i=1}^{n} p_i \times x_i$$

where $p_i$ is the probability of outcome $i$ and $x_i$ is the amount under that outcome. The chosen method is applied consistently throughout the contract.

**Example**

An entity sells goods with a right of return for CU 200,000. Based on historical experience, the possible return rates are 0% (probability 30%), 5% (50%), and 10% (20%).

$$EV = 0.30 \times 0\% + 0.50 \times 5\% + 0.20 \times 10\% = 4.5\%$$

**Output**

| Item | Amount (CU) |
| --- | --- |
| Revenue recognised (200,000 less 4.5%) | 191,000 |
| Refund liability (4.5% of 200,000) | 9,000 |
| Asset for the right to recover returned goods | Recognised at the former carrying amount of the goods, less expected recovery costs, with a corresponding reduction in cost of sales |

#### The Constraint on Variable Consideration

The entity includes variable consideration in the transaction price only to the extent it is highly probable (IFRS) or probable (US GAAP) that a significant reversal of cumulative revenue will not occur when the uncertainty is resolved. Both standards intend the same level of confidence. Factors increasing the risk of reversal include:

- Susceptibility to factors outside the entity's influence (market volatility, third-party judgment, weather, obsolescence risk).
- Uncertainty not expected to resolve for a long time.
- Limited experience with similar contracts, or experience with limited predictive value.
- A history of offering price concessions or changing payment terms.
- A broad range of possible outcomes.

Sales-based or usage-based royalties on licences of intellectual property are an exception. They are recognised only when the underlying sale or usage occurs, and the constraint is not applied to them.

The estimate and the constraint are reassessed at every reporting date, and changes in the transaction price are allocated using the basis described in Step 4.

#### Significant Financing Component

If the timing of payments gives either party a significant financing benefit, the entity adjusts the transaction price for the time value of money, using the discount rate that would apply in a separate financing transaction between the parties. A practical expedient permits the entity to ignore the effect when it expects, at contract inception, that the period between transfer and payment will be one year or less. A financing component does not exist where the difference between promised consideration and cash selling price arises for reasons other than financing (for example, a contingent payment or protection from the other party's failure to complete obligations).

#### Other Elements

- **Non-cash consideration** is measured at fair value. If fair value cannot be reasonably estimated, it is measured indirectly by reference to the SSP of the goods or services promised in exchange.
- **Consideration payable to a customer** (coupons, credits, slotting fees, cash payments) reduces the transaction price unless it is payment for a distinct good or service received from the customer. In that case, it is accounted for like other purchases.
- **Taxes collected on behalf of third parties** (such as sales taxes and VAT) are excluded from the transaction price.

### Step 4: Allocate the Transaction Price

#### Relative Standalone Selling Price Method

The transaction price is allocated to each performance obligation in proportion to its SSP at contract inception:

$$A_i = TP \times \frac{SSP_i}{\sum_{j=1}^{n} SSP_j}$$

where $A_i$ is the amount allocated to obligation $i$, and $TP$ is the transaction price. SSP is not updated for later changes.

#### Estimating Standalone Selling Prices

The best evidence is the observable price at which the entity sells the item separately in similar circumstances to similar customers. If it is not directly observable, the entity estimates it using methods that maximise observable inputs:

| Method | Description | Typical use |
| --- | --- | --- |
| Adjusted market assessment | Estimate what customers in the market would pay, considering competitor pricing | Products with competitor benchmarks |
| Expected cost plus a margin | Forecast costs and add an appropriate margin | Customised or unique goods and services |
| Residual approach | Total price less observable SSPs of other items. Permitted only if the SSP is highly variable or uncertain (not previously sold or sold at widely varying prices) | Software licences, new products |

#### Allocating Discounts and Variable Consideration

- A discount is allocated proportionally across all performance obligations unless observable evidence shows it relates to only some of them (IFRS 15.82).
- Variable consideration is allocated entirely to one performance obligation, or to a distinct good or service within a series, if the terms of the variable payment relate specifically to the entity's efforts to satisfy that obligation, and the allocation is consistent with the allocation principle.
- Later changes in transaction price are allocated on the same basis as at inception. Amounts allocated to a satisfied obligation are recognised as revenue (or a reduction of revenue) in the period of the change.

### Step 5: Recognise Revenue When (or As) Obligations Are Satisfied

Revenue is recognised when (or as) the customer obtains control of the promised good or service. The entity first decides whether control transfers over time. If not, control transfers at a point in time.

#### Criteria for Satisfaction Over Time

An obligation is satisfied over time if any one of the following is met (IFRS 15.35; ASC 606-10-25-27):

1. The customer simultaneously receives and consumes the benefits as the entity performs (for example, routine services, where another entity would not need to re-perform the work completed to date).
2. The entity's performance creates or enhances an asset that the customer controls as it is created or enhanced (for example, work in progress on the customer's site).
3. The entity's performance does not create an asset with an alternative use to the entity, **and** the entity has an enforceable right to payment for performance completed to date.

```mermaid
flowchart TD
    A["Performance obligation identified"] --> B{"Customer simultaneously receives and consumes benefits?"}
    B -- "Yes" --> C["Over time"]
    B -- "No" --> D{"Performance creates or enhances an asset the customer controls?"}
    D -- "Yes" --> C
    D -- "No" --> E{"No alternative use to entity AND enforceable right to payment for work to date?"}
    E -- "Yes" --> C
    E -- "No" --> F["Point in time: assess indicators of control transfer"]
    C --> G["Select a faithful progress measure (output or input method)"]
    F --> H["Present right to payment, legal title, physical possession, risks and rewards, customer acceptance"]
```

#### Measuring Progress for Over-Time Obligations

- **Output methods** estimate progress from the value to the customer of goods or services transferred to date (surveys of performance, milestones reached, units produced or delivered). A practical expedient allows recognising revenue at the amount the entity has the right to invoice when that amount corresponds directly to the value of performance completed.
- **Input methods** estimate progress from the entity's efforts relative to total expected efforts (costs incurred, labour hours, machine hours). Inputs that do not depict progress, such as uninstalled materials or wasted costs, are adjusted.

For the cost-to-cost method:

$$\text{Progress}_t = \frac{C_t^{cum}}{C^{est}}$$



$$R_t = \text{Progress}_t \times TP - \sum_{k<t} R_k$$

where $C_t^{cum}$ is cumulative cost incurred to date, $C^{est}$ is total expected cost, $TP$ is the transaction price, and $R_t$ is revenue recognised in period $t$. Changes in estimates are accounted for prospectively as changes in accounting estimates through cumulative catch-up. If the entity cannot reasonably measure the outcome but expects to recover costs, it recognises revenue only to the extent of costs incurred (zero margin) until measurement is possible.

#### Point-in-Time Indicators

When control does not transfer over time, the entity considers indicators including:

- A present right to payment for the asset.
- Legal title.
- Physical possession.
- Transfer of significant risks and rewards of ownership.
- Customer acceptance.

No single indicator is determinative, and the list is not exhaustive.

#### Specific Application Topics Affecting Step 5

| Topic | Key treatment |
| --- | --- |
| Sale with right of return | Recognise revenue for goods expected not to be returned. Recognise a refund liability and an asset for the right to recover goods. |
| Consignment arrangements | Control generally has not transferred while goods remain with the consignee, so no revenue is recognised until the consignee sells or control otherwise passes. |
| Bill-and-hold | Revenue is recognised only if the reason is substantive (requested by the customer), the goods are separately identified as the customer's, they are ready for physical transfer, and the entity cannot use them or direct them to another customer. |
| Repurchase agreements | A forward or call option generally means the customer does not obtain control (leasing or financing treatment applies). A put option at a price below original selling price is accounted for as a lease, and at or above that price as a financing (unless the customer has a significant economic incentive to exercise). |
| Customer acceptance | Acceptance is a formality if the entity can objectively determine that the goods meet agreed specifications. Otherwise, revenue is deferred until acceptance. |

### Contract Balances and Contract Costs

#### Contract Balances

| Position | Recognised when | Presentation |
| --- | --- | --- |
| Receivable | The right to consideration is unconditional (only the passage of time is required) | Subject to impairment under the financial instrument standard (IFRS 9 / ASC 326) |
| Contract asset | Entity has transferred goods or services but the right to payment depends on something other than time | Presented separately from receivables, and tested for impairment on the same basis |
| Contract liability | Payment received or due before the entity transfers goods or services | Presented net against a contract asset for the same contract, never offset across contracts |

#### Costs of Obtaining and Fulfilling a Contract

- **Incremental costs of obtaining a contract** (such as sales commissions payable only because a contract was won) are capitalised if the entity expects to recover them. A practical expedient allows expensing them when the amortisation period would be one year or less. Costs incurred regardless of contract success (bid costs, legal fees) are expensed unless explicitly chargeable to the customer.
- **Costs of fulfilling a contract** that are not within another standard (inventory, property, plant and equipment, intangible assets) are capitalised only if they relate directly to a contract, generate or enhance resources used to satisfy future obligations, and are expected to be recovered.
- Capitalised costs are amortised on a systematic basis consistent with the transfer of the related goods or services, and are impaired when the carrying amount exceeds the remaining consideration expected less the costs directly related to providing the goods or services. An impairment loss recognised for contract costs is reversed under IFRS when conditions improve, and is not reversed under US GAAP.

### Presentation and Disclosure Overview

The standards require disclosures that allow users to understand the nature, amount, timing, and uncertainty of revenue and cash flows. They include:

- Disaggregation of revenue into categories that depict how economic factors affect it (type of good or service, geographical region, market, contract type, timing of transfer, sales channel).
- Opening and closing balances of receivables, contract assets, and contract liabilities, plus revenue recognised from the opening contract liability balance.
- Information about performance obligations, including when they are typically satisfied, significant payment terms, and the nature of goods or services promised.
- The transaction price allocated to remaining performance obligations, subject to practical expedients (original expected duration of one year or less, or the right-to-invoice expedient).
- Significant judgments and changes in judgments (timing of satisfaction, transaction price, SSP allocation) and the methods used to estimate them.
- Assets recognised from the costs to obtain or fulfil a contract.

US GAAP provides some relief on certain disclosures for non-public entities.

### Principal Differences Between IFRS 15 and ASC 606

| Area | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Collectibility threshold | "Probable," generally interpreted as more likely than not [practice-dependent] | "Probable," meaning likely to occur (higher threshold) |
| Variable consideration constraint | Significant reversal must be "highly probable" not to occur | Significant reversal must be "probable" not to occur (intended to be the same level of assurance) |
| Shipping and handling | No policy election | Election to treat shipping after control transfer as fulfilment cost |
| Sales and similar taxes | Exclude amounts collected on behalf of third parties (judgment on who is principal) | Election to exclude all sales taxes collected from customers |
| Immaterial promised goods or services | General materiality applies | Explicit relief from assessing immaterial promises |
| Reversal of contract cost impairment | Required when conditions improve | Prohibited |
| Contracts acquired in a business combination | Fair value under IFRS 3 | Contract assets and liabilities measured under ASC 606 as if acquirer originated them (ASU 2021-08) |
| Non-financial asset disposals outside ordinary activities | IAS 16, IAS 38, IAS 40 with revenue standard control principles | ASC 610-20 |
| Guarantees | Covered by financial instrument and provisions standards | ASC 460 excluded explicitly |
| Interim disclosure | IAS 34 requires disaggregated revenue | Interim disclosures under ASC 270 |
| Non-public entity disclosure relief | None | Selected relief |

Both frameworks have been amended and interpreted since issue, so confirm the current text and any IFRS Interpretations Committee agenda decisions or FASB updates relevant to the reporting period.

### Worked Example 1: Multiple-Element Contract

**Example**

Sigma Instruments (hypothetical) signs a contract on 1 January 20X1 with a customer for a diagnostic machine, installation, and a two-year maintenance plan for a total of CU 120,000, paid upfront. Installation is completed on 15 January 20X1. Assume the entity has concluded that the upfront payment is not for financing, so no significant financing component exists.

**Step 1: Contract.** All five criteria are met and a single contract exists.

**Step 2: Performance obligations.** The machine is distinct (the customer can use it with the installation or with other installers, and installation does not significantly modify it). Installation is distinct, and the maintenance plan is distinct and is a series of daily or monthly stand-ready services recognised over time.

**Step 3: Transaction price.** CU 120,000, fixed.

**Step 4: Allocation.**

| Performance obligation | SSP (CU) | Allocation fraction | Allocated price (CU) |
| --- | --- | --- | --- |
| Machine | 100,000 | 100 / 132 | 90,909.09 |
| Installation | 8,000 | 8 / 132 | 7,272.73 |
| Maintenance (24 months) | 24,000 | 24 / 132 | 21,818.18 |
| **Total** | **132,000** |  | **120,000.00** |

The CU 12,000 discount (132,000 less 120,000) is allocated proportionally because no evidence suggests it relates to specific items.

$$A_{machine} = 120{,}000 \times \frac{100{,}000}{132{,}000} = 90{,}909.09$$

**Step 5: Recognition.**

- The machine is recognised at a point in time when control transfers (delivery on 1 January 20X1).
- Installation is recognised on completion (15 January 20X1). Until then, the amount sits in contract liability.
- Maintenance is recognised ratably over 24 months, at $21{,}818.18 / 24 = 909.09$ per month.

**Output**

| Period | Machine | Installation | Maintenance | Total revenue (CU) |
| --- | --- | --- | --- | --- |
| 20X1 | 90,909.09 | 7,272.73 | 10,909.09 | 109,090.91 |
| 20X2 | 0.00 | 0.00 | 10,909.09 | 10,909.09 |
| **Total** | **90,909.09** | **7,272.73** | **21,818.18** | **120,000.00** |

Illustrative entry on 1 January 20X1:

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Cash | 120,000.00 |  |
| Revenue: machine |  | 90,909.09 |
| Contract liability (installation and maintenance) |  | 29,090.91 |

Contract liability of 29,090.91 comprises 7,272.73 for installation and 21,818.18 for maintenance. At 31 December 20X1, the remaining contract liability is 10,909.09 (the second year of maintenance).

**Key Points**

- If the entity had recognised the whole price when the machine shipped, 120,000 would have been recognised in 20X1, overstating 20X1 revenue by 10,909.09 and understating 20X2 revenue by the same amount.
- If the payment terms had been such that the upfront payment functioned as financing, the transaction price would need to be adjusted for the time value of money for the maintenance period.

### Worked Example 2: Over-Time Recognition With Variable Consideration

**Example**

Meridian Builders (hypothetical) contracts to construct a customised facility on the customer's land. The fixed price is CU 5,000,000. A performance bonus of CU 250,000 is payable if the facility is completed by a specified date. Total expected costs are CU 4,000,000 throughout. Over-time recognition applies because the customer controls the asset as it is built. The entity uses cost-to-cost.

**Year 1.** Costs incurred are CU 1,200,000. The bonus depends on factors outside the entity's control (permitting delays and weather), so the entity concludes it is not highly probable that including it would avoid a significant reversal. The bonus is therefore constrained out of the transaction price.

$$\text{Progress}_1 = \frac{1{,}200{,}000}{4{,}000{,}000} = 30\% \qquad R_1 = 0.30 \times 5{,}000{,}000 = 1{,}500{,}000$$

**Year 2.** Cumulative costs are CU 3,000,000. Construction is ahead of schedule and completion by the date is now highly probable, so the bonus is included. The transaction price becomes CU 5,250,000.

$$\text{Progress}_2 = \frac{3{,}000{,}000}{4{,}000{,}000} = 75\% \qquad R_2 = 0.75 \times 5{,}250{,}000 - 1{,}500{,}000 = 2{,}437{,}500$$

**Output**

| Measure | Year 1 (CU) | Year 2 (CU) |
| --- | --- | --- |
| Transaction price at year-end | 5,000,000 | 5,250,000 |
| Cumulative progress | 30% | 75% |
| Cumulative revenue | 1,500,000 | 3,937,500 |
| Revenue for the period | 1,500,000 | 2,437,500 |
| Cost for the period | 1,200,000 | 1,800,000 |
| Gross profit for the period | 300,000 | 637,500 |

The Year 2 revenue includes a cumulative catch-up on the bonus: $0.75 \times 250{,}000 = 187{,}500$ (comprising 75,000 attributable to Year 1 progress and 112,500 to Year 2 progress). Check: $2{,}250{,}000 + 187{,}500 = 2{,}437{,}500$, and cumulative gross profit of $3{,}937{,}500 - 3{,}000{,}000 = 937{,}500$ equals $300{,}000 + 637{,}500$.

If the entity had billed CU 1,000,000 by the end of Year 1, and the remaining right to payment was still conditional on future performance, the Year 1 position would be a contract asset of $1{,}500{,}000 - 1{,}000{,}000 = 500{,}000$.

### Forensic Accounting and Professional Judgment Considerations

Auditing standards (ISA 240 and PCAOB AS 2110) establish a rebuttable presumption that there are risks of fraud in revenue recognition. Each step of the model creates its own opportunities for manipulation.

| Step | Manipulation risk | Red flags | Forensic or audit response |
| --- | --- | --- | --- |
| 1. Contract | Fictitious or unapproved contracts, side agreements that override terms (return rights, cancellation, extended payment), contracts with doubtful collectibility | Unsigned or backdated contracts, unusual amendments near period-end, customers with no credit history, related-party customers, undisclosed side letters | Confirm terms directly with customers (including oral agreements), review emails and legal correspondence, inspect post-period credits and returns |
| 2. Performance obligations | Bundling that hides undelivered items, gross presentation as principal when the entity is an agent, ignoring material rights | Revenue growth outpacing cost of sales, high gross margins relative to peers, unusual gross-up through intermediaries | Evaluate control indicators, trace flows of goods and cash, review contract language on responsibility, inventory risk, and pricing |
| 3. Transaction price | Aggressive estimates of variable consideration, under-accrued rebates or returns, ignoring financing components, mischaracterising customer payments | Decreasing return or rebate reserves despite growth, estimates not trued up to experience, large year-end sales with generous terms | Back-test estimates against actual outcomes, test constraint documentation, analyse credits issued after period-end |
| 4. Allocation | SSP manipulation to move consideration to up-front elements | SSPs not supported by observable sales, residual approach used without justification, SSP changes coinciding with earnings targets | Compare SSPs to standalone sales records and benchmarks, challenge the method choice, test consistency over time |
| 5. Recognition | Premature recognition (bill-and-hold, channel stuffing, shipping cut-off), manipulation of cost-to-cost estimates, recognition before acceptance | Surges in late-quarter shipments, rising receivables and days sales outstanding, growing contract assets, unusual shipping documents, changes in estimated total costs | Perform cut-off testing, inspect shipping and acceptance records, recompute progress and test cost estimates with engineers, analyse journal entries posted near period-end or by senior management |

Professional judgment is needed throughout. Examples include:

- Whether a counterparty is a customer or a collaborator.
- Whether promises are distinct.
- The estimation and constraint of variable consideration.
- SSP estimation.
- The choice of progress measure.
- The assessment of control indicators for point-in-time recognition.

A rigorous practice documents the facts, alternatives considered, evidence, and rationale at the time of the judgment. Forensic reviewers also compare patterns across the group of contracts and across periods, because a single estimate may be defensible while a systematic pattern of favourable estimates may indicate bias or management override. Evaluating results requires an understanding that standards and interpretations may differ by jurisdiction and period.

### Common Pitfalls

1. **Ignoring the scope boundary:** Applying the revenue model to lease components, financial instruments, or collaborative arrangements, or failing to separate a partly out-of-scope contract.
2. **Skipping Step 1 evidence:** Recognising revenue without confirming enforceable rights, approval, or collectibility.
3. **Treating the legal form as determinative:** Failing to combine contracts that are economically a single arrangement, or to analyse modifications.
4. **Over-bundling or under-bundling:** Combining distinct goods and services, or splitting items that are highly interdependent.
5. **Gross versus net errors:** Reporting as principal without control of the specified good or service before transfer.
6. **Omitting the constraint:** Including variable consideration without testing for significant reversal.
7. **Unsupported SSP:** Using convenient prices rather than observable evidence or reasoned estimates.
8. **Treating over-time criteria as a policy choice:** The criteria are applied to the facts and enforceable rights, and cannot be selected.
9. **Failing to update estimates:** Not reassessing transaction price, constraint, or progress at each reporting date.
10. **Ignoring contract costs and balances:** Not capitalising eligible costs, not presenting contract assets and liabilities separately, or not testing for impairment.

**Key Points**

- The five-step model separates what is promised (Steps 1 and 2) from how much is recognised (Steps 3 and 4) and when (Step 5).
- Scope decisions come first: contracts or components governed by other standards are removed before the revenue model is applied, and the counterparty must be a customer.
- A performance obligation is a distinct good or service (or a distinct series), and many disputes about revenue timing begin with the unit of account.
- The transaction price is an estimate of entitlement, and variable consideration is limited by the constraint on significant reversal.
- Relative SSP governs allocation, and discounts and variable amounts are allocated to specific obligations only with supporting evidence.
- Revenue follows the transfer of control, either over time (three criteria) or at a point in time (indicators).
- IFRS 15 and ASC 606 are highly converged, with notable differences in collectibility threshold wording, policy elections, contract cost impairment reversals, and acquired contract balances.
- Revenue is a presumed fraud-risk area, so each step has recognisable manipulation patterns and corresponding procedures.

**Conclusion**

The five-step model and its scope provisions form a unified logic for revenue: determine whether a contract with a customer exists, identify the distinct promises, estimate what the entity will be entitled to, allocate that amount, and recognise it as control transfers. The framework replaces rule-based guidance with judgments that require evidence, consistency, and documentation. Preparers need those judgments to be defensible, auditors need to test them for bias, and forensic accountants need to recognise where the model's flexibility has been used to accelerate, defer, or fabricate revenue. Because the standards continue to be interpreted and amended, and because behaviour can vary by jurisdiction and reporting regime, confirm the version in force when applying the model.

**Related Topics**

- Contract modifications, combination, and termination accounting
- Variable consideration and the constraint: estimation, back-testing, and disclosure
- Principal versus agent analysis and gross versus net presentation
- Licences of intellectual property: functional versus symbolic rights and royalties
- Measuring progress: input and output methods, and handling estimate changes
- Contract costs: capitalisation, amortisation, and impairment
- Significant financing components and the time value of money
- Revenue disclosures: disaggregation, remaining performance obligations, and contract balances
- IFRS 16 and ASC 842 interactions with revenue contracts that contain lease components
- Revenue fraud schemes: channel stuffing, bill-and-hold, round-tripping, and side agreements
- Analytical procedures and journal entry testing for revenue risk
- ISA 240 and PCAOB AS 2110 fraud risk presumption in revenue recognition
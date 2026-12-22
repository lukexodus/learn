## Principal versus Agent Assessment


### Foundations and Scope

When more than one party is involved in providing goods or services to a customer, IFRS 15 and ASC 606 require the entity to decide whether its **performance obligation (PO)** is to provide the specified good or service **itself** (it is a **principal**) or to **arrange for another party** to provide it (it is an **agent**). The conclusion determines whether revenue is reported at the **gross** amount of consideration from the customer or at the **net** amount of the fee or commission the entity keeps.

A **performance obligation** is a promise to transfer a distinct good or service to a customer. **Control** is the ability to direct the use of an asset and obtain substantially all of its remaining benefits. The **transaction price** is the consideration the entity expects to be entitled to in exchange for transferring promised goods or services, excluding amounts collected on behalf of third parties.

The guidance is in IFRS 15.B34–B38 and ASC 606-10-55-36 to 55-40A. Paragraph references in this document are at section level, so confirm exact wording against the current text.

**Key Points**

- The assessment is made **for each specified good or service** promised to the customer, not for the contract or the entity as a whole.
- The core test is **control**. The entity is a principal if it controls the specified good or service **before it is transferred to the customer**.
- Principal-versus-agent status is not an accounting policy choice. It follows from contract terms, operations, and the legal and economic environment.
- The three indicators (primary responsibility, inventory risk, pricing discretion) support the control conclusion. They are not a checklist and do not override the control principle.
- A principal reports revenue **gross**, with the cost of the provider in cost of revenue. An agent reports revenue **net** (its fee or commission).
- The choice generally does **not** change gross profit dollars or net income. It changes reported revenue, margin percentages, growth rates, and many operating metrics.
- One contract can make an entity a principal for some goods or services and an agent for others.
- Because revenue is a headline metric, this assessment is a recurring target for financial statement manipulation, which is covered in the forensic section.

### Why the Assessment Matters

| Metric | Principal (gross) | Agent (net) |
| --- | --- | --- |
| Revenue | Full consideration from the customer | Fee or commission only |
| Cost of revenue | Includes amounts owed to the provider | Excludes amounts owed to the provider |
| Gross profit (dollars) | Same | Same |
| Gross margin (%) | Lower | Higher (can approach 100%) |
| Revenue growth | Reflects gross flow volume | Reflects fee income |
| Balance sheet | May carry inventory and receivables for the full price | Carries payables to providers for amounts collected on their behalf |
| Risk profile implied | Bears performance, inventory, and often credit and pricing risk | Intermediary with limited exposure |

The two margin ratios are:

$$GM\% = \frac{\text{Revenue} - \text{Cost of revenue}}{\text{Revenue}}$$



$$\text{Take rate} = \frac{\text{Net revenue}}{\text{Gross merchandise value (GMV)}}$$

**Gross merchandise value (GMV)** is the total value of transactions flowing through a platform. It is usually an operating metric rather than revenue. Valuation multiples, covenants, compensation plans, and investor communications often key off revenue, which gives preparers an incentive to prefer gross presentation.

### The Two-Step Framework

```mermaid
flowchart TD
    A["Contract with customer involves another party"] --> B["Step 1: Identify the specified goods or services to be provided to the customer"]
    B --> C["Step 2: For each specified item, evaluate control before transfer through the three routes"]
    C --> D["Gather supporting indicators: primary responsibility, inventory risk, pricing discretion"]
    D --> E{"Does the entity control the specified item before it is transferred?"}
    E -- Yes --> P["Principal"]
    E -- No --> AG["Agent"]
    P --> MP["Revenue is the gross consideration. Provider costs go to cost of revenue"]
    AG --> MA["Revenue is the fee or commission. Amounts owed to the provider are liabilities"]
    MP --> R["Reassess when contract terms change, for example novation or modification"]
    MA --> R
```

#### Step 1: Identify the Specified Good or Service

A **specified good or service** is a distinct good or service (or a distinct bundle of goods or services) to be provided to the customer (IFRS 15.B34A; ASC 606-10-55-36A). It is the unit of account for the assessment. It can be:

- A good or other asset, such as a physical product or a license
- A right to a service to be performed by another party
- A distinct combined output that results from integrating goods or services from other parties

Applying the distinctness criteria correctly is a prerequisite. If an entity wrongly bundles several distinct items, it may conclude it is a principal for the whole bundle when it is an agent for part of it. If it wrongly splits a single integrated output, it may conclude it is an agent for components it actually controls.

#### Step 2: Evaluate Control Before Transfer

The entity is a principal if it controls the specified good or service before transfer. The standards describe three situations in which this occurs (IFRS 15.B35; ASC 606-10-55-37):

| Route | Description | Typical fact pattern |
| --- | --- | --- |
| (a) Controls a good or other asset from the other party, then transfers it | Entity obtains control of a good, or an asset such as a license, before passing it on | Retailer purchases inventory; reseller purchases licenses and holds them before delivery |
| (b) Controls a right to a service to be performed by the other party | Entity can direct the other party to perform the service for the customer on the entity's behalf | Entity buys a block of services (such as capacity or hotel nights) and resells them at its own price |
| (c) Controls a good or service from the other party that it combines with other goods or services to provide the specified good or service | Entity provides a significant service of integrating the inputs into the specified output | General contractor integrating subcontractor labor and materials into a building |

**Momentary title.** Obtaining legal title for only a moment before the title passes to the customer does not by itself show control. The entity must be able to direct the use of the good and obtain substantially all of its remaining benefits.

#### Supporting Indicators

The indicators are in IFRS 15.B37 and ASC 606-10-55-39:

| Indicator | Question | Evidence that supports principal |
| --- | --- | --- |
| (a) Primary responsibility for fulfilment | Is the entity primarily responsible for fulfilling the promise to provide the specified good or service? This includes responsibility for its acceptability to the customer. | Customer looks to the entity for remedies, warranty, and service issues. Entity handles complaints and returns. Contract names the entity as the provider. |
| (b) Inventory risk | Does the entity bear inventory risk before the specified good or service is transferred, or after transfer (for example, a customer's right of return)? | Entity purchases inventory or capacity before a sale. Purchases are non-cancellable or non-refundable. Entity absorbs unsold or returned goods. |
| (c) Discretion in establishing price | Can the entity set the price the customer pays for the specified good or service? | Entity sets the selling price independently of the provider's cost. Entity can capture upside and bears downside on margin. |

Further points on the indicators:

- They may be more or less relevant depending on the nature of the specified good or service and the contract terms, and different indicators may be more persuasive in different contracts (IFRS 15.B37A; ASC 606-10-55-39A).
- The indicators support the control assessment and do not replace it. An entity can conclude it is an agent while meeting one indicator, and a principal while failing one.
- **Credit risk** was an indicator in earlier US GAAP guidance and was removed. It is not an indicator under the current standards.
- An agent may have some latitude in setting prices (for example, to earn more commission) and still be an agent.

#### Novation and Changes in Role

If another entity assumes the entity's performance obligation and contractual rights so that the entity is no longer obliged to provide the specified good or service, the entity is no longer a principal for that PO. It does not recognize revenue for that PO and instead evaluates whether it is an agent for arranging the transfer (IFRS 15.B35A; ASC 606-10-55-37A). [Inference] The assessment is typically performed at contract inception and revisited when contract terms are modified or the parties' roles change.

### Revenue Measurement and Timing

#### Principal

The principal recognizes revenue at the **gross amount** of consideration to which it expects to be entitled for the specified good or service. It recognizes revenue when (or as) it satisfies its own PO, either **over time** (control transfers continuously) or **at a point in time** (control transfers at a single moment). That determination follows the general timing criteria. The costs of the other party's goods or services are recognized in cost of revenue as the related revenue is recognized.

#### Agent

The agent recognizes revenue in the amount of any **fee or commission** it expects to be entitled to for arranging for the other party to provide the specified good or service (IFRS 15.B36; ASC 606-10-55-38). The fee may be the net amount the entity retains after paying the provider. The consideration collected on behalf of the provider is **not** the agent's revenue. It is a liability (a payable to the provider) until remitted.

Points specific to agents:

- **Variable commissions.** A commission that depends on future events (customer cancellation, volume, returns, sell-through) is **variable consideration**, and the constraint applies. The agent includes only the amount for which a significant reversal is not probable under US GAAP, or highly probable not to occur under IFRS wording.
- **Timing.** The agent's PO is arranging the transaction. Revenue is typically recognized when the arranging is complete, but this depends on whether the commission is refundable or conditional on later events, such as the customer using the service. The facts determine the timing.
- **Collections on behalf of others.** Customer funds held pending remittance may need to be presented separately (for example, as restricted or segregated cash or as funds receivable and payable). The classification depends on the legal terms and the applicable framework.
- **Cash flow presentation.** IAS 7.22 permits net reporting of cash receipts and payments made on behalf of customers when the cash flows reflect the customer's activities rather than the entity's. US GAAP has its own cash flow classification guidance, so confirm the applicable framework.

### Illustration: Gross versus Net

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" role="img">
<title>Gross versus Net Presentation (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Gross versus Net Presentation of a 500 USD Sale (svg_diagram)</text>
<text x="30" y="55" font-size="13" font-weight="bold" fill="currentColor">Principal: revenue reported gross</text>
<text x="140" y="82" text-anchor="end" font-size="12" fill="currentColor">Revenue</text>
<rect x="150" y="65" width="250" height="22" fill="#2b6cb0" />
<text x="410" y="82" font-size="12" fill="currentColor">500</text>
<text x="140" y="112" text-anchor="end" font-size="12" fill="currentColor">Cost of revenue</text>
<rect x="150" y="95" width="220" height="22" fill="#dd6b20" />
<text x="380" y="112" font-size="12" fill="currentColor">440</text>
<text x="140" y="142" text-anchor="end" font-size="12" fill="currentColor">Gross profit</text>
<rect x="150" y="125" width="30" height="22" fill="#38a169" />
<text x="190" y="142" font-size="12" fill="currentColor">60 (12.0% margin)</text>
<line x1="30" y1="165" x2="670" y2="165" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" />
<text x="30" y="190" font-size="13" font-weight="bold" fill="currentColor">Agent: revenue reported net (commission only)</text>
<text x="140" y="217" text-anchor="end" font-size="12" fill="currentColor">Revenue</text>
<rect x="150" y="200" width="30" height="22" fill="#2b6cb0" />
<text x="190" y="217" font-size="12" fill="currentColor">60</text>
<text x="140" y="247" text-anchor="end" font-size="12" fill="currentColor">Cost of revenue</text>
<text x="150" y="247" font-size="12" fill="currentColor">0 (the 440 owed to the provider is a liability, not a cost)</text>
<text x="140" y="277" text-anchor="end" font-size="12" fill="currentColor">Gross profit</text>
<rect x="150" y="260" width="30" height="22" fill="#38a169" />
<text x="190" y="277" font-size="12" fill="currentColor">60 (100% margin)</text>
<text x="350" y="308" text-anchor="middle" font-size="12" fill="currentColor">Gross profit is identical at 60. Reported revenue differs by 440.</text>
</svg>

### Worked Examples

#### Example A: Online Travel Marketplace as Agent

**Example**

A travel platform lets customers book hotel rooms. The hotel sets the room rate, the hotel is responsible for the stay and for any claims about the room, and the platform holds no room inventory and bears no cost if rooms go unsold. A customer pays the platform $500 for a room-night. The platform remits $440 to the hotel and keeps a $60 commission, which it earns when the guest checks in (assumed for illustration).

Assessment:

- **Specified service:** the hotel room stay.
- **Control before transfer:** the platform does not obtain a right to the room that it can direct, and it does not integrate the room into a larger service. It only arranges the booking.
- **Indicators:** not primarily responsible for the stay (hotel is), no inventory risk, no price discretion. All three point to agent.

Conclusion: agent. Revenue is $60.

```text
At booking
Dr Cash                                   500
   Cr Payable to hotel                            440
   Cr Contract liability (deferred commission)     60

At check-in
Dr Contract liability (deferred commission) 60
   Cr Commission revenue                           60

At settlement
Dr Payable to hotel                       440
   Cr Cash                                        440
```

**Output**

Revenue $60, cost of revenue nil, gross profit $60. GMV of $500 is disclosed, if at all, as an operating metric and not as revenue.

**Variant (merchant model).** The platform pre-purchases a block of room-nights at $440 each, on a non-refundable basis. It sets its own price of $500 and handles customer service and refunds. It controls a right to a service (hotel nights) before transfer and bears inventory risk, so it is a principal. Revenue is $500, cost of revenue is $440, and gross profit is $60. The economics are the same, but the reported revenue is more than eight times larger.

#### Example B: Drop-Ship Retailer (Judgment Required)

**Example**

An e-commerce retailer lists consumer electronics supplied by third-party vendors. The customer pays the retailer $200. The vendor ships directly to the customer, and the retailer pays the vendor $150 only after a sale.

| Indicator | Facts | Direction |
| --- | --- | --- |
| Primary responsibility | Customer contracts with and deals with the retailer. The retailer handles complaints and the returns process under its own policy. | Supports principal |
| Inventory risk | None before sale. If the vendor does not accept returns, the retailer bears refunds after transfer. | Mixed |
| Pricing discretion | Retailer sets the selling price. | Supports principal |

**Output**

Two indicators point toward principal. The absence of pre-sale inventory risk does not decide the question by itself. [Judgment] The conclusion depends on whether the retailer can direct the vendor's fulfilment for its own customer, so it controls the good or the right to the service before transfer. Reasonable preparers can reach different conclusions on similar facts. The conclusion needs documented contract analysis and consistent application across similar arrangements.

#### Example C: Mixed Contract with a Principal Component and an Agent Component

**Example**

A software company contracts to sell its own license and third-party hardware to a customer for $1,000,000 in total. The license is priced at $700,000 and the hardware at $300,000. The hardware vendor ships directly to the customer and provides the warranty. The software company has no inventory risk and no price discretion. It retains 10% of the hardware price, and the vendor receives 90%.

- License: principal (own product). Revenue $700,000.
- Hardware: agent. Revenue is the $30,000 retained.
- The $270,000 owed to the vendor is a payable and is excluded from the transaction price.

**Output**

Total revenue is $730,000 (not $1,000,000). The entity reports $300,000 of hardware flow as agent-based only to the extent of its $30,000 commission.

#### Example D: Agent with Variable Commission

**Example**

A ticketing agent sells 10,000 tickets with a face value of $100 each. It earns a commission of 8% ($8 per ticket). Based on historical experience, 2% of tickets are refunded for cancelled events, and the commission on refunded tickets must be returned. Assume the agent's PO is satisfied when the ticket is sold.

- Gross commission: $10{,}000 \times 8 = 80{,}000$
- Expected refund of commission: $2\% \times 80{,}000 = 1{,}600$

**Output**

Revenue is $78,400 and the agent records a refund liability of $1,600. The ticket face value ($1,000,000) is collected on behalf of event organizers and is a payable to them, not revenue.

#### Example E: General Contractor with Subcontractors

**Example**

A general contractor agrees to build a facility for a customer. It uses subcontractors for electrical work and procures materials from third parties. The contractor is responsible for the overall construction, directs the subcontractors, integrates their work into the finished facility, and sets the contract price.

**Output**

Under the integration route (B35(c)), the contractor controls the subcontractors' inputs and combines them into the specified output. It is a **principal**. Revenue is the full contract price and subcontractor costs are cost of revenue.

### Fact Patterns by Industry

These are typical conclusions. All are fact-dependent, and similar-looking business models can reach different conclusions depending on contract terms.

| Pattern | Often | Key drivers |
| --- | --- | --- |
| Travel agency or ticket broker (third-party events) | Agent | No inventory, provider sets price and is responsible |
| Travel merchant model (pre-purchased inventory) | Principal | Inventory risk, pricing discretion |
| Online marketplace | Often agent | Seller sets price and fulfils. May be principal if platform sets price, fulfils, and guarantees. |
| Ride-hailing and delivery platforms | Judgment | Who is the customer, who is responsible for the service, who sets the fare |
| Advertising and ad tech | Varies | Whether the entity buys inventory in advance, creates or packages the service, and bears risk |
| Software and hardware resellers | Varies | Whether the entity controls the license or right to service before transfer |
| Freight forwarders | Varies | Responsibility for carriage versus booking only |
| General contractors | Principal | Integration of subcontractor inputs |
| Staffing and payroll arrangements | Varies | Who is responsible for the work performed and who bears risk |
| Payment facilitators (interchange fees) | Judgment | Whether the entity controls the payment service provided to the merchant |
| Distributors (pharmaceutical, consumer goods) | Typically principal | Inventory risk, pricing, title |
| Third-party gift card sales | Agent | Commission-only economics |
| Insurance and other brokers | Agent | Commission for arranging only |

### Special Topics

#### Who Is the Customer?

For two-sided platforms, the entity may have more than one set of customers (for example, drivers and riders, or merchants and consumers). The identity of the customer determines the specified good or service. [Judgment] Reasonable conclusions may differ, and the analysis should be documented with the contract and operating evidence.

#### Incentives and Consideration Payable to a Customer

- A **platform-funded** incentive (coupon, subsidy, loyalty credit) paid to a customer is generally accounted for as consideration payable to a customer and reduces revenue, unless it is for a distinct good or service received from the customer.
- A **provider-funded** discount reduces the provider's price and does not reduce the agent's commission unless the agent's fee is calculated on the discounted price.

#### Amounts Collected on Behalf of Third Parties

Taxes and other amounts collected on behalf of third parties are not part of the transaction price. US GAAP provides a policy election for certain sales and similar taxes. IFRS 15 requires analysis of whether the entity is acting as principal or agent for the tax collection.

#### Intermediary Chains

Where several parties sit between the original provider and the end customer, each intermediary assesses its own position by looking at the specified good or service it promises to **its** customer. Two entities in a chain can both conclude they are principals, or both agents, or one of each, depending on who controls the item.

#### Presentation Consequences

- **Principal:** revenue and cost of revenue are both presented. Inventory and receivables may be recognized.
- **Agent:** revenue is presented net. Amounts owed to providers are payables. Costs of obtaining the commission contract follow the contract cost guidance.

### IFRS 15 versus ASC 606 versus Legacy Guidance

| Area | IFRS 15 | ASC 606 | Legacy guidance |
| --- | --- | --- | --- |
| Core principle | Control before transfer | Control before transfer | IAS 18 focused on risks and rewards. US GAAP (EITF 99-19, codified in ASC 605-45) used a list of indicators |
| Indicators | Primary responsibility, inventory risk, pricing discretion | Same three | US GAAP legacy list was longer and included credit risk and supplier selection |
| Unit of account | Specified good or service | Specified good or service | Often the arrangement as a whole |
| Novation | Addressed (B35A) | Addressed (606-10-55-37A) | Not addressed explicitly |
| Examples | Illustrative examples in the standard | Illustrative examples in the standard | Not applicable |
| Policy elections | None specific | Sales tax election (separate from principal-agent) | Not applicable |

The principal-versus-agent guidance is substantively converged. Differences are mostly editorial, and illustrative example numbering differs between the standards.

### Disclosure Requirements

- **Significant judgments** in applying the standard, including the judgments used in determining whether the entity is a principal or an agent (IFRS 15.123 and IAS 1.122; ASC 606-10-50-17 and ASC 235).
- **Accounting policies** for revenue, including the nature of arrangements where the entity acts as principal or agent.
- **Disaggregation of revenue** into categories that show how economic factors affect revenue, which in practice often shows the split between gross and net streams.
- **Performance obligations**, including the nature of the goods or services promised and, when the entity arranges for another party to provide them, that fact.
- **Operating metrics such as GMV.** When presented outside the financial statements, these are subject to non-GAAP or alternative performance measure rules (for example, SEC Regulation G and Item 10(e), and ESMA guidelines), and must not mislead about reported revenue.

### Forensic Accounting Perspective

Principal-versus-agent status is an attractive manipulation lever because it can raise reported revenue, growth, and scale without changing profit. The effect is easy to rationalize and difficult for outsiders to detect when contracts are not public.

#### Manipulation Schemes

- **Gross-up of pass-through flows.** Agent-type transactions are recorded gross to inflate revenue and growth, justified by contract language that does not match operations.
- **Round-trip and circular transactions.** The entity sells to a counterparty and buys from the same counterparty in similar amounts, recording both gross. Look for related parties, offsetting amounts, and lack of commercial substance.
- **Intermediary layering.** A shell or related entity is inserted in a supply chain so that the reporting entity books revenue and cost on pass-through volume.
- **Contract engineering.** Language such as "company is primarily responsible" is inserted while operations show otherwise, or terms are altered through side letters or period-end amendments.
- **Understated payables to providers.** An agent that treats collections as its own revenue and delays recording amounts owed to the principal.
- **Net-down to inflate margin.** A true principal presents revenue net to raise gross margin percentage or reduce the visibility of low-margin volume.
- **Misclassified incentives.** Platform-funded discounts recorded as marketing expense instead of a reduction of revenue, which inflates revenue.
- **Misuse of customer funds.** Agents holding client funds (payroll, payment, escrow, and brokerage-type businesses) may commingle or misappropriate them.

SEC staff comment letters and enforcement actions have addressed gross versus net presentation, including in combination with round-trip transactions. Verify specific matters against primary SEC releases before relying on them.

#### Worked Forensic Example: Gross-Up of Hardware Resale

**Example**

A technology reseller reports revenue of $100 million, including $40 million from third-party hardware that is shipped directly to customers by the supplier. Contract review shows the supplier is responsible for delivery and warranty, supplier list price plus a fixed 5% determines the customer price, and the reseller has no inventory risk. Cost of revenue is $70 million, including $38 million of hardware cost. Prior-year revenue was $55 million with negligible hardware resale.

Reported figures:

- Revenue $100 million, gross profit $30 million, margin 30.0%
- Revenue growth: $\frac{100}{55} - 1 = 81.8\%$

Net-equivalent figures if the reseller is an agent for the hardware:

- Revenue: $60 + 2 = \$62$ million (own revenue plus the $2 million retained on hardware)
- Gross profit $30 million, margin $\frac{30}{62} = 48.4\%$
- Revenue growth: $\frac{62}{55} - 1 = 12.7\%$

**Output**

Revenue is overstated by $38 million, and growth is reported at 81.8% against a supportable 12.7%. Gross profit and net income are unchanged, so profit-based tests alone would not detect the issue. If investors value the company on a revenue multiple, the overstated revenue could inflate valuation considerably.

#### Red Flags and Analytical Procedures

| Indicator | Why it matters |
| --- | --- |
| Revenue growth far outpacing gross profit growth | Gross-up of low-margin pass-through volume |
| Sudden fall in gross margin percentage with stable gross profit dollars | Change in presentation or new pass-through streams |
| Take rate that is very low or has changed abruptly | Possible gross presentation of agent flows |
| Cost of revenue dominated by a single third-party supplier or related party | Pass-through flow or circular arrangement |
| Customers and suppliers that are the same or related counterparties | Round-trip transactions |
| Contract language that conflicts with operations (for example, who handles complaints and returns) | Contract engineering |
| Payables to providers growing slowly relative to gross flows | Possible understated liabilities |
| Segregated customer-fund balances that do not reconcile to obligations | Commingling or misuse of customer funds |
| Reclassifications of marketing expense or incentives near period end | Misclassification of consideration payable to customers |
| Inconsistent conclusions on similar contracts | Selective application of judgment |

#### Audit and Investigation Procedures

1. **Contract review.** Read customer contracts, supplier contracts, platform terms of service, and side letters. Identify who is the contracting party with the customer, who is responsible for fulfilment, and who bears risks.
2. **Walkthroughs of the transaction flow.** Trace goods, services, invoices, and cash from provider to customer for sampled transactions.
3. **Indicator evidence.** Test who sets prices, who handles returns and complaints, who bears inventory and obsolescence, and who is liable for defects.
4. **Marketing and customer-facing materials.** Compare how the entity presents itself to customers (for example, "we arrange" versus "we provide") with its accounting.
5. **Third-party confirmations.** Confirm terms, amounts, and responsibility with providers and customers.
6. **Related-party and circularity analysis.** Match purchase and sales counterparties, test for offsetting flows, and assess commercial substance.
7. **Cash and fund controls.** Reconcile customer-fund accounts to payables and test segregation.
8. **Consistency review.** Compare the treatment of similar contracts and prior periods, and investigate changes.
9. **Communications review.** Search for language about "revenue targets," "grossing up," "net versus gross," and structuring of contracts to affect presentation.

#### Data Analytics Illustration

The following Python sketch screens revenue streams for the combination of low net margin and weak principal indicators. The indicator count is a screening heuristic and is not the accounting test, which depends on control. Behavior depends on data structure and should be adapted to the engagement.

```python
import pandas as pd

def gross_vs_net_screen(df: pd.DataFrame, margin_threshold: float = 0.15) -> pd.DataFrame:
    """
    Expected columns:
      stream, gross_revenue, third_party_cost,
      primary_responsibility (bool), inventory_risk (bool), price_discretion (bool)
    """
    df = df.copy()
    df["net_equivalent_revenue"] = df["gross_revenue"] - df["third_party_cost"]
    df["margin_on_gross"] = df["net_equivalent_revenue"] / df["gross_revenue"]
    df["indicator_count"] = df[
        ["primary_responsibility", "inventory_risk", "price_discretion"]
    ].sum(axis=1)

    df["flag_low_margin"] = df["margin_on_gross"] < margin_threshold
    df["flag_weak_indicators"] = df["indicator_count"] <= 1
    df["review_priority"] = df["flag_low_margin"] & df["flag_weak_indicators"]

    # Potential revenue overstatement if the stream is really agent activity
    df["potential_overstatement"] = df["third_party_cost"].where(df["review_priority"], 0)
    return df

data = pd.DataFrame({
    "stream": ["Hardware resale", "Own SaaS", "Marketplace"],
    "gross_revenue": [40.0, 60.0, 25.0],
    "third_party_cost": [38.0, 0.0, 22.0],
    "primary_responsibility": [False, True, False],
    "inventory_risk": [False, True, False],
    "price_discretion": [False, True, True],
})

result = gross_vs_net_screen(data)
print(result[["stream", "margin_on_gross", "indicator_count", "review_priority", "potential_overstatement"]])
```

**Output** (illustrative, amounts in millions): the hardware resale stream shows a 5.0% margin and zero indicators, is flagged for review, and shows a potential overstatement of 38.0. The marketplace stream has a 12.0% margin and one indicator, so it is also flagged, with a potential overstatement of 22.0. The SaaS stream is not flagged.

### Documentation Checklist for a Principal-Agent Conclusion

| Element | Evidence to retain |
| --- | --- |
| Specified goods or services | Distinctness analysis and the unit of account |
| Customer identification | Analysis of who the customer is for each service |
| Control route | Whether the entity controls a good, a right to a service, or an integrated output before transfer |
| Primary responsibility | Contract terms, customer-facing terms, complaint and returns handling data |
| Inventory risk | Purchase commitments, cancellation rights, return policies, write-off history |
| Pricing discretion | Pricing policies, approval records, margin analysis |
| Other facts | Licensing and regulatory status, insurance, indemnities, legal advice |
| Consistency | Treatment of similar contracts and prior periods |
| Reassessment triggers | Contract modifications, novation, changes in terms of service |

### Common Errors

- Treating the indicators as a scorecard and ignoring the control principle.
- Concluding agent solely because there is no inventory risk before sale, or concluding principal solely because the entity is named as the seller in the contract.
- Assessing at the contract level instead of for each specified good or service.
- Failing to reassess after a modification or novation.
- Recognizing commissions without applying the variable consideration constraint.
- Treating platform-funded customer incentives as marketing expense.
- Presenting customer funds held in agency as the entity's own cash without considering restrictions.
- Applying inconsistent conclusions to similar contracts.

**Conclusion**

The principal-versus-agent assessment is a control-based judgment made separately for each specified good or service. A principal controls the item before it is transferred and reports revenue gross. An agent arranges for another party to provide it and reports only its fee or commission. The three indicators (primary responsibility, inventory risk, pricing discretion) are supporting evidence rather than a formula. The choice leaves profit unchanged but changes reported revenue, growth, and margin, which makes it a frequent target of manipulation. From a forensic standpoint, effective review combines contract and operations analysis, transaction walkthroughs, related-party and circularity testing, margin and take-rate analytics, and reconciliation of customer funds.

**Related Topics**

- Identifying performance obligations and distinct goods or services
- Variable consideration and the constraint
- Consideration payable to a customer
- Contract modifications and combinations
- Over time versus point in time recognition
- Costs to obtain and fulfill a contract
- Licenses of intellectual property
- Round-trip transactions and barter revenue schemes
- Earnings quality metrics and gross margin analytics
- SEC enforcement patterns in revenue recognition fraud
- Forensic analysis of platform and marketplace revenue
- Restricted cash and customer-fund presentation
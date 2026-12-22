## Bill and Hold, Consignment, and Repurchase Arrangements


### Foundations and Scope

Three arrangement types test whether **control** of an asset has truly passed to a customer even though legal form, billing, or physical location suggests otherwise: **bill-and-hold arrangements** (the entity bills but retains physical possession), **consignment arrangements** (goods are delivered to an intermediary who is not yet obliged to pay), and **repurchase agreements** (the entity sells an asset and also promises or has the option to buy it back).

**Control** is the ability to direct the use of, and obtain substantially all the remaining benefits from, an asset. A **performance obligation (PO)** is a promise to transfer a distinct good or service. Under IFRS 15 and ASC 606 (the converged revenue standards), revenue is recognized when (or as) a PO is satisfied by transferring control. For goods sold at a **point in time**, the standards list non-exhaustive indicators of control transfer: a present right to payment, legal title, physical possession, significant risks and rewards of ownership, and customer acceptance.

These three arrangements are the principal application guidance for situations where those indicators point in different directions.

Primary references (section level; confirm exact wording against the current text):

| Topic | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Control transfer indicators | 38 | 606-10-25-30 |
| Repurchase agreements | B64–B76 | 606-10-55-66 to 55-78 |
| Consignment arrangements | B77–B78 | 606-10-55-79 to 55-80 |
| Bill-and-hold arrangements | B79–B82 | 606-10-55-81 to 55-84 |
| Customer acceptance | B83–B86 | 606-10-55-85 to 55-88 |
| Related illustrative examples | IE Examples 62–64 (repurchase), IE Example 63 (bill-and-hold) | 606-10-55-401 to 55-415 |

**Key Points**

- The central question in all three is whether the customer **controls** the asset, not who holds legal title or who has issued an invoice.
- **Bill-and-hold:** revenue can be recognized before physical delivery only if **all four** specific criteria are met. The entity must then consider whether custodial services are a separate PO.
- **Consignment:** control generally does not transfer on delivery to the consignee. Revenue is normally recognized at sell-through or when another specified event occurs.
- **Repurchase agreements** fall into three types: a **forward or call option** (the entity's right to repurchase), a **put option** (the customer's right to require repurchase), and a **forward** (the entity's obligation to repurchase). The accounting depends on the type and, for puts, on economic incentive and price.
- Where control has not transferred, the arrangement is accounted for as a **lease** or a **financing**, not a sale.
- Because these arrangements move revenue across periods without moving cash, they are classic **cutoff** and **channel stuffing** manipulation vehicles.
- Paragraph references are at section level, and application behavior may vary by standard version, jurisdiction, and entity facts.

```mermaid
flowchart TD
    A["Entity transfers or retains an asset in an arrangement with a counterparty"] --> B{"Which feature?"}
    B --> BH["Entity bills but keeps physical possession"]
    B --> CN["Goods delivered to dealer or distributor without unconditional payment obligation"]
    B --> RP["Entity sells asset and has right or obligation to repurchase, or customer can require repurchase"]
    BH --> BH1{"All four bill-and-hold criteria met?"}
    BH1 -- Yes --> BH2["Control transferred: recognize revenue. Assess custodial service as separate PO"]
    BH1 -- No --> BH3["Control not transferred: no revenue until criteria met or goods delivered"]
    CN --> CN1{"Consignment indicators present?"}
    CN1 -- Yes --> CN2["No control transfer on delivery: recognize at sell-through or specified event"]
    CN1 -- No --> CN3["Evaluate as ordinary sale to distributor"]
    RP --> RP1{"Type of repurchase?"}
    RP1 -- "Forward or call option" --> RP2{"Repurchase price below original selling price?"}
    RP2 -- Yes --> RP3["Lease, unless the asset is a sale-and-leaseback"]
    RP2 -- "No, equal or higher" --> RP4["Financing arrangement"]
    RP1 -- "Put option" --> RP5{"Customer has significant economic incentive to exercise?"}
    RP5 -- Yes --> RP6["Treat as lease if price is below original price, otherwise financing"]
    RP5 -- No --> RP7["Sale with right of return"]
```

### Bill-and-Hold Arrangements

#### Definition and Economic Setting

A **bill-and-hold arrangement** is a contract under which an entity bills a customer for a product but retains physical possession of it until it is transferred to the customer at a point in time in the future (IFRS 15.B79; ASC 606-10-55-81). Legitimate reasons include customer storage constraints, delayed construction sites, production scheduling, or customer-requested staged deliveries.

The accounting question is whether the customer has obtained control **even though it does not have physical possession**. Physical possession is only one indicator of control transfer, and it is not determinative.

#### The Four Criteria

For the customer to have obtained control in a bill-and-hold arrangement, **all** of the following must be met (IFRS 15.B81; ASC 606-10-55-83):

| Criterion | Question | Evidence typically examined |
| --- | --- | --- |
| (a) The reason is substantive | Did the customer request the arrangement for a genuine business reason? | Written customer request, storage or site-readiness constraints, customer correspondence. An arrangement initiated by the seller to hit a target is not substantive. |
| (b) Separately identified | Is the product identified separately as belonging to the customer? | Physical segregation, tags, serial numbers, separate warehouse location, inventory system coding |
| (c) Ready for physical transfer | Is the product currently ready to be physically transferred to the customer? | Completion of production, inspection and packaging, no further work required |
| (d) Cannot use or redirect | Does the entity have no ability to use the product or direct it to another customer? | Contract terms prohibiting reallocation, no substitution rights, inventory controls preventing use for other orders |

If any criterion fails, control has not transferred, and the entity does not recognize revenue until the criteria are met or the goods are delivered.

#### Custodial Services as a Separate Performance Obligation

If the entity recognizes revenue on a bill-and-hold product, it must consider whether it has a **separate PO to provide custodial services** for the held goods (IFRS 15.B82; ASC 606-10-55-84). If the services are material, a portion of the transaction price is allocated to them on a relative standalone selling price (SSP) basis and recognized over the storage period.

#### Other Considerations

- **Payment terms.** A customer that has not committed to pay, or that has extended payment terms with a return-like right, weakens the argument that control has transferred. Collectibility and the existence of an enforceable contract are assessed first.
- **Customer acceptance.** If acceptance is a substantive condition (for example, customer testing on a new design), control does not transfer until acceptance, regardless of the other criteria (IFRS 15.B83–B86).
- **Significant financing component.** A long holding period with payment deferred can raise a financing component when the period between transfer and payment exceeds the one-year practical expedient.
- **Revenue timing versus storage period.** Revenue is recognized when the four criteria are met, which can precede shipment. Custodial revenue follows over the holding period.

#### Worked Example: Qualifying Bill-and-Hold

**Example**

A manufacturer agrees to produce a specialized turbine for $2,000,000. The customer's plant will not be ready for installation until Q2, so the customer asked in writing that the turbine be stored at the manufacturer's facility until then. The turbine is completed and inspected on December 20. It is tagged with the customer's name, stored in a separate bay, and the contract prohibits the manufacturer from reallocating it. Customer payment is due on invoice. Custodial storage services would be priced at $20,000 if sold separately, and the turbine's SSP is $2,000,000. Assume the contract term is 4 months of storage (the entity concludes storage is a distinct service).

Assessment:

- (a) substantive reason: yes, the customer requested it for site readiness.
- (b) separately identified: yes.
- (c) ready for transfer: yes.
- (d) cannot use or redirect: yes.

All four are met, so control of the turbine transfers on December 20.

Allocation of the $2,000,000 transaction price on a relative SSP basis:

$$\text{Allocated to turbine} = 2{,}000{,}000 \times \frac{2{,}000{,}000}{2{,}020{,}000} \approx \$1{,}980{,}198$$



$$\text{Allocated to custodial services} = 2{,}000{,}000 \times \frac{20{,}000}{2{,}020{,}000} \approx \$19{,}802$$

**Output**

Turbine revenue of $1,980,198 is recognized on December 20. Custodial revenue of $19,802 is recognized ratably over 4 months, about $4,950 per month. Cost of the turbine is expensed with the turbine revenue.

```text
December 20
Dr Accounts receivable                 2,000,000
   Cr Revenue (turbine)                         1,980,198
   Cr Contract liability (custodial)               19,802
Dr Cost of goods sold                    (cost of turbine)
   Cr Inventory                                 (cost of turbine)

Each month of storage
Dr Contract liability                      4,950
   Cr Revenue (custodial services)                  4,950
```

#### Worked Example: Failed Bill-and-Hold

**Example**

A distributor places a large order near quarter-end. The seller, short of its quarterly target, proposes to bill the order immediately and hold the goods until the distributor needs them. The goods are stored with other inventory and are not tagged. The seller reserves the right to ship them to other customers if demand arises.

**Output**

Criteria (a), (b), and (d) fail: the reason originated with the seller, the goods are not separately identified, and the seller can redirect them. Control has not transferred, no revenue is recognized, and the invoice does not create a receivable to be recognized as revenue.

#### Accounting Pitfalls in Bill-and-Hold

- Treating invoicing as evidence of control transfer.
- Accepting a customer request that was prompted by the seller as "substantive."
- Failing to segregate the goods physically or in the records.
- Ignoring custodial services or acceptance requirements.
- Recognizing the sale despite rights to substitute or redirect goods.
- Not reassessing at each period-end whether criteria still hold.

### Consignment Arrangements

#### Definition and Economic Setting

In a **consignment arrangement**, an entity (the **consignor**) delivers a product to another party (the **consignee**, such as a dealer or distributor) to sell to end customers. The consignee may take physical possession, but the consignor retains control until a specified event occurs, such as sale to an end customer or the passage of a defined period.

The key question is whether the delivery to the consignee is a **sale** or merely a transfer of possession (IFRS 15.B77–B78; ASC 606-10-55-79 to 55-80).

#### Indicators of Consignment

An arrangement is a consignment when indicators such as the following exist (IFRS 15.B78; ASC 606-10-55-80):

| Indicator | Meaning |
| --- | --- |
| (a) Control until a specified event | The product is controlled by the entity until a specified event occurs, such as the sale of the product to a customer of the dealer, or until a specified period expires |
| (b) Right to recall or redirect | The entity can require the return of the product or transfer it to a third party (for example, another dealer) |
| (c) No unconditional payment obligation | The dealer does not have an unconditional obligation to pay for the product, although it might be required to pay a deposit |

These are indicators and not a checklist. They support the conclusion about control, and judgment is required.

#### Accounting Consequences

- **Consignor.** Does not recognize revenue on delivery to the consignee. Goods remain in the consignor's **inventory** (often disclosed as inventory held by others). Revenue is recognized when control transfers, generally at **sell-through** to the end customer, or when the specified event occurs.
- **Consignee.** Does not record the consigned goods as its own inventory. It evaluates whether it is a **principal or agent** for the end sale. Where it does not control the goods before transfer, it typically records only its **commission or fee** as revenue.
- **Interaction with principal versus agent.** The consignee's net presentation is a direct application of the agent conclusion, because the consignee neither bears inventory risk nor, usually, has pricing discretion.

#### Distinguishing Consignment from a Sale with Right of Return

A consignment is not a sale with a right of return. Where the dealer is **unconditionally obliged to pay** for goods delivered and has only a right to return unsold items, control has transferred. The consignor then recognizes revenue on delivery, with a **refund liability** and a **right-to-recover asset** for expected returns. The distinction rests on whether the dealer owes payment on delivery or only after a downstream event.

| Feature | Consignment | Sale with right of return |
| --- | --- | --- |
| Payment obligation of dealer | Conditional on sell-through | Unconditional on delivery (subject to refund if returned) |
| Control at delivery | Remains with consignor | Transferred to dealer |
| Consignor revenue timing | At sell-through or specified event | At delivery, net of expected returns |
| Presentation of unsold goods | Consignor inventory | Dealer inventory, consignor holds a right-to-recover asset for expected returns |

#### Worked Example: Auto Parts Consignment

**Example**

A parts manufacturer ships $500,000 of parts to a dealer on consignment. The dealer pays $500,000 only for parts it sells to end customers, can return unsold parts at any time, and the manufacturer can recall the parts or move them to another dealer. During the quarter, the dealer sells parts with a cost to the manufacturer of $300,000 (selling price to the dealer of $420,000).

Assessment: all three consignment indicators are present, so control stays with the manufacturer until sell-through.

**Output**

- On delivery of $500,000 of parts: no revenue. The parts remain in the manufacturer's inventory (identified as held by the dealer).
- On sell-through: revenue of $420,000 and cost of sales of $300,000 are recognized, and the remaining parts stay in inventory.

```text
On delivery to dealer
(no entry for revenue; transfer inventory to "inventory held by consignees" if tracked separately)

On sell-through
Dr Accounts receivable                   420,000
   Cr Revenue                                    420,000
Dr Cost of goods sold                    300,000
   Cr Inventory (held by consignee)              300,000
```

#### Worked Example: Consignee Commission

**Example**

Using the facts above, the dealer sells consigned parts for $600,000 to end customers and remits $420,000 to the manufacturer, keeping $180,000.

**Output**

If the dealer is an agent (no inventory risk, the manufacturer sets the terms, and the dealer does not control the parts before sale), the dealer's revenue is the **$180,000 commission**, not $600,000. The $420,000 owed to the manufacturer is a payable. If the dealer instead bears risks, sets prices, and controls the parts, the principal-versus-agent conclusion may differ, so the assessment relies on the facts.

#### Accounting Pitfalls in Consignment

- Recognizing revenue on shipment to a dealer who has no unconditional payment obligation.
- Counting consigned goods as the dealer's inventory, or failing to track the manufacturer's inventory held by others.
- Treating a sale with right of return as a consignment, or vice versa.
- Failing to evaluate the consignee's principal-versus-agent position.
- Not analyzing side arrangements (for example, an informal promise to take back unsold goods) that convert an apparent sale into a consignment.

### Repurchase Agreements

#### Definition and Types

A **repurchase agreement** is a contract in which an entity sells an asset and also promises or has the option (either in the same contract or in another contract) to repurchase the asset (IFRS 15.B64; ASC 606-10-55-66). The repurchased asset may be the asset originally sold, an asset that is substantially the same, or another asset of which the originally sold asset is a component.

Repurchase agreements generally come in three forms:

| Form | Description |
| --- | --- |
| **Forward** | The entity has an **obligation** to repurchase the asset |
| **Call option** | The entity has a **right** to repurchase the asset |
| **Put option** | The entity has an **obligation** to repurchase the asset **at the customer's request** |

#### Forwards and Call Options (Entity's Obligation or Right to Repurchase)

If the entity has an obligation or a right to repurchase the asset (a forward or a call option), **the customer does not obtain control** of the asset, because the customer is limited in its ability to direct the use of, and obtain substantially all the remaining benefits from, the asset (IFRS 15.B66; ASC 606-10-55-68). The accounting depends on the relationship between the repurchase price and the original selling price:

| Repurchase price versus original selling price | Accounting |
| --- | --- |
| **Lower** than the original selling price | **Lease** (in accordance with the leases standard), unless the contract is part of a sale-and-leaseback, in which case it is accounted for as a **financing arrangement** |
| **Equal to or higher** than the original selling price | **Financing arrangement** |

In the financing case, the entity continues to recognize the asset and recognizes a **financial liability** for any consideration received. The difference between the consideration received and the repurchase price is recognized as **interest** (and, where relevant, processing or holding costs). If the option lapses unexercised, the entity derecognizes the liability and recognizes revenue (IFRS 15.B68; ASC 606-10-55-70).

#### Put Options (Entity's Obligation at the Customer's Request)

If the entity has an obligation to repurchase the asset at the customer's request (a put option) at a price lower than the original selling price, the entity considers at contract inception whether the customer has a **significant economic incentive to exercise** that right (IFRS 15.B70; ASC 606-10-55-72).

| Customer has significant economic incentive to exercise? | Accounting |
| --- | --- |
| **Yes** | Account for as a **lease** if the repurchase price is below the original selling price (unless part of a sale-and-leaseback, which is a financing arrangement) |
| **No** | Account for as a **sale of a product with a right of return** |

If the repurchase price is **equal to or higher than** the original selling price **and** is more than the expected market value of the asset, the contract is a **financing arrangement**. If the repurchase price is equal to or higher than the original selling price **and** is less than or equal to the expected market value of the asset, and the customer does not have a significant economic incentive to exercise, the arrangement is accounted for as a **sale with a right of return** (IFRS 15.B73–B74; ASC 606-10-55-75 to 55-76).

#### Significant Economic Incentive

In assessing whether the customer has a significant economic incentive to exercise a put, the entity considers factors including (IFRS 15.B71; ASC 606-10-55-73):

- The relationship of the repurchase price to the **expected market value** of the asset at the date of repurchase
- The amount of time until the right expires

If the repurchase price is expected to significantly exceed the market value of the asset, the customer has a strong incentive to exercise the put. This assessment is made at contract inception.

```mermaid
flowchart TD
    S["Sale with repurchase feature"] --> T{"Entity's obligation or right to repurchase? Forward or call"}
    T -- Yes --> F1{"Repurchase price below original selling price?"}
    F1 -- Yes --> L1["Lease. If sale-and-leaseback, financing"]
    F1 -- No --> F2["Financing: keep asset, recognize financial liability, accrue interest"]
    T -- "No, customer put" --> P1{"Repurchase price below original selling price?"}
    P1 -- Yes --> P2{"Significant economic incentive for customer to exercise?"}
    P2 -- Yes --> L1
    P2 -- No --> R1["Sale with right of return"]
    P1 -- No --> P3{"Repurchase price above expected market value?"}
    P3 -- Yes --> F2
    P3 -- No --> R1
```

#### Worked Example: Call Option (Entity's Right)

**Example**

An entity sells equipment to a customer on January 1, Year 1 for $1,000,000, with a call option to repurchase it on December 31, Year 3 (3 years later) for $1,331,000. The cost of the equipment is $700,000.

Assessment:

- The call option means the customer does not obtain control.
- Repurchase price ($1,331,000) exceeds the original selling price ($1,000,000), so the arrangement is a **financing**.

The implied interest rate is:

$$r = \left(\frac{1{,}331{,}000}{1{,}000{,}000}\right)^{1/3} - 1 = 10\%$$

**Output**

The entity continues to recognize the equipment. It records the $1,000,000 as a financial liability and accrues interest at 10% annually.

```text
January 1, Year 1
Dr Cash                                1,000,000
   Cr Financial liability                       1,000,000

December 31, Year 1 (accrue interest)
Dr Interest expense                      100,000
   Cr Financial liability                         100,000

December 31, Year 2
Dr Interest expense                      110,000
   Cr Financial liability                         110,000

December 31, Year 3
Dr Interest expense                      121,000
   Cr Financial liability                         121,000
```

If the entity exercises the call option and pays $1,331,000 on December 31, Year 3, the liability is settled in full and no revenue is recognized. If the option lapses unexercised, the entity derecognizes the liability and the equipment and recognizes revenue (with cost of sales for the equipment) at that time, subject to the entity's assessment of the remaining arrangement.

#### Worked Example: Put Option with Significant Economic Incentive (Lease)

**Example**

An entity sells a machine to a customer for $1,000,000 on January 1, Year 1. At the customer's request, the entity must repurchase the machine on December 31, Year 2 for $600,000. The expected market value at that date is $300,000. The machine's original cost is $800,000.

Assessment:

- The repurchase price ($600,000) is below the original selling price ($1,000,000).
- The repurchase price is well above the expected market value ($300,000), so the customer has a **significant economic incentive** to exercise the put.
- The arrangement is accounted for as a **lease**.

**Output**

The entity does not recognize a sale. The $1,000,000 received is recognized as a lease arrangement, with the net amount ($1,000,000 less $600,000 repurchase price, which is $400,000) effectively representing lease consideration over the 2-year term under the leases standard. The asset remains on the entity's books and is depreciated. [Inference] The exact lessor classification and measurement depend on the leases standard and the specific terms, and the repurchase price is treated as part of the arrangement's cash flows.

#### Worked Example: Put Option without Significant Economic Incentive (Sale with Right of Return)

**Example**

An entity sells equipment for $1,000,000 with a put option allowing the customer to require repurchase at $700,000 within 2 years. The expected market value after 2 years is $900,000.

Assessment:

- The repurchase price ($700,000) is below the original selling price.
- The repurchase price is below the expected market value, so the customer has **no significant economic incentive** to exercise the put and would rather sell the asset in the market.
- The arrangement is treated as a **sale with a right of return**.

**Output**

Revenue is recognized when control transfers, with a **refund liability** and a **right-to-recover asset** reflecting the expected exercise of the put. If exercise is not expected, the put's effect on the transaction price is small. The estimate of the exercise likelihood is subject to the constraint on variable consideration.

#### Repurchase of an Asset Related to a Different Contract

A repurchase can also arise when the entity promises to repurchase an asset in a separate contract with the same customer, entered into at or near the same time. Contracts entered into at or near the same time with the same customer (or related parties) are evaluated together, which brings the repurchase promise within the repurchase guidance. The accounting then follows the forward, call, or put analysis above.

#### Repurchase Arrangements and Residual Value Guarantees

A promise to buy back at a guaranteed residual value or a customer's put at a fixed price is often seen in:

- Vehicle sales with guaranteed buyback to fleet customers
- Equipment sales to distributors with buyback options
- Commodity or inventory sale-and-repurchase transactions between companies

Where the buyback is at the original price plus a financing charge, it is a **financing**, and revenue is not recognized. Consider the interaction with the leases standard for sale-and-leaseback arrangements, where a sale is generally recognized only if the transfer meets the revenue standard's control criteria.

### Interactions and Related Topics

| Interaction | Consideration |
| --- | --- |
| Bill-and-hold and acceptance | Substantive customer acceptance clauses delay control regardless of the four criteria |
| Consignment and principal versus agent | The consignee often concludes it is an agent and reports only its commission |
| Repurchase and the leases standard | Below-price forwards, calls, and economically compelled puts are leases |
| Repurchase and sale-and-leaseback | Seller-lessee repurchase options generally prevent sale accounting and create a financing arrangement |
| Right of return and repurchase | A put with no economic incentive is accounted for as a sale with a right of return |
| Significant financing component | A long period between transfer and payment in bill-and-hold or a repurchase financing may include an interest element |
| Contract combination | Related sales and repurchase contracts entered into at or near the same time are evaluated together |
| Variable consideration and the constraint | The expected exercise of a put or the expected returns affect the transaction price estimate |

### IFRS 15 versus ASC 606

| Area | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Bill-and-hold criteria | Four criteria (B81) | Four criteria (606-10-55-83), substantively identical |
| Custodial services | Separate PO assessment (B82) | Separate PO assessment (55-84) |
| Consignment indicators | Three indicators (B78) | Three indicators (55-80), substantively identical |
| Repurchase types | Forward, call, put (B66–B76) | Forward, call, put (55-68 to 55-78), substantively identical |
| Lease outcome | Leases under IFRS 16 | Leases under ASC 842 |
| Sale-and-leaseback with repurchase option | Financing under IFRS 16 | Failed sale and financing under ASC 842 |
| Shipping and handling election | No specific election | Policy election for shipping after control transfers |
| Policy election for sales taxes | No specific election | Election available |

The guidance on these three arrangements is substantially converged. Differences mostly arise through the leases and sale-and-leaseback standards and some policy elections. Confirm current standard text and local interpretations.

### Disclosure Requirements

- **Significant judgments**, including those used to determine when control transfers in bill-and-hold, consignment, and repurchase arrangements (IFRS 15.123–126; ASC 606-10-50-17 to 50-20).
- **Performance obligations**, including when they are typically satisfied and significant terms such as return, refund, and similar obligations (IFRS 15.119; ASC 606-10-50-12).
- **Disaggregation of revenue** by timing and category (IFRS 15.114; ASC 606-10-50-5).
- **Contract balances**, including contract liabilities for custodial services and refund liabilities (IFRS 15.116–118; ASC 606-10-50-8 to 50-10).
- **Inventory held by others** and consigned inventory, in line with inventory disclosures.
- **Financing arrangements**, including liabilities recognized for failed sales and related interest.
- **Remaining performance obligations**, subject to the practical expedients.

### Forensic Accounting Perspective

These three arrangements are among the oldest and most prosecuted revenue manipulation devices. Each lets an entity record a sale in a target period while the economic substance (no transfer of control, no payment obligation, or a built-in unwinding) says otherwise.

#### Manipulation Schemes

**Bill-and-hold**

- **Seller-initiated bill-and-hold** at quarter-end to pull sales forward, with the customer's "request" created afterward.
- **Failure to segregate**: goods remain in general inventory and are used to fill other orders.
- **Fictitious goods in the warehouse**: recording sales for goods that were never produced or are not ready for shipment.
- **Side letters** granting the customer cancellation, substitution, or return rights.
- **Serial reversal**: sales billed and held in one quarter, then reversed or "re-shipped" in the next.

**Consignment**

- **Consignment disguised as sales**: shipping product to distributors with an oral or side-letter promise that payment is due only on sell-through.
- **Channel stuffing** with extended payment terms, return rights, or informal buyback promises.
- **Misstated inventory held by consignees**, producing inventory counts that do not tie to confirmations.
- **Consignee grossing-up**: a consignee booking gross revenue on goods that it does not control.

**Repurchase**

- **Disguised financing** recorded as a sale, with a repurchase obligation hidden in a separate contract, side letter, or a related party.
- **Round-trip inventory sales** between entities in the same industry that sell and repurchase the same assets at similar prices, often near period-end, to inflate revenue and receivables (sometimes called inventory "parking").
- **Repurchase pricing that embeds interest**, hiding the financing charge in the repurchase price.
- **Related-party counterparties** that agree to hold assets temporarily.
- **Off-balance-sheet inventory financing** where an entity sells inventory to a financing party with an agreement to buy it back.

Enforcement actions by securities regulators have involved bill-and-hold abuse, side agreements, channel stuffing, and inventory parking schemes. Verify any specific matter against the primary releases before relying on it.

#### Worked Forensic Example: Bill-and-Hold Pull-Forward

**Example**

A manufacturer reports Q4 revenue of $50,000,000, including $6,000,000 of bill-and-hold sales invoiced on December 29 and 30. Review shows:

- Customers' written "requests" are dated January 3 to January 10.
- The goods are still in the production area on December 31, with final assembly completed January 15.
- Shipping logs show the goods were shipped to the customers in February.
- A sales email from December 28 reads: "We need these booked this quarter. Customers will agree to storage."

Assessment against the four criteria:

| Criterion | Finding | Result |
| --- | --- | --- |
| (a) Substantive customer reason | Requests dated after year-end, prompted by the seller | Failed |
| (b) Separately identified | Goods in production area, not segregated | Failed |
| (c) Ready for transfer | Assembly not completed until January 15 | Failed |
| (d) Cannot redirect | No contractual restriction evidenced | Failed |

**Output**

All four criteria fail on December 31. Revenue of $6,000,000 is overstated in Q4, and the corresponding receivables, and any related margin, are overstated. The corrected Q4 revenue is:

$$50{,}000{,}000 - 6{,}000{,}000 = \$44{,}000{,}000$$

The overstatement is $\frac{6{,}000{,}000}{44{,}000{,}000} \approx 13.6\%$ of corrected revenue. A cutoff error of this nature would also affect the following period, which records revenue properly only when criteria are met.

#### Worked Forensic Example: Inventory Parking through a Repurchase

**Example**

At year-end, a company sells $8,000,000 of inventory (cost $6,000,000) to a related party and records revenue of $8,000,000. A separate letter agreement, signed the same day, requires the company to repurchase the inventory for $8,400,000 in 90 days.

**Output**

Because the contracts are entered into at the same time with the same (related) counterparty, they are evaluated together. The company has a forward obligation to repurchase at a price above the original selling price. The arrangement is a **financing**, and no revenue or profit is recognized. The company keeps the inventory on its books and records an $8,000,000 liability. The $400,000 difference accrues as interest over the 90 days.

The overstatement is $8,000,000 of revenue and $2,000,000 of gross profit ($8,000,000 less $6,000,000 cost), and a forensic reviewer would also look for related-party disclosure failures.

#### Red Flags and Analytical Procedures

| Indicator | Why it matters |
| --- | --- |
| Spike in sales and receivables in the last days of a quarter | Cutoff manipulation and bill-and-hold abuse |
| Days sales outstanding rising faster than revenue | Aggressive or premature recognition |
| Revenue growth outpacing cash from operations | Accrual-driven revenue |
| Returns, credits, or reversals concentrated in the first weeks of the next period | Sales that were not final |
| Customer requests for bill-and-hold dated after the sale | Seller-initiated arrangement |
| Large inventory held at third-party locations, or "held for customers" balances | Possible consignment or bill-and-hold exposure |
| Distributor inventory building with extended payment terms | Channel stuffing |
| Sell-in much higher than sell-through data | Revenue recognized before end-customer demand |
| Sales and purchases with the same counterparty in similar amounts | Round-trip and repurchase arrangements |
| Side letters, informal emails, or amendments granting return or buyback rights | Control not transferred |
| Related-party counterparties near period-end | Parking transactions |
| Inventory confirmations that do not agree with records | Consigned or parked goods |
| Warehouse capacity that cannot hold the claimed bill-and-hold goods | Fictitious bill-and-hold |

A quantitative screen is the **Days Sales in Receivables Index (DSRI)** from the Beneish M-Score model, which indicates whether receivables are growing faster than sales:

$$DSRI = \frac{\text{Receivables}_t / \text{Sales}_t}{\text{Receivables}_{t-1} / \text{Sales}_{t-1}}$$

A value materially above 1 is a screening indicator and not proof of manipulation.

#### Audit and Investigation Procedures

1. **Contract and side-agreement review.** Read contracts, amendments, and any side letters, and identify payment obligations, return and cancellation rights, repurchase promises, and acceptance terms.
2. **Physical inspection.** Observe goods claimed as bill-and-hold at period-end, and test segregation, tagging, readiness, and storage conditions.
3. **Customer confirmations.** Confirm bill-and-hold terms (including who requested the arrangement and the delivery timetable), consignment terms, and the absence of side agreements. Request direct confirmations with a specific question on any buyback or return commitment.
4. **Shipping and cutoff testing.** Compare bills of lading, delivery confirmations, shipping logs, and production completion records with the revenue date.
5. **Sell-through analysis.** Obtain distributor sell-through and inventory reports, and compare to sell-in.
6. **Inventory held by others.** Request and reconcile confirmations from consignees and third-party warehouses.
7. **Subsequent events.** Review credit memos, returns, cancellations, and repurchases after period-end.
8. **Related-party and circularity analysis.** Match sales and purchase counterparties, test for offsetting flows, and assess commercial substance.
9. **Pricing analysis for repurchases.** Compare the repurchase price with the original price and market value, and compute the implied interest rate.
10. **Communications review.** Search email and messaging for terms such as "bill and hold," "hold for customer," "pull in," "ship later," "buy back," "take it back," "side letter," and "park."

#### Data Analytics Illustration

The following Python sketch screens period-end sales for bill-and-hold risk by testing the four criteria and flagging records where evidence fails or revenue is recorded before shipment. Behavior depends on the data structure and should be adapted to the engagement's data.

```python
import pandas as pd

def bill_and_hold_screen(df: pd.DataFrame, period_end: str) -> pd.DataFrame:
    """
    Expected columns:
      invoice_id, amount, invoice_date, ship_date,
      customer_request_date (datetime or NaT),
      segregated (bool), ready_for_transfer (bool), can_redirect (bool)
    """
    df = df.copy()
    end = pd.Timestamp(period_end)
    for col in ["invoice_date", "ship_date", "customer_request_date"]:
        df[col] = pd.to_datetime(df[col])

    held = df["ship_date"].isna() | (df["ship_date"] > end)
    df["held_at_period_end"] = (df["invoice_date"] <= end) & held

    df["fail_a_substantive"] = (
        df["customer_request_date"].isna()
| (df["customer_request_date"] > df["invoice_date"])
    )
    df["fail_b_segregated"] = ~df["segregated"]
    df["fail_c_ready"] = ~df["ready_for_transfer"]
    df["fail_d_redirect"] = df["can_redirect"]

    criteria = ["fail_a_substantive", "fail_b_segregated", "fail_c_ready", "fail_d_redirect"]
    df["criteria_failed"] = df[criteria].sum(axis=1)
    df["potentially_overstated"] = df["held_at_period_end"] & (df["criteria_failed"] > 0)
    df["revenue_at_risk"] = df["amount"].where(df["potentially_overstated"], 0)
    return df

data = pd.DataFrame({
    "invoice_id": ["A1", "A2", "A3"],
    "amount": [2_500_000, 2_000_000, 1_500_000],
    "invoice_date": ["2026-12-29", "2026-12-30", "2026-12-15"],
    "ship_date": [None, None, "2026-12-20"],
    "customer_request_date": ["2027-01-03", "2026-12-10", None],
    "segregated": [False, True, True],
    "ready_for_transfer": [False, True, True],
    "can_redirect": [True, False, False],
})

result = bill_and_hold_screen(data, "2026-12-31")
print(result[["invoice_id", "held_at_period_end", "criteria_failed", "revenue_at_risk"]])
```

**Output** (illustrative): invoice A1 is held at period-end and fails all four criteria, so $2,500,000 is flagged. Invoice A2 is held but passes all criteria, so it is not flagged by the screen. Invoice A3 shipped before period-end, so it is outside bill-and-hold scope. The flagged amount is a screening result for follow-up, and the accounting conclusion depends on contract evidence.

### Practical Expedients and Policy Elections

- **Significant financing component expedient** when the period between transfer and payment is one year or less, which is relevant to bill-and-hold storage periods and repurchase terms.
- **Incremental contract costs expedient** for costs of obtaining a contract with an amortization period of one year or less.
- **Shipping and handling election** (US GAAP) to treat shipping after control transfer as a fulfilment cost, which is relevant when delivery occurs after a bill-and-hold sale.
- **Immaterial promised goods or services** (US GAAP election), which may apply to minor custodial services.
- **Remaining performance obligation disclosure expedients** for short contracts and certain variable consideration.

### Documentation Checklist

| Element | Evidence to retain |
| --- | --- |
| Bill-and-hold request | Customer's written request, business rationale, date of request |
| Segregation and readiness | Photographs, tagging, warehouse location, completion and inspection records |
| Redirect restriction | Contract clauses and inventory controls preventing reallocation |
| Custodial services | Pricing, SSP analysis, and allocation |
| Consignment indicators | Contract terms on payment, recall and return rights, title, and sell-through reporting |
| Repurchase terms | Type (forward, call, put), price, timing, expected market value, and economic incentive analysis |
| Related contracts | Analysis of contracts entered into at or near the same time with the same or related counterparties |
| Side agreements | Representations from sales and management that no side agreements exist |
| Reassessment | Periodic review for changes in terms, modifications, and customer behavior |

### Common Errors

- Treating the issuance of an invoice, or the transfer of legal title, as evidence that control has passed.
- Recognizing bill-and-hold revenue without testing all four criteria, or accepting seller-initiated "requests."
- Overlooking a separate PO for custodial services.
- Treating a consignment as a sale because the dealer holds the goods, or treating a sale with a right of return as a consignment.
- Ignoring the consignee's principal-versus-agent analysis.
- Missing a repurchase obligation contained in a separate or side contract.
- Applying sale-with-right-of-return accounting to a put that carries a significant economic incentive.
- Failing to compute the implied interest on a financing arrangement.
- Not considering the leases standard when the repurchase price is below the original price.

**Conclusion**

Bill-and-hold, consignment, and repurchase arrangements all turn on one question: has the customer obtained control of the asset? A bill-and-hold sale qualifies for revenue before delivery only if the arrangement is substantive, the goods are separately identified and ready, and the entity cannot redirect them, with custodial services assessed separately. A consignment generally defers revenue to sell-through, because the dealer has no unconditional payment obligation and the entity can recall or redirect the goods. A repurchase arrangement is a financing, a lease, or a sale with a right of return depending on whether the right to repurchase belongs to the entity or the customer, how the repurchase price compares with the original price and expected market value, and whether the customer has a significant economic incentive to exercise a put. From a forensic standpoint, these structures concentrate risk in cutoff, side agreements, related-party counterparties, and period-end volume. Effective review combines contract and side-letter analysis, physical inspection, third-party confirmations, sell-in versus sell-through analytics, and subsequent-event testing.

**Related Topics**

- Over time versus point in time recognition
- Principal versus agent assessment
- Sales with a right of return and refund liabilities
- Customer acceptance provisions
- Significant financing components
- Contract combinations and modifications
- Sale-and-leaseback and failed sale accounting
- Lessor and lessee classification of repurchase-driven leases
- Channel stuffing and distributor inventory analysis
- Inventory parking and round-trip transaction schemes
- Related-party transactions and disclosure
- SEC enforcement patterns in revenue recognition fraud
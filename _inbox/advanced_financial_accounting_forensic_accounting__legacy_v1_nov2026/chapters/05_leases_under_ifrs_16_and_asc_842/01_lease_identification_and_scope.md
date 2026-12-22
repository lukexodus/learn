## Lease Identification and Scope


### Purpose and Overview

Identifying whether a contract is, or contains, a lease is the gateway to the whole lease accounting model. If the contract is a lease, the lessee generally recognizes a right-of-use (ROU) asset and a lease liability (subject to exemptions), and the lessor applies lease classification and measurement rules. If it is not, the arrangement is accounted for as a service, purchase, licence, or other executory contract, usually off balance sheet for the customer.

This reference covers:

- the definition of a lease under IFRS 16 *Leases* and ASC 842 *Leases*
- the three-part control test (identified asset, economic benefits, right to direct use)
- scope exclusions and recognition exemptions
- separating lease and non-lease components
- IFRS and US GAAP differences
- worked examples, forensic considerations, and recent developments

**Key Points**

- Both frameworks assess at **contract inception** whether the contract conveys the right to control the use of an identified asset for a period of time in exchange for consideration.
- The identification guidance in the two frameworks is nearly identical, but scope exclusions and exemptions differ.
- The identification decision is judgment-intensive and has large balance sheet consequences, which makes it a recurring target for structuring and misstatement.

### Regulatory Framework

| Topic | IFRS 16 | ASC 842 (US GAAP) |
| --- | --- | --- |
| Scope | Paragraphs 3–4 | ASC 842-10-15-1 |
| Definition of a lease | Paragraph 9 and Appendix A | ASC 842-10-15-3 |
| Identifying a lease (application guidance) | Paragraphs B9–B31 | ASC 842-10-15 and implementation guidance in ASC 842-10-55 |
| Reassessment | Paragraph 11 | Only on a change in terms and conditions |
| Separating components | Paragraphs 12–17, B32–B33 | ASC 842-10-15-28 and following |
| Contract combination | No explicit equivalent identified (see below) | ASC 842-10-25-19 |
| Recognition exemptions | Paragraphs 5–8, B3–B8 | ASC 842-20-25-2 (short-term) |

Paragraph references are provided for orientation. Verify them against the current IFRS Accounting Standards and the FASB Codification, as jurisdictional endorsement and amendments can change the applicable text.

### Definition of a Lease

**IFRS 16:** a lease is a contract, or part of a contract, that conveys the right to use an asset (the underlying asset) for a period of time in exchange for consideration. Paragraph 9 builds this into a control concept. A contract conveys the right to use an asset if the customer controls the use of an identified asset for a period of time.

**ASC 842:** a contract is or contains a lease if it conveys the right to control the use of identified *property, plant, or equipment* for a period of time in exchange for consideration.

Three timing concepts matter for identification:

- **Inception of the contract:** the date the lease assessment is made, which is the earlier of the contract date and the date the parties commit to the principal terms.
- **Commencement date:** the date the lessor makes the underlying asset available for use. Lessee recognition begins here.
- **Reassessment:** only if the terms and conditions of the contract change, not merely because circumstances change.

#### Control Test as a Logical Condition

$$\text{Lease}=IA\ \wedge\ EB\ \wedge\ DU$$

where $IA$ is an identified asset, $EB$ is the right to obtain substantially all economic benefits from use throughout the period of use, and $DU$ is the right to direct the use of the asset. All three must be satisfied, and failure of any one means the contract is not a lease.

### Decision Framework

```mermaid
flowchart TD
    A["Contract at inception"] --> B{"Within scope? IFRS 16.3 or ASC 842-10-15-1"}
    B -->|No| X["Apply other guidance such as IAS 38, IAS 41, IFRIC 12, ASC 350, ASC 853"]
    B -->|Yes| C{"Identified asset?"}
    C -->|"No: not specified, not distinct, or substantive supplier substitution right"| N["Not a lease: account as service or other contract"]
    C -->|Yes| D{"Right to obtain substantially all economic benefits throughout period of use?"}
    D -->|No| N
    D -->|Yes| E{"Right to direct how and for what purpose the asset is used?"}
    E -->|No| N
    E -->|Yes| F["Contract is or contains a lease"]
    F --> G["Separate lease and non-lease components, or elect lessee practical expedient"]
    G --> H{"Recognition exemption available and elected? Short-term, or low-value under IFRS only"}
    H -->|Yes| I["Expense payments, generally straight-line"]
    H -->|No| J["Recognize right-of-use asset and lease liability"]
```

### Criterion 1: Identified Asset

#### Specification of the Asset

An asset is typically identified by being explicitly specified in the contract, for example by serial number or location. It can also be implicitly specified when the asset is made available for use by the customer.

#### Physically Distinct Portions and Capacity Portions

- A **physically distinct portion** of a larger asset, such as one floor of a building or a dedicated fibre strand, can be an identified asset.
- A **capacity portion** that is not physically distinct, such as a percentage of pipeline capacity or a share of a shared server, is *not* an identified asset unless it represents substantially all of the asset's capacity.

#### Substantive Substitution Rights

If the supplier has a **substantive right to substitute** the asset throughout the period of use, there is no identified asset. A substitution right is substantive only if **both** conditions hold:

1. The supplier has the **practical ability** to substitute alternative assets throughout the period of use.
2. The supplier **would benefit economically** from exercising the right, meaning the benefits of substitution exceed the costs.

Key assessment rules:

- The assessment is made at inception, based on facts and circumstances at that time. Future events that are not considered likely are ignored.
- A right or obligation to substitute only when the asset is not operating properly, or on a technical upgrade, is **not** substantive.
- If the customer cannot readily determine whether the substitution right is substantive, it presumes the right is not substantive.
- Substitution costs are generally higher when the asset sits at the customer's premises, which makes substantive rights less likely there.

### Criterion 2: Right to Obtain Substantially All Economic Benefits

The customer must be able to obtain substantially all of the economic benefits from use of the identified asset throughout the period of use. Economic benefits include:

- primary output and by-products
- other economic benefits from use that could be realized through a commercial transaction with a third party, such as sublease income

Further points:

- The right is assessed within the **defined scope of the customer's right to use** the asset, for example a limit on mileage or geographic area.
- Neither framework sets a numeric threshold for "substantially all". Do not import lease classification thresholds, such as 90% of fair value, by analogy.
- Payments that vary with output or with revenue derived from the asset, such as a share of cash flows, do not by themselves prevent the customer from having the right.
- If another party can take more than an insignificant share of the economic benefits, the criterion is likely not met.

### Criterion 3: Right to Direct the Use

The customer has this right if it can direct **how and for what purpose** the identified asset is used throughout the period of use.

#### Relevant Decisions

Decisions that most affect the economic benefits include:

- changing the type of output produced
- changing when the output is produced
- changing where the output is produced
- changing whether, and how much, output is produced

#### Predetermined Decisions

When the relevant decisions are predetermined by the contract, the customer still has the right to direct use if either:

1. the customer has the right to **operate** the asset, or to direct others to operate it in the way it determines, without the supplier having the right to change operating instructions; or
2. the customer **designed** the asset, or specific aspects of it, in a way that predetermines how and for what purpose it will be used.

#### Protective Rights

Terms that protect the supplier's interest, such as safety standards, maintenance requirements, or limits on use to protect the asset's value, define the scope of the right but do not by themselves prevent the customer from directing use.

### Application Scenarios

| Scenario | Identified asset | Economic benefits | Direct use | Lease? |
| --- | --- | --- | --- | --- |
| 50 specified vehicles; supplier may substitute only for breakdown; customer chooses routes and drivers | Yes | Yes | Yes | **Yes** |
| 4 server racks in a supplier data center; supplier may relocate racks freely at trivial cost and benefits from doing so | No (substantive substitution) | N/A | N/A | **No** (service) |
| A locked, physically distinct cage in a data center; relocation needs customer consent; customer decides what to run and when | Yes (distinct portion) | Yes | Yes | **Yes** |
| 20% of a pipeline's capacity, not physically distinct | No (capacity portion) | N/A | N/A | **No** |
| One dedicated fibre strand for 10 years | Yes (distinct) | Yes | Typically yes | **Likely yes** |
| Airport retail space; airport may relocate the retailer to other space at its discretion and benefits from doing so | No (substantive substitution) | N/A | N/A | **No** |
| Solar plant output purchased in full under a 20-year agreement; supplier operates the plant; customer was not involved in design | Yes | Yes | No (supplier decides how the plant operates) | **No** |
| The same arrangement, but the customer designed the plant so that operating decisions are predetermined | Yes | Yes | Yes (design) | **Yes** |
| Transportation of goods using any trucks the supplier chooses | No | N/A | N/A | **No** |

### Separating Components and Combining Contracts

#### Lease and Non-Lease Components

Once a contract is determined to contain a lease, the entity identifies the separate lease components. The right to use an underlying asset is a separate lease component if both conditions hold:

- the lessee can benefit from the use of the asset on its own or together with other readily available resources
- the asset is neither highly dependent on nor highly interrelated with the other underlying assets in the contract

**Non-lease components** include goods or services such as maintenance, common area maintenance, and utilities. Activities and costs that do not transfer a good or service to the lessee, such as the lessor's administrative tasks or the reimbursement of lessor costs like insurance and property taxes on the asset, are **not** separate components. They form part of the total consideration.

#### Allocation of Consideration

**Lessee:** allocates consideration to lease and non-lease components on a relative stand-alone price basis, using observable prices where available and otherwise estimates that maximize observable information. A lessee may elect, by class of underlying asset, not to separate and to account for each lease component and associated non-lease components as a single lease component.

$$A_i=P\times\frac{SSP_i}{\sum_j SSP_j}$$

where $A_i$ is the amount allocated to component $i$, $P$ is the total contract consideration, and $SSP_i$ is the stand-alone price of component $i$.

**Lessor:** allocates under the revenue standard (IFRS 15 or ASC 606). Under ASC 842, a lessor may elect a practical expedient not to separate non-lease components from the lease component if specified conditions are met. IFRS 16 has no equivalent lessor expedient.

#### Combining Contracts

ASC 842-10-25-19 requires combining contracts entered into at or near the same time with the same counterparty (or related parties) when specified criteria are met. [Inference] IFRS 16 does not contain an equivalent explicit combination requirement, so entities apply judgment and may consider analogous IFRS guidance. Confirm with the standard text and jurisdictional practice.

### Scope Exclusions

| Item | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Leases to explore for or use minerals, oil, natural gas, and similar non-regenerative resources | Excluded | Excluded |
| Biological assets | Excluded where within IAS 41 and held by a lessee (bearer plants fall under IAS 16 and are in scope) | Excluded, including timber |
| Service concession arrangements | Excluded where within IFRIC 12 | Addressed under ASC 853 |
| Licences of intellectual property granted by a lessor | Excluded where within IFRS 15 | Excluded as intangible assets, with revenue guidance applying |
| Lessee rights under licensing agreements within IAS 38 (films, patents, copyrights, and similar) | Excluded | Excluded as intangible assets |
| Other leases of intangible assets | Lessee **may** apply IFRS 16, but is not required to | Excluded entirely |
| Leases of inventory | Not explicitly excluded | Excluded |
| Leases of assets under construction | Not explicitly excluded | Excluded where the lessee does not control the asset before commencement |

Important notes:

- The exclusion for mineral and similar rights applies to the right to explore for or use the resource, not to leases of equipment used in extraction, which remain in scope.
- The IFRS 16 and ASC 842 guidance on identifying whether arrangements are or contain leases is nearly identical, but scope exceptions differ, as ASC 842 additionally excludes all intangible assets, inventory, and assets under construction. [pwc](https://viewpoint.pwc.com/dt/us/en/pwc/accounting_guides/ifrs_and_us_gaap_sim/ifrs_and_us_gaap_sim_US/Chapter_14Leases_1/14_1_Leases_ASC_842_and_IFRS_16.html)
- Certain arrangements accounted for as leases under IFRS 16 may fall outside the scope of Topic 842, so dual reporters need to identify and track such arrangements. [kpmg](https://advisory.kpmg.us/articles/2018/ifrs-16-asc-842-differences.html)
- A lessee that elects not to apply IFRS 16 to leases of intangible assets reduces scope differences with ASC 842.
- Subleases are in scope: both standards apply to leases of ROU assets in a sublease.
- Under IAS 40, a ROU asset held by a lessee that meets the definition of investment property is within IAS 40, because IFRS 16 amended the scope of IAS 40 accordingly.
- Under ASC 842, land easements are addressed by a transition practical expedient (ASU 2018-01), and new easements must be assessed.

### Recognition Exemptions

These are not scope exclusions. The arrangement is still a lease, but the lessee may elect not to recognize an ROU asset and lease liability.

| Feature | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Short-term lease | Lease term of 12 months or less at commencement; **any** purchase option disqualifies the lease | Lease term of 12 months or less and no purchase option the lessee is reasonably certain to exercise |
| Short-term election level | By class of underlying asset | By class of underlying asset |
| Low-value exemption | Available, lease by lease | **Not available** |
| Low-value threshold | Assessed on the asset's value when new, in absolute terms and independent of materiality; often described as in the order of US$5,000 or less | Not applicable; entities may apply a capitalization threshold policy based on materiality |
| Exclusions from low-value | Assets highly dependent on or interrelated with other assets; assets that are not low-value when new (such as cars); assets the lessee subleases or expects to sublease | Not applicable |
| Change in lease term | A change in lease term means the lease is assessed as a new lease for short-term purposes (B34) | A change in lease term or purchase option expectation requires reassessment [scribd](https://www.scribd.com/document/489621637/sea-audit-IFRS-16-guide-pdf) |

Expense for exempted leases is generally recognized on a straight-line basis over the lease term. Rolling or evergreen arrangements require care, because the enforceable period determines the lease term and thus short-term eligibility.

### Embedded Leases and Common Contract Types

Embedded leases arise in contracts whose main purpose is something else.

| Contract type | Typical identification question |
| --- | --- |
| IT outsourcing and data center services | Are specific servers or physically distinct space identified, and does the customer direct their use? |
| Logistics and transportation | Are specific vehicles, containers, or vessels identified, with limited substitution rights? |
| Power purchase agreements | Does the off-taker take substantially all output and direct operations or design the plant? |
| Telecommunications capacity | Is capacity physically distinct (a fibre strand) or only a portion of a shared network? |
| Manufacturing supply and toll manufacturing | Is dedicated equipment or capacity specified and controlled by the customer? |
| Retail concessions and co-location | Does the supplier have a substantive right to relocate? |
| Cloud and hosting arrangements | Typically no identified physical asset the customer controls; software is intangible and falls outside ASC 842, and under IFRS views differ on applying IFRS 16 to software, so confirm with applicable guidance and policy |
| Joint arrangements | Which party is the customer when assets are used by a joint arrangement (IFRS 11 interaction)? |

### Comparison of IFRS 16 and ASC 842: Identification and Scope

| Dimension | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Underlying asset | Any asset, with listed exclusions | Identified property, plant, or equipment |
| Intangible leases (lessee) | Optional | Excluded |
| Intangible leases (lessor) | In scope, other than IFRS 15 IP licences | Excluded |
| Inventory and assets under construction | No explicit exclusion | Excluded |
| Identification criteria | Identified asset, economic benefits, right to direct use | Same in substance |
| Reassessment | On change in terms and conditions | On change in terms and conditions |
| Low-value exemption | Yes | No |
| Short-term exemption and purchase options | Any purchase option disqualifies | Disqualified only if exercise is reasonably certain |
| Lessee expedient not to separate components | By class of underlying asset | By class of underlying asset |
| Lessor expedient not to separate non-lease components | No | Yes, if conditions met |
| Combination of contracts | No explicit requirement identified | Explicit requirement (ASC 842-10-25-19) |
| Common control leases | No specific relief | Practical expedient for non-public business entities (ASU 2023-01) |

### Worked Examples

#### Example 1: Component Allocation

**Example**

A lessee enters a 5-year contract for equipment and maintenance with fixed consideration of 1,000,000 CU. Observable stand-alone prices are 900,000 CU for the lease and 300,000 CU for maintenance.

**Output**

| Component | Stand-alone price | Allocation |
| --- | --- | --- |
| Lease | 900,000 | 1,000,000 × 900 / 1,200 = **750,000** |
| Maintenance | 300,000 | 1,000,000 × 300 / 1,200 = **250,000** |

If the lessee elects the practical expedient for this asset class, the full 1,000,000 CU is treated as a single lease component, increasing the lease liability. The election therefore trades administrative simplicity for a larger on-balance sheet amount.

#### Example 2: Consequences of the Identification Decision

**Example**

A contract requires 100,000 CU payable annually in arrears for 10 years. The discount rate is 6%.

$$LL_0=\sum_{t=1}^{n}\frac{P_t}{(1+r)^t}=100{,}000\times\frac{1-1.06^{-10}}{0.06}\approx 736{,}009$$

**Output**

- If the contract **is a lease** (and no exemption applies), the lessee recognizes a lease liability of about 736,009 CU and a corresponding ROU asset, adjusted for items such as initial direct costs and prepayments.
- If the contract **is not a lease**, no liability is recognized, and payments are expensed as services are received.

This difference drives leverage ratios and covenant measures, which is why the identification judgment attracts scrutiny.

#### Example 3: Low-Value Assets

**Example**

A company leases 500 laptops, each worth about US$1,000 when new.

- **IFRS 16:** the lessee may elect the low-value exemption lease by lease, even though the aggregate is significant, provided each underlying asset is low-value and not highly interrelated with other assets.
- **ASC 842:** no low-value exemption exists. The company capitalizes the leases unless they fall below a materiality-based capitalization policy or qualify as short-term.

#### Example 4: Purchase Option and Short-Term Status

**Example**

A 12-month equipment lease includes an option to purchase the equipment at the end of the term.

- **IFRS 16:** not a short-term lease, because any purchase option disqualifies it.
- **ASC 842:** a short-term lease only if the lessee is not reasonably certain to exercise the purchase option.

#### Example 5: Intangible Asset Scope

**Example**

A lessee obtains the right to use specialized software for 5 years.

- **IFRS 16:** the lessee may apply IFRS 16 or account for the arrangement under IAS 38, unless the licence is within IAS 38 for items such as patents or copyrights.
- **ASC 842:** outside scope. ASC 350-40 and related guidance apply.

A dual reporter must track the IFRS election to explain the difference.

### Forensic Accounting Perspective

Because identification determines whether liabilities are recognized and because it relies on judgment, it is a natural vehicle for structuring and misreporting.

#### Common Risks and Schemes

| Risk | Description |
| --- | --- |
| Sham substitution rights | Inserting substitution clauses that are never exercised, or that carry no real economic benefit, to defeat the identified-asset test |
| Service-contract labeling | Characterizing equipment or space arrangements as services to avoid recognition |
| Rolling short-term contracts | Repeated 11- or 12-month contracts that are in substance longer enforceable arrangements |
| Overuse of the low-value election | Applying the election to assets that are interrelated or not low-value when new |
| Manipulated stand-alone prices | Over-allocating consideration to non-lease components to reduce the lease liability |
| Contract splitting | Splitting one economic arrangement into multiple contracts to evade criteria or thresholds |
| Unrecorded embedded leases | Failing to identify leases embedded in outsourcing, logistics, and supply contracts |
| Related-party leases | Off-market leases or common control arrangements structured to shift costs or assets |
| Covenant management | Structuring to keep reported debt below covenant limits |

#### Detection Procedures

- **Completeness testing:** analyze accounts payable and general ledger data for recurring payments to the same vendors for space, equipment, vehicles, capacity, or subscriptions. Compare against the lease register.
- **Contract inspection:** read substitution clauses, and request evidence of actual substitutions over the period. Verify serial numbers, asset tags, dedicated locations, and customer-specific design.
- **Operational evidence:** interview operations staff about who decides how, when, and where the asset is used.
- **Renewal analysis:** identify repeated short-duration contracts with the same counterparty, and test whether renewal is economically compelled.
- **Exemption analysis:** review low-value populations for item values, interrelationships, and subleases.
- **Price support:** challenge stand-alone price estimates used to allocate consideration, and compare to market quotes.
- **Related-party review:** compare terms with arm's-length benchmarks and approval records.

An illustrative screening metric is the short-term lease cost share:

$$STR_t=\frac{\text{Short-term lease expense}_t}{\text{Total lease cost}_t}$$

A rising or unusually high ratio relative to peers or history warrants contract-level testing. The investigator chooses the screening threshold, and no standard sets one.

### Recent and Emerging Developments

- EFRAG's response to the IASB's Request for Information on the post-implementation review of IFRS 16, which the IASB issued on 17 June 2025, notes that identifying lease transactions is consistently cited as one of the main application issues for preparers. [efrag](https://www.efrag.org/system/files/sites/webpublishing/Project%20Documents/2312211547057359/EFRAG%20Comment%20letter%20-%20Post-implementation%20Review%20IFRS%2016%20Leases.pdf)
- The IASB met on 23 June 2026 to discuss stakeholder feedback on the post-implementation review of IFRS 16, including adding a narrow-scope project on how a lessee applies IFRS 16 and IFRS 9 to a rent concession, to be undertaken together with a research project on cost-reduction measures that the IASB tentatively decided in March 2026 to pursue. In March 2026 the IASB also focused on the cost and operational complexity of applying IFRS 16, noting that lease accounting remains a significant burden for preparers. [ifrs](https://www.ifrs.org/news-and-events/updates/iasb/2026/iasb-update-june-2026/)[deloitte](https://www.deloitte.com/lu/en/services/tax/perspectives/IFRS-quarterly-update-q1-2026.html)
- In September 2022 the IASB issued narrow-scope amendments to IFRS 16 on the lease liability in a sale and leaseback. [bdo](https://www.global-tst2.bdo.global/en-gb/news/ifrs-news/iasb-issues-narrow-scope-amendments-to-ifrs-16-%E2%80%93-lease-liability-in-a-sale-and-leaseback)
- The most recent formal update to ASC 842 identified in the sources reviewed is ASU 2023-01, issued in January 2023, which addressed leases under common control. [crunchafi](https://www.crunchafi.com/leasepedia)
- In the United Kingdom, amendments to FRS 102 Section 20 provide an on-balance sheet lessee model based on IFRS 16 principles, with a revised approach to identifying a lease, effective from 1 January 2026. [swgroup](https://www.swgroup.com/media/jzpbpwnt/re16_frs102-leases.pdf)

[Inference] Based on the sources reviewed, neither board is currently proposing to change the definition of a lease or the identified-asset criteria. The post-implementation review work appears focused on cost, complexity, and specific application areas. Verify the current status before relying on this.

### Common Pitfalls

- Treating a capacity portion that is not physically distinct as an identified asset.
- Accepting a supplier substitution right as substantive without testing practical ability and economic benefit.
- Applying a numeric threshold to "substantially all economic benefits".
- Concluding that the customer lacks the right to direct use because the supplier operates the asset, without considering whether the customer designed it.
- Treating protective rights as removing the customer's right to direct use.
- Reassessing whether a contract is a lease because circumstances changed rather than because terms changed.
- Applying the low-value exemption by reference to materiality or to the aggregate portfolio value.
- Assuming a 12-month lease with a purchase option is short-term under IFRS 16.
- Ignoring that IFRS 16 scope is broader than ASC 842 for dual reporters.
- Forgetting that lessors also apply the identification test and separate non-lease components.

### Practice Problems

**Problem 1.** A manufacturer contracts for the exclusive use of a specific production line at a supplier's plant for 5 years. The supplier may substitute the line only when it fails and cannot be repaired. The manufacturer decides what to produce, in what quantity, and when. Is this a lease?

**Solution.** Yes. The line is identified, and the limited substitution right is not substantive. The manufacturer obtains substantially all of the economic benefits and directs how and for what purpose the line is used. The contract contains a lease. Any services the supplier provides in addition, such as maintenance, are non-lease components to be separated unless the lessee elects the practical expedient.

**Problem 2.** A contract has total fixed consideration of 660,000 CU. The stand-alone price of the lease component is 500,000 CU and of the non-lease component is 100,000 CU. Allocate the consideration, and state the effect of the practical expedient.

**Solution.** Lease: 660,000 × 500 / 600 = 550,000 CU. Non-lease: 660,000 × 100 / 600 = 110,000 CU. If the lessee elects the expedient for the asset class, the whole 660,000 CU is treated as the lease component.

**Problem 3.** A company enters a 12-month lease of vehicles that includes a purchase option at the end of the term. Is the short-term exemption available?

**Solution.** Under IFRS 16, no, because any purchase option disqualifies the lease from being short-term. Under ASC 842, the exemption is available only if the lessee is not reasonably certain to exercise the option.

### Conclusion

Lease identification is a control-based test applied at inception: an identified asset, the right to substantially all economic benefits, and the right to direct use. IFRS 16 and ASC 842 are nearly identical on this test but differ in scope, because IFRS 16 reaches beyond property, plant, and equipment and offers a low-value exemption, while ASC 842 excludes intangibles, inventory, and assets under construction. Separating components, combining contracts, and applying recognition exemptions then determine what appears on the balance sheet. Because these judgments carry significant financial statement consequences, they warrant careful documentation and, in forensic work, targeted testing for completeness and manipulation.

**Related Topics**

- Lease term, options, and enforceable period assessment
- Lessee initial and subsequent measurement (ROU asset and lease liability)
- Incremental borrowing rate and discount rate determination
- Variable lease payments and in-substance fixed payments
- Lessor classification: operating, finance, sales-type, and direct financing leases
- Lease modifications and reassessment
- Sale and leaseback transactions
- Subleases and intermediate lessors
- Embedded derivatives and lease interactions with other standards
- Dual reporting: IFRS 16 to ASC 842 reconciliation
- Forensic analytics for lease completeness and lease-related earnings management
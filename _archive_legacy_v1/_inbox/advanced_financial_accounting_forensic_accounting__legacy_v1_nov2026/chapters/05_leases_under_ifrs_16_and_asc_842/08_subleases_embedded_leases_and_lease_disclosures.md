## Subleases, Embedded Leases, and Lease Disclosures


### Scope and Framework

This topic combines three related areas of lease accounting under IFRS 16 *Leases* and ASC 842 *Leases*:

1. **Embedded leases.** Identifying a lease inside a contract that is not labelled a lease (outsourcing, supply, transport, energy, hosting), and separating lease from non-lease components.
2. **Subleases.** The accounting of an *intermediate lessor* that re-leases an asset it leases from a head lessor, while the head lease stays in effect.
3. **Lease disclosures.** What lessees and lessors must present and disclose, including the sublease-specific items.

| Area | Core question | IFRS 16 | ASC 842 |
| --- | --- | --- | --- |
| Embedded leases | Does the contract contain a lease, and must the lease component be separated? | 9–17, B9–B33, B2 | 842-10-15, 842-10-25-19 |
| Subleases | How does the intermediate lessor classify and account for the sublease and the head lease? | Appendix A, 53(f), 68, B58 | Glossary, 842-10-25, 842-20, 842-30 |
| Disclosures | What must be presented and disclosed? | 47–60 (lessee), 89–97 (lessor) | 842-20-45 and 50, 842-30-50, 842-10-50 |

#### Foundational Concepts (Refresher)

| Term | Meaning |
| --- | --- |
| **Right-of-use (ROU) asset** | The lessee's asset representing its right to use the underlying asset over the lease term, initially measured at the lease liability plus prepayments and initial direct costs, less incentives |
| **Lease liability** | The present value of unpaid lease payments, discounted at the rate implicit in the lease or, if not readily determinable, the lessee's incremental borrowing rate (IBR) |
| **Incremental borrowing rate (IBR)** | The rate a lessee would pay to borrow, over a similar term and with similar security, the funds needed to obtain an asset of similar value to the ROU asset |
| **Relative stand-alone price** | The price a lessor or similar supplier would charge separately for a component. It is used to allocate contract consideration |
| **Net investment in the lease** | A lessor's receivable under a finance-type lease: the present value of lease payments and unguaranteed residual value, discounted at the rate implicit in the lease |
| **Intermediate lessor** | An entity that is the lessee under a head lease and the lessor under a sublease of the same asset |
| **Lessee model difference** | IFRS 16 uses a single lessee model (depreciation plus interest). ASC 842 splits lessee leases into finance leases (depreciation plus interest) and operating leases (single straight-line lease cost) |

**Key Points**

- A contract contains a lease only if the customer controls the use of an **identified asset** for a period of time. This requires the right to obtain substantially all economic benefits and the right to direct the asset's use.
- A **substantive substitution right** held by the supplier means there is no identified asset and therefore no lease.
- Where a lease exists, the lessee separates lease and non-lease components using **relative stand-alone prices**, unless it elects the practical expedient not to separate.
- The head lease and the sublease are **two separate contracts**. The head lease accounting continues unchanged.
- **IFRS 16 classifies a sublease by reference to the ROU asset** (B58). **ASC 842 classifies it by reference to the underlying asset.** This produces more finance subleases under IFRS than finance-type subleases under ASC 842.
- Disclosures are objective-based. Entities must supply enough qualitative and quantitative information for users to assess the effect of leases on financial position, performance and cash flows.
- Paragraph references reflect IFRS Accounting Standards and US GAAP as understood at the time of writing. Verify them against the version effective for the reporting period and any local endorsement. Application to specific contracts depends on facts, contract terms and jurisdiction.

---

### Part 1: Embedded Leases

#### Definition and the Control Model

A contract is, or contains, a lease if it conveys **the right to control the use of an identified asset for a period of time in exchange for consideration** (IFRS 16.9; ASC 842-10-15-3). ASC 842 wording refers to identified property, plant or equipment, and the identification guidance is largely converged between the two frameworks.

Control exists when, throughout the period of use, the customer has **both**:

1. the right to obtain **substantially all of the economic benefits** from use of the identified asset; and
2. the right to **direct the use** of the identified asset.

```mermaid
flowchart TD
    A["Contract assessed at inception"] --> B{"Asset explicitly or implicitly identified?"}
    B -- "No" --> X["No lease: service or supply contract"]
    B -- "Yes" --> C{"Supplier has substantive substitution right?"}
    C -- "Yes" --> X
    C -- "No" --> D{"Capacity portion physically distinct, or substantially all capacity?"}
    D -- "No" --> X
    D -- "Yes" --> E{"Customer obtains substantially all economic benefits from use?"}
    E -- "No" --> X
    E -- "Yes" --> F{"Customer directs how and for what purpose the asset is used?"}
    F -- "Yes" --> G["Contract contains a lease"]
    F -- "No" --> H{"Decisions predetermined AND customer operates the asset or designed it?"}
    H -- "Yes" --> G
    H -- "No" --> X
    G --> I{"Non-lease components present?"}
    I -- "Yes" --> J["Allocate by relative stand-alone price, or use practical expedient"]
    I -- "No" --> K["Account for the whole contract as a lease"]
```

#### Step 1: Identified Asset (IFRS 16.B13–B20)

**Explicit or implicit specification.** An asset is identified if it is specified in the contract (serial number, named vessel, specific floor) or implicitly specified when it is made available for the customer's use, for example because only that asset can meet the contract.

**Substantive substitution rights (B14–B19).** A supplier's substitution right is substantive only if **both** conditions hold:

- the supplier has the **practical ability** to substitute alternative assets throughout the period of use; and
- the supplier would **benefit economically** from exercising the right (the benefits exceed the cost of substitution).

| Evidence | Points towards substantive right (no lease) | Points away (identified asset, lease likely) |
| --- | --- | --- |
| Supplier's practical ability | Supplier holds readily available substitute assets, or can source them within a reasonable period | Substitute assets are scarce, customised or located elsewhere, or the customer must approve them |
| Economic benefit to supplier | Substitution is cheap relative to benefits, such as capacity optimisation across customers | Substitution costs exceed benefits |
| Timing | Right exercisable at any time during the period of use | Right exercisable only on or after a particular date or event |
| Purpose | Right exists for commercial reasons | Right exists only for repair, maintenance or technical upgrade (B18), which does not preclude an identified asset |
| Uncertainty | The customer can readily determine that the right is substantive | The customer cannot readily determine this, so the customer presumes the right is **not** substantive |

**Capacity portions (B20).** A capacity portion of an asset is an identified asset only if it is **physically distinct** (a floor of a building, specific dark-fibre strands) or represents **substantially all** of the asset's capacity. A share of the capacity of a lit fibre-optic cable is not physically distinct and is not an identified asset, unless it is substantially all of the capacity.

#### Step 2: Substantially All Economic Benefits (B21–B23)

Economic benefits include the asset's primary output, by-products, and other economic benefits from using the asset that could be realised from a commercial transaction with a third party (for example, renewable energy credits). Only benefits arising from use **within the defined scope of the customer's rights** are considered. A contract that limits the asset to use in a certain territory, for instance, measures benefits within that scope. If the customer must pay the supplier a share of cash flows derived from use, that payment is treated as consideration and does not by itself defeat control of the benefits.

#### Step 3: Right to Direct the Use (B24–B30)

The customer has the right to direct use if **either**:

- (a) it directs **how and for what purpose** the asset is used throughout the period of use; or
- (b) the relevant decisions are **predetermined** and either (i) the customer has the right to operate the asset, or direct others to operate it, without the supplier being able to change operating instructions, or (ii) the customer **designed** the asset, or specific aspects of it, in a way that predetermines how and for what purpose it is used.

| Decision right | Counts as a "how and for what purpose" right? |
| --- | --- |
| Changing the type of output (for example, which goods a truck carries) | Yes |
| Changing when the output is produced | Yes |
| Changing where the output is produced or delivered | Yes |
| Changing the quantity of output | Yes |
| Maintenance and operating decisions | Not by themselves. These are generally not "how and for what purpose" rights |
| Protective rights (limits on use to protect the supplier's interest, safety, or compliance with law) | No. These define scope of use but do not remove the customer's control |

If neither the customer nor the supplier holds the relevant decision rights because they are fully predetermined, the customer controls only if (b)(i) or (b)(ii) applies.

#### Scope Boundaries and Exemptions

| Item | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Intangible assets | A lessee may, but is not required to, apply IFRS 16 to leases of intangible assets (other than certain licensing rights excluded by IFRS 16.3) | Excluded from ASC 842 |
| Exploration and evaluation, minerals, oil and gas, biological assets | Excluded | Excluded (also inventory and assets under construction) |
| Short-term leases (12 months or less, no reasonably certain purchase option) | Lessee exemption, by class of underlying asset | Lessee election, by class of underlying asset |
| Low-value assets | Lessee exemption, assessed on the asset's value when new (absolute basis; B3–B8) | None |

A head lease does not qualify as a **low-value** lease if the lessee subleases, or expects to sublease, the asset (see the low-value guidance in IFRS 16.B3–B8). This matters in a sublease scenario.

#### Typical Arrangements That May Contain Embedded Leases

The conclusions below are indicative only. Each depends on contract terms, substitution rights and decision rights.

| Arrangement | Lease more likely when | Service more likely when |
| --- | --- | --- |
| Outsourced hosting | Customer rents named servers in a dedicated cage and decides what runs on them | Multi-tenant cloud or software as a service, where the supplier allocates capacity from a shared pool |
| Dedicated transport (trucks, vessels) | Named vehicles, customer chooses cargo, routes and timing | Supplier chooses vehicles, routes and cargo, with the customer only specifying delivery volumes |
| Contract manufacturing | Customer designed the production line and takes all of its output | Supplier decides how the line is run across multiple customers |
| Power purchase from a specific plant | Offtaker takes substantially all output and designed the plant, or directs how it is operated | Supply from a grid or pooled portfolio with no identified plant |
| Retail concession or shop-in-shop | Specific, fixed space with no landlord relocation right | Landlord can relocate the operator at will and benefits from doing so, so the substitution right is substantive |
| Medical or laboratory equipment placement | Analyser identified, supplier has no practical ability to swap it, hospital controls use | Supplier can swap equipment freely and benefits from doing so |
| Telecom capacity | Specific dark-fibre strands | Capacity on lit fibre that is not physically distinct |
| Crewed aircraft or vessel charter | Specific named aircraft, customer decides routes and schedule | Operator decides schedule and aircraft allocation |

**Variable payments.** A lease can exist even when all payments depend on usage. If the payments are entirely variable and not based on an index or rate, they are excluded from the lease liability. The ROU asset and liability may then be nil, yet the variable payments are disclosed.

#### Separating Lease and Non-Lease Components

**Lessee (IFRS 16.12–17, B32–B33; ASC 842-10-15-28 to 15-37).**

1. Identify **separate lease components**. The right to use an asset is a separate component if the lessee can benefit from it on its own or with readily available resources, and it is not highly dependent on or highly interrelated with other assets in the contract.
2. Identify **non-lease components** (services, maintenance, operators, consumables).
3. Exclude **non-component activities and costs** that transfer no good or service to the lessee, such as administrative set-up. Payments for these are part of total consideration allocated across components.
4. Allocate the consideration using relative stand-alone prices.

$$A_{\text{lease}} = P \times \frac{S_{\text{lease}}}{S_{\text{lease}} + \sum S_{\text{non-lease}}}$$

In this formula, $P$ is the total contract consideration and $S$ denotes stand-alone prices. If no observable price exists, the lessee estimates it, maximising observable inputs.

**Practical expedient.** A lessee may elect, **by class of underlying asset**, not to separate non-lease components, and instead account for each lease component and its associated non-lease components as a single lease component (IFRS 16.15; ASC 842-10-15-37). This simplifies accounting but increases the recognised liability. The expedient does not apply to embedded derivatives.

**Lessor.**

- IFRS 16.17 requires the lessor to allocate consideration under IFRS 15.
- ASC 842-10-15-38 requires allocation under ASC 606. ASC 842 also offers a **lessor practical expedient** (842-10-15-42A) to combine lease and non-lease components when the timing and pattern of transfer are the same and the lease component would be classified as operating if accounted for separately. If the non-lease component is predominant, the combined component is accounted for under ASC 606. Otherwise it is accounted for under ASC 842. IFRS 16 has no equivalent lessor expedient.

#### Combining Contracts and Reassessment

- **Combination (IFRS 16.B2; ASC 842-10-25-19).** Contracts with the same counterparty (or related parties) entered at or near the same time are accounted for as a single contract if they are negotiated as a package with an overall commercial objective, if the consideration in one depends on the price or performance of another, or if the rights of use conveyed constitute a single lease component.
- **Reassessment (IFRS 16.11; ASC 842-10-15-6).** An entity reassesses whether a contract is or contains a lease only if its terms and conditions change.

#### Worked Example 1: Embedded Lease in a Logistics Contract

**Example**

A customer signs a 5-year contract with a logistics provider. The provider supplies 10 trucks specified by serial number, 10 drivers who follow the customer's instructions, and maintenance. The provider can substitute a truck only for repairs. The customer decides which goods are carried, the routes and the timing, and uses the trucks exclusively. The fixed payment is CU 600,000 per year in arrears. The customer's IBR is 6%. Stand-alone prices per year are: trucks CU 360,000, driver services CU 240,000, and maintenance CU 100,000.

Conclusions on the lease test:

- **Identified asset:** yes. The trucks are specified, and a repair-only substitution right (B18) is not substantive.
- **Economic benefits:** yes, the customer has exclusive use.
- **Right to direct use:** yes, the customer decides the cargo, routes and timing.
- The contract contains a lease of the trucks, plus non-lease services.

**Output**

Allocation using relative stand-alone prices:

| Component | Stand-alone price (CU) | Share | Allocated consideration (CU) |
| --- | --- | --- | --- |
| Lease (trucks) | 360,000 | 51.43% | 308,571 |
| Driver services | 240,000 | 34.29% | 205,714 |
| Maintenance | 100,000 | 14.29% | 85,715 |
| **Total** | **700,000** | **100%** | **600,000** (rounded) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240" width="100%" role="img" aria-label="Allocation of contract consideration to lease and non-lease components (svg_diagram)">
<title>Allocation of Annual Consideration CU 600,000 (svg_diagram)</title>
<rect x="0" y="0" width="700" height="240" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Allocation of Annual Consideration CU 600,000 (svg_diagram)</text>
<rect x="50" y="60" width="309" height="60" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="359" y="60" width="206" height="60" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<rect x="565" y="60" width="86" height="60" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="204" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Lease: trucks</text>
<text x="204" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">CU 308,571 (51.4%)</text>
<text x="462" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Drivers</text>
<text x="462" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">CU 205,714</text>
<text x="608" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#e65100">Maint.</text>
<text x="608" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#111111">CU 85,715</text>
<line x1="50" y1="140" x2="359" y2="140" stroke="#37474f" stroke-width="1.5" />
<text x="204" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Capitalised: ROU asset and lease liability</text>
<line x1="359" y1="140" x2="651" y2="140" stroke="#37474f" stroke-width="1.5" />
<text x="505" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Expensed as services are received (CU 291,429)</text>
<rect x="50" y="185" width="601" height="36" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="350" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Practical expedient (no separation) would capitalise the full CU 600,000 per year</text>
</svg>

Initial lease liability (5 annual payments of CU 308,571 at 6%, annuity factor 4.212364):

$$L_0 = 308{,}571 \times 4.212364 \approx \text{CU } 1{,}299{,}813$$

| Date | Entry | Debit (CU) | Credit (CU) |
| --- | --- | --- | --- |
| Commencement | ROU asset | 1,299,813 |  |
|  | Lease liability |  | 1,299,813 |

Lease liability schedule:

| Year | Opening (CU) | Interest at 6% (CU) | Payment (CU) | Closing (CU) |
| --- | --- | --- | --- | --- |
| 1 | 1,299,813 | 77,989 | (308,571) | 1,069,231 |
| 2 | 1,069,231 | 64,154 | (308,571) | 824,814 |
| 3 | 824,814 | 49,489 | (308,571) | 565,732 |
| 4 | 565,732 | 33,944 | (308,571) | 291,105 |
| 5 | 291,105 | 17,466 | (308,571) | 0 |

Year 1 entries (straight-line depreciation $1{,}299{,}813 / 5 = \text{CU } 259{,}963$):

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Interest expense | 77,989 |  |
| Lease liability | 230,582 |  |
| Cash (lease payment) |  | 308,571 |
| Depreciation expense: ROU asset | 259,963 |  |
| Accumulated depreciation |  | 259,963 |
| Service expense (drivers and maintenance) | 291,429 |  |
| Cash |  | 291,429 |

Year 1 total expense is $259{,}963 + 77{,}989 + 291{,}429 = \text{CU } 629{,}381$, against cash of CU 600,000. This front-loading is the normal pattern under the IFRS 16 single lessee model.

**Effect of the practical expedient.** If the lessee elects not to separate, the entire payment is treated as lease payments:

$$L_0 = 600{,}000 \times 4.212364 \approx \text{CU } 2{,}527{,}418$$

This is about 94% larger than the separated liability (CU 1,299,813). The expedient trades simplicity for balance sheet gross-up and for reduced use of stand-alone price evidence.

#### Worked Example 2: Testing a Substitution Right

**Example**

A supplier contract for storage includes the clause "the supplier may relocate the customer's goods to any other storage unit in its warehouse at any time." The warehouse has ample vacant units, and relocation costs the supplier little. Because the supplier can relocate in order to optimise its own use of the warehouse, it benefits economically.

**Output**

| Test | Assessment |
| --- | --- |
| Practical ability to substitute throughout the period | Yes, vacant units are available |
| Economic benefit to the supplier | Yes, warehouse optimisation |
| Conclusion | Substantive substitution right. No identified asset, so the contract is a service, not a lease |

If instead relocation required the customer's consent, or only occurred when the supplier exercised a right after a specified date, the right would not be substantive. In that case the specific units would be identified assets.

---

### Part 2: Subleases

#### Definition and Structure

A **sublease** is a transaction in which an underlying asset is re-leased by a lessee (the **intermediate lessor**) to a third party (the **sublessee**), while the original lease between the head lessor and the original lessee (the **head lease**) **remains in effect** (IFRS 16 Appendix A; ASC 842 Glossary).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" role="img" aria-label="Sublease structure showing head lessor, intermediate lessor and sublessee (svg_diagram)">
<title>Sublease Structure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Sublease Structure (svg_diagram)</text>
<rect x="20" y="60" width="190" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="115" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Head lessor</text>
<text x="115" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Owns the underlying asset</text>
<rect x="285" y="60" width="190" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="380" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#e65100">Intermediate lessor</text>
<text x="380" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Lessee under head lease</text>
<text x="380" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Lessor under sublease</text>
<rect x="550" y="60" width="190" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="645" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Sublessee</text>
<text x="645" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Ordinary lessee</text>
<line x1="210" y1="95" x2="283" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSub)" />
<line x1="283" y1="125" x2="212" y2="125" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSub)" />
<line x1="475" y1="95" x2="548" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSub)" />
<line x1="548" y1="125" x2="477" y2="125" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSub)" />
<text x="247" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Head lease (stays in effect)</text>
<text x="512" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sublease</text>
<rect x="20" y="195" width="720" height="85" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="380" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#4a148c">Two separate contracts, accounted for separately</text>
<text x="380" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Head lease: ROU asset and lease liability continue (unless modified or terminated)</text>
<text x="380" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" fill="#111111">Sublease: finance or operating lease, classified by the intermediate lessor</text>
</svg>

**Sublease versus other arrangements.**

| Arrangement | Is it a sublease? |
| --- | --- |
| Intermediate lessor re-leases the asset and remains bound by the head lease | Yes |
| Original lessee is legally released by the head lessor and a new party steps in (novation or assignment) | No. This is a lease termination or modification for the original lessee and a new lease for the new party |
| Back-to-back arrangement in which the head lessor lets the end user contract directly, with no head lease remaining | No |
| Related-party "sublease" within a group | Yes at entity level if the head lease remains in effect. [Inference] Consolidated accounting then eliminates intra-group balances |

#### Sublessee Accounting

The sublessee applies ordinary lessee accounting to the sublease. It uses its **own** IBR, applies the short-term and (under IFRS) low-value exemptions on their merits, and ignores the head lease, to which it is not a party.

#### Intermediate Lessor: Two Contracts

1. **Head lease.** The intermediate lessor continues to account for the head lease as lessee, with an ROU asset and lease liability. The sublease does not change the head lease liability unless the head lease itself is modified or reassessed.
2. **Sublease.** The intermediate lessor classifies and accounts for it as a lessor.

#### Classification of the Sublease

| Dimension | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Reference asset for classification | The **ROU asset** arising from the head lease (B58(b)) | The **underlying asset** |
| Override for short-term head leases | If the head lease is a short-term lease accounted for under IFRS 16.6, the sublease is an **operating lease** (B58(a)) | No equivalent override [Inference] |
| Classification test | Whether the sublease transfers substantially all risks and rewards incidental to ownership of the ROU asset (IFRS 16.62–66) | Five criteria on the underlying asset: transfer of ownership, purchase option reasonably certain to be exercised, lease term for a major part of the remaining economic life, present value of lease payments equal to or exceeding substantially all of the fair value, or no alternative use (842-10-25-2, 25-3) |
| Thresholds | No bright lines. [Inference] Practitioners sometimes borrow 75% and 90% references | 842-10-55-2 gives 75% and 90% as examples of reasonable thresholds, not bright lines |
| Typical result for a sublease of the entire remaining head lease term | **Finance sublease** | Usually **operating** if the underlying asset has a long remaining economic life (for example, buildings) |

```mermaid
flowchart TD
    A["Intermediate lessor enters a sublease"] --> B{"Reporting framework"}
    B -- "IFRS 16" --> C{"Head lease a short-term lease under IFRS 16.6?"}
    C -- "Yes" --> OP["Operating sublease"]
    C -- "No" --> D{"Sublease transfers substantially all risks and rewards of the ROU asset?"}
    D -- "Yes" --> FIN["Finance sublease: derecognise ROU asset portion, recognise net investment, keep head lease liability"]
    D -- "No" --> OP2["Operating sublease: keep ROU asset, recognise sublease income straight-line"]
    B -- "ASC 842" --> E{"Any classification criterion met, tested on the UNDERLYING asset?"}
    E -- "Yes" --> F["Sales-type or direct financing sublease: derecognise ROU asset portion, recognise net investment"]
    E -- "No" --> G["Operating sublease: keep head lease accounting, recognise straight-line sublease income"]
```

#### Accounting for a Finance Sublease (IFRS 16)

When the sublease is a finance sublease, the intermediate lessor:

- **derecognises** the ROU asset (or the portion) relating to the head lease that it transfers to the sublessee;
- recognises a **net investment in the sublease**;
- recognises any difference between the derecognised ROU asset and the net investment in **profit or loss**; and
- **retains the head lease liability**, which continues to unwind at the head lease discount rate.

The net investment is discounted at the rate implicit in the sublease. If that rate cannot be readily determined, the intermediate lessor may use the **discount rate used for the head lease**, adjusted for any initial direct costs of the sublease (IFRS 16.68). Subsequently, finance income is recognised on the net investment, and the net investment is subject to the IFRS 9 derecognition and expected credit loss requirements (IFRS 16.77).

Under ASC 842, a sublease classified as sales-type or direct financing is accounted for under the lessor requirements of 842-30, with the ROU asset treated as the asset transferred. For sales-type subleases the difference between net investment and the ROU asset carrying amount is selling profit or loss at commencement. For direct financing subleases the profit is deferred [Inference: confirm the mechanics for the specific facts]. The net investment is subject to ASC 326 credit loss requirements.

#### Worked Example 3: Finance Sublease Under IFRS 16

**Example**

An entity leases an office floor for 10 years, paying CU 100,000 at the end of each year, at an IBR of 5%. It depreciates the ROU asset straight-line. At the end of Year 4, it subleases the whole floor to a third party for the **remaining 6 years** at CU 110,000 per year in arrears. The head lessor remains the lessor of the head lease. The rate implicit in the sublease cannot be readily determined, so the entity uses the head lease rate of 5%. There are no initial direct costs.

Head lease position at the end of Year 4:

$$L_0 = 100{,}000 \times 7.721735 \approx \text{CU } 772{,}174$$

| Item | Amount (CU) |
| --- | --- |
| Initial ROU asset and lease liability | 772,174 |
| Annual depreciation ($772{,}174 / 10$) | 77,217 |
| ROU asset carrying amount after 4 years ($772{,}174 - 4 \times 77{,}217$) | 463,306 |
| Head lease liability after 4 payments (per schedule) | 507,570 |

Sublease classification: the sublease covers the whole remaining term of the head lease, so it transfers substantially all risks and rewards of the ROU asset. It is a **finance sublease** under IFRS 16.B58(b).

**Output**

Net investment in the sublease:

$$\text{NI}_0 = 110{,}000 \times 5.075692 \approx \text{CU } 558{,}326$$

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Net investment in sublease | 558,326 |  |
| ROU asset (derecognised) |  | 463,306 |
| Profit or loss (gain on sublease) |  | 95,020 |

The lease liability of CU 507,570 stays on the statement of financial position and unwinds under the head lease.

Net investment schedule:

| Sublease year | Opening (CU) | Finance income at 5% (CU) | Receipt (CU) | Closing (CU) |
| --- | --- | --- | --- | --- |
| 1 | 558,326 | 27,916 | (110,000) | 476,242 |
| 2 | 476,242 | 23,812 | (110,000) | 390,054 |
| 3 | 390,054 | 19,503 | (110,000) | 299,557 |
| 4 | 299,557 | 14,978 | (110,000) | 204,535 |
| 5 | 204,535 | 10,227 | (110,000) | 104,762 |
| 6 | 104,762 | 5,238 | (110,000) | 0 |

Total finance income is CU 101,674, which equals receipts of CU 660,000 less the net investment of CU 558,326.

Head lease liability unwinding in sublease Year 1 (Year 5 of the head lease): interest is $507{,}570 \times 5\% = \text{CU } 25{,}379$, and the closing liability is $507{,}570 + 25{,}379 - 100{,}000 = \text{CU } 432{,}949$. Total head lease interest across the remaining six years is CU 92,430.

**Profit pattern.** Comparison of first-year profit effects (sublease Year 1) under three treatments of the same facts:

| Treatment | Components | Profit effect in sublease Year 1 (CU) |
| --- | --- | --- |
| IFRS 16 finance sublease (actual) | Gain 95,020 + finance income 27,916 − head lease interest 25,379 | 97,557 |
| Hypothetical IFRS 16 operating sublease | Sublease income 110,000 − depreciation 77,217 − head lease interest 25,379 | 7,404 |
| ASC 842 operating sublease | Sublease income 110,000 − head lease cost 100,000 | 10,000 |

Over the remaining six years, total profit is CU 104,264 under the IFRS finance sublease ($95{,}020 + 101{,}674 - 92{,}430$). Under the ASC 842 operating sublease it is CU 60,000 ($660{,}000 - 600{,}000$). The CU 44,264 difference mirrors the extra expense that IFRS 16 front-loaded in the first four years of the head lease: depreciation of CU 308,868 plus interest of CU 135,396 is CU 444,264, against CU 400,000 on a straight-line basis. Over the full 10-year head lease, head lease expense is CU 1,000,000 under both frameworks.

#### Worked Example 4: Operating Sublease Under IFRS 16 (Partial Term)

**Example**

Using the same head lease as Worked Example 3, the entity instead subleases the floor at the end of Year 4 for **3 years only** (Years 5–7) at CU 100,000 per year in arrears. Initial direct costs of CU 9,000 (broker fees) are incurred.

Classification reference: the sublease term is half of the remaining head lease term. The present value of the sublease receipts at 5% is $100{,}000 \times 2.723248 = \text{CU } 272{,}325$, about 59% of the ROU asset's carrying amount of CU 463,306. Using carrying amount as a proxy for fair value is a simplification. Together with the shorter term, this indicates that substantially all risks and rewards of the ROU asset are not transferred.

**Output**

The sublease is an **operating sublease**. The intermediate lessor keeps the ROU asset and the head lease liability, continues depreciation and interest, recognises sublease income straight-line, and recognises initial direct costs over the sublease term on the same basis as the income (IFRS 16.81, 83).

| Item (sublease Year 1) | Amount (CU) |
| --- | --- |
| Sublease income | 100,000 |
| Initial direct costs ($9{,}000 / 3$) | (3,000) |
| Depreciation of head lease ROU asset | (77,217) |
| Interest on head lease liability | (25,379) |
| **Net profit effect** | **(5,596)** |

The sublease breaks even on cash (CU 100,000 in and out) but shows a loss because of front-loaded IFRS 16 head lease costs. The ROU asset must also be tested for impairment, because the entity may be unable to recover its carrying amount from the three-year sublease plus use in Years 8–10 (see Impairment and Onerous Contract Considerations).

**Partial subleases.** If only part of the leased space is subleased, the intermediate lessor allocates the ROU asset carrying amount to the subleased portion (for example, by floor area) and classifies the sublease by reference to that portion. For a sublease of 30% of the floor for the entire remaining term, the portion of the ROU asset would be $463{,}306 \times 30\% = \text{CU } 138{,}992$.

#### Worked Example 5: The Same Sublease Under ASC 842

**Example**

Same cash flows as Worked Example 3 (entire remaining 6 years, CU 110,000 per year). The building floor has a remaining economic life of 35 years, and its fair value is CU 6,000,000.

**Output**

| Criterion tested on the underlying asset | Result |
| --- | --- |
| Transfer of ownership | No |
| Purchase option reasonably certain to be exercised | No |
| Lease term for a major part of remaining economic life | 6 of 35 years, about 17%: not met |
| PV of lease payments substantially all of fair value | $558{,}326 / 6{,}000{,}000 \approx 9.3\%$: not met |
| No alternative use for the lessor | No: not met |

The sublease is an **operating sublease**. The intermediate lessor continues to account for the head lease according to its own lessee classification (assumed operating), recognising a single straight-line head lease cost of CU 100,000 per year. It recognises sublease income of CU 110,000 per year straight-line. It presents the two amounts separately, and discloses gross sublease income (842-20-50-4). [Inference] Netting sublease income against head lease cost on the face of the income statement is not typical presentation.

#### Impairment and Onerous Contract Considerations

- **IFRS.** The head lease ROU asset is tested under IAS 36 at the cash-generating unit level, as the ROU asset is part of the assets of the unit. A sublease at below head lease cost, or vacating premises, is an indicator.
- **ASC 842.** The ROU asset is tested for impairment under ASC 360-10 as part of an asset group (842-20-35). Abandonment or an intended sublease at below cost is an indicator. After an ROU asset impairment on an operating lease, the lessee recognises amortisation of the remaining ROU asset on a straight-line basis plus interest on the lease liability, so expense is front-loaded thereafter.
- **IFRS 16 and investment property.** An ROU asset under a head lease that meets the definition of investment property (for example, a building subleased under operating subleases to earn rentals) is presented as investment property (IFRS 16.48). If the entity uses the fair value model in IAS 40, it applies that model to such ROU assets (IFRS 16.34).

#### Head Lease Changes and Sublease Terminations

- A **modification of the head lease** is accounted for under the lessee modification requirements (IFRS 16.44–46; ASC 842-10-25-8 to 25-18). The sublease classification is not reassessed solely because the head lease changes. It is reassessed when the sublease itself is modified [Inference: confirm the facts for lessor modification requirements].
- **Early termination of a sublease** while the head lease remains in effect leaves the intermediate lessor with the head lease costs. This is a common impairment trigger.
- **Legal release of the original lessee.** When the head lessor legally releases the original lessee, the original lessee typically has a termination or novation, not a sublease, and derecognises the ROU asset and liability. Any residual guarantee or secondary liability to the head lessor is assessed separately.

#### Comparison Matrix: Sublease Accounting

| Dimension | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Head lease model | Single lessee model | Finance or operating, by lessee classification |
| Sublease classification reference | ROU asset (B58) | Underlying asset |
| Short-term head lease | Sublease is operating (B58(a)) | No equivalent override [Inference] |
| Finance-type sublease | Derecognise ROU asset portion, recognise net investment, difference in profit or loss | Derecognise ROU asset portion, recognise net investment under 842-30; selling profit treatment depends on sales-type or direct financing |
| Operating sublease | Retain ROU asset, straight-line income, initial direct costs over lease term | Retain head lease accounting, straight-line income |
| Discount rate for net investment | Rate implicit in the sublease, or head lease rate adjusted for initial direct costs (68) | Rate implicit in the sublease, or head lease rate if the implicit rate is not readily determinable |
| Credit losses on net investment | IFRS 9 (IFRS 16.77) | ASC 326 |
| Impairment of head lease ROU asset | IAS 36 | ASC 360-10 / 842-20-35 |
| Low-value head lease | Not available if the asset is, or is expected to be, subleased (B3–B8) | No low-value exemption |
| Investment property | ROU asset may be investment property (IAS 40; IFRS 16.34, 48) | No equivalent |

---

### Part 3: Lease Disclosures

#### Disclosure Objective

IFRS 16.51 and ASC 842-20-50-1 both require disclosures that, together with the primary statements, give users a basis to assess the **effect of leases on financial position, financial performance and cash flows**. Each entity considers the level of detail needed and how much emphasis to place on each requirement.

#### IFRS 16 Presentation (Lessee)

| Area | Requirement | Reference |
| --- | --- | --- |
| ROU assets | Present separately from other assets, or disclose which line items include them | 47(a) |
| Lease liabilities | Present separately from other liabilities, or disclose which line items include them | 47(b) |
| Investment property ROU assets | Present as investment property | 48 |
| Interest and depreciation | Show interest expense on lease liabilities separately from the depreciation charge; interest is a component of finance costs | 49 |
| Cash flows | Principal portion in financing activities; interest portion per IAS 7; short-term, low-value and variable payments not in the liability in operating activities | 50 |

#### IFRS 16 Lessee Disclosures

| Requirement | Detail | Reference |
| --- | --- | --- |
| Format | Tabular unless another format is more appropriate | 54 |
| Depreciation of ROU assets | By class of underlying asset | 53(a) |
| Interest expense on lease liabilities | Amount for the period | 53(b) |
| Short-term lease expense | Excluding leases of one month or less | 53(c) |
| Low-value lease expense | Excluding short-term leases of low-value assets | 53(d) |
| Variable lease payment expense | Not included in the lease liability | 53(e) |
| **Income from subleasing ROU assets** | Amount for the period | 53(f) |
| Total cash outflow for leases | Amount for the period | 53(g) |
| Additions to ROU assets | Amount for the period | 53(h) |
| Sale and leaseback gains or losses | Amount for the period | 53(i) |
| Carrying amount of ROU assets | At end of period, by class | 53(j) |
| Short-term lease commitments | If the portfolio at period end differs from the portfolio giving rise to the short-term lease expense | 55 |
| ROU assets that are investment property or revalued | Follow IAS 40 and IAS 16 disclosure requirements | 56, 57 |
| Maturity analysis of lease liabilities | Separate from other financial liabilities, per IFRS 7.39 and B11 | 58 |
| Qualitative and quantitative information | (a) nature of leasing activities; (b) exposure to future outflows not in the liability: variable payments, extension and termination options, residual value guarantees, leases not yet commenced; (c) restrictions and covenants; (d) sale and leaseback | 59 |
| Use of exemptions | Disclose the fact if short-term or low-value exemptions are applied | 60 |

[Inference] Income from subleases accounted for as finance subleases is typically presented as finance income and disclosed under the lessor requirements (paragraph 90), while operating sublease income is disclosed under 53(f). The practice should be applied consistently and the policy disclosed.

**Illustrative lessee note (CU thousands, IFRS 16).**

Amounts recognised in profit or loss:

| Item | CU |
| --- | --- |
| Depreciation: land and buildings | 850 |
| Depreciation: vehicles | 240 |
| Depreciation: IT and equipment | 110 |
| **Total depreciation of ROU assets** | **1,200** |
| Interest expense on lease liabilities | 310 |
| Expense: short-term leases | 95 |
| Expense: low-value leases | 22 |
| Expense: variable lease payments not in liability | 140 |
| Income from subleasing ROU assets | (60) |
| **Net amount recognised in profit or loss** | **1,707** |

Other amounts:

| Item | CU |
| --- | --- |
| Total cash outflow for leases (780 principal + 310 interest + 95 + 22 + 140) | 1,347 |
| Additions to ROU assets | 980 |
| Carrying amount of ROU assets at year end: land and buildings 3,350; vehicles 560; IT and equipment 240 | 4,150 |

Maturity analysis of undiscounted lease liabilities:

| Period | Undiscounted payments (CU) |
| --- | --- |
| Within 1 year | 1,100 |
| 1–2 years | 960 |
| 2–3 years | 820 |
| 3–4 years | 690 |
| 4–5 years | 540 |
| More than 5 years | 1,800 |
| **Total undiscounted** | **5,910** |
| Effect of discounting | (1,010) |
| **Lease liabilities recognised** (current 790; non-current 4,110) | **4,900** |

Movement in lease liabilities (voluntary roll-forward): opening 5,000, additions 980, interest 310, payments (1,090), modifications, terminations and foreign exchange (300), closing 4,900.

#### IFRS 16 Lessor Disclosures (Including Intermediate Lessors)

| Requirement | Detail | Reference |
| --- | --- | --- |
| Amounts for the period | Finance leases: selling profit or loss, finance income on net investment, income from variable payments not in the net investment. Operating leases: lease income, separately disclosing income from variable payments not based on an index or rate | 90 |
| Format | Tabular unless another format is more appropriate | 91 |
| Qualitative and quantitative information | Nature of leasing activities, and how the lessor manages risk associated with rights it retains in underlying assets (for example, buy-back agreements, residual value guarantees) | 92 |
| Changes in net investment | Qualitative and quantitative explanation of significant changes in carrying amount | 93 |
| Finance lease maturity analysis | Undiscounted payments to be received annually for at least each of the first five years and a total for later years, reconciled to the net investment | 94 |
| Assets under operating leases | Apply IAS 16, 36, 38, 40 and 41 disclosures, with PP&E subject to operating leases shown separately from owned PP&E | 95, 96 |
| Operating lease maturity analysis | Undiscounted payments to be received annually for at least each of the first five years and a total for later years | 97 |

**Illustrative intermediate lessor disclosures from the worked examples.**

Finance sublease (Worked Example 3), maturity analysis of lease payments receivable:

| Period | Undiscounted receipts (CU) |
| --- | --- |
| Year 1 | 110,000 |
| Year 2 | 110,000 |
| Year 3 | 110,000 |
| Year 4 | 110,000 |
| Year 5 | 110,000 |
| More than 5 years | 110,000 |
| **Total undiscounted** | **660,000** |
| Unearned finance income | (101,674) |
| **Net investment in the sublease** | **558,326** |

Operating sublease (Worked Example 4), operating lease maturity analysis: Year 1 CU 100,000; Year 2 CU 100,000; Year 3 CU 100,000; total CU 300,000.

#### ASC 842 Presentation and Disclosures (Lessee)

**Presentation (842-20-45).**

- The balance sheet presents or discloses ROU assets and lease liabilities separately for finance leases and operating leases, and separately from other assets and liabilities.
- The income statement presents finance lease cost as amortisation of the ROU asset and interest on the lease liability, separately from the single straight-line operating lease cost.
- In the cash flow statement, operating lease payments are operating activities, interest on finance leases follows the entity's interest classification policy, and principal payments on finance leases are financing activities.

**Qualitative disclosures (842-20-50-3).** The nature of leases (including variable payments, options, residual value guarantees, restrictions and covenants), significant assumptions and judgments (whether a contract contains a lease, allocation of consideration, discount rate), and leases not yet commenced that create significant rights and obligations.

**Quantitative disclosures (842-20-50-4).**

- Lease cost by component: finance lease cost (amortisation and interest), operating lease cost, short-term lease cost, variable lease cost, **sublease income (disclosed gross, separate from lease expense)**, and net gain or loss on sale and leaseback.
- Cash paid for amounts in the measurement of lease liabilities (operating and financing separately) and non-cash ROU assets obtained in exchange for new lease liabilities.
- **Weighted-average remaining lease term** and **weighted-average discount rate**, for operating and finance leases separately.

**Maturity analysis (842-20-50-6).** Operating and finance lease liabilities separately, with undiscounted cash flows for each of the first five years and a total for the remaining years, reconciled to the recognised liability.

**Illustrative lessee note (USD thousands, ASC 842).**

| Lease cost component | USD |
| --- | --- |
| Operating lease cost | 620 |
| Finance lease cost: amortisation of ROU assets | 140 |
| Finance lease cost: interest on lease liabilities | 45 |
| Short-term lease cost | 60 |
| Variable lease cost | 85 |
| Sublease income | (75) |
| **Total lease cost** | **875** |

| Other information | Operating | Finance |
| --- | --- | --- |
| Weighted-average remaining lease term (years) | 6.4 | 3.2 |
| Weighted-average discount rate | 4.8% | 5.6% |

| Maturity of lease liabilities | Operating (USD) | Finance (USD) |
| --- | --- | --- |
| 2027 | 700 | 210 |
| 2028 | 640 | 190 |
| 2029 | 580 | 160 |
| 2030 | 510 | 120 |
| 2031 | 430 | 80 |
| Thereafter | 1,350 | 40 |
| **Total lease payments** | **4,210** | **800** |
| Less imputed interest | (650) | (70) |
| **Present value of lease liabilities** | **3,560** | **730** |

#### ASC 842 Lessor Disclosures (842-30-50)

- **Qualitative:** nature of leasing activities and how the lessor manages risk associated with residual value of underlying assets.
- **Quantitative, lease income components:** for sales-type and direct financing leases, selling profit or loss, interest income on the net investment, and income from variable payments not in the net investment. For operating leases, lease income, with variable payments shown separately.
- **Maturity analyses:** lease payments receivable for sales-type and direct financing leases (reconciled to the net investment), and for operating leases, for each of the first five years and a total for the remaining years.
- **Net investment:** significant changes in the net investment balance and information on credit risk under ASC 326 as applicable.

#### Judgments and Estimates

| Judgment area | IFRS reference | ASC 842 reference |
| --- | --- | --- |
| Whether a contract contains a lease, including substitution rights | IAS 1.122 (judgments) | 842-20-50-3 |
| Lease term, including options reasonably certain to be exercised | IAS 1.122, 1.125 | 842-20-50-3 |
| Discount rate (IBR) | IAS 1.125 | 842-20-50-3, 50-4 weighted-average rate |
| Allocation of consideration between components | IAS 1.122 | 842-20-50-3 |
| Sublease classification | IAS 1.122 | 842-30-50 |

[Unverified] Paragraph locations for judgment and estimate disclosures may be relocated when IFRS 18 *Presentation and Disclosure in Financial Statements* replaces IAS 1 (effective for annual periods beginning on or after 1 January 2027), so check the reference applicable to the reporting period.

#### Comparison Matrix: Disclosures

| Disclosure | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Expense and cost components | Itemised list (53), with depreciation and interest separate | Lease cost by component (842-20-50-4) |
| Sublease income | Required (53(f)) | Required, gross (842-20-50-4) |
| Short-term lease expense | Required, with commitment disclosure if portfolio differs | Short-term lease cost required |
| Low-value lease expense | Required | Not applicable (no exemption) |
| Variable lease payments | Expense disclosed (53(e)), plus exposure information (59(b)) | Variable lease cost disclosed |
| Weighted-average remaining term and discount rate | Not required by IFRS 16 | Required |
| Maturity analysis | IFRS 7 time bands, separate from other financial liabilities | Annual for five years plus thereafter, reconciled to the liability |
| Lessee classification split | None (single model) | Operating and finance separately |
| Leases not yet commenced | Required (59(b)(iv)) | Required |
| Restrictions and covenants | Explicit (59(c)) | Within qualitative disclosures |
| Right-of-use asset by class | Carrying amount by class (53(j)) | Presented or disclosed by operating and finance category |

---

### Forensic Accounting Perspective

Embedded leases and subleases concentrate judgment (identified asset, substitution rights, stand-alone prices, classification), and the resulting balances affect leverage, EBITDA, covenants and impairment. A forensic examiner tests whether contract substance, operations and disclosures agree with management's accounting.

| Red flag | Concern | Forensic procedure |
| --- | --- | --- |
| Fixed, recurring payments to logistics, hosting, energy or manufacturing vendors with no lease recorded | Unrecognised embedded leases and understated leverage | Analyse the accounts payable ledger for recurring fixed or minimum payments; text-mine contract repositories for words such as "dedicated", "exclusive", "specified equipment", "take-or-pay"; match vendors to the asset register and to site visits |
| Boilerplate substitution right never exercised, or added by side letter near the reporting date | Substitution right used to avoid lease classification | Test substantive ability and benefit; review history of actual substitutions; inspect amendments and side letters; interview operations staff about practical substitutability |
| Inflated stand-alone prices for non-lease components | Understated lease liability | Obtain supplier price lists and comparable third-party quotes; recompute the allocation; run sensitivities |
| Splitting one economic arrangement into separate contracts | Avoiding combination or the lease definition | Review negotiation records and dates; apply the combination criteria; compare to the counterparty's own accounting where available |
| Related-party sublease at above-market rent, or with a sham sublessee | Day-one gain on a finance sublease; impairment avoidance | Compare terms to market rents; assess the sublessee's substance, credit and cash settlement; trace receipts to bank statements |
| Subleases structured to cover just enough of the term to be classified as finance (under IFRS) to recognise gains | Earnings management | Recompute classification using ROU carrying amount and fair value; review timing around period ends |
| Vacated premises with no impairment or accelerated amortisation despite an intended sublease at a loss | Delayed impairment | Obtain property utilisation data, real estate team plans and broker valuations; test the recoverable amount |
| Disclosures inconsistent with the primary statements or internal reports | Misleading disclosure | Reconcile disclosed cash outflows to the cash flow statement; reconcile maturity analyses to the liability; compare variable payment disclosures with purchase ledgers |
| Disclosed discount rates well below the rate implied by interest expense | Understated liability through low IBR | Compute the implied rate and compare it to the disclosed rate and observable borrowing costs |
| Omitted leases not yet commenced | Hidden commitments | Review board approvals, signed agreements and capital commitments |

#### Re-Performance: Sensitivity to Stand-Alone Price Manipulation

**Example**

Using Worked Example 1, suppose management assigns an arbitrary stand-alone price of CU 600,000 to non-lease services (unsupported by market evidence), instead of CU 340,000.

**Output**

$$A_{\text{lease}} = 600{,}000 \times \frac{360{,}000}{360{,}000 + 600{,}000} = \text{CU } 225{,}000$$



$$L_0 = 225{,}000 \times 4.212364 \approx \text{CU } 947{,}782$$

| Measure | Supported allocation | Manipulated allocation |
| --- | --- | --- |
| Annual lease payment allocated (CU) | 308,571 | 225,000 |
| Lease liability (CU) | 1,299,813 | 947,782 |
| Understatement (CU) |  | 352,031 (27.1%) |

The shift also moves cost into service expense within EBITDA, which the examiner should compare with industry cost ratios.

#### Re-Performance: Leverage Effect of an Unrecognised Embedded Lease

**Example**

An entity reports net debt of CU 400 million and EBITDA of CU 100 million. An examiner finds embedded leases whose lease component has a present value of CU 120 million, with annual payments of CU 20 million currently expensed within operating costs.

**Output**

| Measure | As reported | After recognising the leases |
| --- | --- | --- |
| Net debt (CU million) | 400 | 520 (400 + 120) |
| EBITDA (CU million) | 100 | 120 (the CU 20 million payments become depreciation and interest) |
| Net debt to EBITDA | 4.00x | 4.33x |

If a covenant is measured on a current accounting basis, the omission could mask a breach. If the covenant is measured on a frozen basis, the examiner should instead test whether the contract was structured to avoid lease recognition.

#### Implied Discount Rate Test

**Example**

Reported lease liabilities are CU 5,000 thousand at the start of the year and CU 4,900 thousand at the end. Interest expense on lease liabilities is CU 310 thousand. Management's note describes an IBR range of 3.5% to 4.0%.

**Output**

$$\hat r \approx \frac{310}{(5{,}000 + 4{,}900)/2} = \frac{310}{4{,}950} \approx 6.3\%$$

An implied rate of about 6.3% against a stated 3.5% to 4.0% suggests that either the rates used for newer leases are understated, or the disclosed range is inconsistent with the books. Averages and mid-year additions make this a screening test, so the examiner should follow up lease by lease.

---

### Common Pitfalls

- Treating a contract as a service solely because it is not called a lease, without testing identified asset and control.
- Accepting a **non-substantive substitution right** at face value, or ignoring the "presume not substantive if cannot readily determine" requirement.
- Treating a **repair or upgrade substitution right** as defeating an identified asset.
- Missing leases where all payments are **variable**, which still require recognition analysis and disclosure.
- Applying the **practical expedient** to the wrong class of assets, or without considering the balance sheet effect.
- Classifying an **IFRS 16 sublease** by reference to the underlying asset instead of the ROU asset.
- Forgetting that the **head lease liability stays** on the statement of financial position after a finance sublease.
- Applying the **low-value exemption** to a head lease for an asset that is, or will be, subleased.
- Not testing the head lease ROU asset for **impairment** when space is vacated or subleased at a loss.
- Omitting the **gross sublease income** disclosure (ASC 842) or the sublease income line (IFRS 16.53(f)).
- Failing to disclose **leases not yet commenced** and variable payment exposures.

### Recent and Pending Developments

Verify all items against the issued texts and any local endorsement.

- **ASU 2023-01** (*Leases (Topic 842): Common Control Arrangements*) addresses leases between entities under common control. [Unverified] Confirm the detailed provisions: it permits private companies a practical expedient to use written terms and conditions in common control leases, and it requires leasehold improvements in common control leases to be amortised over their useful life to the common control group. This is relevant to related-party subleases.
- **IFRS 18** *Presentation and Disclosure in Financial Statements* (effective for annual periods beginning on or after 1 January 2027) carries consequential amendments to presentation and some disclosure paragraphs relevant to lease expense and cash flow classification. [Unverified] Confirm the effect on lease presentation.
- **Post-implementation review of IFRS 16.** [Unverified] The IASB has considered a post-implementation review of IFRS 16. Check the current status and any resulting proposals on topics such as the lease term, variable payments and disclosure usefulness.
- **IFRS Interpretations Committee agenda decisions** on substantive substitution rights and on lease term and useful life of leasehold improvements bear on the judgments above. [Unverified] Confirm their current wording and dates.

**Conclusion**

Embedded leases, subleases and lease disclosures follow a consistent analytical sequence:

1. Test each contract at inception for an **identified asset**, **substantially all economic benefits** and the **right to direct use**, with careful testing of substitution rights.
2. Where a lease exists, **separate** lease from non-lease components using relative stand-alone prices, or apply the lessee practical expedient with a clear view of its balance sheet effect.
3. For a sublease, treat the **head lease and sublease as two contracts**. Classify the sublease by reference to the ROU asset under IFRS 16 and by reference to the underlying asset under ASC 842.
4. For a finance-type sublease, derecognise the ROU asset portion, recognise the net investment, keep the head lease liability, and recognise the difference in profit or loss (IFRS) or per sales-type and direct financing rules (ASC 842).
5. Test the head lease ROU asset for **impairment** when space is vacated or subleased at a loss.
6. Provide the **lessee and lessor disclosures**, including sublease income, variable payment exposure, maturity analyses and significant judgments.

Forensically, the highest-risk areas are unrecognised embedded leases, unsupported substitution rights and stand-alone prices, related-party subleases, classification choices that create day-one gains, delayed impairment on vacated space, and disclosures that do not reconcile to the primary statements.

**Related Topics**

- Lease term, extension and termination options, and reassessment
- Lease modifications and remeasurement of the lease liability
- Lessor classification: finance, sales-type, direct financing and operating leases
- Sale and leaseback transactions
- Incremental borrowing rate determination and discount rate sensitivity
- Impairment of right-of-use assets under IAS 36 and ASC 360
- Variable lease payments and index-linked remeasurement
- Supplier finance, off-balance-sheet financing and covenant analysis
- Related-party and common control leases
- Forensic analytics of lease portfolios, vendor payments and disclosure reconciliations
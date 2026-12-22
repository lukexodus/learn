## Research, Development, Software, and Website Costs


Research, development, software, and website costs are expenditures an entity incurs to create new knowledge, products, processes, systems, or digital platforms. The central accounting question is whether each expenditure is expensed as incurred or capitalized as an intangible asset (or, in some cases, as property, plant, and equipment). IFRS answers the question through IAS 38 (Intangible Assets), which splits internal projects into a research phase (always expensed) and a development phase (capitalized once six criteria are demonstrated), and through SIC-32 (Web Site Costs). US GAAP answers it through ASC 730 (Research and Development, expensed as incurred), ASC 350-40 (internal-use software), ASC 985-20 (software to be sold, leased, or marketed), and ASC 350-50 (website development costs). The frameworks therefore produce different asset bases and earnings patterns for similar economic activity. The area is judgment-intensive, because capitalization depends on technical feasibility, probability of benefits, project stage, and the reliability of cost tracking. These judgments make it a recurring focus of earnings-management analysis in forensic accounting.

### Conceptual Foundation

**Key Points**

- Research is original and planned investigation undertaken with the prospect of gaining new scientific or technical knowledge. Development is the application of research findings or other knowledge to a plan or design for the production of new or substantially improved materials, devices, products, processes, systems, or services before the start of commercial production or use (IAS 38.8).
- Under IFRS, research costs are always expensed. Development costs are capitalized only from the date all six criteria in IAS 38.57 are first demonstrated. If the research phase cannot be distinguished from the development phase, the entire project expenditure is treated as research.
- Under US GAAP, research and development costs are generally expensed as incurred (ASC 730-10-25-1). The principal exceptions are internal-use software, software to be sold, leased, or marketed (after technological feasibility), and website application and infrastructure development costs.
- Expenditure expensed in an earlier period cannot be reinstated as part of an intangible asset's cost later, even when the criteria are subsequently met (IAS 38.71).
- Materials, equipment, and facilities with alternative future uses are capitalized as PP&E under both frameworks, and the depreciation charged during research or development is an R&D cost.
- Capitalized costs are amortized from the date the asset is available for use. Capitalized costs for projects not yet available for use are tested for impairment annually under IAS 36.
- Costs of training, advertising, start-up activities, relocation, and general overhead are not capitalized as part of a development asset.
- Behavior may vary by standard version, jurisdiction, industry guidance, and entity-specific policy elections.

### Governing Standards

| Dimension | IFRS (IAS 38, SIC-32, IAS 36, IAS 20, IFRIC agenda decisions) | US GAAP (ASC 730, ASC 350-40, ASC 350-50, ASC 985-20, ASC 340-10) |
| --- | --- | --- |
| General R&D | Research expensed; development capitalized when six criteria are met | Expensed as incurred |
| Phase distinction | Research phase versus development phase; if indistinguishable, all is research | No phase distinction for general R&D |
| Capitalization trigger | All six IAS 38.57 criteria demonstrated | Not applicable to general R&D |
| Internal-use software | Development-phase criteria of IAS 38 apply | Stage model: preliminary stage expensed; application development stage capitalized; post-implementation stage expensed |
| Software to be sold, leased, or marketed | Development-phase criteria of IAS 38 apply | Expensed until technological feasibility is established; capitalized thereafter until general release |
| Software development for a customer under contract | Revenue standard (IFRS 15) and contract cost guidance | ASC 985-605 historically, now revenue guidance in ASC 606 and ASC 340-40 |
| Website development | SIC-32 stage approach | ASC 350-50 stage approach |
| Cloud computing and SaaS implementation | Generally expensed unless the entity controls a separate intangible asset (IFRIC agenda decision, April 2021) | Capitalized as implementation costs of a hosting arrangement and amortized over the arrangement term (ASC 350-40, ASU 2018-15) |
| Acquired IPR&D (asset acquisition) | Capitalized as a separately acquired intangible | Expensed if no alternative future use (ASC 730-10-25-2) |
| Acquired IPR&D (business combination) | Recognized at fair value | Recognized at fair value as indefinite-lived until completion or abandonment |
| Contract research performed for others | Revenue and cost recognition under IFRS 15 | ASC 730-20 (R&D arrangements) and ASC 606 |
| Government grants for R&D | IAS 20: deferred income or deduction from asset; income grants reduce expense or are other income | Analogy to IAS 20 or contribution accounting; disclosures under ASU 2021-10 |
| Amortization of capitalized costs | Systematic over useful life from availability for use | Software: greater of ratio method and straight-line (ASC 985-20); internal-use: straight-line typically |
| Impairment of capitalized software | IAS 36 | ASC 350-40: ASC 360-10 model; ASC 985-20: net realizable value comparison each period |
| Impairment reversal | Permitted for intangible assets (not goodwill) | Prohibited; for ASC 985-20, write-down creates new cost basis |
| Disclosure of R&D expense | Aggregate R&D expensed in the period | Total R&D expensed for each period presented |
| Tax credits for R&D | Outside IAS 38; accounted for under IAS 12 or IAS 20 depending on design | Accounted for under ASC 740 or as grants by analogy |

Recent US GAAP developments: ASU 2025-06 (Targeted Improvements to the Accounting for Internal-Use Software) removes the reference to project stages in ASC 350-40 and ties capitalization to management authorization and commitment to funding, the probability that the project will be completed, and the assessment of significant development uncertainty. [Unverified] Its effective date, transition options, and detailed criteria should be confirmed against the issued update and any subsequent amendments, because they may have changed after the cutoff of this reference.

### Research Versus Development

**Illustrative classification of activities (IAS 38.56 and 38.59)**

| Research activities | Development activities |
| --- | --- |
| Activities aimed at obtaining new knowledge | Design, construction, and testing of pre-production or pre-use prototypes and models |
| Search for, evaluation, and final selection of applications of research findings | Design of tools, jigs, molds, and dies involving new technology |
| Search for alternatives for materials, devices, products, processes, systems, or services | Design, construction, and operation of a pilot plant not of a scale economically feasible for commercial production |
| Formulation, design, evaluation, and final selection of possible alternatives for new or improved materials, devices, products, processes, systems, or services | Design, construction, and testing of a chosen alternative for new or improved materials, devices, products, processes, systems, or services |

**Activities that are generally neither research nor capitalizable development**

- Routine or periodic alterations to existing products, production lines, or processes, even if they represent improvements.
- Quality control and routine testing.
- Market research and customer surveys.
- Legal work for patent applications is treated separately, because registration fees can be directly attributable to a legal right once the asset is recognized.

### Development Cost Recognition Under IFRS

```mermaid
flowchart TD
    A["Internal project expenditure"] --> B{"Can research and development phases be distinguished?"}
    B -->|"No"| C["Treat all expenditure as research and expense"]
    B -->|"Yes"| D["Research phase: expense as incurred"]
    D --> E{"Development phase reached?"}
    E -->|"No"| D
    E -->|"Yes"| F{"All six IAS 38.57 criteria demonstrated?"}
    F -->|"No"| G["Expense development costs as incurred"]
    F -->|"Yes"| H["Capitalize expenditure from the date criteria are first met"]
    G --> F
    H --> I{"Asset available for use or sale?"}
    I -->|"No"| J["Continue capitalizing; test annually for impairment"]
    I -->|"Yes"| K["Begin amortization over useful life"]
    J --> I
```

**Six capitalization criteria (IAS 38.57)**

| Criterion | Evidence to retain |
| --- | --- |
| (a) Technical feasibility of completing the intangible asset so that it will be available for use or sale | Prototype results, engineering sign-off, test reports |
| (b) Intention to complete the asset and use or sell it | Dated board or committee approval, budgets |
| (c) Ability to use or sell the asset | Regulatory approvals, distribution channels, licensing arrangements |
| (d) How the asset will generate probable future economic benefits, including existence of a market or usefulness to the entity | Market studies, customer commitments, cash flow forecasts |
| (e) Availability of adequate technical, financial, and other resources to complete | Funding commitments, staffing plans, lender or investor evidence |
| (f) Ability to measure reliably the expenditure attributable to the asset during its development | Project time-tracking and cost-accounting ledgers |

**Costs included in the capitalized amount (IAS 38.66)**

- Materials and services consumed in generating the asset.
- Employee benefit costs for staff directly engaged.
- Fees to register a legal right.
- Amortization of patents and licenses used in generating the asset.
- Borrowing costs where the asset is a qualifying asset.

**Costs excluded (IAS 38.67)**

- Selling, administrative, and general overhead not directly attributable.
- Identified inefficiencies and initial operating losses.
- Training of staff to operate the asset.
- Advertising and promotional costs.

### Development Cost Treatment Under US GAAP

**General R&D (ASC 730)**

All R&D costs are expensed as incurred unless they have an alternative future use. R&D costs include salaries of R&D personnel, materials consumed, depreciation of equipment used in R&D, contract services, and an allocation of indirect costs that are clearly related to R&D.

**Acquired R&D**

| Transaction | Treatment |
| --- | --- |
| Asset acquisition, no alternative future use | Expensed at acquisition |
| Asset acquisition, alternative future use | Capitalized |
| Business combination | Recognized at fair value as indefinite-lived IPR&D until completion or abandonment |
| Subsequent expenditure on acquired IPR&D | Expensed as incurred |

**R&D arrangements with third parties (ASC 730-20)**

If the entity is obligated to repay funding regardless of research results, it records a liability and expenses the R&D. If repayment depends only on the results of the research, the arrangement is accounted for as a contract to perform R&D for others, and the funding is recognized as revenue as the work is performed.

### Software Costs

**Internal-use software (ASC 350-40)**

| Stage | Typical activities | Treatment |
| --- | --- | --- |
| Preliminary project | Conceptual formulation, evaluation of alternatives, vendor selection, determining technology | Expense |
| Application development | Design of software configuration, coding, installation of hardware, testing including parallel processing | Capitalize external direct costs, payroll and payroll-related costs of employees directly associated, and interest costs (ASC 835-20) |
| Post-implementation and operation | Training, maintenance, data conversion (unless necessary for the software to be operational) | Expense |
| Upgrades and enhancements | Added functionality | Capitalize if it is probable that the expenditure results in additional functionality |

Data conversion costs are expensed, except for costs to develop or obtain software that allows access to or conversion of old data by the new system. Capitalization begins when the preliminary project stage is complete, management authorizes and commits to funding, and it is probable that the project will be completed and used for its intended function. Capitalization ceases when the software is substantially complete and ready for its intended use.

**Software to be sold, leased, or marketed (ASC 985-20)**

| Phase | Treatment |
| --- | --- |
| Before technological feasibility is established | Expense as R&D |
| Technological feasibility established (detailed program design or working model completed) | Capitalize production costs, including coding and testing |
| After general release | Expense maintenance, customer support, and warranty costs |
| Production of product masters | Capitalize |

Technological feasibility is established when the entity has completed all planning, designing, coding, and testing activities necessary to establish that the product can be produced to meet its design specifications, including functions, features, and technical performance requirements. This is evidenced by a detailed program design or, when a detailed program design is not used, a working model.

**Amortization and recoverability for software to be sold (ASC 985-20-35)**

$$Amortization = \max\left( \frac{Current\ Gross\ Revenue}{Total\ Anticipated\ Gross\ Revenue} \times Capitalized\ Cost,\ \frac{Capitalized\ Cost}{Remaining\ Economic\ Life} \right)$$

At each reporting date, the unamortized capitalized cost is compared with net realizable value, and any excess is written off. The written-down amount becomes the new cost basis and is not restored.

**IFRS treatment of software**

| Software type | Treatment |
| --- | --- |
| Purchased software license (own use) | Intangible asset at cost (IAS 38) |
| Software integral to hardware (cannot operate without it) | Part of PP&E (IAS 16) |
| Internally developed software | Research and development phase criteria apply |
| Software held for sale in the ordinary course | Inventory (IAS 2) |
| SaaS arrangement | Generally a service contract; the customer typically does not control the software, so no intangible asset |
| SaaS configuration and customization | Expensed as services are received unless the services are not distinct from access to the software (then a prepayment over the term) or the entity creates a separate intangible asset that it controls |

### Website Costs

**Stage-based treatment (SIC-32 and ASC 350-50)**

| Stage | Typical activities | Treatment under both frameworks |
| --- | --- | --- |
| Planning | Feasibility studies, defining objectives and specifications, evaluating alternatives, selecting suppliers | Expense |
| Application and infrastructure development | Obtaining a domain name, developing or acquiring hardware and operating software, developing code, installing developed applications, stress testing | Capitalize |
| Graphic design development | Design of the appearance of web pages | Capitalize |
| Content development | Creating, purchasing, preparing, and uploading information | Capitalize if content is developed to earn revenue directly from the site (SIC-32: expense if developed to advertise or promote the entity's own products and services); expense otherwise |
| Operating | Updating graphics and content, backing up data, reviewing security, analyzing site usage | Expense, unless the expenditure meets the recognition criteria for added functionality |

**IFRS specifics (SIC-32)**

A website developed for internal or external access is an internally generated intangible asset subject to IAS 38 only if the entity can demonstrate the development phase criteria, particularly how the site will generate probable future economic benefits. A website developed solely or primarily for promoting and advertising the entity's own products and services cannot satisfy that criterion, so all expenditure is expensed.

### Core Formulas

**Capitalized development cost (IFRS)**

$$C_{dev} = \sum_{t \geq t_0} E_t$$

where $t_0$ is the date the six criteria are first met and $E_t$ is directly attributable development expenditure in period $t$.

**Straight-line amortization**

$$A_t = \frac{C - RV}{n}$$

**Capitalization ratio**

$$Capitalization\ Ratio = \frac{Capitalized\ Development\ Costs}{Total\ R\&D\ Expenditure}$$

**R&D intensity**

$$R\&D\ Intensity = \frac{R\&D\ Expense}{Revenue}$$

**Amortization of software to be sold (greater-of test)**

$$A_t = \max\left( C \times \frac{R_t}{R_{total}},\ \frac{C}{n_{remaining}} \right)$$

where $R_t$ is current-period gross revenue from the product and $R_{total}$ is total anticipated gross revenue (current and future).

**Net realizable value write-down for software to be sold**

$$Write\text{-}down = \max(0,\ Unamortized\ Cost - NRV)$$



$$NRV = Future\ Gross\ Revenue - Costs\ of\ Completion\ and\ Disposal\ (including\ maintenance\ and\ support)$$

**Net income effect of capitalization in the year of spending**

$$\Delta NI = (Capitalized\ Cost - Amortization_t) \times (1 - \tau)$$

where $\tau$ is the tax rate.

**Present value of the future benefit test (criterion (d), illustrative)**

$$NPV_{project} = \sum_{t=1}^{n} \frac{NCF_t}{(1+r)^t} - Remaining\ Cost\ to\ Complete$$

A negative net present value is evidence that probable future economic benefits cannot be demonstrated.

### Worked Examples

All amounts are in USD.

**Example 1: Development Project Under IFRS**

An entity incurs 6,000,000 on a new diagnostic device.

| Phase | Spending | Treatment |
| --- | --- | --- |
| Research (feasibility, literature review) | 1,800,000 | Expensed |
| Development before all six criteria are met | 700,000 | Expensed |
| Development after all six criteria are first met (1 September) | 2,400,000 | Capitalized |
| Post-launch marketing and staff training | 1,100,000 | Expensed |
| **Total** | 6,000,000 |  |



```
Dr  Development Costs (intangible asset)        2,400,000
Dr  Research and Development Expense            2,500,000
Dr  Marketing and Training Expense              1,100,000
    Cr  Cash / Payables                                    6,000,000
```

The device is available for sale with a 5-year useful life and no residual value:

$$A = \frac{2400000}{5} = 480000$$

**Output: Same Project Under US GAAP**

| Measure | IFRS | US GAAP |
| --- | --- | --- |
| R&D expensed in the development year | 2,500,000 | 4,900,000 |
| Intangible asset at completion | 2,400,000 | 0 |
| Annual amortization after launch | 480,000 | 0 |
| Marketing and training expensed | 1,100,000 | 1,100,000 |

The 700,000 spent before the criteria were met is not reinstated under IFRS.

**Example 2: Project Abandoned After Capitalization**

An entity has capitalized 3,000,000 on a development project. In the next year, the regulator rejects the product and management abandons the project.



```
Dr  Impairment Loss (or Write-off of Development Costs)    3,000,000
    Cr  Development Costs (intangible asset)                         3,000,000
```

The criteria for recognizing the asset (technical feasibility, ability to use or sell, probable future benefits) are no longer met, so the carrying amount is written off through profit or loss. Under US GAAP, no balance would exist, because the costs were expensed as incurred.

**Example 3: Alternative Future Use of Equipment**

An entity buys a prototype testing machine for 900,000. It will be used for one project (no alternative future use) and, separately, a general-purpose lab instrument for 400,000 that will be used across projects.

| Asset | Treatment | Rationale |
| --- | --- | --- |
| Specialized prototype machine, no alternative use | Expensed as R&D (ASC 730-10-25-2) | No alternative future use |
| General-purpose instrument | Capitalized as PP&E, depreciated; depreciation charged to R&D expense | Alternative future uses |

Under IFRS, the machine is PP&E if it meets the recognition criteria, and the depreciation charged during development may be included in the capitalized development cost if directly attributable and the six criteria are met.

**Example 4: Internal-Use Software Under ASC 350-40**

| Cost | Stage | Treatment |
| --- | --- | --- |
| Evaluation of alternatives and vendor selection, 150,000 | Preliminary project | Expensed |
| Purchased software license, 400,000 | Application development | Capitalized |
| External consultants for coding and configuration, 500,000 | Application development | Capitalized |
| Payroll of employees coding and testing, 300,000 | Application development | Capitalized |
| Data conversion, 200,000 | Post-implementation (exception) | Expensed |
| Employee training, 80,000 | Post-implementation | Expensed |
| First-year maintenance, 60,000 | Post-implementation | Expensed |

Capitalized: $400000 + 500000 + 300000 = 1200000$.

With a 5-year life:

$$A = \frac{1200000}{5} = 240000$$



```
Dr  Internal-Use Software                        1,200,000
Dr  Software Expense (preliminary, conversion, training, maintenance)    490,000
    Cr  Cash / Payables                                    1,690,000
```

Under IAS 38, the same project is assessed using the development-phase criteria. Training and data conversion are expensed, and capitalization starts only when the six criteria are met. [Inference] The capitalized amount under IFRS is often similar to the US GAAP result for straightforward implementations, but the start date can differ.

**Example 5: Software to be Sold, Amortization, and Net Realizable Value**

A software vendor capitalizes 4,000,000 of production costs after technological feasibility. The product is expected to have a 5-year economic life. Anticipated total gross revenue is 20,000,000.

| Year | Gross revenue | Revenue ratio method | Straight-line (remaining life) | Amortization (greater of) |
| --- | --- | --- | --- | --- |
| 1 | 6,000,000 | 4,000,000 × 6/20 = 1,200,000 | 4,000,000 / 5 = 800,000 | 1,200,000 |
| 2 | 5,000,000 | Remaining cost 2,800,000 × 5/14 = 1,000,000 | 2,800,000 / 4 = 700,000 | 1,000,000 |
| 3 | 2,000,000 | Remaining cost 1,800,000 × 2/9 = 400,000 | 1,800,000 / 3 = 600,000 | 600,000 |

In year 2, the denominator of the revenue ratio is the remaining total revenue (current plus future, 14,000,000), and the numerator is the current-year revenue (5,000,000), applied to the unamortized cost at the start of the year, which is 2,800,000. The year 3 amount follows the same logic, and straight-line exceeds the revenue method.

Net realizable value test at the end of year 3: future gross revenue of 4,000,000 less completion, maintenance, and support costs of 1,500,000 gives NRV of 2,500,000. Unamortized cost is 1,200,000, which is below NRV, so no write-down occurs.

**Example 6: Website Development**

A retailer builds a transactional website.

| Cost | Treatment |
| --- | --- |
| Planning, feasibility study, 40,000 | Expensed |
| Application and infrastructure development and domain registration, 120,000 | Capitalized |
| Graphic design, 60,000 | Capitalized |
| Content to promote the entity's products, 50,000 | Expensed |
| Ongoing operating costs, 20,000 | Expensed |

Capitalized: $120000 + 60000 = 180000$. With a 3-year life:

$$A = \frac{180000}{3} = 60000$$

If the website is solely a promotional site, SIC-32 does not permit capitalization of any of the development costs under IFRS, because future economic benefits cannot be demonstrated, and all 290,000 is expensed. Under ASC 350-50, practice permits capitalization of application and infrastructure costs where the site meets the standard's criteria. Behavior may vary by facts and jurisdiction.

**Example 7: SaaS Implementation Costs**

A company enters a 3-year SaaS contract (annual fee 300,000) and pays a consultant 450,000 to configure the application. The company does not control any software code resulting from the configuration.

*US GAAP (ASC 350-40):*

$$\frac{450000}{3} = 150000\ per\ year$$



```
Dr  Capitalized Implementation Costs (prepaid, noncurrent)    450,000
    Cr  Cash                                                          450,000

Annually:
Dr  Hosting Expense (same line item as SaaS fees)             150,000
    Cr  Capitalized Implementation Costs                              150,000
```

*IFRS (IFRIC agenda decision, April 2021):* if the configuration is a distinct service, the 450,000 is expensed as the services are received (year 1).

| Measure | US GAAP | IFRS (distinct service) |
| --- | --- | --- |
| Year 1 implementation expense | 150,000 | 450,000 |
| Asset at end of year 1 | 300,000 | 0 |

**Example 8: Acquired IPR&D**

An entity pays 8,000,000 for a drug candidate in Phase II trials that has no alternative future use.

| Framework | Asset acquisition | Business combination |
| --- | --- | --- |
| IFRS | Capitalized at 8,000,000; not amortized until available for use; tested for impairment annually | Recognized at fair value |
| US GAAP | Expensed at 8,000,000 (ASC 730-10-25-2) | Recognized at fair value as indefinite-lived IPR&D; amortized after completion or written off on abandonment |

Subsequent development expenditure on the project is expensed under US GAAP and follows the research and development phase rules under IFRS.

**Example 9: Capitalized Borrowing Costs on a Development Asset**

An entity develops a software platform that takes 24 months, which is a substantial period, and capitalizes development costs. It borrows 5,000,000 at 8 percent for the project, and weighted average expenditures are 4,000,000 in year 1.

$$BC_{cap} = 4000000 \times 8\% = 320000$$

Under IAS 23, the borrowing costs are included in the cost of the intangible asset (a qualifying asset) when the capitalization criteria are met. Under ASC 835-20, interest is capitalized for software developed for internal use. Where the software is developed for sale, interest capitalization depends on the entity's circumstances and the qualifying asset assessment.

**Example 10: Government Grant for Development**

An entity receives a government grant of 1,000,000 toward a development project in which it capitalizes 4,000,000 under IFRS.

| Presentation | Intangible asset | Deferred income | Annual amortization (5 years) | Annual grant income |
| --- | --- | --- | --- | --- |
| Deferred income | 4,000,000 | 1,000,000 | 800,000 | 200,000 |
| Deduction from asset | 3,000,000 | 0 | 600,000 | 0 |

Profit is the same under both presentations (net annual expense of 600,000), but the statement of financial position differs, which affects ratios such as gearing and return on assets.

### Presentation and Disclosure

**IAS 38.118 to 128**

- For each class of intangible assets, distinguishing internally generated from other: useful lives or amortization rates, amortization methods, gross carrying amount and accumulated amortization and impairment at the beginning and end of the period.
- The line items in the statement of comprehensive income that include amortization.
- A reconciliation of carrying amount, including additions from internal development, separate acquisition, and business combinations, disposals, impairment, and amortization.
- The aggregate amount of research and development expenditure recognized as an expense during the period.

**US GAAP**

- Total R&D costs charged to expense in each period for which an income statement is presented (ASC 730-10-50).
- For capitalized software: unamortized computer software costs, amortization expense, and the amount of any write-downs (ASC 985-20-50).
- For internal-use software and website costs: gross carrying amount, accumulated amortization, and amortization expense by major class (ASC 350-30-50 and ASC 350-40).
- Accounting policy for capitalization and the nature of the costs.

**Cash flow presentation**

Capitalized development and software costs are generally reported as investing activities (purchase of intangible assets), while expensed R&D is an operating outflow. This shifts operating cash flow upward and investing outflow upward in periods of capitalization, which affects comparability across entities and frameworks.

### Tax and Deferred Tax Effects

- Many jurisdictions deduct R&D costs as incurred for tax, even when they are capitalized for IFRS reporting. The carrying amount exceeds the tax base, a taxable temporary difference arises, and a deferred tax liability is recognized.
- Some jurisdictions require capitalization and amortization of specified R&D costs for tax, in which case the temporary difference may reverse or reduce. [Unverified] Rules for the capitalization of research expenditure for tax purposes have changed in some jurisdictions in recent years, so current local law should be confirmed.
- R&D tax credits, enhanced deductions, and patent box regimes are tax incentives. They are generally accounted for under the income tax standards (IAS 12, ASC 740). Some refundable or above-the-line credits may be treated as government grants under IAS 20 depending on design and policy.
- Deferred tax on capitalized software and website costs follows the difference between book and tax bases.
- Tax rules vary by jurisdiction and should be confirmed against local law.

### Forensic Accounting Perspective

R&D, software, and website cost accounting offers management discretion over when costs move from the income statement to the balance sheet. Capitalizing converts current expense into an asset, which raises current earnings and defers expense into amortization. Because the underlying judgments (feasibility, probability of benefits, stage of development, and the reliability of cost tracking) are hard to verify, this area is a recurring subject of financial statement fraud and earnings-management analysis.

**Manipulation schemes**

| Scheme | Mechanism | Effect |
| --- | --- | --- |
| Premature capitalization | Declaring that development criteria or technological feasibility are met earlier than the evidence supports | Overstated assets, understated expense |
| Relabeling research as development | Describing early-stage exploratory work as development | Overstated assets and profit |
| Capitalizing non-qualifying costs | Including training, general overhead, maintenance, marketing, or data conversion in the capitalized amount | Overstated assets |
| Capitalizing preliminary or post-implementation stage costs (software) | Treating evaluation or maintenance activity as application development | Overstated assets |
| Failure to write off abandoned projects | Retaining capitalized costs of cancelled, shelved, or non-viable projects | Overstated assets |
| Aggressive technological feasibility date | Backdating the working model or detailed program design | Overstated capitalization |
| Aggressive useful lives | Extending amortization periods beyond product life cycles | Understated amortization |
| Revenue-method manipulation | Overstating anticipated gross revenues to slow amortization (software to be sold) | Understated amortization and NRV write-downs |
| Cost allocation across projects | Allocating shared or period costs to capitalized projects, or moving costs from expensed projects to capitalized ones | Overstated assets |
| Capitalizing payroll through labor reclassification | Charging employees' time to capitalized projects without time records | Overstated assets |
| Misclassifying SaaS configuration costs | Capitalizing configuration and customization costs under IFRS without control of a separate asset | Overstated assets |
| Related-party development services | Paying related parties inflated amounts for development work that is capitalized | Overstated assets, value transfers |
| Round-trip licensing and development arrangements | Reciprocal funding or licensing that creates apparent capitalizable development spending | Overstated assets, revenue |
| Delayed impairment | Not testing capitalized projects not yet available for use, or using aggressive assumptions | Overstated assets |
| Contract R&D misclassification | Treating funding that must be repaid as revenue, or R&D for others as own R&D | Misstated revenue and expense |
| Misclassifying cash flows | Presenting expensed-type costs within investing activities through capitalization | Overstated operating cash flow |
| Grant-related distortions | Capitalizing costs that were reimbursed by grants or recognizing grants early | Overstated assets and income |

Capitalization of software and development costs has featured in many widely reported enforcement matters and restatements, and the telecommunications company WorldCom is a widely reported example of improper capitalization of operating costs as assets, although its principal issue involved line costs rather than R&D. Details should be verified against primary SEC records and court documents before use.

**Red flags and analytics**

$$Capitalization\ Ratio = \frac{Capitalized\ Development\ Costs}{Total\ R\&D\ Expenditure}$$



$$Amortization\ Rate = \frac{Amortization\ Expense}{Average\ Gross\ Capitalized\ Costs}$$



$$Implied\ Life = \frac{Gross\ Capitalized\ Costs\ in\ Service}{Amortization\ Expense}$$



$$Capitalized\ to\ Total\ Cash\ Flow = \frac{Capitalized\ Development\ Outflow}{Operating\ Cash\ Flow + Capitalized\ Development\ Outflow}$$

- A capitalization ratio materially above industry peers, or rising while total R&D spending is flat.
- Capitalized costs growing faster than revenue, with amortization lagging.
- Implied useful life far longer than the product life cycle in the industry.
- Capitalized projects with no launch date, no revenue, or repeated schedule delays.
- Large balances of capitalized costs in "work in progress" or "under development" categories, which are not amortized and tested only annually.
- Capitalization policy changes, threshold changes, or capitalization of previously expensed categories near earnings targets or covenant tests.
- Operating cash flow that exceeds peers while investing outflows for intangibles surge.
- Payroll capitalization rates (share of engineering payroll capitalized) that rise without a change in activity.
- Absence of time-tracking evidence, or capitalized labor that matches budgets rather than actual hours.
- Impairments or write-offs of capitalized costs following soon after capitalization.
- Significant related-party development providers.
- Missing or backdated approvals for the intention to complete, resource availability, or technical feasibility.

**Worked Example: Capitalization Ratio Test**

An entity reports total R&D expenditure of 50,000,000, of which 30,000,000 is capitalized as development costs. The peer median capitalization ratio is 20 percent. Pre-tax profit is 25,000,000.

$$Capitalization\ Ratio = \frac{30000000}{50000000} = 60\%$$



$$Peer\text{-}implied\ capitalization = 50000000 \times 20\% = 10000000$$

**Output**

| Item | Value |
| --- | --- |
| Reported capitalized development costs | 30,000,000 |
| Peer-median-implied capitalization | 10,000,000 |
| Possible excess capitalization | 20,000,000 |
| Share of pre-tax profit | 80% |

[Inference] The result may indicate premature or excessive capitalization, but a legitimate explanation could be that the entity's projects are further advanced than peers' or that its business model differs, so the test should be corroborated with project-level evidence.

**Worked Example: Implied Useful Life Test**

An entity reports gross capitalized development costs in service of 90,000,000, annual amortization of 3,000,000, and a disclosed policy life of 6 years.

$$L_{implied} = \frac{90000000}{3000000} = 30\ years$$



$$Expected\ amortization = \frac{90000000}{6} = 15000000$$



$$Shortfall = 15000000 - 3000000 = 12000000$$

[Inference] The shortfall indicates that amortization may be understated by about 12,000,000 per year, unless a large share of the balance is not yet available for use or has been fully amortized and removed from the register. The composition of the balance should be reviewed.

**Worked Example: Payroll Capitalization Test**

An engineering department has 200 employees with a total annual payroll cost of 30,000,000. Time records show that 35 percent of hours were spent on qualifying application development. Management capitalized 60 percent of payroll.

$$Supported\ capitalization = 30000000 \times 35\% = 10500000$$



$$Reported\ capitalization = 30000000 \times 60\% = 18000000$$



$$Excess = 18000000 - 10500000 = 7500000$$

**Output**

| Item | Value |
| --- | --- |
| Payroll capitalized | 18,000,000 |
| Payroll supported by time records | 10,500,000 |
| Potential excess capitalization | 7,500,000 |

[Inference] The excess may reflect non-qualifying activities such as maintenance, support, or training, or unsupported estimates, and the activity logs should be reviewed.

**Worked Example: Six-Criteria Evidence Test**

| Criterion | Evidence expected | Red flag |
| --- | --- | --- |
| Technical feasibility | Test results, prototype, regulatory pathway | Capitalization begins before a working prototype exists |
| Intention to complete | Dated board approval, project budget | Approval dated after capitalization started |
| Ability to use or sell | Distribution channels, licenses, approvals | Regulatory approval still uncertain |
| Future benefits | Market study, customer commitments | Forecast revenue unsupported by external evidence |
| Resources | Funding commitments, staffing | Funding gap or going concern doubts |
| Reliable cost measurement | Time-tracking and project ledger | Costs allocated by estimate or top-down |

[Inference] Each unmet criterion implies that the related costs should be expensed, and the capitalization date should be the later of the dates on which each criterion is satisfied.

**Corroborating procedures**

1. Obtain the entity's accounting policy for R&D, software, and website costs and test its consistency with IAS 38, SIC-32, ASC 730, ASC 350-40, ASC 350-50, and ASC 985-20.
2. Obtain the project list and reconcile capitalized balances to the ledger and subledgers by project.
3. For each material capitalized project, inspect evidence for each of the six criteria (or the technological feasibility evidence under ASC 985-20) and establish the date they were first met.
4. Vouch capitalized costs to invoices, contracts, time records, and payroll, and identify non-qualifying costs such as training, overhead, maintenance, and marketing.
5. Test the labor capitalization methodology, including time-tracking systems, timesheet approvals, and the basis for allocating shared resources.
6. Review project status, delays, abandonment, regulatory decisions, and budget overruns, and test for impairment indicators.
7. Evaluate the reasonableness of forecast cash flows and revenue underlying the probable-benefits criterion, and compare them with prior forecasts and actual results.
8. Test the classification of software and website costs by stage and the treatment of data conversion, training, and maintenance.
9. Review SaaS and cloud computing contracts for the treatment of implementation and configuration costs under the applicable framework.
10. Test amortization policies, start dates, useful lives, and the greater-of calculation for software to be sold, and compare implied lives to peers and product life cycles.
11. Test the net realizable value of capitalized software to be sold at each reporting date.
12. Review contracts with related parties, outsourcing providers, and universities for substance, pricing, and ownership of results.
13. Review R&D arrangements with third parties and government grants for the correct liability, revenue, and grant treatment.
14. Perform a retrospective review of prior capitalized projects, comparing forecast benefits with realized results.
15. Review cash flow statement classification of capitalized costs.
16. Inspect journal entries to development cost, software, website, and R&D expense accounts for manual or unusual entries near period end.
17. Evaluate disclosures for completeness, including R&D expense, useful lives, reconciliation, and capitalization policy.

### Common Application Errors

- Capitalizing research phase costs, or development costs before all six criteria are demonstrated.
- Reinstating previously expensed development costs when the criteria are met later.
- Capitalizing development costs under US GAAP for products other than software or website development.
- Capitalizing training, overhead, advertising, maintenance, or data conversion costs.
- Beginning capitalization of software costs in the preliminary project stage, or continuing after the software is ready for its intended use.
- Treating the working model or detailed program design date as technological feasibility without adequate evidence.
- Failing to apply the greater-of amortization test or the net realizable value test for software to be sold.
- Failing to test capitalized projects not yet available for use for impairment annually under IFRS.
- Capitalizing promotional website costs under IFRS.
- Capitalizing SaaS configuration costs as an intangible asset under IFRS without control of a separate asset.
- Expensing acquired IPR&D in a business combination, or capitalizing IPR&D with no alternative future use in a US GAAP asset acquisition.
- Failing to write off capitalized costs of abandoned projects.
- Ignoring deferred tax on capitalized development costs.
- Misclassifying amounts repayable under R&D funding arrangements as revenue.
- Omitting aggregate R&D expense disclosures.
- Applying the revaluation model to capitalized development costs without an active market.

**Conclusion**

Research, development, software, and website cost accounting decides which expenditures remain in the income statement and which move to the balance sheet. IFRS capitalizes development costs once six criteria are demonstrated and expenses research costs, whereas US GAAP expenses most R&D and capitalizes only specified software and website costs after defined stages or milestones. The two frameworks therefore diverge in asset recognition, amortization timing, cash flow classification, and impairment reversal. Because capitalization dates, feasibility conclusions, cost tracking, and amortization estimates are discretionary, they require documented evidence, consistent policies, and independent corroboration, and they are a primary area of earnings-management and fraud analysis.

**Related Topics**

- Intangible asset recognition under IAS 38 and ASC 350
- Amortization methods, useful life estimation, and indefinite-lived intangible assets
- Impairment of intangible assets under IAS 36 and ASC 350-30 and ASC 360-10
- Cloud computing and SaaS implementation costs
- Business combination accounting for IPR&D and purchase price allocation
- Borrowing costs and capitalized interest on qualifying intangible assets
- Government grants and R&D tax incentives
- Revenue recognition for software and contract R&D arrangements
- Deferred taxes on capitalized development costs
- Capitalization fraud, labor reclassification schemes, and related-party development transactions
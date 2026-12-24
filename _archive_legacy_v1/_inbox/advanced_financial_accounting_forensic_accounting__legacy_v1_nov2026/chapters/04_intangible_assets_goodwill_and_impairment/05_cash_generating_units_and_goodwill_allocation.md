## Cash Generating Units and Goodwill Allocation


### Scope and Authority Framework

This reference covers how IAS 36 *Impairment of Assets* defines a cash-generating unit (CGU), how acquired goodwill is allocated to CGUs or groups of CGUs for impairment testing, and how that allocation drives the impairment test and the forensic risk profile of goodwill. It also covers loss allocation, reorganizations, disposals, non-controlling interests, corporate assets, disclosures, the comparison with the U.S. GAAP reporting unit model, and the status of the IASB's proposed amendments as of November 2026.

Monetary amounts in the examples are in currency units (CU). Paragraph references are to IAS 36 unless stated. Application depends on facts, jurisdiction-specific endorsement, and the current text of the Standard, so verify specifics against the authoritative source.

### Why Cash-Generating Units Exist

Impairment is assessed by comparing carrying amount with recoverable amount, and recoverable amount is based on cash flows. Many assets (a single machine in a production line, a store fixture, a brand) do not generate cash inflows that are largely independent of other assets. For these, recoverable amount cannot be measured meaningfully at the individual asset level, so IAS 36 shifts the test to the smallest group of assets that does generate independent cash inflows. Goodwill never generates cash flows independently, so it can only be tested as part of a CGU or group of CGUs.

$$CA_{test} = CA_{identifiable\ assets} + G_{allocated} + CA_{corporate,\ allocated}$$



$$\text{Loss} = \max\big(0,\; CA_{test} - RA\big)$$

Where $RA$ is the recoverable amount (the higher of fair value less costs of disposal and value in use) of the CGU or group, and $G_{allocated}$ is goodwill allocated to it.

### Definition and Identification of a CGU

A cash-generating unit is the smallest identifiable group of assets that generates cash inflows that are largely independent of the cash inflows from other assets or groups of assets (para 6).

#### Identification Decision Sequence

```mermaid
flowchart TD
    A["Asset to be tested"] --> B{"Does the asset alone generate largely independent cash inflows?"}
    B -->|Yes| C["Test as an individual asset"]
    B -->|No| D["Find the smallest group generating largely independent inflows"]
    D --> E{"Active market exists for the output of the group?"}
    E -->|Yes| F["Group is a CGU, even if the output is used internally"]
    E -->|No| G["Consider how management monitors operations and decides on continuing or disposing of assets"]
    G --> H["Define the CGU on that basis"]
    F --> I["Apply the same identification consistently from period to period"]
    H --> I
    I --> J["Determine carrying amount: directly attributable and reasonably allocated assets, and any necessary liabilities"]
```

#### Judgment Factors (paras 66 to 73)

| Factor | Guidance |
| --- | --- |
| Independence of cash inflows | The test is independence of inflows, not independence of costs. Shared costs do not by themselves merge CGUs. |
| Active market for output | If an active market exists for the output produced by an asset or group of assets, that asset or group is identified as a CGU, even if some or all of the output is used internally (para 70). |
| Internal transfer prices | If the cash inflows are affected by internal transfer pricing, management's best estimate of the future price(s) that could be achieved in arm's length transactions is used in estimating cash flows (para 70). |
| How management monitors operations | Product lines, businesses, individual locations, districts, or regions may indicate the unit (para 69). |
| How management makes decisions to continue or dispose of assets | A unit that management could decide to close, sell, or continue separately is a stronger CGU candidate (para 69). |
| Consistency | CGUs are identified consistently from period to period for the same asset or types of assets, unless a change is justified (para 72). |

#### Illustrative Scenarios

The following conclusions are illustrative. Each depends on the facts, and judgment applies [Inference].

| Scenario | Likely CGU conclusion | Reasoning |
| --- | --- | --- |
| A retailer operates a chain of stores. Purchasing and branding are centralized, but each store has its own sales, local staff, and a monitored profit and loss. | Each store | Inflows from a store's customers are largely independent of other stores, even though costs are shared. |
| The same retailer's stores in one town share a loyalty scheme and customers move readily between them. | The group of stores in the town may be a single CGU | If closing one store shifts customers to another, inflows are not independent. |
| A bus operator holds an obligation to provide a network of routes, and the routes are cross-subsidized so that individual routes cannot be closed. | The entire network | No route generates independent inflows, because the entity cannot withdraw from unprofitable routes. |
| A manufacturer's Plant X produces an intermediate product that Plant Y consumes. An active market exists for the intermediate product. | Plant X is a CGU, and Plant Y is a CGU | An active market for X's output makes X a CGU even though its output is used internally. |
| A mine and a dedicated railway that serves only the mine. | A single CGU | The railway generates no independent cash inflows. |
| A software company runs a shared cloud platform that serves several product lines, each with its own revenue and customers. | Product lines, if their inflows are largely independent, with the platform treated as a corporate asset or allocated to the units | Platform costs are shared, and the independent revenues drive the CGU definition. |

**Example: Internal Transfer Pricing**

Plant X sells 1,000 units a year to Plant Y at an internal transfer price of CU50. The active market price for the same product is CU60, and management expects an arm's length price of CU58 in the forecast period.

- Cash inflows for Plant X are estimated using CU58 per unit, not CU50, giving CU58,000 in place of CU50,000 per year.
- Plant Y's cash outflows for the input are estimated at the same CU58 per unit.

Cash flows for each CGU are therefore measured on an arm's length basis, which prevents internal pricing from shifting value between units.

#### Carrying Amount of a CGU (paras 75 to 79)

- The carrying amount includes assets that can be attributed directly, or allocated on a reasonable and consistent basis, to the CGU and that will generate the future cash inflows used in determining value in use.
- It excludes recognized liabilities, unless recoverable amount cannot be determined without considering them. A decommissioning obligation is a typical example. When liabilities are included, the cash flows and the carrying amount are treated consistently (para 76).
- Where a CGU's cash flows include working capital, the carrying amount includes the related working capital assets.

#### Corporate Assets (paras 100 to 108)

Corporate assets, such as headquarters buildings or central IT, do not generate independent cash inflows and contribute to more than one CGU.

- If a portion of the carrying amount of a corporate asset can be allocated to a CGU on a reasonable and consistent basis, the CGU is tested including that portion.
- If it cannot, a two-level test applies. First the CGU is tested without the corporate asset. Then the smallest group of CGUs that includes the CGU under review, and to which a portion of the corporate asset can be allocated reasonably and consistently, is tested including the allocated portion.

### Goodwill Allocation Requirements

#### The Core Rule (para 80)

For the purpose of impairment testing, goodwill acquired in a business combination is allocated, from the acquisition date, to each of the acquirer's CGUs, or groups of CGUs, that is expected to benefit from the synergies of the combination. This applies irrespective of whether other assets or liabilities of the acquiree are assigned to those units or groups.

Each unit or group to which goodwill is allocated must:

1. Represent the lowest level within the entity at which goodwill is monitored for internal management purposes, and
2. Not be larger than an operating segment as defined in paragraph 5 of IFRS 8 *Operating Segments*, before aggregation.

Two points follow from the wording:

- **The acquirer's CGUs, not just the acquiree's.** Goodwill may be allocated to the acquirer's pre-existing units that benefit from synergies, including units into which no acquired assets are placed.
- **The operating segment is a ceiling.** The segment level is the highest permissible level. The test is to determine the lowest level that management monitors, and then ensure it is not above the segment level. The Standard's basis for conclusions explains the ceiling was introduced so that an entity would not conclude that a business combination enhancing the value of all its existing CGUs permits goodwill to be tested at the entity level.

#### Groups of CGUs (para 81)

Goodwill sometimes cannot be allocated on a non-arbitrary basis to individual CGUs, but only to groups of CGUs. In that case the lowest level at which goodwill is monitored comprises a number of CGUs to which the goodwill relates but to which it cannot be allocated. References in the Standard to a CGU to which goodwill is allocated are read as including groups of CGUs.

#### Design Intent (para 82)

The Standard states that applying the allocation requirement results in goodwill being tested at a level that reflects the way the entity manages its operations and with which the goodwill would naturally be associated. The development of additional reporting systems is therefore typically not necessary.

#### Foreign Operations (para 83)

The CGU to which goodwill is allocated for impairment testing does not have to coincide with the level at which goodwill is allocated under IAS 21 for measuring foreign currency gains and losses. Goodwill arising on a foreign operation is treated as an asset of that foreign operation under IAS 21 and translated at the closing rate, but is not required to be tested at that same level unless it is also monitored at that level for internal management purposes.

#### Timing of Allocation (para 84)

If the initial allocation cannot be completed before the end of the annual period in which the combination occurs, the allocation must be completed before the end of the first annual period beginning after the acquisition date. The entity discloses the amount of unallocated goodwill and the reasons (para 133).

#### Allocation Flow

```mermaid
flowchart TD
    A["Business combination at the acquisition date"] --> B["Identify acquirer CGUs or groups expected to benefit from the synergies of the combination"]
    B --> C["Determine the lowest level at which goodwill is monitored for internal management purposes"]
    C --> D{"Is that level larger than an operating segment before aggregation?"}
    D -->|Yes| E["Apply the ceiling: allocate at operating segment level or below"]
    D -->|No| F["Use the level identified"]
    E --> G{"Can goodwill be allocated to individual CGUs on a non-arbitrary basis?"}
    F --> G
    G -->|Yes| H["Allocate to individual CGUs"]
    G -->|No| I["Allocate to the group of CGUs"]
    H --> J{"Allocation complete by period end?"}
    I --> J
    J -->|Yes| K["Test at least annually and whenever there is an indication of impairment"]
    J -->|No| L["Complete before the end of the first annual period beginning after the acquisition date and disclose the unallocated amount"]
```

#### Allocation Keys

IAS 36 does not prescribe an allocation method. The key must be reasonable, consistent, and non-arbitrary, and it should reflect how the benefits of the combination are expected to arise.

| Allocation key | Typical use | Considerations |
| --- | --- | --- |
| Relative present value of expected synergies | When a deal model or business case quantifies synergies by unit | Closest to the stated principle, but synergy values are subjective and may be hard to isolate in a budget |
| Relative fair values or recoverable amounts of the benefiting units | When the units are of similar maturity | Embeds current profitability, which may not reflect where the combination creates value |
| Relative revenue, gross margin, or EBITDA | Simple, observable proxies | May misallocate where the benefits are cost synergies in a different unit |
| Relative carrying amounts | Last resort | Weakest link to synergies [Inference: generally harder to defend] |

$$G_i = G \times \frac{w_i}{\sum_{j} w_j}$$

where $G$ is the total goodwill and $w_i$ is the weight chosen for unit $i$.

**Example: Allocation by Expected Synergies**

An acquirer records goodwill of CU600. The business case expects synergies to benefit CGUs A, B, and C. The present values of expected synergies are 150, 90, and 60, which total 300.

| CGU | PV of synergies | Weight | Goodwill allocated (CU) |
| --- | --- | --- | --- |
| A | 150 | 50% | 300 |
| B | 90 | 30% | 180 |
| C | 60 | 20% | 120 |
| **Total** | 300 | 100% | **600** |

Test results at the following year-end:

| CGU | Identifiable net assets (CU) | Goodwill (CU) | Carrying amount (CU) | Recoverable amount (CU) | Headroom / (loss) |
| --- | --- | --- | --- | --- | --- |
| A | 400 | 300 | 700 | 650 | (50) |
| B | 350 | 180 | 530 | 600 | 70 |
| C | 200 | 120 | 320 | 330 | 10 |

CGU A shows an impairment loss of CU50, which is allocated entirely to goodwill (reducing A's goodwill from 300 to 250).

**Output (if A, B, and C were tested together as one group instead)**

| Measure | Amount (CU) |
| --- | --- |
| Combined identifiable net assets | 950 |
| Goodwill | 600 |
| Combined carrying amount | 1,550 |
| Combined recoverable amount | 1,580 |
| Result | Headroom of 30, no impairment loss |

The loss in A is offset by headroom of 70 in B and 10 in C. This offsetting is a practical illustration of why the level of allocation matters.

### Shielding and Why the Level Matters

*Shielding* describes the effect where headroom (the amount by which a business's recoverable amount exceeds the carrying amount of its recognized net assets) in a business combined with the acquired business absorbs any decline in value of the acquired goodwill when the combined business is tested. This can delay the recognition of impairment losses on acquired goodwill.

**Example: Shielding Through Integration**

An acquirer's existing business E has net assets of CU800 and a stand-alone recoverable amount of CU1,100, giving headroom of CU300. It acquires Target T for CU700. T's identifiable net assets are CU500 and goodwill is CU200. After the acquisition, T's business deteriorates and its stand-alone recoverable amount falls to CU450. (Assume values are additive.)

| Allocation scenario | Carrying amount tested (CU) | Recoverable amount (CU) | Result |
| --- | --- | --- | --- |
| Goodwill allocated to combined unit E + T | $800 + 500 + 200 = 1{,}500$ | $1{,}100 + 450 = 1{,}550$ | Headroom of 50, **no loss** |
| Goodwill allocated to T's business | $500 + 200 = 700$ | 450 | Loss of **250**: goodwill 200 written off, 50 allocated to T's other assets (subject to individual floors) |

The economic position is identical in both cases: T is worth CU250 less than was paid and recorded. The allocation level alone determines whether the loss is recognized now or hidden by E's headroom, which falls from CU300 to CU50 in the first scenario.

**Observations:**

- Pre-existing headroom in the acquirer's businesses is a store of value that can absorb acquisition losses.
- The more integrated the acquired business becomes, the more plausible it is that the lowest monitored level moves up. Integration therefore needs to be genuine, not merely asserted to justify a higher allocation level.
- The operating segment ceiling limits, but does not eliminate, the shielding effect.

### Testing CGUs and Groups That Contain Goodwill

#### Frequency and Timing (paras 90 and 96 to 99)

- A CGU or group to which goodwill has been allocated is tested annually, and whenever there is an indication that the unit may be impaired, by comparing its carrying amount (including goodwill) with its recoverable amount.
- The annual test may be performed at any time in the year provided it is performed at the same time every year. Different units may be tested at different times.
- Goodwill allocated to a unit in a combination during the current period is tested before the end of that period.

#### Order of Testing (paras 88, 89, 97, and 98)

When goodwill relates to a CGU but has not been allocated to it (because it is allocated to a group), a bottom-up approach applies:

1. If there is an indication that an individual CGU may be impaired, test the CGU excluding goodwill, and recognize any loss.
2. Then test the smallest group of CGUs that includes that unit and to which goodwill is allocated, comparing carrying amount including goodwill with recoverable amount.

Where a unit contains goodwill plus other assets tested individually (for example, an indefinite-life intangible), the other assets are tested and any loss recognized before the unit including goodwill is tested.

#### Loss Allocation (para 104)

An impairment loss for a CGU (or group) is allocated first to reduce the carrying amount of any goodwill allocated to the unit, and then to the other assets of the unit pro rata to their carrying amounts. Each asset's carrying amount is not reduced below the highest of its fair value less costs of disposal (if determinable), its value in use (if determinable), and zero (para 105).

$$L_i = L_{rem}\times\frac{CA_i}{\sum_j CA_j}
\quad\text{subject to}\quad CA_i - L_i \ge \max\big(FVLCOD_i,\; VIU_i,\; 0\big)$$

#### Corporate Assets in the Test

**Example: Goodwill and Allocated Corporate Asset**

A group has two CGUs. A headquarters building (carrying amount CU100) is allocated to the units in proportion to their identifiable net assets of 600 and 400, so A receives 60 and B receives 40.

|  | CGU A (CU) | CGU B (CU) |
| --- | --- | --- |
| Identifiable net assets | 600 | 400 |
| Goodwill | 100 | 0 |
| Allocated headquarters building | 60 | 40 |
| **Carrying amount for the test** | **760** | **440** |
| Recoverable amount | 700 | 480 |
| Headroom / (loss) | (60) | 40 |

CGU A shows a loss of CU60. The loss is allocated first to goodwill (100 falls to 40), so no loss is allocated to the identifiable assets or to the allocated headquarters building. CGU B has headroom of CU40 and no loss.

#### No Reversal (para 124)

An impairment loss recognized for goodwill is never reversed in a subsequent period. A recovery in the recoverable amount of a unit after a goodwill impairment is generally not recognized. Reversal rules apply to the other assets of the unit, subject to caps. Under IFRIC 10, a goodwill impairment recognized in an interim period is not reversed in a later interim or annual period.

### Non-Controlling Interests (Appendix C)

If a non-controlling interest (NCI) was measured at its proportionate share of the acquiree's identifiable net assets, goodwill is recognized only for the parent's share. The carrying amount of the unit is notionally grossed up for the goodwill attributable to the NCI before being compared with recoverable amount.

$$G_{notional} = \frac{G_{parent}}{p}$$

where $p$ is the parent's ownership percentage.

**Example: Partial Goodwill in a Unit**

A parent owns 70% of a subsidiary CGU. Recognized goodwill (parent's share) is CU210, so notional goodwill is $210 / 0.70 = 300$, of which CU90 is attributable to the NCI. The unit's identifiable net assets have a carrying amount of CU900.

| Measure | Amount (CU) |
| --- | --- |
| Identifiable net assets | 900 |
| Notional goodwill | 300 |
| Carrying amount for the test | 1,200 |
| Recoverable amount | 1,050 |
| Total loss | 150 |
| Allocated to goodwill (notional) | 150 |
| Recognized goodwill loss (parent's 70%) | 105 |
| Unrecognized (relates to the NCI's notional goodwill) | 45 |

Only the parent's portion of the goodwill loss (CU105) is recognized. No loss is allocated to identifiable assets because the notional goodwill (CU300) absorbs the full loss. If a loss were allocated to other assets, it would be split between the parent and the NCI in proportion to their profit-sharing rights.

### Reorganizations and Disposals

#### Reorganizations (para 87)

If an entity reorganizes its reporting structure in a way that changes the composition of one or more CGUs to which goodwill has been allocated, the goodwill is reallocated to the affected units, based on the relative values of the operations within the units affected, unless the entity demonstrates that some other method better reflects the goodwill associated with the reorganized units.

$$G_k^{new} = G \times \frac{V_k}{\sum_m V_m}$$

**Example: Reallocation After Reorganization**

CU240 of goodwill is allocated to a group G. G is reorganized into X and Y. The relative values (recoverable amounts or fair values) are X 600 and Y 400.

| Unit | Relative value | Share | Goodwill reallocated (CU) |
| --- | --- | --- | --- |
| X | 600 | 60% | 144 |
| Y | 400 | 40% | 96 |

A reorganization is also an indicator-assessment point, and it should be examined carefully. Reorganizations that coincide with deteriorating results warrant scrutiny.

#### Disposals (para 86)

When an entity disposes of an operation within a CGU to which goodwill has been allocated, the goodwill associated with the operation is included in the carrying amount of the operation when determining the gain or loss on disposal. It is measured on the basis of the relative values of the operation disposed of and the portion of the unit retained, unless the entity demonstrates that another method better reflects the goodwill associated with the operation disposed of.

$$G_{disposed} = G \times \frac{V_{disposed}}{V_{disposed} + V_{retained}}$$

**Example: Disposal Within a Goodwill-Bearing Unit**

A group of CGUs has goodwill of CU300. An operation within it is sold. The value of the operation sold is CU500 and the value of the retained portion is CU1,500. The operation's net assets have a carrying amount of CU380 and sale proceeds are CU540.

| Item | Amount (CU) |
| --- | --- |
| Goodwill share disposed ($300 \times 500 / 2{,}000$) | 75 |
| Carrying amount including goodwill ($380 + 75$) | 455 |
| Proceeds | 540 |
| **Gain on disposal** | **85** |
| Goodwill retained | 225 |

The retained portion is assessed for indications of impairment after the disposal, and the entity considers whether the remaining goodwill is supported.

### Disclosures Related to CGUs and Goodwill

| Requirement | Content |
| --- | --- |
| Unallocated goodwill (para 133) | If any goodwill acquired in a business combination during the period has not been allocated at the reporting date because the initial accounting is incomplete, disclose the amount and the reasons |
| CGU description (para 130(d)) | For each material impairment loss on a CGU: a description of the unit, the amount of the loss by class of assets and by segment, and any change in aggregation of assets since the previous estimate of recoverable amount |
| Goodwill allocated per unit (para 134(a)) | For each unit or group of units with significant goodwill or indefinite-life intangibles: the carrying amount of goodwill allocated to the unit |
| Key assumptions and sensitivity (para 134) | Basis of recoverable amount, key assumptions, growth rates, discount rates, and, where a reasonably possible change in a key assumption would cause impairment, the headroom and the change needed to eliminate it |
| Aggregated disclosure (para 135) | Where goodwill is allocated across multiple units and the amount allocated to each is not significant, but the aggregate is significant, disclose the aggregate amount, and, if the units share the same key assumptions, disclose the common assumptions |

### Comparison with the U.S. GAAP Reporting Unit Model

| Feature | IAS 36 | U.S. GAAP (ASC 350-20) |
| --- | --- | --- |
| Unit of testing | CGU or group of CGUs | Reporting unit |
| Basis for the unit | Lowest level at which goodwill is monitored for internal management purposes, not larger than an operating segment before aggregation | Operating segment or one level below (a component with discrete financial information regularly reviewed by segment management and with distinct economic characteristics) |
| Concept of groups | Explicit (groups of CGUs when goodwill cannot be allocated to individual units) | Components with similar economic characteristics may be aggregated into one reporting unit |
| Assignment basis | Units expected to benefit from the synergies of the combination | Reporting units expected to benefit from the synergies, with relative fair value used on reorganization |
| Annual test | Required, with no qualitative bypass | Required, with an optional qualitative assessment |
| Measurement | Recoverable amount versus carrying amount | Fair value of the reporting unit versus carrying amount, with the loss capped at goodwill |
| Reversal | Prohibited for goodwill | Prohibited |
| NCI | Full or partial goodwill (choice) | Full goodwill only |

### Forensic Accounting Perspective

CGU definition and goodwill allocation are judgment areas with limited external observability. They materially influence whether impairment is recognized and when.

#### Red Flags and Procedures

| Red flag | Mechanism | Forensic procedure |
| --- | --- | --- |
| Allocation by default to the operating segment | Goodwill sits at the highest permissible level, so headroom elsewhere absorbs losses | Compare the allocation level to internal reporting packs; ask what management actually reviews and decides on |
| Mismatch between the deal rationale and allocation | The board approval and deal model attribute synergies to specific units, but goodwill is allocated elsewhere | Compare the acquisition business case and fairness opinion to the allocation memorandum |
| Allocation to units with high headroom | Goodwill placed in a unit that is expected to remain comfortably above carrying amount | Analyze headroom by unit before and after allocation; test allocation key consistency |
| Frequent or convenient reorganizations | Restructuring of units shortly before an impairment test, followed by relative-value reallocation | Map reorganization dates to test dates and to results deterioration; review the relative-value method |
| Changing CGU definitions after adverse indicators | Units merged to net a loss-making unit against a profitable one | Compare CGU definitions across periods and their documented justification (para 72) |
| Double counting of synergies | The same synergies included in the recoverable amounts of more than one unit | Reconcile synergy cash flows across units and to the deal model |
| Transfer pricing used to shift inflows | Internal prices set to shift profit into units with goodwill or out of loss-making units | Compare internal transfer prices to arm's length market prices (para 70) |
| Corporate asset allocation bias | Corporate assets or costs allocated lightly to units with goodwill | Test the allocation key and the two-level test rationale |
| Inconsistency between segment and impairment disclosures | The segment note and the goodwill note imply different levels of monitoring | Compare the segment note, the CGU note, and the CODM reporting package |
| Sum of recoverable amounts exceeds market-implied value | Aggregate unit values cannot be reconciled to market capitalization plus net debt | Perform a market-implied reasonableness check |

$$\text{Implied ratio} = \frac{\sum RA_{CGU} - \text{Net debt (and other adjustments)}}{\text{Market capitalization}}$$

A ratio materially above 1.0, without a documented control premium or other explanation, suggests that unit-level recoverable amounts may be overstated.

#### Analytic Indicators

- Share of total goodwill held in units with headroom above, say, 50 percent of carrying amount versus units near break-even
- Number of CGUs to which goodwill is allocated relative to the number of acquisitions
- Ratio of goodwill allocated at the operating segment level to goodwill allocated at lower levels, tracked over time
- Frequency of changes to CGU definitions or goodwill allocation
- Gap between segment-level profitability and CGU-level headroom disclosures

#### Evidence Sources

Board approval papers and acquisition models, purchase price allocation reports, allocation memoranda, management reporting packs and CODM information, segment notes, budgets and forecasts approved by management, internal transfer pricing policies, reorganization announcements, valuation specialist reports, and regulator correspondence. Regulators and enforcers have repeatedly highlighted the need for entities to explain the level of goodwill allocation and the key assumptions underlying recoverable amount.

### Current Standard-Setting Developments (as of November 2026)

The IASB's project on goodwill and impairment includes targeted proposals on goodwill allocation. They are not yet part of IAS 36, so the requirements above remain those of the current text.

- The IASB was told that the goodwill impairment test is complex, time-consuming, and costly, and that losses are sometimes recognized too late. It identified management over-optimism and shielding as the two broad reasons for the concern about delay. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)
- The IASB concluded that it was not feasible to design a significantly more effective impairment test at a reasonable cost, and so proposed only targeted improvements. One of these clarifies paragraph 80, because feedback suggested that entities may allocate goodwill to operating segments as a default and that management may not specifically monitor goodwill. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)
- **Proposed changes.** The Exposure Draft proposed replacing the monitoring reference with a reference to the business associated with the goodwill, clarifying that the operating segment limit is a ceiling applied only after the lowest monitored level has been determined, giving limited guidance on what monitoring that business means, and clarifying that goodwill is allocated to groups of CGUs where it cannot be allocated non-arbitrarily to individual CGUs. The proposed text also introduces a stepwise approach: identify the units expected to benefit from the synergies, then determine the lowest level at which management regularly uses financial information to monitor the associated business. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)
- **Illustration of the intent.** A staff example describes an entity that acquires five shops in a region, each an individual CGU with its own monitored financial information. If the synergies are managed and decisions made at regional level, goodwill would be allocated to the group of CGUs at the regional level, not to each shop. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)
- **Feedback.** Many respondents agreed the proposal could reduce shielding. Many disagreed and said it would have a limited effect, and a few said it could raise costs by moving allocation to lower levels. Many asked for more guidance and examples. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)
- **Redeliberation.** In December 2025 the staff recommended retaining the proposal with some wording changes, separating the requirement about how synergy-related financial information is considered, and not providing comprehensive or industry-specific guidance. The IASB subsequently made tentative decisions to retain the proposals on clarifying how goodwill is allocated to CGUs. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)[ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/july/iasb/ap18b-whether-retain-other-proposals.pdf)
- **Timing.** Earlier staff plans had expected final amendments in the fourth quarter of 2026. At its meeting on 23 September 2026, the IASB discussed disclosures about the subsequent performance of a business combination and was not asked to make decisions. [Unverified: no final amendment had been located at the time of writing, and the timing and transition provisions remain subject to IASB decisions.] [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/november/ac/ap4-update-iasb-activities.pdf)[ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/goodwill-and-impairment.html)

Entities should monitor the project. If the amendments are issued as proposed, entities that currently default to the operating segment level may need to re-evaluate allocation and could test at lower levels [Inference: the effect will vary with each entity's current practice].

### Practical Documentation Checklist

- CGU identification memorandum, including the factors considered and consistency with prior periods
- Evidence of active markets for intermediate outputs and the basis for transfer prices
- Goodwill allocation memorandum for each business combination: synergy rationale, allocation key, units benefiting, monitoring level, and operating segment ceiling check
- Mapping of goodwill to management reporting packs and to the CODM's segment information
- Treatment of corporate assets: allocation basis or two-level test
- Reorganization and disposal reallocations, with the relative-value computations
- Tracking of unallocated goodwill and the completion deadline
- Headroom, sensitivity, and break-even analysis by unit
- Reconciliation of aggregate recoverable amounts to market capitalization
- Disclosure drafting for paragraphs 130, 133, 134, and 135

### Common Pitfalls

- Treating the operating segment as the default allocation level instead of a ceiling
- Allocating goodwill only to the acquiree's units, ignoring the acquirer's units that benefit
- Allocating on an arbitrary basis, or using different keys for different deals without justification
- Redefining CGUs to net losses against headroom
- Using transfer prices that depart from arm's length estimates in unit cash flows
- Double counting synergies across units
- Reallocating after a reorganization without relative-value support
- Failing to complete the initial allocation by the end of the first annual period after the acquisition date
- Not testing the individual unit before the group when an indication exists
- Ignoring the notional goodwill gross-up when the NCI was measured at proportionate share
- Reversing a goodwill impairment loss
- Omitting the aggregated or per-unit disclosures required for goodwill

**Key Points**

- A CGU is the smallest identifiable group of assets generating cash inflows largely independent of other assets. An active market for output makes a group a CGU even if the output is used internally.
- CGU identification must be consistent across periods and reflect how management monitors operations and makes continuation or disposal decisions.
- Goodwill is allocated from the acquisition date to the acquirer's CGUs or groups of CGUs expected to benefit from the synergies, at the lowest level at which it is monitored for internal management purposes, and never above an operating segment before aggregation.
- Groups of CGUs are used when goodwill cannot be allocated to individual CGUs on a non-arbitrary basis.
- The level of allocation determines the amount of headroom available to absorb a loss, so a higher level can shield goodwill impairment.
- Losses are allocated first to goodwill, then to other assets pro rata, subject to individual asset floors, and goodwill impairment is never reversed.
- Reorganizations and disposals require reallocation or derecognition of goodwill on a relative value basis, unless a better method is demonstrated.
- The IASB has proposed targeted clarifications of the allocation requirements, but they were not final as of the date of this reference.

**Conclusion**

Goodwill allocation and CGU identification are where accounting judgment, management structure, and impairment outcomes meet. The same acquisition and the same economics can produce an immediate loss or none, depending on the level at which goodwill is tested. Practitioners need to document how the business associated with the goodwill is actually managed, and forensic examiners should test whether the recorded allocation matches the deal rationale, internal reporting, and the pattern of headroom.

**Related Topics**

- Impairment testing under IAS 36: value in use, fair value less costs of disposal, and discount rates
- Business combinations under IFRS 3 and purchase price allocation
- Operating segments under IFRS 8 and the chief operating decision maker
- Non-controlling interests: full versus partial goodwill
- Goodwill and reporting units under U.S. GAAP (ASC 350-20)
- Corporate asset allocation and the two-level impairment test
- Goodwill and foreign operations under IAS 21
- Intangible assets with indefinite useful lives under IAS 38
- Impairment of right-of-use assets and lease liabilities in CGU tests
- Earnings management through impairment timing and reorganizations
- IASB project on Business Combinations—Disclosures, Goodwill and Impairment
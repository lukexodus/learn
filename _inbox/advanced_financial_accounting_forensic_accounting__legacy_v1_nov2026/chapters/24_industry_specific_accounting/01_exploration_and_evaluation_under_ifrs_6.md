## Exploration and Evaluation under IFRS 6


### Scope and Purpose

IFRS 6 *Exploration for and Evaluation of Mineral Resources* sets the financial reporting rules for the early life of extractive projects. Mineral resources are minerals, oil, natural gas and similar non-regenerative resources. The standard does not prescribe one accounting policy. It is a limited-scope, interim standard that lets entities keep their existing policies for recognizing and measuring exploration and evaluation (E&E) expenditures, with a few safeguards. Those safeguards cover:

- Classification of E&E assets as tangible or intangible.
- Reclassification when feasibility is demonstrated.
- Impairment testing, with E&E-specific indicators and a modified cash-generating unit (CGU) level.
- Disclosure.

Because policy choice is wide, E&E is a high-risk area for forensic accounting. Management discretion over what is capitalized, when an asset is tested for impairment, and when it moves into development determines reported profit, operating cash flow and leverage.

| Dimension | Summary |
| --- | --- |
| Standard | IFRS 6 (issued December 2004; effective for annual periods beginning on or after 1 January 2006) |
| Applies to | E&E expenditures incurred after legal rights to explore a specific area are obtained and before technical feasibility and commercial viability are demonstrable |
| Not addressed | Pre-licence activity, development phase and production phase (other IFRS apply) |
| Key related standards | IAS 16, IAS 38, IAS 36, IAS 37, IAS 23, IAS 8, IFRS 8, IFRS 11, IFRS 16 |
| Industry classification frameworks | PRMS (petroleum), JORC Code, NI 43-101 and SEC S-K 1300 (mining) |

Paragraph references below follow the IFRS 6 text as commonly cited. Confirm them against the current IFRS Foundation text before citing in an engagement.

**Status of the standard.** The IASB completed its extractive activities research project in December 2023 and did not propose to replace or amend IFRS 6 as a result, so the interim standard remains in force [Unverified: confirm no later IASB reactivation]. IFRS 18 *Presentation and Disclosure in Financial Statements* is effective for annual periods beginning on or after 1 January 2027. It changes the structure of the statement of profit or loss, so E&E write-offs and impairments will need mapping to the new categories [Inference: E&E expenses are expected to fall in the operating category absent an investing main business activity].

### The Extractive Activity Lifecycle and the Boundaries of IFRS 6

```mermaid
flowchart LR
    A["Pre-licence activity"] -->|"Legal rights to explore obtained"| B["Exploration and evaluation phase (IFRS 6)"]
    B --> C{"Technical feasibility and commercial viability demonstrable?"}
    C -- "No" --> D["Continue E&E, test for impairment when indicators arise"]
    D --> B
    C -- "Yes" --> E["Impairment test before reclassification (IAS 36)"]
    E --> F["Reclassify out of E&E"]
    F --> G["Development phase (IAS 16 / IAS 38)"]
    G --> H["Production phase (depreciation or depletion, IFRIC 20 for stripping)"]
    A -. "Outside IFRS 6; expense unless another policy qualifies" .-> X["Expense as incurred"]
    D -. "Right expires, no further spend, dry result" .-> Y["Write off or impair"]
```

**Scope boundaries (IFRS 6.4)**

- **Before** the entity has obtained legal rights to explore a specific area: IFRS 6 does not apply. Such pre-licence costs are normally expensed, because they usually fail the recognition criteria in other standards.
- **After** technical feasibility and commercial viability of extracting a resource are demonstrable: IFRS 6 does not apply, and the asset is reclassified.

**Key Points**

- Between those two boundaries the entity chooses an accounting policy for which expenditures are capitalized as E&E assets, and applies it consistently.
- E&E assets are **not depreciated or depleted** while they remain classified as E&E. Costs left in this category avoid amortization expense, which is a recurring manipulation point.
- Obligations for removal and restoration incurred through E&E activity are accounted for under IAS 37 (IFRS 6.11).

### Recognition and Measurement

#### Temporary Exemption (IFRS 6.7)

IFRS 6 exempts an entity from applying IAS 8 paragraphs 11 and 12 (the hierarchy that points to the Conceptual Framework and other standards) when developing policies for recognition and measurement of E&E assets. The entity still applies IAS 8 paragraph 10, so the policy must produce information that is relevant and reliable. The exemption does not cover impairment, which IAS 36 and IFRS 6 govern.

#### Initial Measurement at Cost (IFRS 6.8 and 6.9)

The entity sets a policy on which expenditures are included and considers the degree to which an expenditure can be associated with finding specific mineral resources. The standard lists examples, and the list is not exhaustive:

- Acquisition of rights to explore.
- Topographical, geological, geochemical and geophysical studies.
- Exploratory drilling.
- Trenching.
- Sampling.
- Activities related to evaluating technical feasibility and commercial viability.

Development expenditures are **not** recognized as E&E assets (IFRS 6.10). They are assessed under the Conceptual Framework and IAS 38 or IAS 16.

#### Common Accounting Policy Approaches

| Approach | Core idea | Typical users |
| --- | --- | --- |
| Successful efforts (SE) | Capitalize licences and exploratory wells pending evaluation; expense geological and geophysical (G&G) costs and costs of unsuccessful wells | Many oil and gas entities |
| Full cost (FC) | Capitalize all exploration costs in a cost pool (often country-level) and recover through production | Some oil and gas entities |
| Area-of-interest (AOI) | Capitalize costs by identifiable area while rights are current and either recoupment is expected or evaluation is incomplete | Many mining entities |
| Expense as incurred | No E&E asset recognized | Entities with conservative policy; also fallback when criteria are not met |

These categories describe common practice rather than formal IFRS 6 options. IFRS 6 permits any policy that meets IAS 8 paragraph 10, subject to the stated limits.

#### Worked Example: Successful Efforts vs. Full Cost

An entity acquires a licence for USD 4.0m, runs a seismic survey costing USD 2.5m, and drills five exploratory wells at USD 6.0m each (USD 30.0m). Two wells find potentially commercial hydrocarbons, and three are dry. Figures are in USD millions.

| Item | Successful efforts | Full cost |
| --- | --- | --- |
| Licence | Capitalize 4.0 | Capitalize 4.0 |
| Seismic (G&G) | Expense 2.5 | Capitalize 2.5 |
| Dry wells (3 × 6.0) | Expense 18.0 | Capitalize 18.0 |
| Successful wells (2 × 6.0) | Capitalize 12.0 | Capitalize 12.0 |
| **Capitalized E&E** | **16.0** | **36.5** |
| **Expensed** | **20.5** | **0.0** |
| Cash-flow classification of E&E spend | 16.0 investing, 20.5 operating if expensed | 36.5 investing |

Both policies spend the same total of 36.5, so the difference is entirely one of timing and classification. Under full cost, reported pre-tax profit in year one is 20.5 higher, operating cash flow is 20.5 higher, and total assets are 20.5 higher.

The capitalization rate and drilling success rate are useful analytics:

$$\text{Capitalization rate} = \frac{\text{E\&E capitalized}}{\text{Total E\&E expenditure}}$$

Here the rate is $16.0 / 36.5 = 43.8\%$ under successful efforts and 100% under full cost. The success rate is $2/5 = 40\%$, and the exploration cost per successful well is $36.5/2 = 18.25$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" role="img" aria-label="Capitalized versus expensed E&amp;E under two policies">
<title>Capitalized vs. Expensed E&amp;E by Policy (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Capitalized vs. Expensed E&amp;E by Policy (svg_diagram) - USD millions</text>
<rect x="470" y="40" width="14" height="14" fill="#4c78a8" />
<text x="490" y="52" font-size="12" fill="currentColor">Capitalized</text>
<rect x="580" y="40" width="14" height="14" fill="#e15759" />
<text x="600" y="52" font-size="12" fill="currentColor">Expensed</text>
<line x1="60" y1="320" x2="680" y2="320" stroke="#888" stroke-width="1" />
<rect x="120" y="210.4" width="70" height="109.6" fill="#4c78a8" />
<text x="155" y="202" text-anchor="middle" font-size="13" fill="currentColor">16.0</text>
<rect x="210" y="179.6" width="70" height="140.4" fill="#e15759" />
<text x="245" y="171" text-anchor="middle" font-size="13" fill="currentColor">20.5</text>
<text x="200" y="345" text-anchor="middle" font-size="13" fill="currentColor">Successful efforts</text>
<rect x="400" y="70" width="70" height="250" fill="#4c78a8" />
<text x="435" y="62" text-anchor="middle" font-size="13" fill="currentColor">36.5</text>
<rect x="490" y="319" width="70" height="1" fill="#e15759" />
<text x="525" y="311" text-anchor="middle" font-size="13" fill="currentColor">0.0</text>
<text x="480" y="345" text-anchor="middle" font-size="13" fill="currentColor">Full cost</text>
<text x="360" y="368" text-anchor="middle" font-size="12" fill="currentColor">Same total spend of 36.5; only timing and classification differ</text>
</svg>

#### Tangible vs. Intangible Classification (IFRS 6.15 and 6.16)

The entity classifies E&E assets according to their nature and applies the classification consistently.

- Drilling rights and exploration licences are typically intangible.
- Vehicles and drilling rigs are tangible.
- When a tangible asset is consumed in developing an intangible asset, the consumption (for example, depreciation of a rig during drilling) forms part of the intangible asset's cost. Using a tangible asset this way does not turn it into an intangible asset.

#### Measurement After Recognition (IFRS 6.12)

The entity applies either the cost model or the revaluation model (the IAS 16 model for tangible assets or the IAS 38 model for intangibles), consistent with the classification. The cost model is far more common in practice. The revaluation model for intangibles requires an active market, which is rarely available for exploration assets.

#### Removal and Restoration Obligations

A well drilled or site disturbed during exploration may create a legal or constructive obligation. Under IAS 37 the provision is measured at the present value of expected outflows, and the offsetting debit goes to the related E&E asset where the cost is part of that asset.

**Example**

Undiscounted restoration cost is USD 1.5m, expected in five years, at a 4% discount rate:

$$PV = \frac{1.5}{(1.04)^5} = 1.233$$

```plaintext
Recognition:
  Dr Exploration and evaluation asset (tangible)    1.233
      Cr Provision for restoration                           1.233

Year 1 unwinding (4% x 1.233 = 0.049):
  Dr Finance cost (unwinding of discount)           0.049
      Cr Provision for restoration                           0.049
```

#### Borrowing Costs and Other Interactions

- **IAS 23:** E&E assets can qualify for borrowing cost capitalization only if they take a substantial period to get ready for their intended use. Applying this to E&E needs judgment.
- **IFRS 16:** Leased rigs and equipment used in E&E raise questions of whether lease depreciation is capitalized into E&E cost.
- **IFRS 11:** In joint operations (typical in oil and gas joint operating agreements), each party recognizes its share of assets, liabilities, revenue and expenses, which includes its share of E&E.
- **Farm-ins and farm-outs:** IFRS 6 does not address them, so practice varies. Commonly the farmee capitalizes its costs including the carried portion, and the farmor records no cost for costs borne by the farmee, with any gain recognized only to the extent cash consideration exceeds the carrying amount [Inference: practice varies; policy must be disclosed and applied consistently].

### Impairment (IFRS 6.18 to 6.21)

#### Trigger and Standard

E&E assets are assessed for impairment when facts and circumstances suggest the carrying amount may exceed the recoverable amount. When that happens, the loss is measured, presented and disclosed under IAS 36. Recoverable amount is the higher of fair value less costs of disposal (FVLCD) and value in use (VIU):

$$RA = \max(\text{FVLCD},\ \text{VIU}), \qquad \text{Impairment loss} = \max(0,\ CA - RA)$$

For E&E assets only, IFRS 6.20's list of indicators replaces the IAS 36 paragraphs 8 to 17 identification approach.

#### Impairment Indicators (IFRS 6.20)

| Indicator | Typical evidence |
| --- | --- |
| (a) The period for which the entity has the right to explore has expired or will expire in the near future and is not expected to be renewed | Licence register, regulator correspondence, renewal applications |
| (b) Substantive expenditure on further E&E in the area is neither budgeted nor planned | Approved budget, work programme, board papers |
| (c) E&E has not led to discovery of commercially viable quantities and the entity has decided to discontinue | Well results, management decisions, relinquishment notices |
| (d) Sufficient data indicate that, although development is likely to proceed, the carrying amount is unlikely to be recovered in full from development or sale | Feasibility study economics, reserve estimates, farm-out bids |

The list is not exhaustive. Commodity price declines, adverse changes in fiscal terms, loss of financing and partner withdrawal can also indicate impairment.

#### Level of Testing (IFRS 6.21)

The entity sets a policy for allocating E&E assets to CGUs or groups of CGUs for impairment testing. Each unit or group must not be larger than an operating segment determined under IFRS 8. This grouping policy can dilute or concentrate impairment, which is why its consistency and documentation matter.

#### Worked Example: Licence Expiry (Impairment Triggered)

Block X carries USD 16.0m (licence 4.0 plus two successful wells 12.0). The licence expires in six months and the entity will not renew it. A third party offers USD 5.0m for the interest, and costs of disposal are USD 0.3m. No future cash flows can be estimated, so VIU cannot be determined.

$$RA = 5.0 - 0.3 = 4.7, \qquad \text{Loss} = 16.0 - 4.7 = 11.3$$

```plaintext
  Dr Impairment of exploration and evaluation assets    11.3
      Cr Exploration and evaluation assets                      11.3
```

If the entity expected nothing from the interest, the write-off would equal the full 16.0.

#### Worked Example: Reclassification After Feasibility Is Demonstrated

Block Y carries USD 22.0m of E&E. A feasibility study is complete, reserves are classified as commercial, financing is secured and the board approves development. Before reclassification, the entity tests for impairment. The block's VIU, based on development and production cash flows, is USD 31.0m, so no impairment arises.

```plaintext
  Dr Property, plant and equipment: assets under development    22.0
      Cr Exploration and evaluation assets                              22.0
```

After reclassification the asset follows IAS 16 or IAS 38, and depreciation or depletion begins when it is ready for use.

#### Evidence That Feasibility and Viability Are Demonstrable

IFRS 6 does not define "demonstrable". Practice relies on a combination of evidence:

| Evidence | Forensic question |
| --- | --- |
| Reserve or resource classification (for example, PRMS "justified for development", JORC or NI 43-101 reserves) | Was classification by a qualified, independent person, and does it match what was booked? |
| Approved feasibility study or field development plan | Do the assumptions (prices, costs, recoveries) fall within market ranges? |
| Board or management commitment to develop (final investment decision) | Do minutes and capital budgets support it? |
| Permits, environmental approvals, offtake and financing | Are any approvals outstanding that could prevent development? |

### Presentation and Disclosure (IFRS 6.22 to 6.25)

The entity discloses information that identifies and explains amounts recognized from E&E. Specifically:

- Accounting policies for E&E expenditures, including recognition of E&E assets.
- Amounts of assets, liabilities, income and expense, and operating and investing cash flows arising from E&E.
- E&E assets treated as a separate class, with the IAS 16 or IAS 38 disclosures (movement reconciliation, depreciation methods, impairment) according to classification.

Judgments (for example, the capitalization policy, CGU grouping, when viability is demonstrable) and estimation uncertainty are also disclosed under IAS 1.

### IFRS vs. Other Frameworks

| Topic | IFRS 6 | US GAAP (oil and gas) | US GAAP (mining) |
| --- | --- | --- | --- |
| Policy choice | Wide; continues existing policy if IAS 8.10 is met | SE or FC (ASC 932) | Exploration costs expensed until reserves are established (ASC 930) |
| Amortization of E&E assets | None until reclassified | Depends on policy; FC pools are depleted | Not applicable while expensed |
| Impairment | IAS 36 with E&E indicators | SE: asset-level; FC: ceiling test | Varies |
| Revaluation | Permitted in principle | Not permitted | Not permitted |

### Forensic Accounting Applications

#### Risk Matrix

| Area | Scheme | Indicators |
| --- | --- | --- |
| Capitalization | Capitalizing non-qualifying costs (general overhead, pre-licence costs, development costs) | Capitalization rate far above peers, salaries and overhead charged to licences without time records |
| Amortization avoidance | Leaving development or producing assets in E&E | Production revenue while the asset is still labelled E&E; no depreciation on assets in use |
| Delayed impairment | Carrying dry or expired assets | Expired licences with positive carrying value; wells suspended for years; no expenditure for 24 months or more |
| Reclassification games | Reclassifying to development before testing, or to avoid write-off | Reclassification near period-end; impairment test skipped or based on unsupported cash flows |
| Reserve and resource inflation | Overstated reserves to support carrying values | Reserve reports from non-independent experts; resources booked without technical support |
| Sample or data manipulation | Fabricated drilling or assay data | Results not reproducible, chain-of-custody gaps, results inconsistent with regional geology |
| Related-party licences | Acquiring licences from insiders at inflated prices | Price far above recent arm's-length transactions, sellers linked to management |
| Share-based acquisitions | Overvaluing licences purchased with shares | Valuation relies on a thinly traded share price |
| CGU grouping | Grouping E&E assets with strong CGUs to mask impairment | CGU definition changes without business rationale |
| Cash-flow classification | Shifting spend to investing activities | Operating cash flow improves in the year policy or capitalization changes |
| Farm-out gains | Recognizing gains on carries without support | Gains on E&E transactions at the point of signing, not completion |
| Provisions | Understating restoration obligations | Provision not updated for drilling activity, discount rate inconsistent |

**Illustrative public cases (details as publicly reported and approximate)**

- **Bre-X Minerals (1997):** The Busang gold prospect in Indonesia was promoted on assay results later shown to be salted samples, a classic exploration data fraud.
- **Shell (2004):** The company reduced reported proved oil and gas reserves by a large amount after finding earlier bookings did not meet the applicable guidelines. This shows how reserve estimates feed directly into asset valuation and reporting.

#### Core Forensic Procedures

1. **Obtain the licence register.** Compare each licence's term, expiry and renewal status to the E&E sub-ledger. Positive balances on expired licences are red flags.
2. **Trace capitalized costs.** Agree samples to drilling authorizations for expenditure (AFEs), joint interest billings (JIBs), invoices and contracts. Test capitalized salaries and overhead against time records and the stated policy.
3. **Test cut-off and classification.** Confirm that pre-licence costs and development costs are not in E&E, and that depletion starts when production begins.
4. **Review suspended wells.** Obtain well status, results and plans for each suspended well, and test whether continued capitalization is supported.
5. **Examine impairment indicator assessments.** Compare management's indicator memo with budgets, board minutes, regulator correspondence and commodity price movements.
6. **Recompute impairment.** Rebuild recoverable amounts using independent price decks, cost estimates and discount rates, and test CGU allocation policy.
7. **Validate technical evidence.** Review the competent person's report, test independence and qualifications, and compare booked reserves or resources to the report.
8. **Test related-party and share-based transactions.** Obtain independent valuations, compare prices to arm's-length benchmarks, and examine the vendors' ownership.
9. **Test cash-flow presentation.** Reconcile E&E expenditure to operating and investing cash flows and to the IFRS 6.24 disclosure.
10. **Perform peer analytics.** Compare capitalization rates, E&E to total assets, write-off frequency, and drilling success rates to peers.

#### Example: Expired Licences and Dormant Balances (SQL)

```sql
-- Flag licences with carrying value that are expired or soon to expire,
-- or have had no spend for 24 months. Table and column names are illustrative;
-- adapt to the entity's ledger and licence register.
SELECT l.licence_id,
       l.expiry_date,
       l.renewal_status,
       a.carrying_amount,
       MAX(t.posting_date)                       AS last_spend_date,
       CURRENT_DATE - MAX(t.posting_date)        AS days_since_spend
FROM   licence_register l
JOIN   ee_assets a        ON a.licence_id = l.licence_id
LEFT JOIN ee_transactions t ON t.licence_id = l.licence_id
WHERE  a.carrying_amount > 0
GROUP  BY l.licence_id, l.expiry_date, l.renewal_status, a.carrying_amount
HAVING l.expiry_date < CURRENT_DATE + INTERVAL '12 months'
    OR (CURRENT_DATE - MAX(t.posting_date)) > 730
ORDER  BY a.carrying_amount DESC;
```

#### Example: Capitalization Rate Screen (Python)

```python
import pandas as pd

# Columns (illustrative): entity, year, ee_capitalized, ee_total_spend
df = pd.read_csv("ee_peers.csv")
df["cap_rate"] = df["ee_capitalized"] / df["ee_total_spend"]

# Compare each entity-year to the peer mean and standard deviation for that year
stats = df.groupby("year")["cap_rate"].agg(["mean", "std"]).rename(
    columns={"mean": "peer_mean", "std": "peer_std"})
df = df.merge(stats, on="year")
df["z"] = (df["cap_rate"] - df["peer_mean"]) / df["peer_std"]

# Flag capitalization rates more than two standard deviations above peers;
# the threshold is a screening judgment, not a bright line
flags = df[df["z"] > 2][["entity", "year", "cap_rate", "peer_mean", "z"]]
print(flags.sort_values("z", ascending=False))
```

**Output** (illustrative format only; values depend on the data supplied)

```plaintext
    entity  year  cap_rate  peer_mean     z
12  Co-D    2026     0.97       0.46    2.41
```

A high capitalization rate can reflect a legitimate full-cost policy, so the screen compares like with like (same policy, same activity mix) and treats a flag as a lead requiring document-level corroboration.

#### Control Framework

| Risk | Control | Test |
| --- | --- | --- |
| Non-qualifying capitalization | Written policy specifying eligible costs, authorization for each project | Sample costs to AFEs and invoices; test overhead allocations |
| Delayed impairment | Periodic indicator review with documented sign-off | Re-perform the IFRS 6.20 assessment, compare to licence register |
| Reclassification | Formal feasibility gate with technical, financial and board approval | Inspect gate documents; confirm impairment test preceded reclassification |
| Technical evidence | Independent competent person for reserve and resource reports | Test qualifications, independence and consistency with booked amounts |
| Related parties | Related-party transaction policy and independent valuation | Compare prices to benchmarks; examine ownership of counterparties |
| Cash-flow classification | Mapping of expenditure to cash-flow categories | Reconcile E&E spend to the cash flow statement |

**Conclusion**

IFRS 6 is deliberately permissive. It protects a wide range of existing practices but requires disciplined boundaries (licence in hand before E&E, no development costs, impairment test before reclassification) and E&E-specific impairment indicators. For forensic work, the standard concentrates risk in management judgments: what to capitalize, when to test for impairment, at what level, and when feasibility is demonstrable. The most reliable evidence comes from outside the ledger (licence registers, regulator correspondence, well and assay records, independent technical reports) and from recomputing capitalization, impairment and classification from source data.

**Related Topics**

- IAS 36 impairment testing: recoverable amount, CGU allocation and cash flow forecasting
- IAS 16 and IAS 38 accounting for development assets and depletion
- IAS 37 provisions for decommissioning and restoration
- IFRIC 20 stripping costs in the production phase of surface mining
- IFRS 11 joint operations and oil and gas joint operating agreements
- Reserve and resource classification (PRMS, JORC, NI 43-101, SEC S-K 1300)
- IFRS 18 presentation and E&E expense classification
- Farm-in and farm-out accounting practices
- Fraud in mineral exploration: data integrity, assay chain of custody
- US GAAP oil and gas accounting (ASC 932) and mining (ASC 930) compared with IFRS 6

Sources:

- [IFRS Foundation: Extractive Activities project](https://www.ifrs.org/projects/projects/extractive-activities)
- [IASB summarises its completed project on extractive activities](https://www.ifrs.org/news-and-events/news/2023/12/iasb-summarises-its-completed-project-on-extractive-activities/)
- [BDO Australia: No changes to accounting for extractive activities](https://www.bdo.com.au/en-au/blogs/corporate-reporting/no-changes-to-accounting-for-extractive-activities)
- [BDO: An overview of IFRS 6 (2024-25)](https://bdo.global/getmedia/2260c6a7-7d4d-4919-9e0b-0c14ce7a6aa8/IFRS-AS-IP-An-overview-of-IFRS-6-2024-25.pdf)
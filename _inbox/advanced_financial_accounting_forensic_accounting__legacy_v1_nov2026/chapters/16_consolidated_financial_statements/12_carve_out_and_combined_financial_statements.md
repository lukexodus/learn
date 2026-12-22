## Carve Out and Combined Financial Statements


### Purpose and Scope

Carve-out and combined financial statements answer a recurring question in advanced financial accounting: how do you produce reliable historical financial statements for a reporting entity that is not a legal entity, or that has no parent-subsidiary link among its components?

- **Carve-out financial statements** present the historical results, financial position, and cash flows of a business (a division, subsidiary, product line, or group of assets and liabilities) that has been "carved out" of a larger parent. The business never reported on a stand-alone basis, so its statements are derived from the parent's accounting records.
- **Combined financial statements** aggregate the financial statements of two or more entities under common control or common management, where no entity in the group holds a controlling financial interest in the others.

Forensic accountants care about both because the numbers rest heavily on allocations, management judgment, and intercompany relationships. Those are the areas where earnings can be flattered, liabilities left out, and transaction values inflated.

**Scope note:** Authoritative guidance (ASC, SEC staff guidance, IFRS) is revised periodically. Verify the current text before relying on any citation below. Accounting outcomes depend on facts, jurisdiction, and the specific transaction.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Parent / Seller** | The entity whose records contain the business being carved out |
| **Carve-out entity (Business)** | The division, subsidiary, or collection of assets, liabilities, and operations that is the reporting entity |
| **Reporting perimeter** | The set of revenue, costs, assets, liabilities, and cash flows deemed to belong to the carve-out entity |
| **Net parent investment (NPI)** | The residual equity of a carve-out entity, equal to assets less liabilities, which absorbs net income and all transactions with the parent |
| **Predecessor** | The prior owner or operator of a business whose financial statements are presented for periods before a registrant's new capital structure takes effect (a term used in SEC rules) |
| **Common control** | Ultimate control of the combining entities by the same party or parties, both before and after a transaction |
| **Intercompany transactions** | Sales, loans, charges, and other flows among the entities in the reporting group (combined) or between the carve-out entity and the parent (carve-out) |
| **Stand-alone costs** | The costs the business would incur operating independently (as distinct from costs allocated from a parent) |
| **Transition services agreement (TSA)** | A contract under which the seller provides services to the separated business for a limited period after separation |

---

### Consolidated, Combined, and Carve-Out Statements Compared

| Dimension | Consolidated | Combined | Carve-Out |
| --- | --- | --- | --- |
| **Basis for aggregation** | Controlling financial interest (voting or variable interest model) | Common control or common management | Management-defined perimeter within a larger entity |
| **Parent-subsidiary link** | Required | Not required | Business is part of the parent; the perimeter may not align with legal entities |
| **Investment elimination** | Parent's investment eliminated against subsidiary equity | None; equity of the components is aggregated | None; residual equity is net parent investment |
| **Intercompany eliminations** | Yes | Yes, among combined entities | Transactions with the parent are generally retained as related-party transactions (not eliminated) |
| **Cost allocations** | Rare | Possible, if shared costs exist | Central feature |
| **Typical triggers** | Ownership above the control threshold | Sister companies, PE portfolio groupings, pre-IPO reorganizations | Spin-offs, equity carve-out IPOs, divestitures, and acquirer reporting of significant acquired businesses |
| **Principal risk** | Scope of consolidation | Eliminating intercompany items completely | Completeness of costs and liabilities, and reasonableness of allocations |

```mermaid
flowchart TD
    A["Reporting group or business to be presented"] --> B{"Does one entity hold a controlling financial interest in the others?"}
    B -- "Yes" --> C["Consolidated financial statements"]
    B -- "No" --> D{"Are the entities under common control or common management?"}
    D -- "Yes" --> E["Combined financial statements<br/>aggregate components, eliminate intercompany balances"]
    D -- "No" --> F{"Is the business a division or lesser component of a larger legal entity?"}
    F -- "Yes" --> G["Carve-out financial statements<br/>derive from parent records, allocate shared items"]
    F -- "No" --> H["Evaluate whether separate statements or another basis apply"]
```

---

### Authoritative Framework

#### US GAAP

| Topic | Source | Relevance |
| --- | --- | --- |
| Combined statements of commonly controlled entities | ASC 810-10-55-1B | Combined statements may be more meaningful than separate statements for entities under common control or common management |
| Transfers among entities under common control | ASC 805-50 (initial measurement at carrying amounts; retrospective adjustment of prior-period comparatives) | Receiving entity records transferred net assets at the transferor's carrying amounts |
| Spin-offs | ASC 505-60 and ASC 845-10-30 | Pro rata spin-offs to owners are generally recorded at carrying amount |
| Income taxes for members of a consolidated tax group | ASC 740-10-30-27 through 30-31 and ASC 740-10-50-17 | Allocation methods and disclosure for separately issued statements |
| Goodwill assigned to reporting units; disposals | ASC 350-20 (assignment, and relative fair value on disposal of part of a reporting unit) | Determines goodwill included in the perimeter |
| Discontinued operations and held for sale | ASC 205-20 and ASC 360-10 | Classification when the seller disposes of a component |
| Segment reporting, related parties, subsequent events | ASC 280, ASC 850, ASC 855 | Carve-out disclosures |
| Stock compensation, pensions, leases, contingencies | ASC 718, ASC 715, ASC 842, ASC 450 | Allocation and perimeter questions for parent-sponsored arrangements |

#### SEC Requirements (registrants and those filing with the SEC)

- **SAB Topic 1.B** addresses financial statements of subsidiaries, divisions, or lesser business components of another entity. It covers:
  - Reflecting all costs of doing business, including expenses paid or incurred by the parent for the business.
  - Allocation of those costs on a reasonable basis, with disclosure.
  - Capital structure and dividends.
  - Income taxes, presented on a separate-return basis.
  - Other matters, including pro forma and per-share presentation.
- **Regulation S-X, Rules 3-01 and 3-02** set the periods required in registration statements.
- **Regulation S-X, Rule 3-05 and Rule 1-02(w)** require audited financial statements of significant acquired businesses, which are frequently carve-out statements. Significance is measured by investment, asset, and income tests. Some acquisitions, typically those where full stand-alone statements are not meaningful, may qualify for abbreviated statements (such as revenues and direct expenses) under SEC staff practice. [Inference: eligibility is facts-specific and typically requires prior consultation with the SEC staff.]
- **Regulation S-X, Article 11** governs pro forma information. Since the 2020 amendments (effective 2021), Article 11 recognizes **transaction accounting adjustments**, **autonomous entity adjustments** (for a business presented as if stand-alone, such as a carve-out), and optional **management's adjustments** (synergies and dis-synergies).
- The SEC Division of Corporation Finance's **Financial Reporting Manual (FRM)** contains staff views on carve-outs, predecessors, and abbreviated statements.

#### IFRS

IFRS has no standard dedicated to carve-out statements. Preparers rely on the following:

- **IAS 8.10–12** (hierarchy for developing an accounting policy where no IFRS applies directly).
- **IFRS 10** and the **Conceptual Framework** discussion of the reporting entity. The Framework recognizes that a reporting entity need not be a legal entity, and statements of an entity not comprising only parent-subsidiary-linked legal entities are "combined financial statements."
- **IFRS 3** excludes combinations of entities under common control from its scope, so a policy choice (commonly a predecessor or book-value approach) is developed under IAS 8. The IASB has an active project on business combinations under common control (an exposure draft was issued in 2024). [Unverified: current project status; confirm before relying on it.]
- **IFRIC 17** (distributions of non-cash assets to owners) generally measures a distribution at the fair value of the assets distributed, with the difference recognized in profit or loss. This can differ from US GAAP treatment of pro rata spin-offs at carrying amount.
- **IAS 12, IAS 19, IAS 24, IFRS 2, IFRS 16, IFRS 8** govern tax, employee benefits, related parties, share-based payments, leases, and segments.

Behavior in practice varies by jurisdiction and by regulator (for example, prospectus regimes with "complex financial history" provisions).

---

### Transaction Contexts

| Scenario | Typical Statements | Key Considerations |
| --- | --- | --- |
| **Spin-off** (pro rata distribution of a subsidiary's shares to parent's shareholders) | Carve-out statements of the spun business in a registration statement (for example, Form 10) | Separation agreements, debt allocation, pro forma capital structure |
| **Equity carve-out IPO** (parent sells a minority stake in a subsidiary or division) | Carve-out statements as predecessor in the registration statement | Parent retains control, so the IPO is an equity transaction for the parent; stand-alone cost disclosure |
| **Sale of a division** | Carve-out statements for the buyer's diligence, lenders, or required filings | Purchase price negotiations depend on reported earnings and working capital |
| **Significant acquisition by an SEC registrant** | Financial statements of the acquired business (Rule 3-05) | Periods depend on significance level; may be full or abbreviated |
| **Split-off or exchange offer** | Carve-out statements | Accounting for the exchange; ASC 845 considerations |
| **Reverse Morris Trust or spin-merge** | Carve-out statements of the spun business, plus pro forma information for the combined company | Tax-motivated structure; complex pro forma adjustments |
| **Reorganization under common control** | Combined statements, or retrospectively adjusted consolidated statements | Retrospective recast of comparatives |
| **PE portfolio, family group, or lender request** | Combined statements | Common control assessment; presentation of equity |

---

### Defining the Reporting Perimeter

The perimeter determines what is in the statements, so it must be documented before any numbers are prepared.

**Inputs for perimeter definition**

- Separation or distribution agreement and schedules of transferred and retained assets and liabilities.
- Employee matters, tax matters, intellectual property, and TSA agreements.
- Legal-entity structure versus management-reporting structure (the two rarely match).
- Contracts, customers, and suppliers shared with the retained business.
- Parent guarantees, letters of credit, and indemnities.

**Perimeter rules of thumb**

1. **Direct (specifically identifiable) items** such as revenue, cost of sales, inventory, receivables, and fixed assets used exclusively by the business are attributed in full.
2. **Shared items** are allocated on a reasonable basis (see the allocation section).
3. **Retained items** (excluded assets and liabilities) are left out, but any that may still burden the business through guarantees or indemnities are disclosed.
4. **Transferred but unrecorded items** (for example, a liability the parent never recorded but the business will assume) require evaluation under ASC 450 or IAS 37.

```mermaid
flowchart TD
    A["1. Define perimeter<br/>review separation agreements and legal entities"] --> B["2. Map accounts<br/>identify direct versus shared balances"]
    B --> C["3. Extract carve-out trial balance<br/>from parent general ledger"]
    C --> D["4. Design allocation methodology<br/>keys, pools, documentation"]
    D --> E["5. Allocate shared costs, taxes, interest, equity awards"]
    E --> F["6. Build balance sheet and net parent investment roll-forward"]
    F --> G["7. Prepare cash flows and footnotes"]
    G --> H["8. Reconcile to parent consolidated and segment data"]
    H --> I["9. Audit, review, and management representations"]
    I --> J["10. Prepare pro forma and stand-alone cost disclosure"]
```

---

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Carve-out perimeter and allocation flows">
<title>Carve-Out Perimeter and Allocation Flows (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Carve-Out Perimeter and Allocation Flows (svg_diagram)</text>
<rect x="20" y="44" width="720" height="340" rx="10" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="40" y="70" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Parent Entity (Consolidated Group)</text>
<rect x="40" y="90" width="230" height="270" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="155" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Shared Parent Functions</text>
<text x="56" y="148" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Corporate overhead</text>
<text x="56" y="172" font-family="Arial, sans-serif" font-size="12" fill="#111111">- IT, HR, finance services</text>
<text x="56" y="196" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Treasury and insurance</text>
<text x="56" y="220" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Parent stock compensation</text>
<text x="56" y="244" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Parent debt and interest</text>
<text x="56" y="268" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Income tax filing</text>
<text x="56" y="292" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Pension and benefit plans</text>
<rect x="330" y="90" width="390" height="270" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" stroke-dasharray="8 4" />
<text x="525" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Carved-Out Business (Reporting Perimeter)</text>
<rect x="350" y="130" width="350" height="60" rx="6" fill="#ffffff" stroke="#1e40af" />
<text x="525" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Directly Identifiable Items</text>
<text x="525" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Revenue, cost of sales, inventory, receivables, PP&amp;E</text>
<rect x="350" y="200" width="350" height="70" rx="6" fill="#ffffff" stroke="#1e40af" />
<text x="525" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Allocated Items</text>
<text x="525" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Corporate costs, shared services, stock comp,</text>
<text x="525" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">separate-return tax, attributable interest</text>
<rect x="350" y="280" width="350" height="64" rx="6" fill="#ffffff" stroke="#1e40af" />
<text x="525" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Net Parent Investment (Equity)</text>
<text x="525" y="323" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Opening + net income + OCI + net transfers</text>
<line x1="270" y1="235" x2="348" y2="235" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<text x="309" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">allocation</text>
</svg>

---

### Accounting for Shared Costs and Specific Balances

#### Cost Allocation Principles

Costs must reflect "all costs of doing business" (SAB Topic 1.B for SEC filers; analogous principle under IFRS). Allocation methods are acceptable when they are reasonable, consistently applied, and disclosed. Common allocation keys:

| Cost Pool | Common Allocation Keys |
| --- | --- |
| General corporate overhead (executive, board, audit) | Revenue, operating expense, or a blended key |
| Information technology | Number of users, devices, or consumption |
| Human resources | Headcount or payroll |
| Finance and accounting | Transaction volume, headcount, or revenue |
| Legal | Specific identification, then matter hours |
| Insurance | Asset values, claims experience, or payroll |
| Facilities | Square footage or headcount |
| Treasury and cash management | Revenue or assets |
| Research and development (shared) | Consumption or benefit received |
| Stock-based compensation | Awards held by employees of the business |

The general allocation equation for a cost pool is:

$$A_i = C \times \frac{b_i}{\sum_{j} b_j}$$

where $A_i$ is the amount allocated to entity or business $i$, $C$ is the cost pool, and $b_i$ is the allocation base for $i$ (for example, revenue, headcount, or square footage).

**Specific identification** (direct charging) is preferred where a cost can be traced to the business. Proportional allocation is the fallback.

#### Income Taxes

- For SEC filings, the staff expects the provision to be calculated on a **separate-return basis**, as if the carve-out entity had filed its own return.
- Under ASC 740, allocation methods for a member of a consolidated group must be systematic, rational, and consistent with the broad principles of ASC 740. The separate-return method is one such approach.
- Deferred taxes are computed on the carve-out entity's own temporary differences. Tax attributes (net operating losses, credits) belong to the carve-out entity only to the extent tax law and the separation agreements assign them to it.
- A **valuation allowance** assessment is performed on a separate-return basis, which can differ markedly from the parent's.
- Current taxes payable to or receivable from the parent are typically settled through net parent investment, with disclosure.

#### Debt and Interest

- Debt is attributed to the carve-out entity when it is specifically incurred for the business, or when it will be assumed by or repaid from the proceeds of the transaction.
- General parent borrowings and the related interest are not allocated simply because the business benefits from group financing, unless the facts support attribution. [Inference: practice evolves with SEC staff comments, and registrants frequently consult staff.]
- Where the capital structure will change on separation, pro forma information and disclosure explain the effect.

#### Cash Management

- Parents often sweep cash daily. Carve-out balance sheets therefore frequently show little or no cash, and movements appear as **net transfers to or from parent**.
- Only cash legally owned by or specifically attributable to the business is recorded.

#### Equity: Net Parent Investment

$$NPI_{t} = NPI_{t-1} + NI_{t} + OCI_{t} + NT_{t}$$

where $NT_t$ is net transfers from (to) the parent. $NT_t$ includes cash sweeps, allocated expenses settled by the parent, income taxes settled through the parent, and non-cash contributions.

#### Goodwill and Intangibles

- Goodwill included in the perimeter is that assigned to the reporting unit(s) containing the business.
- If the business is only part of a reporting unit, ASC 350-20 uses the relative fair value of the business to the reporting unit to determine the goodwill to include.
- Impairment should be tested at the carve-out reporting-unit level as of each reporting date, since the carve-out entity's stand-alone cash flows may differ from those used by the parent.

#### Pensions and Other Benefits

- Plans sponsored by the parent and covering employees of several businesses require analysis. The carve-out entity may recognize only an allocated cost (with disclosure) or the full asset or liability if the plan will transfer. [Inference: the outcome is facts-specific and depends on plan type, legal responsibility, and the separation agreement.]

#### Stock Compensation

- Awards of parent stock to employees of the business are expensed in the carve-out statements over the vesting period, with the credit generally to net parent investment.
- Modifications at separation (for example, conversion into awards of the new entity) require evaluation under ASC 718 or IFRS 2.

#### Leases, Contingencies, and Guarantees

- Leases entered into by the parent but used by the business are included (or allocated) when the business will assume the lease or has the right to control the underlying asset.
- Litigation, environmental, and other contingencies that relate to the business are recorded even if the legal obligor is the parent, subject to the separation agreement's indemnity allocation.

#### Revenue and Purchases with the Parent

- Sales to and purchases from the parent or its other businesses are **not eliminated** in carve-out statements. They are disclosed as related-party transactions, ideally with a comparison to arm's-length terms where practicable. Pricing that is not at arm's length is a recurring forensic issue.

---

### Worked Example: Carve-Out Financial Statements

**Example** (all amounts in USD millions unless noted)

Parent Corp has consolidated revenue of 1,500. "Division Z" has revenue of 300 (20% of the parent total). The parent's shared-cost pools are:

- Corporate overhead pool: 50.0.
- IT pool: 30.0; HR pool: 12.0; Finance pool: 20.0.

**Step 1: Allocate corporate overhead (revenue key)**

$$A_{corp} = 50.0 \times \frac{300}{1{,}500} = 10.0$$

**Step 2: Allocate shared services (service-specific keys)**

| Pool | Pool Size | Key | Division Z Share | Allocated |
| --- | --- | --- | --- | --- |
| IT | 30.0 | Users | 8% | 2.4 |
| HR | 12.0 | Headcount | 10% | 1.2 |
| Finance | 20.0 | Transactions | 12% | 2.4 |
| **Total** | 62.0 |  |  | **6.0** |

**Step 3: Carve-out income statement**

| Line | USD millions |
| --- | --- |
| Revenue | 300.0 |
| Cost of sales (direct) | (180.0) |
| **Gross profit** | **120.0** |
| Research and development (direct) | (12.0) |
| Selling and administrative (direct) | (40.0) |
| Allocated corporate overhead | (10.0) |
| Allocated shared services | (6.0) |
| Allocated stock compensation | (1.5) |
| **Operating income** | **50.5** |
| Interest expense (debt specifically attributable) | (4.0) |
| **Income before taxes** | **46.5** |
| Income tax, separate-return basis at 25% | (11.6) |
| **Net income** | **34.9** |

(Figures are rounded; tax is 46.5 × 25% = 11.625.)

**Step 4: Carve-out balance sheet**

| Assets | USD millions | Liabilities and Equity | USD millions |
| --- | --- | --- | --- |
| Receivables | 55.0 | Accounts payable | 40.0 |
| Inventory | 70.0 | Accrued liabilities | 22.0 |
| Property, plant and equipment, net | 180.0 | Deferred revenue | 8.0 |
| Goodwill | 90.0 | Deferred tax liability | 15.0 |
| Intangibles | 25.0 | Lease liabilities | 25.0 |
| Other assets | 10.0 | Pension obligation (transferring plan) | 10.0 |
|  |  | **Total liabilities** | **120.0** |
|  |  | **Net parent investment** | **310.0** |
| **Total assets** | **430.0** | **Total liabilities and equity** | **430.0** |

**Step 5: Net parent investment roll-forward**

| Item | USD millions |
| --- | --- |
| Opening net parent investment | 280.0 |
| Net income | 34.9 |
| Other comprehensive income | 0.0 |
| Net transfers to parent | (4.9) |
| **Closing net parent investment** | **310.0** |

**Step 6: Cash flows (illustrative)**

| Item | USD millions |
| --- | --- |
| Net cash from operating activities | 29.9 |
| Net cash used in investing activities (capital expenditures) | (25.0) |
| Net cash used in financing activities (net transfers to parent) | (4.9) |
| **Net change in cash** | **0.0** |

Because the parent sweeps cash, the business holds no cash and the entire financing line is the net transfer to the parent.

**Step 7: Goodwill assignment check (relative fair value)**

Reporting Unit RU1 has goodwill of 300 and fair value of 500. Division Z represents a fair value of 150 within RU1.

$$\text{Goodwill included} = 300 \times \frac{150}{500} = 90$$

The 90 matches the goodwill on the carve-out balance sheet.

**Step 8: Stand-alone cost estimate**

Management estimates the business would incur 22.0 of corporate and shared-service costs on its own, against 16.0 allocated (10.0 + 6.0). The 6.0 dis-synergy does not appear in the historical statements but is disclosed in the MD&A and pro forma information as the rules require. Illustrative stand-alone operating income would be:

$$OI_{standalone} = 50.5 - (22.0 - 16.0) = 44.5$$



---

### Combined Financial Statements: Mechanics

#### When Combined Statements Are Appropriate

Combined statements are used when the entities:

- Are under common control or common management, and
- Have no single parent consolidating the others, or the group wishes to present a perimeter different from the legal structure.

#### Preparation Steps

1. **Confirm the common control relationship** at all dates presented (and retroactively if the entities were brought under common control during the period, in line with common-control transfer guidance).
2. **Align accounting policies** across entities before aggregating.
3. **Align reporting dates and currencies.**
4. **Aggregate line items** (for example, add revenue, costs, assets, liabilities).
5. **Eliminate intercompany transactions and balances**: sales, purchases, loans, interest, dividends, and unrealized profit in inventory.
6. **Combine equity** components (share capital, additional paid-in capital, retained earnings). There is **no investment-in-subsidiary elimination** because no entity holds a controlling interest in another. If one entity does hold shares of another, those are eliminated.
7. **Present noncontrolling interests** if third parties hold interests in any combined entity.
8. **Disclose** the basis of combination, the entities included, and the nature of common control.

#### Worked Example: Combination Worksheet

**Example** (USD millions)

Entities A, B, and C are under common control. During the year:

- A sold goods to B for 20.0. A's cost was 15.0, so A's margin on the sale is 5.0 (25% of price).
- B sold all but 8.0 (at transfer price) of those goods to third parties. The 8.0 remains in B's ending inventory.
- C lent 10.0 to A (receivable and payable outstanding at year-end).

**Unrealized profit in ending inventory:**

$$8.0 \times 25\% = 2.0$$

**Income statement combination:**

| Line | A | B | C | Aggregate | Eliminations | Combined |
| --- | --- | --- | --- | --- | --- | --- |
| Revenue | 120.0 | 80.0 | 60.0 | 260.0 | (20.0) | 240.0 |
| Cost of sales | (70.0) | (55.0) | (35.0) | (160.0) | 18.0 | (142.0) |
| **Gross profit** | 50.0 | 25.0 | 25.0 | 100.0 | (2.0) | **98.0** |

The cost of sales elimination is 20.0 (remove intercompany purchase cost) less 2.0 (reinstate cost for unrealized profit remaining in inventory) = 18.0 net reduction.

**Journal entries on the worksheet:**

| Entry | Debit | Credit |
| --- | --- | --- |
| Eliminate intercompany sales and purchases | Revenue 20.0 | Cost of sales 20.0 |
| Eliminate unrealized profit in ending inventory | Cost of sales 2.0 | Inventory 2.0 |
| Eliminate intercompany loan | Payable (A) 10.0 | Receivable (C) 10.0 |
| Eliminate intercompany interest (if any) | Interest income | Interest expense |

If the transacting entities have noncontrolling holders, unrealized profit elimination is attributed according to the entity that made the sale (for example, to the owners of A, the seller), consistent with the applicable consolidation procedures.

---

### Presentation and Disclosure

**Required or customary disclosures for carve-out statements**

- **Basis of presentation:**
  - Description of the business and the perimeter.
  - A statement that the statements are derived from the parent's accounting records.
  - A caution that the statements may not reflect results as if the business had been a stand-alone entity.
- **Allocation methodology:**
  - Nature of each allocated item, the allocation key, and the amount for each period.
  - Why management believes the method is reasonable.
  - Management's estimate of stand-alone costs, where practicable.
- **Related-party transactions:** sales, purchases, services, financing, guarantees, and the parent's role.
- **Income taxes:** method used (separate-return), current and deferred components, tax attributes.
- **Net parent investment:** description of the components of net transfers.
- **Debt and interest attribution.**
- **Employee benefits and stock compensation:** parent-sponsored plans and the cost recognized.
- **Commitments and contingencies:** including parent guarantees and indemnities.
- **Subsequent events:** separation agreements, capital structure changes, TSAs.
- **Segment information and per-share data**, where required. Pro forma EPS may be presented once the share count to be distributed is known. [Inference: practice for historical EPS in spin-off filings varies; consult the SEC staff.]

**Required or customary disclosures for combined statements**

- Entities included and the basis of combination (common control).
- Elimination of intercompany balances and transactions.
- Any differences in accounting policies and how they were conformed.
- Related-party transactions with parties outside the combined group.

---

### SEC Reporting Considerations (US Registrants)

| Filing | Typical Carve-Out Financial Requirements |
| --- | --- |
| **IPO registration statement (Form S-1)** for a carved-out business | Audited statements for the business as predecessor; generally three years of income statements, cash flows, and equity and two years of balance sheets. Emerging growth companies and smaller reporting companies generally provide two years. |
| **Spin-off registration (Form 10)** | Carve-out statements of the spun business on the same basis as an IPO |
| **Significant acquisition (Form 8-K, Rule 3-05)** | Financial statements of the acquired business; number of years depends on significance (maximum two years where significance exceeds 40% under current rules) |
| **Pro forma (Article 11)** | Transaction accounting adjustments, autonomous entity adjustments, and optional management's adjustments |

Staleness rules (Rule 3-12) and filer-status-specific timing apply; confirm current thresholds before use.

---

### Audit and Assurance Considerations

- **Perimeter and completeness:** the principal audit risk. Auditors must obtain evidence that all assets, liabilities, revenues, and costs belonging to the business are captured, particularly liabilities held by the parent but transferring.
- **Allocation testing:** recompute allocations, test the data feeding allocation keys (headcount, revenue, usage), and evaluate the reasonableness and consistency of methods.
- **Materiality and component data:** carve-out statements may be prepared from parent records audited only at the consolidated level. Auditors should evaluate whether parent-level controls and records suffice for a business-level opinion.
- **Management representations:** include assertions about the perimeter, allocation methods, and completeness of related-party and guarantee disclosures.
- **Report wording:** the opinion identifies the basis of presentation and refers to the note describing allocations. [Inference: emphasis-of-matter paragraphs are common where results may not be indicative of stand-alone performance, but the need depends on the reporting framework and auditor judgment.]
- **Independence:** for SEC filings, auditors must be independent of the business and the parent under applicable rules.

---

### Forensic Accounting Perspective

Carve-out and combined statements are used to set prices, justify valuations, and secure financing. Management therefore often has motive and opportunity to bias them.

#### Common Manipulation Schemes

| Scheme | Mechanism | Effect |
| --- | --- | --- |
| **Under-allocation of shared costs** | Selecting an allocation key that assigns low costs to the business being sold or listed | Overstates earnings and valuation |
| **Over-allocation to the retained business** | Pushing costs to the retained business (when management stays with the retained business) | Inflates carve-out margins |
| **Cherry-picked perimeter** | Including profitable contracts or customers and excluding loss-making or high-cost ones | Overstates profitability |
| **Omitted liabilities** | Leaving out pensions, environmental, warranty, litigation, or lease obligations that transfer | Understates liabilities and overstates net assets |
| **Non-arm's-length intercompany pricing** | Selling to or buying from the parent at off-market prices | Distorts margins and revenue quality |
| **Pre-transaction channel stuffing and revenue acceleration** | Shipping early or loading the channel before the reference date | Inflates reported revenue and working capital |
| **Working capital manipulation** | Delaying payables, accelerating collections, or managing cash sweeps near the measurement date | Distorts the working capital peg in purchase price adjustments |
| **Aggressive tax allocation** | Recording favorable tax attributes or valuation allowance releases on a separate basis | Overstates after-tax income and deferred tax assets |
| **Changing allocation methodology between periods** | Changing keys or pools in the period preceding the deal | Creates artificial trends |
| **Capitalizing costs** | Capitalizing expenses within the perimeter | Overstates earnings and assets |
| **Non-GAAP and pro forma overreach** | Adding back dis-synergies as "one-time" or excluding stand-alone costs | Overstates adjusted earnings |

#### Quantitative Indicator: Cost-Shift Indicator

Compare allocated overhead intensity (allocated overhead as a percentage of revenue) for the business against the retained business:

$$CSI = \frac{A^{div} / Rev^{div}}{A^{ret} / Rev^{ret}}$$

**Example:** Parent total shared pools are 50.0 (corporate) + 62.0 (shared services) = 112.0. Division Z is allocated 16.0 on revenue of 300. The retained business bears 96.0 on revenue of 1,200.

$$CSI = \frac{16.0 / 300}{96.0 / 1{,}200} = \frac{5.33\%}{8.00\%} \approx 0.67$$

A CSI materially below 1.0 means the division bears less overhead per revenue dollar than the retained business. This warrants investigation but is not conclusive, because business intensity can differ legitimately. [Inference: the investigation threshold is a matter of judgment.]

**Quantifying the effect:** a revenue-neutral allocation of the whole 112.0 pool would assign Division Z 112.0 × 20% = 22.4, compared with the 16.0 recorded.

$$\text{Shortfall} = 22.4 - 16.0 = 6.4$$

That is 6.4 / 50.5 ≈ 12.7% of reported operating income. At an illustrative 10× EBIT valuation multiple, the shortfall corresponds to approximately 64 million of enterprise value.

**Allocation key sensitivity** for the 50.0 corporate overhead pool:

| Key | Division Z Share | Allocated | Change vs. Revenue Key |
| --- | --- | --- | --- |
| Revenue | 20% | 10.0 | Base |
| Headcount | 18% | 9.0 | +1.0 operating income |
| Operating costs | 22% | 11.0 | -1.0 operating income |
| Assets | 25% | 12.5 | -2.5 operating income |

A range of this size shows how key selection alone can move reported operating income.

#### Red Flags

- Allocation keys or pools that change without a business reason, or only in periods near a transaction.
- Carve-out margins that exceed the parent's segment margins without explanation.
- Carve-out totals that do not reconcile to the parent's consolidated and segment information.
- Stand-alone cost estimates that are much higher than allocated costs but are omitted from the filing's MD&A or pro forma.
- Very low or very high intercompany pricing compared with third-party benchmarks.
- Large unexplained or period-end net transfers to or from the parent.
- Liabilities disclosed in separation agreements but missing from the carve-out balance sheet.
- Allocation documentation prepared after the fact, or no support for allocation data.
- Differences between management-reporting and carve-out data not reconciled.
- Rapid post-separation cost growth or margin decline, which can indicate pre-separation under-costing.

#### Forensic Procedures

1. Obtain and read the **separation agreement, employee matters agreement, tax matters agreement, IP license, and TSA**, and map every transferred and retained item to the statements.
2. **Reconcile** the carve-out trial balance to the parent's general ledger and segment disclosures, period by period.
3. **Recompute allocations** from source data, and test the integrity of the allocation keys (headcount, revenue, usage).
4. Perform **sensitivity analysis** with alternative reasonable keys, as shown above.
5. Compare allocated costs with **TSA pricing**, third-party quotes, and benchmarked stand-alone costs.
6. Trend **allocation intensity** and the CSI for several periods before and after the transaction.
7. Test **intercompany pricing** against comparable uncontrolled transactions, and review transfer pricing documentation.
8. Analyze **period-end entries** and net transfers around the measurement date.
9. Search for **unrecorded liabilities**: legal letters, indemnity schedules, guarantees, environmental assessments, and lease commitments.
10. Evaluate **tax attributes** and the separate-return calculation, including the valuation allowance.
11. Interview finance, treasury, and tax personnel on how perimeter and allocation decisions were made, and review drafts and emails for earlier methodologies.

---

### Common Pitfalls

- Treating legal-entity ledgers as the perimeter when the business spans entities or shares them with other operations.
- Using a single revenue key for all pools without testing whether it reflects benefit received.
- Allocating parent interest or cash to the business without a basis for attribution.
- Failing to eliminate unrealized intercompany profit when preparing combined statements.
- Eliminating parent transactions in carve-out statements, which hides related-party flows that users need.
- Omitting dis-synergy and stand-alone cost information.
- Using the parent's valuation allowance and tax attributes without a separate-return analysis.
- Overlooking retrospective adjustment of comparatives for common-control transfers.
- Assuming that SEC, IFRS, and local-GAAP treatments are identical (for example, spin-off measurement and common-control policy choices differ).

---

**Key Points**

- Carve-out statements present a business derived from a larger parent, using specific identification and reasonable allocations; net parent investment is the residual equity.
- Combined statements aggregate entities under common control or management and eliminate intercompany items, but make no investment-in-subsidiary elimination.
- SAB Topic 1.B (SEC filers) calls for all costs of doing business to be reflected, a separate-return tax provision, and disclosure of allocation methods and, where practicable, stand-alone cost estimates.
- Perimeter definition and completeness of liabilities are the highest-risk areas for both preparers and auditors.
- Allocation key selection can change reported earnings materially; consistency, support, and sensitivity analysis are central to reliability.
- Pro forma information (Article 11 autonomous entity adjustments) and MD&A disclosure bridge the gap between historical carve-out results and expected stand-alone performance.
- Forensic work focuses on perimeter manipulation, cost shifting, intercompany pricing, omitted liabilities, and changes in methodology near a transaction.

**Conclusion**

Carve-out and combined financial statements are judgment-intensive presentations whose reliability depends on a clear reporting perimeter, defensible and consistently applied allocations, complete capture of liabilities, and transparent disclosure of what the statements do not show. For forensic accountants, they combine technical accounting complexity with strong incentives for bias. Rigorous reconciliation, recomputation, sensitivity testing, and comparison with contracts and market benchmarks are the core tools for assessing whether the statements fairly reflect the business.

**Related Topics**

- Common control transactions and retrospective recast of financial statements
- Spin-offs, split-offs, and Reverse Morris Trust accounting
- SEC predecessor financial statements and Regulation S-X Rule 3-05
- Article 11 pro forma financial information and autonomous entity adjustments
- Transition services agreements and stand-alone cost analysis
- Separate-return method and ASC 740 allocation approaches
- Goodwill allocation on disposal of a portion of a reporting unit
- Related-party transactions and transfer pricing forensics
- Quality of earnings and working capital peg analysis in divestitures
- Intercompany eliminations and unrealized profit
- IFRS treatment of common control combinations and IFRIC 17 distributions
- Discontinued operations and held-for-sale classification
- Fraud risk assessment in M&A and IPO financial reporting
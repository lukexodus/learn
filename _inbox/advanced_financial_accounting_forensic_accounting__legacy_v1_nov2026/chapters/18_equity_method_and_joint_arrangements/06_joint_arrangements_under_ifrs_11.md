## Joint Arrangements under IFRS 11


### Purpose and Standards Landscape

IFRS 11 *Joint Arrangements* prescribes the financial reporting by parties to an arrangement that is jointly controlled. It applies to annual periods beginning on or after 1 January 2013 and replaced IAS 31 *Interests in Joint Ventures* and SIC-13. The most consequential change was removing the policy choice of proportionate consolidation for jointly controlled entities. Classification is now driven by the **rights and obligations** the parties have, not by legal form alone.

IFRS 11 operates together with four other standards:

| Standard | Role in joint arrangement accounting |
| --- | --- |
| IFRS 10 *Consolidated Financial Statements* | Defines control (power, exposure to variable returns, link between the two). IFRS 11 applies only when no single party controls. |
| IAS 28 *Investments in Associates and Joint Ventures* | Prescribes the equity method used by joint venturers. |
| IFRS 12 *Disclosure of Interests in Other Entities* | Requires disclosure of judgments, nature, risks, and summarized financial information. |
| IAS 27 *Separate Financial Statements* | Governs accounting for interests in separate (parent-only or investor-only) financial statements. |

**Key Points**

- A **joint arrangement (JA)** is an arrangement of which two or more parties have joint control (IFRS 11.4).
- A JA is either a **joint operation (JO)** or a **joint venture (JV)**. The two are mutually exclusive.
- A JO is accounted for by recognizing the party's own assets, liabilities, revenues, and expenses (a line-by-line approach). A JV is accounted for under the **equity method**.
- The classification affects reported revenue, leverage, EBITDA, and return ratios, so it is a recurring subject of forensic scrutiny.

### Core Definitions

| Term | Definition (paraphrased from IFRS 11 Appendix A) |
| --- | --- |
| Joint arrangement | An arrangement in which two or more parties have joint control. |
| Joint control | The contractually agreed sharing of control, existing only when decisions about the relevant activities require the unanimous consent of the parties sharing control. |
| Relevant activities | Activities of the arrangement that significantly affect its returns. |
| Joint operation | A JA in which the parties with joint control have rights to the assets, and obligations for the liabilities, relating to the arrangement. |
| Joint operator | A party to a JO that has joint control of that JO. |
| Joint venture | A JA in which the parties with joint control have rights to the **net assets** of the arrangement. |
| Joint venturer | A party to a JV that has joint control of that JV. |
| Separate vehicle | A separately identifiable financial structure, including separate legal entities or entities recognized by statute, regardless of whether those entities have a legal personality. |
| Party to a JA (without joint control) | An entity that participates in a JA but does not have joint control of it. |

Two background concepts are used throughout. **Control** under IFRS 10 means power over the investee, exposure to variable returns, and the ability to use that power to affect those returns. The **equity method** records an investment initially at cost and adjusts it for the investor's share of post-acquisition profit or loss, other comprehensive income (OCI), and distributions.

### Assessing Joint Control

#### Two-Step Assessment (IFRS 11.7-9 and B5-B11)

1. **Collective control:** determine whether all the parties, or a group of the parties, control the arrangement collectively, applying the IFRS 10 definition of control to the group.
2. **Unanimous consent:** if collective control exists, joint control exists only when decisions about the relevant activities require the unanimous consent of the parties that collectively control the arrangement.

```mermaid
flowchart TD
    A["Contractual arrangement between two or more parties"] --> B{"Do all parties, or a group of them, collectively control the arrangement under IFRS 10 principles?"}
    B -- "No" --> C["Not a joint arrangement: apply IFRS 10, IAS 28, or IFRS 9 as appropriate"]
    B -- "Yes" --> D{"Do decisions about relevant activities require unanimous consent of the parties that collectively control?"}
    D -- "No: several combinations of parties could decide" --> C
    D -- "Yes" --> E["Joint control exists: joint arrangement"]
    E --> F{"Do the parties have rights to assets and obligations for liabilities?"}
    F -- "Yes" --> G["Joint operation: recognize own assets, liabilities, revenues, expenses"]
    F -- "No: rights to net assets" --> H["Joint venture: equity method under IAS 28"]
```

#### Voting Threshold Illustrations

Where decisions require a minimum percentage of voting rights, the number of combinations of parties that can reach that threshold determines whether unanimous consent exists.

| Scenario | Ownership | Decision threshold | Combinations that reach threshold | Joint control? |
| --- | --- | --- | --- | --- |
| 1 | A 50%, B 50% | 51% | A and B only | Yes (A and B) |
| 2 | A 50%, B 30%, C 20% | 75% | A + B = 80% (A + C = 70%, below threshold) | A and B have joint control, C does not |
| 3 | A 50%, B 25%, C 25% | 75% | A + B = 75% and A + C = 75% | No joint control unless the contract specifies which parties must agree |

In Scenario 3, more than one combination of parties could reach the decision threshold, so no specific set of parties is required to agree unanimously. The arrangement is therefore not a joint arrangement unless the contract identifies the parties whose agreement is required (IFRS 11.B8-B9).

#### Factors Affecting the Assessment

- **Protective rights** (for example, veto rights over fundamental changes) do not by themselves give a party power over relevant activities. They do not prevent other parties from having joint control.
- **A casting vote** held by one party typically indicates that party controls the arrangement, so joint control does not exist [Inference: depends on the scope of the casting vote and the activities it covers].
- **Deadlock and arbitration clauses** do not remove joint control by themselves. Facts must be assessed individually.
- **Different parties directing different relevant activities** requires identifying which activity most significantly affects returns before concluding on control or joint control.
- **Not all parties need joint control.** A JA can include parties that participate without having joint control (IFRS 11.B5-B6).
- **Reassessment** is required if facts and circumstances change. Joint control and the type of JA must be re-evaluated, for example after a contract amendment, a change in decision thresholds, or a party's exit.

### Classifying a Joint Arrangement

#### Governing Principle (IFRS 11.14-19)

Classification depends on the rights and obligations arising from the arrangement in the normal course of business. The assessment considers:

1. The **structure** of the arrangement (separate vehicle or not)
2. The **legal form** of any separate vehicle
3. The **terms agreed** in the contractual arrangement
4. **Other facts and circumstances**, where relevant

A joint arrangement that is **not** structured through a separate vehicle is a joint operation (IFRS 11.B15). A joint arrangement structured through a separate vehicle can be either a JO or a JV (IFRS 11.B16).

A framework agreement may establish several JAs for different activities. These JAs may be of different types even though they sit under one framework (IFRS 11.18).

#### Classification Indicators for Separate Vehicles (IFRS 11.B19-B33)

| Step | Points toward joint operation | Points toward joint venture |
| --- | --- | --- |
| **Legal form** (B20-B21) | The form does not create separation between the parties and the vehicle (for example, a general partnership where the parties have direct rights to assets and obligations for liabilities) | The vehicle is a corporation or similar entity that provides separation, so assets and liabilities belong to the vehicle |
| **Contractual terms** (B22-B28) | Parties share all interests (rights, title, ownership) in the assets; parties share liabilities and costs in a stated proportion; each party is liable to third-party claims | The arrangement itself is liable for its debts and obligations; the parties' liability is limited to unpaid contributions or investments; creditors have no recourse to parties; profit or loss is shared |
| **Other facts and circumstances** (B29-B33) | Activities are designed primarily to provide output to the parties; the parties are substantially the only source of cash flows contributing to continuity of operations (indicating an obligation for the arrangement's liabilities) | The vehicle sells output to third parties and generates its own cash flows; the parties have no obligation to fund liabilities beyond capital commitments |

IFRS 11 does not set a numerical threshold for "substantially all" of the output taken by the parties. Practice relies on judgment and on documented evidence of the pricing and offtake arrangements [Inference: practice may vary].

#### Classification Cases

| Case | Facts | Conclusion |
| --- | --- | --- |
| 1 | Two producers share a pipeline under a contract only. No entity is established. | JO (no separate vehicle) |
| 2 | A corporation is owned 50/50. The parties take all output in proportion to ownership at prices set to cover costs. The parties fund the entity's debt service through those purchases. | JO (the parties' rights to output and funding of liabilities override the legal separation) |
| 3 | A corporation is owned 50/50 and sells its output to third parties at market prices. Liability of the parties is limited to share capital. The entity finances itself. | JV |
| 4 | A general partnership has two partners, each with unlimited liability for partnership obligations and direct rights to the assets. | JO unless the contract modifies those rights |

#### Reassessment

If facts and circumstances change, the parties reassess whether the type of JA has changed (IFRS 11.19). IFRS 11 does not provide detailed transition steps for a change from JV to JO or the reverse after initial application, so entities typically derecognize one model and recognize the other based on the facts. Practice may vary, and the judgment should be documented [Inference].

### Accounting for a Joint Operation

#### Recognition (IFRS 11.20-21)

A joint operator recognizes in relation to its interest:

1. Its **assets**, including its share of any assets held jointly
2. Its **liabilities**, including its share of any liabilities incurred jointly
3. Its **revenue** from the sale of its share of the output arising from the JO
4. Its **share of the revenue** from the sale of the output by the JO
5. Its **expenses**, including its share of any expenses incurred jointly

Each item is accounted for under the IFRS applicable to it: IAS 2 (inventory), IAS 16 (property, plant, and equipment), IFRS 16 (leases), IFRS 15 (revenue), IAS 37 (provisions), and so on.

The share recognized for each line item is based on the party's **contractual rights and obligations**, which may differ from its ownership or voting percentage:

$$X_{party} = \rho_X \times X_{JO}$$

where $X_{JO}$ is the amount of a given item for the JO, and $\rho_X$ is the party's contractually determined share for that item (for example, 60% of the assets, 55% of the liabilities, and 50% of the revenue if the contract allocates them differently).

**Key Points**

- The joint operator does not recognize an investment account. The effect on the financial statements is gross, not net.
- The share for each item may differ (for example, a party might take 60% of the output but bear 50% of the operating costs).
- A **non-operator** recognizes its share of assets and costs through its own records or billings from the operator. An **operator** that pays costs on behalf of the JO recognizes only its share as an expense and records a receivable from the other parties for the rest.

#### Joint and Several Liability

If a joint operator is jointly and severally liable for the whole obligation, the portion expected to be met by other parties is treated as a contingent liability (IAS 37.29). The operator recognizes its own share and the share of jointly incurred liabilities it is expected to settle. Disclosure of the contingent portion may be required.

**Example**

Party A (60%) and Party B (40%) jointly operate a processing facility under a contract, without a separate vehicle. A is the operator.

Facts (all amounts in $):

- Facility cost: 20,000,000 (A funds its 60% share, which is 12,000,000)
- Useful life: 10 years, straight-line
- Operating costs for the year: 10,000,000, all paid by A as operator
- A sells its 60% share of the output to third parties for 18,000,000

| Entry | Debit | Credit | Amount ($) |
| --- | --- | --- | --- |
| Fund A's share of facility cost | Property, plant and equipment | Cash | 12,000,000 |
| A's share of sales | Cash | Revenue | 18,000,000 |
| Operating costs paid | Operating expense 6,000,000; Receivable from B 4,000,000 | Cash | 10,000,000 |
| Depreciation (60% × 20,000,000 ÷ 10) | Depreciation expense | Accumulated depreciation | 1,200,000 |

**Output**

| A's income statement item | Amount ($) |
| --- | --- |
| Revenue | 18,000,000 |
| Operating expenses (60% share) | (6,000,000) |
| Depreciation | (1,200,000) |
| Profit before tax from the JO | 10,800,000 |

#### Transactions Between a Joint Operator and Its JO (IFRS 11.22 and B34-B37)

- **Sale or contribution of assets to the JO:** the joint operator is transacting with the other parties, so it recognizes gains and losses only to the extent of the **other parties' interests** in the JO. If the transaction shows a reduction in net realizable value or an impairment of the assets, the loss is recognized in full.
- **Purchase of assets from the JO:** the joint operator does not recognize its share of the gain or loss until it resells the assets to a third party. If the transaction shows a reduction in net realizable value or an impairment, its share of that loss is recognized.

**Example**

A (60%) sells equipment with a carrying amount of 700,000 to the JO for 1,000,000. A funds 60% of the price through the JO and B funds 40%. A's net cash received is 400,000, and A retains a 60% share in the equipment.

- Carrying amount of the portion effectively sold (40%): 280,000
- Carrying amount of retained portion (60%): 420,000
- Gain recognized: $400{,}000 - 280{,}000 = 120{,}000$

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Cash | 400,000 |  |
| Equipment (A's retained 60% share of JO asset) | 420,000 |  |
| Equipment (derecognize) |  | 700,000 |
| Gain on sale to JO |  | 120,000 |
| **Totals** | **820,000** | **820,000** |

The remaining 180,000 of gain (60% × 300,000) is unrecognized because it relates to A's own interest.

#### Acquiring an Interest in a JO That Is a Business (IFRS 11.21A and B33A-B33D)

| Scenario | Treatment |
| --- | --- |
| Acquiring an interest (initial or additional) in a JO whose activity is a business under IFRS 3 | Apply, to the extent of the share, all IFRS 3 business combination principles and other IFRS that do not conflict with IFRS 11. Disclose the information required by those standards. |
| Acquiring an additional interest while retaining joint control | Previously held interests are **not remeasured** (B33C) |
| Obtaining joint control of a JO that is a business, when the party already had rights and obligations | Previously held interests are **not remeasured** (B33CA) |
| A party with rights and obligations in a JO that is a business obtains **control** of it | Business combination achieved in stages, so the previously held interest **is remeasured** to fair value (IFRS 3.42A) |
| Parties under the same ultimate controlling party, before and after, where that control is not transitory | The acquisition-method principles in 21A do not apply (B33D) |

The formation of a joint arrangement is outside the scope of IFRS 3 (IFRS 3.2(a)). IFRS 11 does not set a specific rule for the initial measurement of assets contributed on the formation of a JO or JV, so practice relies on the requirements of the applicable standards and consistent policy [Inference].

### Accounting for a Joint Venture

#### Equity Method (IFRS 11.24 and IAS 28)

A joint venturer recognizes its interest in a JV as an **investment** and accounts for it under the equity method, unless an exemption applies. The carrying amount rolls forward as:

$$CA_t = CA_{t-1} + s \cdot NI_t - D_t - A_t - U_t \pm s \cdot OCI_t$$

where $s$ is the venturer's ownership share, $NI_t$ the JV's net income, $D_t$ the dividends received by the venturer, $A_t$ the amortization of any basis difference allocated to depreciable assets, $U_t$ the venturer's share of unrealized intra-entity profit, and $OCI_t$ the JV's OCI.

Equity-method exemptions (IAS 28.17-19) include:

- Parents exempt from preparing consolidated financial statements under IFRS 10.4(a) that meet the stated conditions
- Venture capital organizations, mutual funds, unit trusts, and similar entities that elect to measure the investment at fair value through profit or loss under IFRS 9

The **basis difference** at acquisition is:

$$BD = Cost - s \times NBV_{JV}$$

The portion allocated to identifiable assets and liabilities is amortized in line with those items. Goodwill is not amortized and is not separately tested for impairment (the investment as a whole is tested under IAS 28.40-43 and IAS 36).

#### Transactions Between a Venturer and Its JV (IAS 28.28-30)

- **Upstream and downstream transactions:** gains and losses are recognized only to the extent of the **unrelated investors'** interests in the JV. The venturer eliminates its own share of the unrealized profit.
- **Contribution of a non-monetary asset in exchange for an equity interest:** the gain or loss is recognized only to the extent of unrelated investors' interests, unless the contribution lacks commercial substance (IAS 28.30).
- **Amendments to IFRS 10 and IAS 28 (sale or contribution of assets between an investor and its associate or JV):** the effective date was deferred indefinitely, and early application is permitted. The practice described above under IAS 28.28-30 continues to apply unless the amendments are adopted.

For a downstream sale of inventory, the elimination is:

$$U = s \times (P - C) \times \frac{Q_{unsold}}{Q_{sold}}$$

where $P$ is the selling price, $C$ the cost, $Q_{sold}$ the quantity sold to the JV, and $Q_{unsold}$ the quantity still held by the JV at the reporting date.

**Example**

Two parties each contribute cash of 3,000,000 to a newly formed corporation and each hold 50%. The venturer (A) accounts for its interest under the equity method.

Year 1 data (all amounts in $):

- JV net income: 2,000,000
- Dividends declared and paid by the JV: 800,000 (A's share 400,000)
- JV OCI (gain): 100,000 (A's share 50,000)
- A sold inventory to the JV for 1,000,000 (cost 600,000). All of it remains unsold at year end.
- Unrealized profit: $0.50 \times (1{,}000{,}000 - 600{,}000) = 200{,}000$

| Entry | Debit | Credit | Amount ($) |
| --- | --- | --- | --- |
| Initial investment | Investment in JV | Cash | 3,000,000 |
| Share of profit | Investment in JV | Share of profit of JV | 1,000,000 |
| Dividends received | Cash | Investment in JV | 400,000 |
| Share of OCI | Investment in JV | OCI (share of JV OCI) | 50,000 |
| Eliminate unrealized profit | Share of profit of JV | Investment in JV | 200,000 |

**Output**

| Roll-forward | Amount ($) |
| --- | --- |
| Initial carrying amount | 3,000,000 |
| Share of profit | +1,000,000 |
| Dividends received | −400,000 |
| Share of OCI | +50,000 |
| Unrealized profit elimination | −200,000 |
| Ending carrying amount | 3,450,000 |
| Net share of profit recognized in P&L | 800,000 |

When the JV later sells the inventory to a third party, the 200,000 is realized and added back to the venturer's share of profit.

#### Losses, Long-Term Interests, and Impairment

- When the share of losses exceeds the carrying amount, the venturer stops recognizing further losses. The carrying amount includes long-term interests that in substance form part of the net investment (IAS 28.38). Losses are recognized beyond that point only if the venturer has legal or constructive obligations or has made payments on behalf of the JV.
- Equity accounting resumes only after the venturer's share of later profits equals the unrecognized losses (IAS 28.39).
- Long-term interests to which the equity method is not applied are subject to IFRS 9, including the expected credit loss model (IAS 28.14A).
- Impairment: after applying the equity method, the entity applies IAS 28.40-43 to determine whether there is objective evidence of impairment of the net investment. The entire carrying amount is tested under IAS 36 as a single asset, and reversals of impairment are permitted when the recoverable amount recovers.

### Parties That Participate Without Joint Control

| Interest type | Accounting (consolidated financial statements) |
| --- | --- |
| JO, and the party has rights to assets and obligations for liabilities | Same as a joint operator: recognize own assets, liabilities, revenues, and expenses (IFRS 11.23) |
| JO, and the party does not have those rights and obligations | Apply the IFRS applicable to that interest (IFRS 11.23) |
| JV, with significant influence | Equity method under IAS 28 (IFRS 11.25) |
| JV, without significant influence | IFRS 9 as a financial asset (IFRS 11.25) |

### Separate Financial Statements (IFRS 11.26-27 and IAS 27.10)

| Party | Interest type | Accounting in separate financial statements |
| --- | --- | --- |
| Joint operator | JO | Same as consolidated: IFRS 11.20-22 |
| Joint venturer | JV | At cost, in accordance with IFRS 9, or using the equity method (IAS 27.10) |
| Participant without joint control | JO | IFRS 11.23 |
| Participant without joint control | JV | IFRS 9, or IAS 27.10 if significant influence exists |

The chosen method must be applied consistently to each category of investment.

### Classification Decision Aid

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 540" width="920" height="540" role="img" aria-label="IFRS 11 classification of joint arrangements (svg_diagram)">
<title>IFRS 11 Joint Arrangement Classification (svg_diagram)</title>
<rect width="920" height="540" fill="#ffffff" />
<text x="460" y="30" font-family="Arial, sans-serif" font-size="17" font-weight="bold" text-anchor="middle" fill="#1a1a1a">IFRS 11 Joint Arrangement Classification (svg_diagram)</text>
<rect x="40" y="60" width="300" height="60" rx="8" fill="#eaf2fb" stroke="#2b5c8a" />
<text x="190" y="95" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Structured through a separate vehicle?</text>
<rect x="40" y="160" width="300" height="60" rx="8" fill="#eaf2fb" stroke="#2b5c8a" />
<text x="190" y="185" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Does legal form give the parties rights to</text>
<text x="190" y="203" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">assets and obligations for liabilities?</text>
<rect x="40" y="260" width="300" height="60" rx="8" fill="#eaf2fb" stroke="#2b5c8a" />
<text x="190" y="285" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Do contractual terms give the parties rights to</text>
<text x="190" y="303" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">assets and obligations for liabilities?</text>
<rect x="40" y="360" width="300" height="60" rx="8" fill="#eaf2fb" stroke="#2b5c8a" />
<text x="190" y="385" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Do other facts and circumstances (output to</text>
<text x="190" y="403" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">parties, parties fund liabilities) indicate it?</text>
<rect x="40" y="460" width="300" height="50" rx="8" fill="#eaf7ee" stroke="#2f7d4a" />
<text x="190" y="490" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Joint Venture: equity method (IAS 28)</text>
<rect x="560" y="60" width="330" height="360" rx="8" fill="#fff5e0" stroke="#b07a10" />
<text x="725" y="100" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Joint Operation</text>
<text x="725" y="135" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Joint operator recognises (IFRS 11.20):</text>
<text x="585" y="170" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">- its assets, incl. share of joint assets</text>
<text x="585" y="200" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">- its liabilities, incl. share of joint liabilities</text>
<text x="585" y="230" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">- its revenue from its share of the output</text>
<text x="585" y="260" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">- its share of revenue from the JO's sales</text>
<text x="585" y="290" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">- its expenses, incl. share of joint expenses</text>
<text x="725" y="340" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Each item follows the IFRS that applies</text>
<text x="725" y="358" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">to it (IAS 16, IFRS 15, IFRS 16, IAS 37).</text>
<line x1="340" y1="90" x2="558" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="450" y="82" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">No</text>
<line x1="340" y1="190" x2="558" y2="190" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="450" y="182" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Yes</text>
<line x1="340" y1="290" x2="558" y2="290" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="450" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Yes</text>
<line x1="340" y1="390" x2="558" y2="390" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="450" y="382" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Yes</text>
<line x1="190" y1="120" x2="190" y2="158" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="202" y="144" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Yes</text>
<line x1="190" y1="220" x2="190" y2="258" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="202" y="244" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">No</text>
<line x1="190" y1="320" x2="190" y2="358" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="202" y="344" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">No</text>
<line x1="190" y1="420" x2="190" y2="458" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="202" y="444" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">No</text>
</svg>

### Why Classification Matters: Financial Statement Effects

The same 50% interest produces very different reported figures depending on classification.

**Example**

Party A holds 50% of an arrangement with the following totals (all amounts in $): revenue 60,000,000, borrowings 40,000,000, net assets 25,000,000, and net profit 6,000,000.

| Reported item | Classified as JO (line-by-line) | Classified as JV (equity method) |
| --- | --- | --- |
| Revenue | 30,000,000 | 0 (share of profit only) |
| Borrowings | 20,000,000 | 0 |
| Investment in JV | n/a | 12,500,000 |
| Share of profit | n/a | 3,000,000 |
| Effect on leverage ratios | Higher reported debt | Debt excluded from consolidated balance sheet |

This difference creates an incentive to argue for JV classification in highly leveraged entities, and for JO classification where management wants to present higher revenue [Inference].

**Note on presentation:** IFRS 18 *Presentation and Disclosure in Financial Statements*, effective for annual periods beginning on or after 1 January 2027, places income and expenses from investments in associates and JVs in the investing category of the statement of profit or loss for most entities. Scope exceptions apply, so confirm against the standard when planning transition.

### Disclosure Requirements (IFRS 12)

| Area | Requirement (IFRS 12) |
| --- | --- |
| Significant judgments | Disclose judgments and assumptions in determining joint control and the classification of a JA as JO or JV, particularly when a separate vehicle is used (IFRS 12.7-9) |
| Nature, extent, and financial effects | For each material JA: name, nature of the relationship, principal place of business, proportion of ownership or voting rights, and measurement method (IFRS 12.21) |
| Summarized financial information for material JVs | Current and non-current assets and liabilities, revenue, profit or loss, OCI, total comprehensive income, and dividends received. Also cash and cash equivalents, current and non-current financial liabilities (excluding trade payables and provisions), depreciation and amortization, interest income and expense, and income tax (IFRS 12.B12-B13) |
| Reconciliation | Reconcile the summarized information to the carrying amount of the interest (IFRS 12.B14) |
| Restrictions and reporting dates | Significant restrictions on transferring funds, differences in reporting dates, and unrecognized share of losses (IFRS 12.22) |
| Commitments and contingencies | Unrecognized commitments relating to JVs, and contingent liabilities incurred relating to interests in JVs (IFRS 12.23) |

Joint operations that have a separate vehicle and are material are also within the scope of IFRS 12 disclosure. Disclosures should explain why an arrangement structured through a separate vehicle was classified as a JO.

### Transition from IAS 31 (IFRS 11 Appendix C)

Although the standard has been in force for many years, transition rules remain relevant to historical comparisons and to first-time adopters.

| Change | Treatment at the start of the earliest period presented |
| --- | --- |
| Jointly controlled entity, proportionate consolidation → JV (equity method) | Measure the initial investment as the aggregate of the carrying amounts of the assets and liabilities previously proportionately consolidated, including goodwill. Test for impairment. If the aggregate is negative, recognize a liability only to the extent of legal or constructive obligations, otherwise adjust retained earnings. |
| Jointly controlled entity, equity method → JO | Derecognize the investment and recognize the share of assets and liabilities, including goodwill where applicable. Any difference between the investment and the net amounts recognized is adjusted against equity. |
| JV or JO changes within the first period | Apply the specific provisions in Appendix C. Paragraph references should be confirmed against the standard text. |

### US GAAP Comparison

US GAAP has no equivalent of IFRS 11's JO and JV classification.

| Topic | IFRS 11 | US GAAP |
| --- | --- | --- |
| Classification model | JO vs JV based on rights and obligations | No JO/JV distinction. The consolidation analysis starts with ASC 810 (voting interest and variable interest entity models) |
| Joint control | Defined by unanimous consent over relevant activities | "Shared power" is relevant under the VIE model. If power is shared and no single party has it, there may be no primary beneficiary (ASC 810-10-25-38D) |
| JV accounting | Equity method (IAS 28) | Equity method for corporate joint ventures (ASC 323). Proportionate consolidation is allowed in limited cases such as undivided interests in extractive and construction industries (ASC 810-10-45-14, ASC 932) |
| Line-by-line accounting | Required for JOs | Not a general model, but used for undivided interests in specific industries |
| Formation of a JV | Outside IFRS 3. Initial measurement relies on other standards and policy | ASU 2023-05 (ASC 805-60) requires a newly formed JV to apply the acquisition method and recognize contributed assets at fair value in its own separate financial statements, for JVs formed on or after 1 January 2025 |
| Gains on transactions with the JV | Eliminate to the extent of the investor's interest (IAS 28.28) | Similar elimination of intra-entity profit under ASC 323 and ASC 810 |
| Impairment | IAS 28.40-43 and IAS 36; reversals permitted | Other-than-temporary impairment (ASC 323-10-35-31); reversals prohibited |

### Forensic Accounting Perspective

#### Why Joint Arrangements Attract Manipulation

Joint arrangements allow management to keep revenue, debt, or losses off the consolidated balance sheet, or to present them in the most favorable form, based on judgments that are difficult for outsiders to verify. Classification, joint-control conclusions, and related-party pricing all depend on contract terms that are not fully public.

Historically, structures that kept entities off the balance sheet using joint venture or equity-method presentation have been associated with significant frauds. Enron's use of the JEDI and Chewco structures is a widely documented example, where outside-equity requirements were not genuinely met.

#### Red Flags and Corresponding Tests

| Red flag | Possible scheme | Forensic procedure |
| --- | --- | --- |
| Entity classified as a JV, yet the parties take all output and fund the entity's debt service | Misclassifying a JO as a JV to exclude revenue and debt | Review offtake agreements, pricing formulas, guarantees, and funding flows. Compare to the IFRS 11 classification indicators |
| Decision rights split so that no one party appears to control, yet one party dictates operations in practice | Avoiding consolidation by constructing artificial joint control | Review shareholder and side agreements, board minutes, management appointment rights, and actual decision history |
| "Partner" with no independent economic substance or funded by the reporting entity | Sham partner to avoid consolidation or to book gains | Trace the partner's capital sources, beneficial owners, and related-party links |
| Large gains on contributing or selling assets to a JV or JO | Overstating gains by eliminating too little unrealized profit, or inflated fair values | Re-perform the IAS 28.28 or IFRS 11.B34 elimination. Test the valuation and the commercial substance of the transaction |
| Share of JV profit rising while dividends and cash received stay flat | Aggressive equity pick-up or inflated JV earnings | Compute dividends received to equity income. Obtain the JV's audited statements and compare to the investor's figures |
| Loans, advances, or guarantees to the JV not reflected in impairment or provisions | Deferring losses; hiding exposure | Test long-term interests under IFRS 9, review guarantees under IAS 37 and IFRS 9, and compare to the JV's solvency |
| Operator charges to non-operators that increase over time without explanation | Overbilling in cost-sharing arrangements | Perform a joint-interest audit of billings, overhead allocations, and cost pools against the joint operating agreement. In oil and gas, accounting procedures such as the COPAS model are commonly referenced |
| Unrecognized share of losses beyond the carrying amount | Suppressing losses via suspension without tracking | Obtain the unrecognized-loss schedule and test resumption points |
| Commitments (take-or-pay, capital calls) missing from disclosures | Concealing obligations | Compare IFRS 12.23 disclosures to contracts, minutes, and bank confirmations |
| Reclassification between JO and JV without contractual change | Selecting the more favorable presentation | Compare to the legal form, terms, and facts and circumstances at both dates |

#### Analytical Ratios

- **Dividends received to equity income:** persistently low values suggest earnings that do not convert to cash.
- **Equity income to operating income:** a rising proportion without matching cash flows signals earnings quality risk.
- **Carrying amount to the JV's net assets and to market evidence:** a persistent premium without impairment may indicate overstated value.
- **Roll-forward integrity:** opening balance plus share of income, minus dividends, amortization, and unrealized profit, plus or minus OCI and capital transactions, should reconcile to the closing balance. Unexplained residuals indicate error or manipulation.
- **Off-balance-sheet exposure:** compare the investor's guarantees and commitments to the JV's total debt and funding needs.

**Key Points**

- Evidence for classification and joint control should come from executed contracts and investee-side confirmations, not management representations alone.
- Procedures and detection effectiveness may vary by jurisdiction, industry, and the complexity of the arrangement.

### Common Pitfalls

1. Classifying solely on the legal form (a corporation implies JV) without testing contractual terms and other facts and circumstances.
2. Using the ownership percentage to measure a JO share when the contract allocates assets, liabilities, revenues, or expenses differently.
3. Recognizing the full gain on a sale or contribution of assets to a JO or JV rather than only the portion attributable to other parties' interests.
4. Recognizing a share of profit on goods purchased from a JO before resale to a third party.
5. Applying the equity method to a JO, or proportionate consolidation to a JV, as was permitted under IAS 31.
6. Remeasuring previously held interests when joint control of a JO that is a business is obtained, or when an additional interest is acquired while joint control is retained, contrary to IFRS 11.B33C and B33CA.
7. Failing to apply IFRS 3 principles when acquiring an interest in a JO that is a business.
8. Treating a party that does not have joint control as a joint operator or joint venturer without checking the rights and obligations.
9. Ignoring long-term interests, guarantees, and expected credit losses when applying the equity method.
10. Not reassessing joint control or classification after contract amendments or changes in the parties' rights.
11. Missing the joint and several liability exposure in a JO, or overlooking the contingent liability disclosure.

### Summary of Accounting by Type

| Aspect | Joint operation | Joint venture |
| --- | --- | --- |
| Parties' rights | To assets and obligations for liabilities | To net assets |
| Consolidated financial statements | Recognize own assets, liabilities, revenues, expenses (IFRS 11.20) | Equity method (IAS 28) |
| Separate financial statements | Same as consolidated | Cost, IFRS 9, or equity method (IAS 27.10) |
| Transactions with the arrangement | Gains and losses recognized to the extent of other parties' interests (B34-B37) | Gains and losses recognized to the extent of unrelated investors' interests (IAS 28.28) |
| Acquisition of interest that is a business | IFRS 3 principles to the extent of share (21A) | Equity method applied to the investment, with fair value allocation of the basis difference |
| Impairment | Applied to individual assets (IAS 36) | Whole investment tested (IAS 28.40-43, IAS 36) |
| IFRS 12 disclosure | Judgments and interests in material arrangements | Summarized financial information, commitments, and contingencies |

Paragraph references reflect the standards as commonly cited. Entities should confirm them against the current authoritative text, including any amendments and local adoption.

**Conclusion**

IFRS 11 classifies joint arrangements by the rights and obligations of the parties, with joint control as the gateway. Joint operations are reported line by line, which gives full visibility of assets, liabilities, revenues, and expenses. Joint ventures are reported under the equity method as a single investment. Because classification and the joint-control conclusion depend on contract terms and judgments, they affect leverage, revenue, and profitability in ways that make them central to forensic review. Strong analysis combines a rigorous application of the classification steps, correct elimination of intra-group profits, complete disclosure, and independent verification of the underlying contracts and cash flows.

**Related Topics**

- Equity method mechanics: basis differences, unrealized profits, and impairment
- Changes in level of influence and transition between accounting models
- Business combinations achieved in stages and acquisitions of JO interests
- Consolidation, control assessment, and de facto control under IFRS 10
- Variable interest entities and shared power under US GAAP (ASC 810)
- IFRS 12 disclosure of interests in other entities
- Proportionate consolidation and undivided interests under US GAAP
- Joint interest billing audits in extractive industries
- Related party transactions and off-balance-sheet structures
- IFRS 18 presentation of income from JVs and associates
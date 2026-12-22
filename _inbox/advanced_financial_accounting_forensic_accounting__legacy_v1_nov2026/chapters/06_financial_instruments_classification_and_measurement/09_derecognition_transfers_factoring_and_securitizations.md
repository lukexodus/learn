## Derecognition, Transfers, Factoring, and Securitizations


### Overview

**Derecognition** is the removal of a previously recognized financial asset or financial liability from the statement of financial position. A **transfer** is an exchange of a financial asset to another party, and it only sometimes results in derecognition. **Factoring** is the sale or financing of trade receivables to a third party (the factor), and a **securitization** is a transfer of financial assets to a special-purpose entity (SPE) that funds the purchase by issuing securities. All three share one core question: has the transferor really given up the asset, or has it merely borrowed against it?

Two frameworks answer that question differently:

- **IFRS 9** uses a mixed model: first, whether contractual rights have expired or been transferred, then whether substantially all *risks and rewards* have moved, then, as a tie-breaker, whether *control* has moved.
- **US GAAP (ASC 860)** uses a *financial components* approach: a transfer is a sale only if three conditions (legal isolation, transferee freedom to pledge or exchange, no effective control retained) are all met. Otherwise the transfer is a secured borrowing.

In both frameworks, the first step is consolidation. If the transferee (typically an SPE) is consolidated by the transferor, the transfer to it generally does not remove the asset from the consolidated statements.

**Key Points**

- Under IFRS 9, a financial asset is derecognized when the contractual rights to its cash flows expire, or when it is transferred and the transfer qualifies (substantially all risks and rewards transferred, or neither transferred or retained and control relinquished).
- Under ASC 860, sale accounting requires the unit of account to qualify (an entire financial asset, a group of entire financial assets, or a *participating interest*), plus legal isolation, transferee right to pledge or exchange, and no effective control by the transferor.
- Recourse is not decisive in either framework. What matters is how much variability in cash flows the transferor still bears (IFRS) and whether recourse operates as an unconditional repurchase right or obligation (US GAAP).
- Failed sale or failed derecognition means the asset stays on the balance sheet and the proceeds are recorded as a liability.
- Securitization accounting has two independent questions, *consolidation of the vehicle* and *derecognition or sale of the assets*, and an originator can fail either and keep the assets on its balance sheet.
- Regulatory capital relief (significant risk transfer) is a separate test from accounting derecognition.
- Forensic risk concentrates in quarter-end transfers, undisclosed recourse or repurchase side agreements, aggressive valuation of retained interests, cash flow classification, and obscured supply-chain finance obligations.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Transferor / originator | Entity that transfers financial assets |
| Transferee | Entity that receives the transferred assets |
| SPE / SPV / securitization vehicle | Legal entity created to hold transferred assets and issue securities against them |
| True sale | Legal conclusion that the transfer is an outright sale, putting the assets beyond the reach of the transferor and its creditors, including in insolvency |
| Recourse | Transferor's obligation to reimburse the transferee for credit losses on transferred assets |
| Continuing involvement | Retained rights, obligations, or exposures, such as guarantees, servicing, options, or subordinated interests, in transferred assets |
| Participating interest (US GAAP) | Proportionate ownership interest in an entire financial asset with equal priority, pro rata cash flows, and no unilateral right of any holder to pledge or exchange the whole asset |
| Retained interest / beneficial interest | Claim on the SPE's cash flows kept or received by the transferor, such as a residual tranche |
| Servicing | Collecting payments, administering accounts, and handling defaults for a fee |
| Clean-up call | Option held by a servicer or transferor to repurchase remaining assets when the pool balance falls to a small fraction of the original |
| Credit enhancement | Mechanisms that protect senior investors: subordination, overcollateralization, reserve accounts, excess spread, guarantees |
| Excess spread | Pool interest income minus note coupons, servicing fees, and losses |
| Deferred purchase price (DPP) | Part of the sale consideration paid after collections, creating a retained beneficial interest |
| Reverse factoring / supply chain finance | Arrangement where a finance provider pays a buyer's suppliers early and the buyer pays the provider later |
| Significant risk transfer (SRT) | Regulatory test for bank capital relief on securitized exposures |

---

### Standards Landscape

| Framework | Key Provisions |
| --- | --- |
| IFRS 9 *Financial Instruments* | Paragraphs 3.2.1–3.2.23 (derecognition of financial assets), 3.3.1–3.3.4 (derecognition of financial liabilities), B3.2.1–B3.2.17 and B3.3.1–B3.3.8 (application guidance) |
| IFRS 10 *Consolidated Financial Statements* | Control over SPEs |
| IFRS 12 | Disclosures for unconsolidated structured entities |
| IFRS 7 | Paragraphs 42A–42H (transfers of financial assets); liquidity risk disclosures |
| IAS 7 | Supplier finance arrangement disclosures (amendments applicable from annual periods beginning 1 January 2024) |
| ASC 860 *Transfers and Servicing* | 860-10 (overall), 860-20 (sales of financial assets), 860-30 (secured borrowing and collateral), 860-50 (servicing) |
| ASC 810 *Consolidation* | Variable interest entity (VIE) model and primary beneficiary |
| ASC 820, ASC 326, ASC 320, ASC 325-40, ASC 825 | Fair value of retained interests; credit losses; classification; fair value option |
| ASC 405-50, ASU 2022-04 | Supplier finance program disclosures |
| ASU 2016-15 | Cash flow classification, including beneficial interests in securitized trade receivables |
| US Regulation AB | SEC registration and reporting for asset-backed securities |
| Credit risk retention rules (US Regulation RR, EU Securitisation Regulation) | Sponsor skin-in-the-game requirements (generally 5%) |
| Basel securitization framework | Regulatory capital and SRT |

*Paragraph references are provided for orientation. Verify them against the current consolidated text of each standard, because requirements and numbering may vary by edition and jurisdiction.*

---

### IFRS 9: Derecognition of Financial Assets

#### Step 0: Consolidate, then define the unit of account

Before applying derecognition tests, the entity consolidates all subsidiaries, including SPEs it controls, under IFRS 10. The derecognition principles are then applied at the consolidated level. A transfer to a consolidated SPE does not remove anything from the consolidated statements, so the relevant question becomes whether the SPE's own transfer to external investors qualifies.

The principles apply to a **part** of an asset only if that part is: (a) specifically identified cash flows, (b) a fully proportionate share of all cash flows, or (c) a fully proportionate share of specifically identified cash flows. Otherwise the test applies to the whole asset (or a group of similar assets).

#### Step 1 to 5: The decision sequence

```mermaid
flowchart TD
    A["Consolidate subsidiaries and SPEs (IFRS 10); apply tests at group level"] --> B["Identify the asset or part (IFRS 9 3.2.2)"]
    B --> C{"Have the contractual rights to the cash flows expired?"}
    C -->|Yes| Z["Derecognise"]
    C -->|No| D{"Has the asset been transferred? (rights transferred, or retained rights with a qualifying pass-through obligation)"}
    D -->|No| Y["Continue to recognise the asset"]
    D -->|Yes| E{"Substantially all risks and rewards transferred?"}
    E -->|Yes| Z
    E -->|"Substantially all retained"| Y1["Continue to recognise; recognise liability for consideration received"]
    E -->|"Neither transferred nor retained"| F{"Has the entity retained control?"}
    F -->|"No: transferee can sell unilaterally to a third party"| Z
    F -->|Yes| G["Continue to recognise to the extent of continuing involvement"]
```

**Is the asset "transferred"?** An entity has transferred an asset if it either (a) transfers the contractual rights to receive the cash flows, or (b) retains those rights but assumes a contractual obligation to pass the cash flows through to one or more recipients. In case (b), the **pass-through conditions** must all be met:

1. The entity has no obligation to pay amounts to the eventual recipients unless it collects equivalent amounts from the asset (short-term advances with interest at market rates are allowed).
2. The entity is prohibited by the transfer terms from selling or pledging the asset, other than as security to the eventual recipients.
3. The entity must remit collected cash without material delay, and it cannot reinvest the cash except in cash equivalents with interest passed to the recipients.

**Risks and rewards evaluation.** The entity compares its exposure, before and after the transfer, to the variability in the **present value of the asset's future net cash flows**. Risks include credit risk, prepayment risk, late payment risk, and interest rate and currency risk. IFRS 9 gives no numeric bright line for "substantially all." Where the entity's exposure has not changed significantly, it has retained substantially all risks and rewards. Where its remaining exposure is insignificant relative to total variability, it has transferred substantially all of them.

**Control.** If the entity has neither transferred nor retained substantially all risks and rewards, it looks at whether the transferee can practically sell the asset in its entirety to an unrelated third party, unilaterally and without imposing additional restrictions. If so, the transferor has lost control and derecognizes.

#### Gain or loss on derecognition

When an asset is derecognized in its entirety:

$$\text{Gain or loss} = \underbrace{\text{Consideration received} + \text{New assets obtained} - \text{New liabilities assumed}}_{\text{Net consideration}} - \text{Carrying amount} + \text{OCI reclassified}$$

- Cumulative gains or losses previously in other comprehensive income (OCI) on debt instruments at fair value through OCI (FVOCI) are reclassified to profit or loss.
- Gains or losses on equity instruments designated at FVOCI are not reclassified.
- If only part of an asset is derecognized, the carrying amount is allocated between the derecognized and retained parts in proportion to their **relative fair values**.
- A new servicing asset or liability is recognized when the transferor retains servicing.

#### When the transfer fails or partially fails

| Outcome | Accounting |
| --- | --- |
| Substantially all risks and rewards retained | Continue to recognize the whole asset; recognize a financial liability for the consideration received; recognize income on the asset and expense on the liability without offsetting |
| Continuing involvement (neither transferred nor retained, control retained) | Continue to recognize the asset to the extent of continuing involvement, which is the extent to which the entity is exposed to changes in value of the asset; recognize an associated liability measured so that the net carrying amounts reflect the rights and obligations retained |
| Guarantee given over a transferred asset | Extent of continuing involvement equals the lower of the asset's carrying amount and the maximum consideration the entity could be required to repay |
| Collateral | Collateral received that the holder can sell or repledge may be recognized by the holder only in specific circumstances; collateral provided continues to be recognized by the provider unless it defaults |

#### Illustration: quantifying retained variability

IFRS 9 requires judgment, and one practice is to quantify variability using scenario analysis. [Inference: IFRS 9 prescribes no numeric method or threshold, and practice often uses a majority-of-variability screen such as retaining roughly 90% or more as "substantially all". This is not a requirement.]

**Example**

Entity J transfers a USD 10,000,000 receivables pool. Possible credit loss outcomes (as a percentage of the pool) are 0%, 2%, 4%, and 8%, with probabilities 30%, 40%, 20%, and 10%. The mean loss is 2.4%, and the variance of loss is 5.44 (in percentage points squared). Entity J provides a first-loss guarantee, and the question is how much variability it retains under three guarantee sizes.

**Output**

| Guarantee covers first | Retained loss outcomes | Retained mean | Retained variance | Share of original variability retained | Indicative conclusion |
| --- | --- | --- | --- | --- | --- |
| 8% (all possible loss) | 0, 2, 4, 8 | 2.4% | 5.44 | 100% | Substantially all retained; continue to recognize |
| 5% | 0, 2, 4, 5 | 2.1% | 2.89 | about 53% | Neither transferred nor retained; assess control |
| 1% | 0, 1, 1, 1 | 0.7% | 0.21 | about 4% | Substantially all transferred; derecognize (assuming other risks such as late payment are also transferred) |

The retained share is computed as:

$$\frac{\text{Var}(\min(L,\,g))}{\text{Var}(L)}$$

where $L$ is the loss outcome and $g$ is the guarantee cap. The illustration simplifies by using undiscounted losses and ignoring late payment and dilution risk.

#### Recent change: recognition and derecognition dates and electronic payments

The IASB amended IFRS 9 in May 2024, and the amendments apply to annual periods beginning on or after 1 January 2026. That means they are now in force for calendar-year entities reporting for 2026. [bdo](https://www.bdo.co.uk/en-gb/insights/audit-and-assurance/financial-reporting-solutions/amendments-to-ifrs-9-on-derecognition-of-financial-liabilities)

- Derecognition of a financial asset stays tied to the expiry of the right to receive cash, which only occurs when the cash is received. [ey](https://ey.com/content/dam/ey-unified-site/ey-com/en-gl/technical/ifrs-technical-resources/documents/ey-gl-apply-fi-amendments-cm-12-2024.pdf)
- For financial liabilities, settlement through an electronic payment system is now generally treated as extinguishing the liability on the settlement date, unless the entity applies a policy choice to derecognize earlier when certain criteria are met. [rsmuk](https://www.rsmuk.com/insights/bridging-the-gaap/understanding-the-iasbs-amendments-to-ifrs-9-and-ifrs-7)
- The exception criteria include that the entity cannot practically cancel the payment instruction and that settlement risk of the payment system is insignificant. [houseblend](https://www.houseblend.io/articles/pdfs/ifrs-9-amendments-2026.pdf)
- The policy choice can be made system by system. [kpmg](https://info.kpmg.us/xx/en/home/insights/2022/09/accounting-electronic-payments.html)

Receivables factored through bank transfers, and payables settled by electronic transfer, can therefore fall under revised timing rules, so cut-off controls matter.

---

### Derecognition of Financial Liabilities

| Topic | IFRS 9 | US GAAP |
| --- | --- | --- |
| Extinguishment | Liability is removed when the obligation is discharged, cancelled, or expires (IFRS 9 3.3.1) | Debtor is relieved by payment, or is legally released by the creditor or by the courts (ASC 405-20) |
| Exchange or modification of debt | Substantially different terms are accounted for as extinguishment of the old liability and recognition of a new one | ASC 470-50 applies a comparable test |
| Quantitative test | The 10% test: present value of cash flows under new terms (including fees paid net of fees received), discounted at the original effective interest rate, differs by at least 10% from the remaining cash flows of the original liability (B3.3.6) | The 10% cash flow test applies, with additional considerations for certain modifications and for line-of-credit arrangements |
| Gain or loss | Difference between carrying amount and consideration paid, in profit or loss | Same, with exceptions for related-party transactions |
| Non-substantial modification | Carrying amount adjusted to the present value of modified cash flows at the original effective interest rate, with the adjustment in profit or loss | Generally treated as a modification, with costs and fees capitalized or expensed depending on the circumstance |

Reverse factoring and supplier finance arrangements raise a liability-derecognition question for the buyer: whether the payable has been extinguished and replaced by a financing obligation to the finance provider, or remains a trade payable. The analysis considers legal discharge, changes in terms such as extended payment dates, and whether the buyer's obligation to the finance provider differs in nature from the original trade payable.

---

### US GAAP: ASC 860 Transfers of Financial Assets

#### Scope and unit of account

ASC 860 applies to transfers of financial assets (sales, securitizations, factoring, repurchase agreements, securities lending, loan participations). For a transfer of a **portion** of a financial asset to qualify for sale accounting, the portion must be a **participating interest**. A participating interest has all of these characteristics:

- It is a proportionate (pro rata) ownership interest in an entire financial asset.
- Cash flows are divided proportionately, and rights have equal priority (no subordination of one holder to another).
- No party has the right to pledge or exchange the entire financial asset unless all holders agree.
- No holder has recourse to the transferor or to another holder, other than standard representations and warranties and servicing-related obligations.

A subordinated slice, a first-loss piece, or a strip of interest only is not a participating interest, so a transfer of such a portion is a secured borrowing. This rule has a large effect on loan participations and pooled-asset sales.

#### The three sale conditions

```mermaid
flowchart TD
    A["Transfer of a financial asset"] --> B{"Is the unit of account an entire financial asset, group of entire assets, or participating interest?"}
    B -->|No| F["Secured borrowing"]
    B -->|Yes| C{"Is the transferee consolidated by the transferor?"}
    C -->|Yes| F2["No sale at the consolidated level; assets remain recognised"]
    C -->|No| D{"Legal isolation: assets beyond reach of transferor and its creditors, even in bankruptcy?"}
    D -->|No| F
    D -->|Yes| E{"Transferee, or its beneficial interest holders, free to pledge or exchange without constraint giving the transferor more than a trivial benefit?"}
    E -->|No| F
    E -->|Yes| G{"Transferor retains effective control through a repurchase agreement, unilateral call, or favourable put?"}
    G -->|Yes| F
    G -->|No| H["Sale: derecognise assets; recognise proceeds, retained interests, servicing and liabilities at fair value; gain or loss in earnings"]
```

| Condition | What is assessed | Evidence |
| --- | --- | --- |
| **Legal isolation** | Whether transferred assets are put presumptively beyond the reach of the transferor, its creditors, and any bankruptcy trustee or receiver, even in bankruptcy or receivership | Legal opinion ("true sale" opinion), analysis of the transferor's jurisdiction, and consideration of any recharacterization or substantive consolidation risk |
| **Transferee's rights** | Whether the transferee (or, for a securitization vehicle, the beneficial interest holders) has the right to pledge or exchange the assets (or beneficial interests) | Absence of constraints that provide the transferor more than a trivial benefit; for an entity limited to holding the assets, the test is applied at the holder level |
| **Effective control** | Whether the transferor keeps control through agreements | No (1) agreement both entitling and obligating the transferor to repurchase before maturity; (2) unilateral ability to cause the holder to return specific assets together with a more-than-trivial benefit, other than a clean-up call; or (3) put option so favorable to the transferee that exercise is probable |

The consolidation analysis comes first. If the transferor must consolidate the transferee under ASC 810 (for example as primary beneficiary of a VIE), the transferred assets remain in the consolidated financial statements, and the transfer is not accounted for as a sale at that level.

#### Accounting if the transfer is a sale

1. **Derecognize** the transferred assets at their carrying amount.
2. **Recognize at fair value**: cash and other assets received, beneficial interests or other retained interests, servicing assets or liabilities, and any liabilities incurred (recourse obligations, guarantees, written options or forwards).
3. **Recognize a gain or loss** in earnings:

$$\text{Gain or loss} = \text{Cash proceeds} + FV(\text{Assets received}) - FV(\text{Liabilities incurred}) - \text{Carrying amount of assets sold} - \text{Transaction costs}$$

4. If only a participating interest is sold, allocate the carrying amount between the sold portion and the retained portion based on **relative fair values** at the transfer date.

**Subsequent accounting for retained interests:**

- Retained beneficial interests are classified as debt or equity securities under ASC 320 or ASC 321 where applicable, or measured under the fair value option; beneficial interests are also evaluated under ASC 326 or ASC 325-40 depending on the instrument. [Inference: the allowance framework applied to beneficial interests depends on their classification and credit quality, so confirm the applicable subtopic.]
- **Servicing assets and liabilities** (ASC 860-50) are initially measured at fair value. Subsequently, the entity elects, by class of servicing, either the **amortization method** (amortize in proportion to and over the period of estimated net servicing income, with impairment testing by strata) or the **fair value method** (remeasure through earnings).

#### Accounting if the transfer fails (secured borrowing)

- The transferor keeps the assets on its balance sheet and recognizes the proceeds as a liability (secured borrowing).
- Interest income on the assets and interest expense on the borrowing are recognized separately.
- The transferee does not recognize the asset and records a receivable for its payment.
- If collateral changes hands, accounting follows ASC 860-30: the secured party recognizes collateral it has the right to sell or repledge only when specified conditions exist, such as the debtor defaulting.

#### Repurchase agreements, securities lending, and similar arrangements

| Arrangement | Typical US GAAP result |
| --- | --- |
| Repurchase agreement where the transferor both is entitled and obligated to repurchase the same or substantially the same asset before maturity | Secured borrowing (effective control retained) |
| Repurchase-to-maturity transactions | Secured borrowing |
| Securities lending with cash collateral | Secured borrowing; collateral is recognized by the lender |
| Transfer of loan participation that fails the participating interest definition | Secured borrowing |
| Transfer with a clean-up call (small residual pool) | Not by itself a failure of the effective control condition |

#### Recent developments

At a September 16, 2026 meeting, the FASB discussed stakeholder feedback on Topic 860 in response to its January 2025 agenda consultation. That meeting was an agenda prioritization discussion, so the existing ASC 860 requirements described here remain in effect. A 2026 update to a major firm's ASC 860 guide added clarifications related to transfers of crypto assets and other ASC 860 matters. The classification of digital assets as financial assets, and therefore the application of ASC 860, is an area to monitor. [Unverified: confirm the status of any FASB project on Topic 860 before relying on the current requirements remaining unchanged.] [fasb](https://storage.fasb.org/BMHO20260916.pdf)[iasplus](https://iasplus.com/api/v1/client/publications/100535/document)

---

### Consolidation of Securitization Vehicles

| Framework | Model | Key Test |
| --- | --- | --- |
| IFRS 10 | Control model | Power over the relevant activities, exposure or rights to variable returns, and the ability to use power to affect returns; assessed for structured entities by looking at design, purpose, and who directs the activities that most affect returns (often servicing and default management) |
| ASC 810 | VIE model, then voting interest model | An entity is a VIE if it has insufficient equity at risk, or its equity holders lack the characteristics of a controlling financial interest. The **primary beneficiary** consolidates, and it is the party that has both (a) the power to direct the activities that most significantly affect the VIE's economic performance and (b) the obligation to absorb losses, or right to receive benefits, that could potentially be significant to the VIE |

Practical points:

- A servicer with power over default management plus a retained residual or subordinated tranche typically has both elements and consolidates.
- Kick-out rights, removal rights for the servicer, and the identity of the party controlling decisions are central.
- Consolidation is reassessed on an ongoing basis under ASC 810 as facts change (for example, when the sponsor acquires additional tranches or changes servicing rights).
- If an originator consolidates the vehicle, the originator's financial statements show the pool of loans and the external notes issued, regardless of whether a legal sale to the vehicle occurred.

---

### Factoring

#### Types of arrangements

| Type | Description | Key accounting question |
| --- | --- | --- |
| Recourse factoring | Seller bears credit loss risk and may be obligated to reimburse the factor | Whether the seller retains substantially all risks (IFRS) or effective control (US GAAP) |
| Non-recourse factoring | Factor bears credit risk of customer default | Whether risks such as late payment and dilution (returns, discounts, disputes) are also transferred |
| Notification factoring | Customer is notified and pays the factor | Easier to demonstrate transfer of rights |
| Non-notification (confidential) factoring | Seller continues to collect and remits to the factor | Test of pass-through conditions (IFRS) and servicing arrangements |
| Maturity factoring | Factor pays on the due date, not in advance | May be a collection service rather than a financing transaction |
| Invoice discounting | Seller borrows against receivables and often retains collection | Frequently a secured borrowing |
| Reverse factoring (supply chain finance) | Finance provider pays the buyer's suppliers early at a discount | Buyer's classification and disclosure of payables |

#### IFRS 9 analysis of risks

| Risk | Meaning | Effect on derecognition analysis |
| --- | --- | --- |
| Credit risk | Customer fails to pay | Transfer without recourse removes most credit risk |
| Late payment (slow pay) risk | Customer pays later than due, and the factor charges interest or the seller bears a time-based price adjustment | If the seller bears it through a variable fee, a significant share of variability may stay with the seller |
| Dilution risk | Returns, credit notes, disputes, and discounts reduce the amount collectible | If not transferred, the seller retains exposure |
| Interest rate risk | Fee linked to a floating rate over the collection period | Retained exposure suggests the arrangement may be a financing |

An arrangement where the seller keeps both credit risk and late payment risk usually fails derecognition. A true non-recourse sale where the factor assumes credit, late payment, and dilution risk generally qualifies. Mixed arrangements, such as a retained deferred purchase price absorbing the first losses, require the variability analysis described earlier. [Inference: the conclusion for mixed arrangements depends on facts and on the quantification of retained variability.]

#### US GAAP analysis

- Recourse alone does not prevent sale accounting if the three ASC 860 conditions are met. The recourse obligation is a **liability recognized at fair value** and reduces the gain.
- Effective control may be retained if the seller is both entitled and obligated to repurchase receivables, for example through a full repurchase obligation for any unpaid invoice at maturity at a fixed price. Facts matter here.
- Legal isolation depends on the legal form of the transfer and local law.

**Example**

Entity K has trade receivables of USD 1,000,000 face value. A factor advances 80% (800,000), charges a 2% fee on face value (20,000), and pays the remaining 18% (180,000) upon collection.

**Case A: US GAAP sale, without recourse**

| Entry | Debit | Credit |
| --- | --- | --- |
| Cash | 800,000 |  |
| Receivable from factor (holdback) | 180,000 |  |
| Loss on sale of receivables (fee) | 20,000 |  |
| Accounts receivable |  | 1,000,000 |

**Case B: IFRS 9, derecognition fails (full recourse, risks retained)**

At transfer:

| Entry | Debit | Credit |
| --- | --- | --- |
| Cash | 800,000 |  |
| Borrowing from factor |  | 800,000 |

On collection of 1,000,000 by the factor:

| Entry | Debit | Credit |
| --- | --- | --- |
| Borrowing from factor | 800,000 |  |
| Finance cost (factor fee) | 20,000 |  |
| Cash (holdback released) | 180,000 |  |
| Accounts receivable |  | 1,000,000 |

**Case C: US GAAP sale with a recourse obligation**

Assume the recourse obligation has a fair value of 15,000 at the transfer date.

| Entry | Debit | Credit |
| --- | --- | --- |
| Cash | 800,000 |  |
| Receivable from factor (holdback) | 180,000 |  |
| Loss on sale of receivables (20,000 fee plus 15,000 recourse) | 35,000 |  |
| Accounts receivable |  | 1,000,000 |
| Recourse liability (fair value) |  | 15,000 |

The recourse liability is subsequently measured under the applicable guidance for guarantees and credit-related obligations. [Inference: confirm whether ASC 460 or credit loss guidance governs the subsequent measurement.]

**Output**

| Metric | Case A | Case B | Case C |
| --- | --- | --- | --- |
| Receivables on balance sheet after transfer | 0 | 1,000,000 | 0 |
| Liabilities recognized | 0 | 800,000 | 15,000 |
| Impact on operating cash flow at transfer | Typically operating inflow of 800,000 | Financing inflow of 800,000 under IFRS | Typically operating inflow of 800,000 |
| Debt covenants and leverage | Unchanged | Increased | Slightly increased |

Cash flow classification matters. Under US GAAP, cash received from a sale of trade receivables is generally operating, while collections on a retained beneficial interest in securitized trade receivables (the deferred purchase price) are investing inflows (ASU 2016-15). Under IFRS, proceeds from an arrangement that fails derecognition are generally financing. These differences give transferors room to alter reported operating cash flow.

#### Reverse factoring and supplier finance disclosures

- **IFRS:** the May 2023 amendments to IAS 7 and IFRS 7, applicable from annual periods beginning on or after 1 January 2024, require disclosure of the terms and conditions, the carrying amount of liabilities that are part of the arrangements, the amounts for which finance providers have paid suppliers, payment term ranges, non-cash changes, and liquidity risk concentration.
- **US GAAP:** ASU 2022-04 (ASC 405-50) requires buyers to disclose key terms, the confirmed outstanding obligation at period end, the balance sheet line item, and an annual rollforward (the rollforward requirement took effect one year after the other disclosures).

---

### Securitization

#### Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-label="Securitization structure (svg_diagram)">
<title>Securitization Structure (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Securitization Structure (svg_diagram)</text>
<rect x="30" y="150" width="170" height="90" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="115" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Originator</text>
<text x="115" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(transferor, sponsor)</text>
<rect x="330" y="120" width="200" height="140" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="430" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SPV / Trust</text>
<text x="430" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Holds the loan pool</text>
<text x="430" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Issues tranched notes</text>
<text x="430" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pays by waterfall</text>
<rect x="660" y="60" width="220" height="64" rx="8" fill="#fff4e5" stroke="#b36b00" stroke-width="2" />
<text x="770" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Senior notes</text>
<text x="770" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Paid first, lowest risk</text>
<rect x="660" y="156" width="220" height="64" rx="8" fill="#fff4e5" stroke="#b36b00" stroke-width="2" />
<text x="770" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Mezzanine notes</text>
<text x="770" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Absorb losses after residual</text>
<rect x="660" y="252" width="220" height="64" rx="8" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="770" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Residual / first loss</text>
<text x="770" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Often retained by originator</text>
<rect x="30" y="330" width="170" height="60" rx="8" fill="#f3f3f3" stroke="#555555" stroke-width="2" />
<text x="115" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Borrowers</text>
<rect x="330" y="330" width="200" height="60" rx="8" fill="#f3f3f3" stroke="#555555" stroke-width="2" />
<text x="430" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Servicer</text>
<line x1="200" y1="178" x2="326" y2="178" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="263" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Loans (sale)</text>
<line x1="326" y1="214" x2="204" y2="214" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="263" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cash proceeds</text>
<line x1="530" y1="150" x2="656" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="190" x2="656" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="230" x2="656" y2="280" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="590" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Notes issued</text>
<line x1="200" y1="360" x2="326" y2="360" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="263" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Payments</text>
<line x1="430" y1="326" x2="430" y2="264" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="470" y="300" font-family="Arial, sans-serif" font-size="11" fill="#111111">Collections</text>
<text x="450" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Losses are absorbed from the bottom of the structure upward (svg_diagram)</text>
</svg>

#### Credit enhancement and loss allocation

For a USD 100,000,000 pool with Senior 85,000,000, Mezzanine 10,000,000, and Residual 5,000,000:

$$\text{Subordination for senior notes} = \frac{10{,}000{,}000 + 5{,}000{,}000}{100{,}000{,}000} = 15\%$$

| Pool loss | Residual loss | Mezzanine loss | Senior loss |
| --- | --- | --- | --- |
| 3,000,000 | 3,000,000 (60% of residual) | 0 | 0 |
| 5,000,000 | 5,000,000 (wiped out) | 0 | 0 |
| 7,000,000 | 5,000,000 | 2,000,000 (20% of mezzanine) | 0 |
| 16,000,000 | 5,000,000 | 10,000,000 | 1,000,000 |

Excess spread is an additional first line of protection:

$$\text{Excess spread} = \text{Pool yield} - \text{Weighted note coupon} - \text{Servicing fee} - \text{Expected loss rate}$$

For a pool yielding 7.0%, a weighted note coupon of 4.5%, a servicing fee of 0.5%, and expected losses of 1.0%, the excess spread is 1.0% per year, which accrues to the residual holder if realized.

#### Accounting sequence for the originator

1. **Consolidation:** decide whether the originator controls (IFRS 10) or is the primary beneficiary of (ASC 810) the securitization entity.
2. **Derecognition or sale:** apply IFRS 9 (risk and rewards, then control) or ASC 860 (legal isolation, free to pledge or exchange, no effective control) to the transfer.
3. **Initial measurement:** measure the gain or loss, retained interests, servicing assets or liabilities, and any recourse or guarantee liabilities.
4. **Subsequent measurement:** apply the appropriate classification and impairment model to retained interests, and the servicing method to servicing rights.
5. **Disclosure:** provide information on transferred assets, continuing involvement, VIEs, and key valuation assumptions.

Under IFRS, retaining a first-loss residual tranche that absorbs most expected losses commonly means the originator retains substantially all risks and rewards, and the pool stays on the balance sheet. Under US GAAP, retaining a residual does not prevent a sale if the vehicle is not consolidated and the three conditions are met, but the retained residual often makes the originator the primary beneficiary of the vehicle, which leads to consolidation.

**Example**

Entity L securitizes a loan pool with a carrying amount of USD 98,000,000. The vehicle is a legally isolated trust that Entity L does not consolidate, and all three ASC 860 conditions are met. Fair values at the transfer date are as follows.

| Item | Fair value |
| --- | --- |
| Senior and mezzanine notes sold to investors (cash received) | 96,200,000 |
| Retained residual tranche | 4,800,000 |
| Servicing asset | 1,000,000 |
| Transaction costs paid | 500,000 |

$$\text{Gain} = 96{,}200{,}000 + 4{,}800{,}000 + 1{,}000{,}000 - 98{,}000{,}000 - 500{,}000 = 3{,}500{,}000$$

**Output**

| Entry (sale accounting) | Debit | Credit |
| --- | --- | --- |
| Cash (96,200,000 less 500,000 costs) | 95,700,000 |  |
| Retained beneficial interest (residual) | 4,800,000 |  |
| Servicing asset | 1,000,000 |  |
| Loans receivable |  | 98,000,000 |
| Gain on sale of loans |  | 3,500,000 |

**Contrast: failed sale or consolidated vehicle**

If the transfer is not a sale (or the vehicle is consolidated), the loans stay on the balance sheet and the notes are recognized as liabilities, with no gain.

| Entry (secured borrowing) | Debit | Credit |
| --- | --- | --- |
| Cash | 96,200,000 |  |
| Notes payable (par value assumed 95,000,000) |  | 95,000,000 |
| Premium on notes payable |  | 1,200,000 |
| Debt issuance costs (contra-liability) | 500,000 |  |
| Cash (costs paid) |  | 500,000 |

The loans continue to earn interest income, the notes accrue interest expense, and no servicing asset or retained interest is recognized because no sale occurred.

#### Valuing retained interests

Retained interests and servicing assets are typically valued with discounted cash flow models using assumptions for prepayment, default, loss severity, and discount rate:

$$FV = \sum_{t=1}^{T} \frac{E[CF_t \mid CPR, CDR, LGD]}{(1 + r)^t}$$

where $CPR$ is the conditional prepayment rate, $CDR$ is the conditional default rate, $LGD$ is loss given default, and $r$ is the discount rate. These are commonly Level 3 inputs, and fair value is highly sensitive to them. A 10% change in the prepayment or default assumptions can move the value of an interest-only strip or residual by a much larger percentage. [Inference: sensitivity magnitude depends on structure and is not uniform across deals.]

#### Regulatory overlay

- **Risk retention:** US Regulation RR and the EU Securitisation Regulation generally require sponsors or originators to retain at least 5% of the credit risk, which can force the sponsor to hold a retained interest that affects both consolidation and derecognition analysis.
- **Registration and reporting:** US public ABS offerings are subject to Regulation AB loan-level and servicing reporting.
- **Capital relief:** Basel securitization rules require significant risk transfer for banks to reduce risk-weighted assets. Accounting derecognition is neither necessary nor sufficient for SRT, so the two conclusions can diverge.

---

### Disclosures

| Area | Typical Content |
| --- | --- |
| IFRS 7 paras 42A–42H | For transferred assets not derecognized in their entirety: nature of assets, risks and rewards retained, carrying amounts of assets and associated liabilities, and fair values. For derecognized assets with continuing involvement: carrying amounts, fair value of continuing involvement, maximum exposure to loss, undiscounted repurchase cash flows, and gain or loss on transfer |
| IFRS 12 | Nature, purpose, size, activities, financing, and risks of unconsolidated structured entities; support provided or intended |
| ASC 860-20-50, 860-30-50 | Accounting policies for transfers, servicing, and retained interests; gains and losses; key valuation assumptions and sensitivity for retained interests; assets pledged as collateral; secured borrowings |
| ASC 810-10-50 | Significant judgments on VIE consolidation, assets and liabilities of consolidated VIEs, maximum exposure to loss for unconsolidated VIEs |
| ASC 820 | Fair value hierarchy, valuation techniques, and Level 3 reconciliations for retained interests |

---

### IFRS and US GAAP Comparison

| Topic | IFRS 9 | US GAAP (ASC 860) |
| --- | --- | --- |
| Core approach | Risks and rewards first, control as tie-breaker | Financial components: legal isolation, free to pledge or exchange, no effective control |
| Role of consolidation | Applied first at the consolidated level | Applied first; transfers to consolidated affiliates are not sales at the consolidated level |
| Partial transfers | Only specifically identified cash flows, fully proportionate share, or fully proportionate share of specifically identified cash flows | Participating interest requirement |
| Recourse and subordination | Evaluated through variability analysis | Subordination fails the participating interest test; recourse is a liability if sale conditions are met |
| Continuing involvement | Recognition of the asset to the extent of continuing involvement | Sale accounting and recognition of new assets and liabilities at fair value; no continuing involvement model |
| Legal isolation | Not an explicit criterion, but legal form influences the analysis | Explicit criterion supported by legal opinions |
| Retained interests | Part of the continuing involvement or risk analysis | Recognized at fair value as proceeds |
| Failed transfer | Continue to recognize asset and liability | Secured borrowing |
| Electronic payment settlement date | Policy option for liabilities after 2024 amendments (effective 1 January 2026) | Not addressed by an equivalent standard |

---

### Forensic Accounting Perspective

#### Distortion patterns

| Pattern | Description | Why it matters |
| --- | --- | --- |
| Quarter-end balance sheet window dressing | Short-term sales or repo-style transactions treated as sales near period end and reversed afterward | Understates leverage and borrowing at the reporting date |
| Hidden recourse or repurchase side agreements | Oral or side-letter commitments to repurchase receivables or compensate the transferee | Defeats the legal isolation or effective control analysis, so assets and debt are understated |
| Round-tripping | Transferor funds the purchaser, or buys back similar assets from the same counterparty soon after | Substance is a borrowing |
| Engineered "true sale" legal opinions | Opinions that rely on a favorable jurisdiction or narrow assumptions | Opinions may not cover all facts, and different jurisdictions may reach different conclusions |
| Non-consolidation of controlled vehicles | Structuring ownership, voting, or decision rights to avoid being primary beneficiary or controlling party | Hides assets, liabilities, and losses off balance sheet |
| Aggressive valuation of retained interests | Low default or high excess spread assumptions to inflate gain on sale | Front-loads earnings and overstates residual assets |
| Servicing asset overvaluation | Understated prepayment speeds or excessive servicing fees | Inflates assets and delays impairment |
| Cash flow classification gaming | Factoring or deferred purchase price structures that convert financing into operating cash flow | Overstates cash generated from operations |
| Obscured supply chain finance | Payables presented as trade payables when economically they are bank debt | Understates debt and distorts liquidity analysis |
| Selective disclosure | Omitting continuing involvement, VIE exposure, or maximum loss | Hides risk concentrations |

Well-documented public cases illustrate the pattern. Lehman Brothers' "Repo 105" transactions, described in the 2010 bankruptcy examiner's report, were structured to qualify as sales and temporarily reduce reported assets and leverage by tens of billions of dollars around reporting dates. The Enron collapse involved off-balance-sheet vehicles that failed independence and equity-at-risk expectations. Late-1990s subprime lenders were criticized for aggressive valuations of residual interests recognized upon securitization, and the 2018 collapse of Carillion and later failures linked to supply chain finance are widely cited for obscuring debt. [Illustrative references from public record. Verify details and figures against primary sources before relying on them.]

#### Red flags and procedures

| Red flag | Possible scheme | Forensic procedure |
| --- | --- | --- |
| Receivables or inventory fall sharply at period end and rebound after | Window dressing | Compare balances at period end versus average intra-period balances; inspect post-period reversals |
| DSO falls while customer payment behavior is unchanged | Undisclosed factoring | Compute DSO adjusted for receivables sold; confirm with customers; review bank statements for factor remittances |
| Repurchases, "credit notes," or buy-backs shortly after sales | Hidden recourse | Test subsequent period entries, credit memos, and returns by counterparty |
| Legal opinion with narrow assumptions or from a different jurisdiction than the transferor | Weak true sale support | Read the opinion, test assumptions, and consult legal specialists |
| Transferor retains servicing, residual, liquidity support, and kick-out rights | Control not relinquished or VIE not consolidated | Reperform the consolidation analysis and the variability analysis |
| Gain on sale growth disproportionate to origination volume | Valuation inflation | Reperform residual valuation; back-test assumptions against actual losses and prepayments |
| Retained interest carrying value rises while pool performance deteriorates | Delayed impairment | Compare cash received on retained interests with modeled cash flows |
| Operating cash flow strong only because of receivable sales | Cash flow manipulation | Disaggregate operating cash flow before and after the effect of receivable transfers |
| Large "other payables" or "trade payables" with long extended terms | Reverse factoring | Review supplier finance disclosures, terms, and external confirmations with finance providers |
| Related-party SPEs or entities with thin outside equity | Off-balance-sheet debt | Obtain the legal entity chart, trace funding and guarantees, and test consolidation |

#### Receivable transfer screening script

The script below screens quarterly data for signs of receivable sales that improve reported working capital metrics. It is a screening aid that produces false positives, and flags require corroboration from contracts and bank evidence.

```python
import csv

REQUIRED = ["period", "ar_reported", "ar_sold_outstanding", "revenue", "days_in_period"]


def load(path):
    rows = []
    with open(path, newline="", encoding="utf-8") as fh:
        for rec in csv.DictReader(fh):
            missing = [c for c in REQUIRED if c not in rec]
            if missing:
                raise ValueError(f"Missing columns: {missing}")
            rows.append({
                "period": rec["period"],
                "ar_reported": float(rec["ar_reported"]),
                "ar_sold_outstanding": float(rec["ar_sold_outstanding"]),
                "revenue": float(rec["revenue"]),
                "days": float(rec["days_in_period"]),
            })
    return rows


def dso(ar, revenue, days):
    return ar / revenue * days if revenue else float("nan")


def analyze(rows, share_threshold=0.10, dso_gap_days=5.0):
    findings = []
    prev_reported = None
    for r in rows:
        reported = dso(r["ar_reported"], r["revenue"], r["days"])
        adjusted = dso(r["ar_reported"] + r["ar_sold_outstanding"], r["revenue"], r["days"])
        total_ar = r["ar_reported"] + r["ar_sold_outstanding"]
        share_sold = r["ar_sold_outstanding"] / total_ar if total_ar else 0.0
        r.update(dso_reported=reported, dso_adjusted=adjusted, share_sold=share_sold)

        if share_sold >= share_threshold:
            findings.append((r["period"], "high_share_of_receivables_sold", round(share_sold, 3)))
        if adjusted - reported >= dso_gap_days:
            findings.append((r["period"], "reported_dso_understates_adjusted", round(adjusted - reported, 1)))
        if prev_reported is not None and reported < prev_reported and adjusted >= prev_reported:
            findings.append((r["period"], "reported_dso_improved_but_adjusted_not", round(adjusted - reported, 1)))
        prev_reported = reported
    return findings


if __name__ == "__main__":
    data = load("receivables_quarterly.csv")
    for flag in analyze(data):
        print(flag)
```

```mermaid
flowchart TD
    A["Obtain transfer agreements, legal opinions, and entity chart"] --> B["Identify all transfers near period end and any reversals"]
    B --> C{"Is the transferee consolidated or a VIE controlled by the transferor?"}
    C -->|Yes| D["Challenge any sale or derecognition conclusion at the consolidated level"]
    C -->|No| E{"Do side agreements, repurchases, or subordinated support exist?"}
    E -->|Yes| F["Reassess legal isolation, effective control, and risks and rewards"]
    E -->|No| G["Test valuation of retained interests and servicing assets"]
    F --> G
    G --> H["Back-test assumptions against actual losses and prepayments"]
    H --> I["Analyse cash flow classification and working capital metrics"]
    I --> J["Review disclosures for continuing involvement and VIE exposure"]
    J --> K["Document findings and quantify potential misstatement"]
```

**Documentation checklist for a transfer assessment:**

- Description of the assets, the counterparties, and the commercial purpose of the transfer.
- Consolidation conclusion for the transferee under IFRS 10 or ASC 810.
- IFRS 9 risks-and-rewards and control analysis, or the ASC 860 three-condition analysis, with supporting legal opinions.
- Inventory of all continuing involvement: servicing, guarantees, options, subordinated interests, liquidity support, and side letters.
- Fair value measurement of all assets obtained and liabilities incurred, with inputs and hierarchy level.
- Calculation of gain or loss and the journal entries.
- Cash flow statement classification rationale.
- Disclosure checklist and review of subsequent events.

---

### Common Pitfalls

- Concluding that a non-recourse label alone means derecognition, without testing late payment and dilution risk or a retained deferred purchase price.
- Treating a legal sale as automatically an accounting sale without testing consolidation of the transferee.
- Applying US GAAP sale conditions to a transfer of a subordinated or first-loss portion that does not meet the participating interest definition.
- Applying IFRS 9 without first consolidating the SPE and evaluating derecognition at the consolidated level.
- Ignoring the dependence of derecognition on **all** parts of the arrangement, including put and call options, total return swaps, and guarantees with the same or a related counterparty.
- Failing to recognize a recourse or guarantee liability at fair value on a sale.
- Using different prepayment and default assumptions for retained interest valuation and for the originator's own loan loss estimates.
- Treating regulatory SRT as proof of accounting derecognition, or the reverse.
- Classifying the proceeds of failed-derecognition transactions as operating cash flow under IFRS.
- Overlooking disclosure obligations for supplier finance, unconsolidated structured entities, and continuing involvement.

---

**Conclusion**

Derecognition and transfer accounting asks whether the transferor has actually surrendered the economics and control of a financial asset. IFRS 9 reaches the answer through consolidation, then risks and rewards, then control, and ASC 860 reaches it through the unit of account, legal isolation, the transferee's freedom to pledge or exchange, and the absence of effective control. Factoring and securitization are applications of the same tests to common structures, and recourse, subordination, retained interests, servicing, and consolidation of the vehicle are the variables that decide the result. Forensic review focuses on period-end transfers, undisclosed side arrangements, valuation of retained interests, cash flow classification, and incomplete disclosure of continuing involvement.

**Related Topics**

- IFRS 10 control model and ASC 810 variable interest entities
- Servicing rights, amortization versus fair value methods
- Repurchase agreements, securities lending, and collateral accounting
- Fair value measurement and Level 3 valuation of residual interests
- Credit loss models for retained beneficial interests (ASC 326, IFRS 9 expected credit losses)
- Supplier finance programs and working capital disclosures (IAS 7, ASC 405-50)
- Basel securitization framework, risk retention, and significant risk transfer
- Covered bonds, whole-loan sales, and loan participations
- Cash flow statement classification of transfers (ASU 2016-15)
- Financial statement fraud involving off-balance-sheet entities and window dressing
- Financial liability modification and extinguishment accounting (IFRS 9 10% test, ASC 470-50)
## Structured Entities and Special Purpose Entities


### Overview

A **special purpose entity (SPE)**, also called a **special purpose vehicle (SPV)**, is a legal entity created to carry out a narrow, predefined activity, typically to isolate assets, liabilities, or risks from a sponsoring organization. A **structured entity** is the IFRS accounting term for an entity designed so that voting or similar rights are not the dominant factor in deciding who controls it. For example, voting rights may relate only to administrative tasks while the relevant activities are directed by contract. The US GAAP counterpart is the **variable interest entity (VIE)** under ASC 810.

Two foundational concepts are used throughout this topic:

- **Consolidation**: presenting a parent and the entities it controls as a single economic entity, eliminating intragroup balances and transactions.
- **Control (IFRS 10)**: power over the investee, exposure or rights to variable returns, and the ability to use that power to affect those returns. US GAAP uses a different two-model approach (voting interest and VIE).

SPEs have legitimate and important uses (securitization, project finance, leasing, funds). They have also been the vehicle for some of the most significant financial reporting frauds, because they can place assets, debt, losses, and related-party dealings outside the sponsor's reported financial statements.

**Key Points**

- "SPE" is a legal and commercial concept; "structured entity" (IFRS) and "VIE" (US GAAP) are accounting concepts. They overlap heavily but are not identical populations.
- Legal separation (bankruptcy remoteness) does **not** determine accounting separation. Consolidation is driven by control (IFRS) or the primary beneficiary analysis (US GAAP).
- Derecognition (removing transferred assets from the balance sheet) is a separate question from consolidation. Under IFRS 9, consolidation is assessed first and derecognition second.
- Disclosure of unconsolidated structured entities (IFRS 12) and VIEs (ASC 810-10-50) exists because off-balance-sheet exposures can be material and hard to detect.
- Forensic work centres on entity completeness, substance of equity at risk, true-sale substance, valuation of retained interests, related-party involvement, and implicit support.
- Standards, paragraph references, and thresholds change. Verify against the current versions of IFRS, the FASB Codification, and local rules before relying on any specific citation.

### Terminology and Definitions

| Term | Framework | Meaning |
| --- | --- | --- |
| Special purpose entity / vehicle (SPE/SPV) | Legal / market usage | Entity with limited purpose and activities, often bankruptcy-remote, created to hold assets or issue securities |
| Structured entity | IFRS 12 | Entity where voting or similar rights are not the dominant factor in determining control |
| Variable interest entity (VIE) | US GAAP (ASC 810-10) | Entity that lacks sufficient equity at risk, or whose equity holders lack the characteristics of a controlling financial interest |
| Qualified special purpose entity (QSPE) | Former US GAAP (ASC 860 pre-2010) | Passive, highly restricted securitization vehicle exempt from consolidation. The concept was eliminated by FAS 166/167 (ASU 2009-16 and 2009-17), effective 2010 |
| SIC-12 "Special Purpose Entities" | Former IFRS | Risks-and-rewards-oriented consolidation guidance, superseded by IFRS 10 |
| Sponsor | General | Party that establishes the vehicle, structures the transaction, or markets the securities, often also the originator or servicer |
| Originator / transferor | General | Entity that creates or owns the assets sold to the vehicle |
| Silo | IFRS 10 B76–B79 / ASC 810-10 | Ring-fenced portion of an entity treated as a separate entity for consolidation purposes |
| Variable interest | ASC 810-10 | Contractual, ownership, or other interest whose value changes with changes in the entity's net asset value |
| Primary beneficiary | ASC 810-10 | The party with both power over the most significant activities and a potentially significant economic exposure, which therefore consolidates the VIE |

### Defining Characteristics

- **Narrow, predefined purpose**: the charter and transaction documents restrict activities (for example, holding a receivables pool and paying noteholders).
- **Thin equity capitalization**: the equity is often a small fraction of total assets, so the entity depends on subordinated financial support or credit enhancement.
- **Autopilot operation**: decisions are largely predetermined by the legal documents (servicing standards, payment waterfall). Residual discretion often sits with a servicer, collateral manager, or special servicer.
- **Bankruptcy remoteness**: the structure aims to prevent the sponsor's insolvency from reaching the vehicle's assets and vice versa.
- **Orphan ownership**: shares are often held by a charitable trust or corporate services provider, so no sponsor legally "owns" the entity.
- **Limited recourse and non-petition covenants**: investors can look only to the vehicle's assets, and cannot force the vehicle into insolvency.
- **Separateness covenants and independent directors**: operating formalities are designed to keep the vehicle legally distinct from the sponsor.
- **Cash-flow tranching**: liabilities are issued in classes with different seniority and risk.

### Participants and Legal Architecture

| Participant | Typical role |
| --- | --- |
| Originator / sponsor | Sells or contributes assets, may retain a residual or first-loss interest, often services the assets |
| SPE / issuer | Holds assets and issues notes, certificates, or commercial paper |
| Trustee / security trustee | Holds assets or security for investors and administers the waterfall |
| Servicer / master servicer / special servicer | Collects, manages, modifies, and enforces the underlying assets. Often holds the decision-making power over credit performance |
| Back-up servicer | Stands ready to replace the servicer |
| Liquidity provider / credit enhancer | Provides liquidity lines, guarantees, or insurance |
| Swap counterparty | Hedges interest rate or currency mismatches |
| Rating agencies | Assign ratings that drive pricing and investor eligibility |
| Legal counsel | Issues true sale and non-consolidation opinions |
| Corporate services provider | Provides directors and administration for the orphan entity |
| Investors | Hold senior, mezzanine, and subordinated or residual interests |

**Bankruptcy-remoteness mechanics**

1. **True sale**: the transfer is structured so that, in the originator's insolvency, a court would treat the assets as owned by the vehicle. This is assessed in legal opinions, and weakened by recourse, repurchase obligations, or retained control.
2. **Non-consolidation (substantive consolidation) risk**: a court could pool the vehicle's assets with the sponsor's if the entities were not respected as separate.
3. **Limited recourse and non-petition covenants**: contractual limits on claims against the vehicle.
4. **Independent directors and separateness covenants**: governance features supporting corporate separateness.

```mermaid
flowchart LR
    ORIG["Originator / Sponsor"] -->|"True sale of receivables or loans"| SPE["SPE / Structured Entity"]
    SPE -->|"Cash proceeds of note issuance"| ORIG
    SPE -->|"Senior notes"| INV1["Senior investors"]
    SPE -->|"Mezzanine notes"| INV2["Mezzanine investors"]
    SPE -->|"Residual / equity certificate"| RET["Originator or third-party equity holder"]
    SERV["Servicer"] -->|"Collects and manages assets"| SPE
    TRUST["Trustee"] -->|"Administers waterfall"| SPE
    CE["Credit enhancement and liquidity providers"] -->|"Support"| SPE
    SWAP["Swap counterparty"] -->|"Hedges rate or currency risk"| SPE
```

### Common Types and Purposes

| Vehicle type | Typical purpose | Illustrative features |
| --- | --- | --- |
| ABS / MBS / RMBS / CMBS trust | Securitize loans or receivables to raise funding and transfer credit risk | Tranching, servicer, waterfall |
| CLO / CDO | Pool corporate loans or debt securities and issue tranched notes | Collateral manager with discretion, coverage tests |
| ABCP conduit (single- or multi-seller) | Fund receivables purchases by issuing short-term paper | Liquidity facilities, program-wide credit enhancement |
| Structured investment vehicle (SIV) | Borrow short, invest long in securities | Maturity transformation, reliance on market funding |
| Covered bond vehicle | Ring-fence cover pool for covered bond investors | Dual recourse to issuer and cover pool |
| Project finance vehicle | Isolate project assets and debt from sponsors | Non-recourse debt, offtake contracts |
| Lease or synthetic lease entity | Finance asset use with ownership held in the vehicle | Residual value guarantees |
| Investment funds, trusts, and fund-of-funds | Pooled investment management | Manager fees, redeemable units |
| Insurance-linked securities (catastrophe bond) vehicles | Transfer insurance risk to capital markets | Collateralized reinsurance |
| Employee benefit and share trusts | Hold shares for employee plans | Sponsor funds the trust |
| Supply chain finance / receivables purchase vehicles | Fund supplier invoices | Often disclosed separately as supplier finance arrangements |

### Capital Structure and Credit Enhancement

**Tranching and subordination** allocate credit losses sequentially. The most junior tranche (residual or equity) absorbs losses first, then mezzanine, then senior.

$$\text{Subordination}_k=\frac{\text{Pool balance}-\sum_{j\le k}\text{Notes}_j}{\text{Pool balance}}$$

where tranches are ordered from most senior ($j=1$) to most junior and $k$ is the tranche being assessed. Subordination for a class is the share of the pool ranking below it.

Other forms of credit enhancement include:

- **Overcollateralization**: pool balance exceeds notes outstanding.
- **Excess spread**: the margin between pool yield and the cost of notes plus fees, available to cover losses. Annualized, $ES = WAC - WAC_{\text{notes}} - SF - CL$, where $WAC$ is the pool's weighted average coupon, $WAC_{\text{notes}}$ is the weighted average note coupon, $SF$ is the servicing and other senior fees, and $CL$ is annualized credit losses.
- **Reserve accounts**, **guarantees**, **monoline insurance**, and **performance triggers** (for example, early amortization events).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Tranche Loss Absorption Waterfall (svg_diagram)">
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Tranche Loss Absorption Waterfall (svg_diagram)</text>
<rect x="40" y="50" width="260" height="80" fill="#cfe3f7" stroke="#1f4e79" stroke-width="2" />
<text x="170" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Class A senior notes</text>
<text x="170" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">USD 850m (last to absorb loss)</text>
<rect x="40" y="130" width="260" height="60" fill="#fde9b8" stroke="#8a6d00" stroke-width="2" />
<text x="170" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Class B mezzanine notes</text>
<text x="170" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">USD 100m</text>
<rect x="40" y="190" width="260" height="50" fill="#f6c6c6" stroke="#8b1a1a" stroke-width="2" />
<text x="170" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Class C residual (first loss)</text>
<text x="170" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">USD 50m retained by sponsor</text>
<line x1="330" y1="245" x2="330" y2="55" stroke="#b00020" stroke-width="3" marker-end="url(#arr)" />
<text x="345" y="220" font-family="Arial, sans-serif" font-size="12" fill="#111111">Layer 1: first USD 50m of loss → Class C</text>
<text x="345" y="165" font-family="Arial, sans-serif" font-size="12" fill="#111111">Layer 2: USD 50m–150m → Class B</text>
<text x="345" y="90" font-family="Arial, sans-serif" font-size="12" fill="#111111">Layer 3: above USD 150m → Class A</text>
<text x="40" y="275" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pool: USD 1,000m. Subordination: Class A 15%, Class B 5%, Class C 0%.</text>
<text x="40" y="297" font-family="Arial, sans-serif" font-size="12" fill="#111111">Example expected-loss share (rounded): C 75.1% | B 17.8% | A 7.0%</text>
</svg>

### IFRS Consolidation Framework

**Control model (IFRS 10)**: an investor controls an investee when it has all three of:

1. **Power** over the investee: existing rights that give the current ability to direct the **relevant activities** (the activities that significantly affect the investee's returns).
2. **Exposure, or rights, to variable returns** from its involvement. Returns can be positive, negative, or both. They include dividends, interest, residual interests, fees, tax benefits, cost savings, and synergies (IFRS 10 B55–B57).
3. **Ability to use its power** to affect the amount of its returns (the link between power and returns).

**Applying the model to structured entities**

- **Purpose and design (IFRS 10 B5–B8)**: understand why the entity was created, what risks it was designed to pass on, and who was involved in its design. Involvement at inception does not by itself establish control, but it can indicate the sponsor had the opportunity to obtain the rights needed for power.
- **Relevant activities (B11–B13)**: for example, managing receivables on default, selecting or substituting collateral, or restructuring debt. If different parties direct different activities, the party directing the activities that most significantly affect returns has power.
- **Decisions when circumstances arise**: where relevant activities occur only when particular events happen (for example, default of the underlying assets), the party with the power over those contingent decisions may have power. This is the usual analysis for servicers and special servicers.
- **Voting rights not dominant (B51–B54)**: evidence of power is found in contractual arrangements, in rights to direct activities, and in the practical ability to direct, not in voting.
- **Substantive vs protective rights (B22–B28)**: kick-out rights are relevant only if substantive (exercisable by one party without barriers). Rights designed only to protect the interests of the holder do not give power.
- **Principal vs agent (B58–B72)**: a decision maker acting as agent for others does not consolidate. Factors include the scope of decision-making authority, rights held by others (removal rights), remuneration (commensurate and at arm's length), and exposure to variability from other interests.
- **De facto agents (B73–B75)**: parties acting on the investor's behalf (related parties, close business partners) are considered when assessing control.
- **Silos (B76–B79)**: the investor treats a portion of an entity as a separate entity only if specified assets (and related credit enhancement) are the sole source of payment for specified liabilities or other interests.
- **Continuous reassessment (B80–B85)**: facts and circumstances changes (for example, a servicer replacement or a change in rights) require reassessment.

**IFRS 12 disclosure objective**: to help users understand the nature of, and risks associated with, interests in other entities, including consolidated and unconsolidated structured entities.

**Principal vs agent: indicative factors**

| Factor | Points toward principal | Points toward agent |
| --- | --- | --- |
| Scope of decision-making authority | Broad discretion | Narrow, predefined mandate |
| Rights held by other parties | None or non-substantive kick-out rights | Substantive removal rights held by a single party or many independent parties |
| Remuneration | Above market or not commensurate | Commensurate with services, customary terms |
| Exposure to variability from other interests | Significant (for example, first-loss residual interest plus fees) | Insignificant |

### US GAAP: Variable Interest Entity Model

**Step 1: Scope.** Determine whether ASC 810-10 applies. Scope exceptions exist (for example, certain not-for-profit, employee benefit plans, registered money market funds, and, subject to conditions, a business scope exception).

**Step 2: Identify variable interests.** These are interests whose value changes with changes in the entity's net assets. Plain-vanilla market-rate derivatives and some fee arrangements may not be variable interests, while subordinated debt, residual interests, guarantees, and certain fees that absorb more than insignificant variability usually are. Fees paid to a decision maker or service provider are not variable interests if they are commensurate with services, on arm's-length terms, and the decision maker has no other interests that absorb more than insignificant variability (ASU 2015-02 refined this analysis).

**Step 3: Is the entity a VIE?** It is a VIE if any of the following hold:

- **Insufficient equity at risk** to finance activities without additional subordinated financial support. The guidance treats equity at risk below 10% of total assets as presumptively insufficient unless demonstrated otherwise, and equity above 10% is not a safe harbor (verify the current Codification text).
- **Equity holders as a group lack the characteristics of a controlling financial interest**: lack the power to direct the most significant activities, lack the obligation to absorb expected losses, or lack the right to receive expected residual returns.
- **Voting rights are not proportional to economic interests** and substantially all activities are conducted on behalf of an investor with disproportionately few voting rights.

**Step 4: Primary beneficiary.** The party that has both:

1. **Power** to direct the activities that most significantly affect the VIE's economic performance, and
2. **The obligation to absorb losses or the right to receive benefits** that could potentially be significant to the VIE.

If power is shared among unrelated parties, no single party is the primary beneficiary. Related-party tiebreaker guidance applies when a related-party group collectively has power and exposure but no single member does.

**Step 5: Reassessment.** The VIE determination is reconsidered upon specified events (for example, changes to the entity's governing documents or equity at risk), and the primary beneficiary determination is assessed continuously.

**Measurement and presentation**

- On initial consolidation, a primary beneficiary measures the VIE's assets and liabilities at fair value (or at carrying amounts if the VIE is under common control), with specific rules for transfers and for business combinations.
- The primary beneficiary presents on the face of the balance sheet the assets of a consolidated VIE that can be used only to settle its obligations, and the liabilities for which creditors have no recourse to the primary beneficiary's general credit.

**Legacy history**

- **EITF 90-15 (and related guidance)**: nonconsolidation was available if an independent third party held at least 3% of residual equity at risk and had substantive control. This bright line influenced structuring practice and was central to the Enron failures.
- **FIN 46 (January 2003) and FIN 46R (December 2003)**: introduced the VIE model and the expected-loss approach.
- **FAS 166/167 (ASU 2009-16 and 2009-17, effective 2010)**: removed QSPEs and moved the primary beneficiary analysis to a qualitative power-and-economics approach.
- **ASU 2014-13**: provides a measurement alternative for consolidated collateralized financing entities.
- **ASU 2015-02**: changed fee analysis, related-party analysis, and removed the deferral for certain funds.
- **ASU 2018-17**: targeted improvements for related-party (common-control) VIE guidance.

```mermaid
flowchart TD
    A["Identify entity and reporting entity's involvement"] --> B{"Reporting framework?"}
    B -->|"IFRS"| C["Identify purpose, design, and relevant activities"]
    C --> D{"Power over relevant activities?"}
    D -->|"No"| N1["Do not consolidate; assess IFRS 12 disclosures"]
    D -->|"Yes"| E{"Exposure to variable returns?"}
    E -->|"No"| N1
    E -->|"Yes"| F{"Principal or agent?"}
    F -->|"Agent"| N1
    F -->|"Principal"| Y1["Consolidate under IFRS 10"]
    B -->|"US GAAP"| G{"Within ASC 810 scope and no scope exception?"}
    G -->|"No"| N3["Apply other applicable guidance"]
    G -->|"Yes"| H{"Is the entity a VIE?"}
    H -->|"No"| V["Apply voting interest model"]
    H -->|"Yes"| I{"Power AND potentially significant losses or benefits?"}
    I -->|"Yes"| Y2["Primary beneficiary: consolidate"]
    I -->|"No"| N2["Do not consolidate; disclose VIE involvement"]
```

### IFRS and US GAAP Comparison

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Terminology | Structured entity (IFRS 12), investee (IFRS 10) | VIE (ASC 810-10) |
| Model architecture | Single control model | Two models: voting interest and VIE |
| Power | Ability to direct relevant activities | Power to direct the activities that most significantly affect economic performance |
| Economic exposure | Exposure to variable returns, no explicit "significance" threshold in the definition, but significance matters in the agent analysis | Obligation to absorb losses or right to receive benefits that could potentially be significant |
| Shared power | Assessed by which party directs the activities that most significantly affect returns | If power is shared among unrelated parties, no primary beneficiary |
| Reassessment | Continuous | VIE status on reconsideration events, primary beneficiary continuously |
| Derecognition basis | Risks and rewards first, then control (IFRS 9) | Control-based conditions (ASC 860-10-40-5), with legal isolation as a condition |
| Specific presentation for consolidated SPE assets/liabilities | No equivalent requirement | Separate presentation of consolidated VIE assets and liabilities |
| Disclosure | IFRS 12, IFRS 7 (transfers) | ASC 810-10-50, ASC 860-10-50 |
| Silos | IFRS 10 B76–B79 | ASC 810-10 silo guidance (specified assets) |

### Derecognition and Sale Accounting

Consolidation and derecognition are separate analyses. If an entity consolidates the SPE, the transfer of assets to the SPE is an intragroup transaction and does not remove assets from the consolidated balance sheet. Derecognition is then assessed only at the level of the consolidated group with respect to transfers to parties outside the group.

**IFRS 9 (Section 3.2) sequence**

1. Consolidate all subsidiaries, including SPEs, first.
2. Determine whether contractual rights to the cash flows have expired or been transferred, or whether a **pass-through arrangement** applies (no obligation to pay unless equivalent amounts are collected, a prohibition on selling or pledging the asset other than as security, and an obligation to remit collections without material delay).
3. If substantially all risks and rewards are transferred, derecognize. If substantially all are retained, continue to recognize.
4. If neither, assess **control**. If control is retained, continue to recognize to the extent of continuing involvement.

**US GAAP (ASC 860-10-40-5) sale conditions**: the transferor must surrender control, which requires:

1. **Legal isolation** of the transferred assets from the transferor and its creditors (including in bankruptcy or receivership).
2. The transferee (or beneficial interest holders for a securitization vehicle) has the **right to pledge or exchange** the assets (or interests).
3. The transferor does not maintain **effective control** through an agreement that both entitles and obligates it to repurchase or redeem the assets before maturity, or through the ability to unilaterally cause the holder to return specific assets (other than a cleanup call).

Partial transfers of financial assets must also meet the definition of a participating interest to qualify for sale accounting. Where a transfer does not qualify as a sale, it is accounted for as a secured borrowing.

```mermaid
flowchart TD
    S1["Step 1: Consolidate all subsidiaries including SPEs (IFRS 10)"] --> S2{"Rights to cash flows expired or transferred, or pass-through met?"}
    S2 -->|"No"| K1["Continue to recognize the asset"]
    S2 -->|"Yes"| S3{"Substantially all risks and rewards transferred?"}
    S3 -->|"Yes"| D1["Derecognize; recognize new rights and obligations"]
    S3 -->|"No"| S4{"Substantially all risks and rewards retained?"}
    S4 -->|"Yes"| K1
    S4 -->|"No"| S5{"Control of asset retained?"}
    S5 -->|"No"| D1
    S5 -->|"Yes"| K2["Continue to recognize to extent of continuing involvement"]
```

### Worked Example 1: Securitization with a Retained First-Loss Tranche

**Example**

Bank A owns a pool of auto loans with a carrying amount of $1,000m. It transfers the loans to Trust T (a structured entity), which issues:

- Class A senior notes: $850m (sold to investors)
- Class B mezzanine notes: $100m (sold to investors)
- Class C residual certificate: $50m (retained by Bank A)

Bank A is also the servicer. It has discretion over collections, loan modifications, and repossessions, and earns a servicing fee. There are no guarantees, and investors have no recourse to Bank A beyond the pool.

**Step 1: Quantify loss absorption (illustrative scenario analysis)**

| Scenario | Probability | Pool loss ($m) | Class C absorbs | Class B absorbs | Class A absorbs |
| --- | --- | --- | --- | --- | --- |
| 1 | 60% | 20 | 20 | 0 | 0 |
| 2 | 30% | 50 | 50 | 0 | 0 |
| 3 | 8% | 120 | 50 | 70 | 0 |
| 4 | 2% | 300 | 50 | 100 | 150 |

Expected losses:

$$E[L_C]=0.60(20)+0.30(50)+0.08(50)+0.02(50)=32.0$$



$$E[L_B]=0.08(70)+0.02(100)=7.6$$



$$E[L_A]=0.02(150)=3.0$$



$$E[L_{\text{pool}}]=32.0+7.6+3.0=42.6$$

Class C absorbs $32.0/42.6\approx 75.1\%$ of expected pool losses, Class B about 17.8%, and Class A about 7.0%. The equity at risk is $50/1000=5\%$ of total assets, which is thin. This is a simplified illustration. It ignores excess spread, timing, discounting, and correlation, and actual analyses consider variability in both losses and returns.

**Step 2: Consolidation conclusion**

- **Power**: the relevant activity that most significantly affects returns is managing the credit performance of the pool (servicing and default management). Bank A directs it through its servicing role. The servicer removal right is exercisable only for cause (protective), so it does not remove Bank A's power.
- **Exposure to variable returns**: Bank A holds the first-loss residual (about 75% of expected losses in the scenario analysis) and earns servicing fees.
- **Link between power and returns**: Bank A directs the activities that determine the residual outcome, so it is a principal.
- **Conclusion**: Bank A consolidates Trust T under IFRS 10 and is the primary beneficiary under ASC 810.

**Step 3: Journal entries ($m)**

Bank A, separate books (sale at par, no gain or loss, servicing ignored):

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | 950 |  |
| Investment in Trust T (Class C) | 50 |  |
| Loans |  | 1,000 |

Trust T books:

| Account | Debit | Credit |
| --- | --- | --- |
| Loans | 1,000 |  |
| Class A and B notes payable |  | 950 |
| Class C equity |  | 50 |

Consolidation elimination: debit Class C equity 50, credit Investment in Trust T 50.

**Output**

Consolidated effect: loans remain at $1,000m (no derecognition), cash increases by $950m, and notes payable to external investors increase by $950m. Economically, the transaction is accounted for as a secured borrowing. No gain is recognized.

**Variation: unconsolidated outcome**

If instead an unrelated special servicer held the default-management power, Bank A's only role was to hold Class C, and its servicer removal rights were non-substantive, Bank A may lack power. It would then not consolidate. Subject to derecognition analysis, it would remove the loans, recognize the retained Class C interest at fair value, and disclose its involvement as an interest in an unconsolidated structured entity. The balance sheet would show lower assets and debt. This is why the power analysis is a focal point for both preparers and forensic reviewers.

### Worked Example 2: Gain on Sale and Retained Interest Valuation

When an SPE is not consolidated and the transfer qualifies for derecognition, the transferor recognizes a gain or loss that depends heavily on the fair value of retained interests and servicing rights.

$$G=P+FV_{RI}+FV_{SA}-CA-L_{\text{new}}$$

where $G$ is gain on sale, $P$ is cash proceeds, $FV_{RI}$ is the fair value of retained interests, $FV_{SA}$ is the fair value of the servicing asset, $CA$ is the carrying amount of the assets sold, and $L_{\text{new}}$ is any liability incurred (for example, recourse or guarantee obligations).

The fair value of the residual interest is commonly estimated as the present value of expected excess spread:

$$FV_{RI}=\sum_{t=1}^{T}\frac{ES_t}{(1+r)^t}$$

where $ES_t$ is expected excess spread cash flow in period $t$ and $r$ is the discount rate.

**Example**

Bank B sells loans with a carrying amount of $1,000m to an unconsolidated SPE for $950m cash. It retains a residual interest and a servicing asset (fair value of $10m), and incurs no new liabilities.

| Assumption set | Excess spread (Year 1, 2, 3) ($m) | Discount rate | $FV_{RI}$ ($m) | Gain ($m) |
| --- | --- | --- | --- | --- |
| Base | 40, 30, 20 | 10% | 76.18 | 36.18 |
| Higher discount rate | 40, 30, 20 | 15% | 70.62 | 30.62 |
| Aggressive (lower assumed losses) | 50, 40, 30 | 10% | 101.05 | 61.05 |

Base calculation:

$$FV_{RI}=\frac{40}{1.10}+\frac{30}{1.21}+\frac{20}{1.331}=36.36+24.79+15.03=76.18$$



$$G=950+76.18+10-1000=36.18$$

**Output**

Moving from base to aggressive assumptions raises the gain from $36.18m to $61.05m, a 68.7% increase, without any change in cash received. If Bank B's pre-tax income is $150m, the aggressive gain represents $61.05/150\approx 40.7\%$ of pre-tax income. The excess spread schedule here is illustrative and not derived from a pool model.

### Disclosure Requirements

| Area | Key requirements |
| --- | --- |
| IFRS 12, consolidated structured entities | Terms of contractual arrangements that could require the parent to provide financial support (paras 14–17), support provided without a contractual obligation and the reasons, and current intentions to provide support |
| IFRS 12, unconsolidated structured entities (paras 24–31) | Nature, purpose, size, activities, and financing of structured entities (para 26). Carrying amounts of assets and liabilities and line items in which they are recognized, maximum exposure to loss and how determined, and comparison of carrying amounts to maximum exposure (para 29). Information on sponsored entities in which no interest is held, including income and the carrying amount of assets transferred (para 27). Support provided without a contractual obligation and intentions to provide support (paras 30–31) |
| IFRS 7 (transfers of financial assets) | Transferred assets not derecognized in their entirety, and continuing involvement in derecognized assets |
| IAS 24 | Related-party relationships and transactions, including with SPEs controlled or significantly influenced by management |
| ASC 810-10-50 | VIE involvement, consolidated VIE assets and liabilities, support provided, and maximum exposure to loss for unconsolidated VIEs |
| ASC 860-10-50 | Transfers accounted for as sales and secured borrowings, retained interests, servicing assets and liabilities, and sensitivity of retained-interest fair values |
| Supplier finance arrangements (IFRS 7/IAS 7 amendments; ASU 2022-04 for US GAAP buyers) | Terms and amounts outstanding under supplier finance programs, relevant to SPE-like funding vehicles |

### Forensic Accounting Perspective

#### Why SPEs Attract Manipulation

SPEs can be used to:

- Remove debt, losses, or underperforming assets from reported results.
- Generate reportable gains through related-party or non-arm's-length transfers.
- Create the appearance of hedging, revenue, or cash flow.
- Obscure related-party involvement and insider compensation.
- Hide the true leverage and risk profile of the group.

Complexity, legal opacity, offshore domicile, and reliance on legal opinions make independent verification harder than for ordinary subsidiaries.

#### Scheme Taxonomy

| Scheme | Mechanism | Red flags | Forensic procedures |
| --- | --- | --- | --- |
| Hollow equity at risk | The nominal outside equity is funded (directly or indirectly) by the sponsor via loans, guarantees, or reserve accounts, so the equity is not truly at risk | Equity investor financed by sponsor-linked lender, collateralized reserve accounts, side letters | Trace the funding of equity to its ultimate source, inspect lending and security documents, and review side agreements |
| Insider-managed vehicle | Executives or relatives act as general partner or manager and earn fees | Related-party fees, waivers of ethics codes, approvals bypassing the audit committee | Review board and committee minutes, conflict-of-interest declarations, and payments to individuals |
| Sham or non-substantive sale | Assets are "sold" but risks are retained through recourse, total return swaps, put options, or repurchase commitments | Subsequent repurchase of assets, sale prices above fair value, undisclosed side agreements | Inspect the transfer agreement and all linked contracts, trace cash both ways, and compare to subsequent events |
| Circular hedging | A vehicle funded with the sponsor's own shares or credit hedges the sponsor's exposures, so hedge counterparty strength depends on the sponsor | Hedge counterparty capital consists mainly of sponsor equity or notes | Analyze counterparty capital, test effectiveness assumptions, and map collateral dependencies |
| Inflated gain on sale | Aggressive prepayment, default, or discount rate assumptions lift the retained-interest value | Assumptions deviating from historical pool performance, gains concentrated at period-ends | Back-test assumptions against actual pool performance, run sensitivity analysis, and engage valuation specialists |
| Period-end window dressing | Temporary transfers lower reported leverage at reporting dates, then reverse | Spikes in transfer activity near quarter-ends, reversals shortly after | Analyze daily or weekly balance data, subsequent events, and transaction timing |
| Hidden debt | Obligations moved into vehicles, synthetic leases, or supply chain finance | Unexplained gap between reported leverage and rating agency or analyst-adjusted leverage, covenant headroom without explanation | Compute adjusted leverage, review debt-like contracts, and read all notes on commitments and guarantees |
| Undisclosed implicit support | The sponsor funds, purchases, or props up vehicle assets without a contractual obligation | Purchases of impaired assets above fair value, unexplained liquidity injections | Review transactions with vehicles, compare support to disclosure under IFRS 12 paras 30–31 and ASC 810 |
| Cash flow classification | Securitization proceeds or collections on retained interests are classified to inflate operating cash flows | Operating cash flow growing faster than earnings, unusual changes in presentation | Reconcile cash flow statement to the ledger, review ASU 2016-15 classification of beneficial interest collections |
| Incomplete entity inventory | Entities are omitted from the consolidation perimeter or from the entity register | Bank accounts or contracts with names not on the entity list, tax filings or registry entries not matched to the register | Reconcile the legal entity register to bank, tax, registry, and contract data |

#### Case Illustrations

**Enron (2001).** Enron used related-party and third-party vehicles to keep debt and losses off its balance sheet and to manufacture earnings.

- **Chewco** was formed to acquire a partner's interest in the JEDI joint venture. The Special Investigative Committee of Enron's board (the Powers Report, February 2002) concluded that the outside equity did not qualify as at risk for the 3% nonconsolidation test, so JEDI/Chewco should have been consolidated.
- **LJM and the Raptor vehicles** involved insider-managed entities and hedging structures capitalized largely with Enron's own stock and related contracts. Hedge effectiveness depended on Enron's own share price, making the hedges circular.
- Enron announced a restatement in November 2001 and filed for bankruptcy in December 2001. The Sarbanes-Oxley Act (2002) responded in part with requirements for off-balance-sheet arrangement disclosure (Section 401(a)), and FASB later replaced the 3% rule approach with the VIE model.

**Parmalat (2003).** Offshore vehicles and subsidiaries were used to conceal debt, and a bank confirmation for a Cayman entity was forged. The lesson for assurance is that confirmations received through the client, and entities whose records the auditor cannot independently verify, require heightened skepticism.

**Lehman Brothers (2008, per the Examiner's report of 2010).** Repo 105 transactions were accounted for as sales, relying on a legal opinion and a collateral threshold, which temporarily reduced reported balance sheet size and net leverage around quarter-ends. This is not an SPE structure, but it illustrates how derecognition conditions and legal opinions can be used to manage reported leverage.

**2007–2008 financial crisis (conduits and SIVs).** Several large banks brought sponsored SIVs and conduits onto their balance sheets, despite lacking clear contractual obligations, to protect reputation and funding relationships. This experience underpins the IFRS 12 and ASC 810 requirements to disclose support provided without a contractual obligation.

**Receivables-finance intermediaries (for example, Greensill Capital, 2021).** [Inference] The collapse of receivables and supply chain finance intermediaries has renewed attention on how funding vehicles, insurance wrappers, and investor funds are disclosed and valued, and on the completeness of disclosures about concentrations in related counterparties.

#### Red-Flag Checklist

- Vehicle has no substantive business purpose beyond accounting or financing outcomes.
- Insiders, relatives, or former employees manage or invest in the vehicle.
- Outside equity at or just above a regulatory or practice threshold, with unexplained funding sources.
- Sponsor provides guarantees, liquidity lines, total return swaps, put options, or call options linked to the vehicle.
- Transactions cluster at period-ends, are reversed soon after, or are at prices that cannot be supported.
- Retained-interest valuation assumptions are more favorable than historical experience.
- Gains from vehicle transactions form an outsized share of income.
- The notes disclose "unconsolidated entities" in vague terms, or disclosures omit maximum exposure to loss.
- Reported leverage is far lower than leverage implied by contractual commitments, covenants, or rating agency adjustments.
- The legal entity register cannot be reconciled to bank accounts, tax filings, or contracts.
- Heavy reliance on legal opinions for true sale or non-consolidation without independent review of the underlying facts.

[Inference] No single indicator proves manipulation, and each has legitimate explanations. Risk increases with the number and combination of indicators.

#### Investigative Workflow

1. **Establish the perimeter**: compile a complete inventory of legal entities, bank accounts, trusts, and partnerships, and compare it to the consolidation scope and to corporate registry and tax data.
2. **Obtain governing documents**: formation documents, transfer agreements, pooling and servicing agreements, indentures, side letters, swap and liquidity agreements, guarantee and call/put option contracts.
3. **Map relationships**: who sponsors, services, funds, guarantees, and directs the vehicle, including related parties and de facto agents. Network mapping tools help for complex structures.
4. **Re-perform the accounting assessments**: the consolidation analysis (IFRS 10 or ASC 810), the derecognition or sale analysis, and the disclosure analysis, using actual contract terms rather than management's description.
5. **Test the equity at risk**: trace the funding of outside equity to its ultimate source and check for sponsor-provided protection.
6. **Trace cash**: follow cash into and out of the vehicle to confirm the economics of the transaction and find undisclosed arrangements.
7. **Test valuations**: back-test retained-interest and servicing asset assumptions against actual performance and run sensitivity analysis.
8. **Test period-end and subsequent activity**: review transaction timing, reversals, and later repurchases or support.
9. **Quantify adjusted metrics**: recalculate leverage, DSO, cash flow, and earnings as if the vehicles were consolidated.
10. **Evaluate disclosures** against IFRS 12, IFRS 7, ASC 810-10-50, and ASC 860-10-50.

#### Analytical Indicators

$$\text{Adjusted D/E}=\frac{D+D_{\text{SPE}}}{E}$$

where $D$ is reported debt, $D_{\text{SPE}}$ is debt of unconsolidated vehicles that the entity effectively backs, and $E$ is reported equity.

$$\text{Adjusted DSO}=\frac{AR+AR_{\text{sold}}}{\text{Revenue}}\times 365$$

where $AR_{\text{sold}}$ is the balance of sold receivables still outstanding.

$$\text{Gain-on-sale intensity}=\frac{G}{\text{Pre-tax income}}$$

**Example**

A company reports debt of $800m and equity of $400m, and has $500m of unconsolidated SPE debt that it effectively backs. Reported D/E is $800/400=2.0$. Adjusted D/E is $(800+500)/400=3.25$.

The same company reports receivables of $200m on revenue of $2,000m. Reported DSO is $200/2000\times 365=36.5$ days. If $150m of sold receivables remain outstanding, adjusted DSO is $350/2000\times 365\approx 63.9$ days.

**Output**

Adjusted metrics show leverage 62.5% higher and collection periods 75% longer than reported, which would raise questions about covenant compliance and working capital quality.

**Cash flow classification note**: under ASU 2016-15 (US GAAP), cash receipts on beneficial interests obtained in exchange for transferred trade receivables are classified as investing activities, which limits one way securitizations could lift operating cash flow. Practice under IFRS depends on the nature of the cash flows, so classification should be reviewed in each case.

#### Audit and Control Considerations

- **Risk assessment**: understand the entity structure, including SPEs, as part of identifying risks of material misstatement (ISA 315 (Revised 2019)). Related-party procedures apply (ISA 550, PCAOB AS 2410).
- **Estimates and fair value**: retained interests, servicing rights, and VIE assets often depend on significant estimates (ISA 540 (Revised), PCAOB AS 2501), and may require specialists.
- **Legal opinions**: understand the scope, assumptions, and limitations of true sale and non-consolidation opinions, and consider whether specialist involvement is needed (ISA 620). An opinion supports the legal conclusion but does not establish the accounting conclusion.
- **Servicers and service organizations**: where a third-party servicer is significant, consider ISA 402 and service organization reports.
- **Internal control**: controls over completeness of the entity register, approval of new entities, documented consolidation and derecognition memoranda, periodic reassessment triggers, and review by competent technical accounting staff. Management's consolidation conclusions should be supported by documented analysis of contracts.
- **Forensic engagement planning**: preserve electronic evidence early, interview structurers and legal counsel where appropriate, and consider jurisdictional access limits for offshore entities.

### Regulatory and Prudential Context

- **Risk retention**: US credit risk retention rules (Dodd-Frank Section 941 and implementing regulations) generally require sponsors to retain not less than 5% of the credit risk of securitized assets, with exemptions. The EU Securitisation Regulation (EU) 2017/2402 includes a 5% net economic interest requirement. Retention affects the control and exposure analysis, but legal retention requirements and accounting conclusions are independent.
- **Prudential treatment**: the Basel framework includes a securitization framework with its own treatment of tranches and risk transfer. Regulatory consolidation scope can differ from accounting consolidation scope, so capital relief may exist without accounting derecognition and vice versa.
- **Securities disclosure**: in the US, off-balance-sheet arrangement disclosure in MD&A originated with Sarbanes-Oxley Section 401(a) and Regulation S-K Item 303(a)(4). The SEC amended MD&A requirements in 2020 and folded these disclosures into the general liquidity and capital resources discussion, so verify the current rule text. Regulation AB governs asset-level and transaction disclosure for registered ABS.
- **Prudential post-2010 changes**: US bank capital rules required banks to consolidate VIEs under FAS 167 for risk-based capital purposes, with transition provisions.
- **Jurisdictions**: common SPE domiciles include Delaware, Cayman Islands, Luxembourg, Ireland (section 110 companies), Jersey, and the Netherlands. Domicile affects legal isolation, tax, disclosure, and the practicality of investigation.

### Judgment Areas and Common Pitfalls

- Treating legal separation or an orphan share structure as proof of accounting separation.
- Applying a fixed equity threshold (such as 3% or 10%) as a safe harbor when it is not one.
- Assuming the party with the largest economic interest has power, or that the servicer, who often has power, has no economic exposure. Both elements must be analyzed.
- Ignoring de facto agents and related parties in the power and exposure analysis.
- Treating a removal right as substantive without checking who can exercise it, whether barriers exist, and whether it is exercisable without cause.
- Failing to reassess after changes in contractual rights, ownership, servicing arrangements, or defaults that transfer decision-making.
- Concluding that a derivative or guarantee is automatically a variable interest (US GAAP) or automatically irrelevant (IFRS). The substance of the instrument and the variability it absorbs or creates matters.
- Conflating consolidation and derecognition conclusions.
- Omitting disclosure of support provided without a contractual obligation, or maximum exposure to loss.
- Over-relying on management's or counsel's description of a structure without reading the contracts.

### Review Questions

**Example**

1. *A sponsor holds no equity in a vehicle but acts as servicer with broad discretion and receives a fee that is above market. Could it be required to consolidate?* Yes, it can. Under IFRS 10 the servicer may have power, and an above-market fee together with other interests may expose it to significant variable returns, making it a principal. Under ASC 810 the analysis depends on whether the vehicle is a VIE, whether the fee is a variable interest, and whether the exposure is potentially significant.
2. *Does consolidating an SPE under IFRS automatically mean assets transferred to it are not derecognized?* From the group's perspective, yes. Transfers to a consolidated SPE are intragroup, so derecognition is assessed only for transfers to parties outside the consolidated group.
3. *Why does a servicer's discretion over defaults matter?* Credit performance is often the activity that most significantly affects the vehicle's returns, so whoever directs it frequently has power.
4. *What does the Enron Chewco example illustrate about equity at risk?* An apparent outside equity investment that is funded or protected by the sponsor is not truly at risk, so reliance on a bright-line percentage without checking substance can produce incorrect nonconsolidation.

**Conclusion**

Structured entities and SPEs are legitimate and widely used financing and risk transfer tools, but they are also among the most consequential sources of off-balance-sheet exposure and reporting manipulation. The core accounting questions are separate and must each be answered from the contracts: does the reporting entity control (IFRS 10) or is it the primary beneficiary (ASC 810), has the transferred asset been derecognized, how are retained interests measured, and have the nature and risks been disclosed. The forensic task is to verify those answers independently of management's narrative by establishing the entity perimeter, tracing funding and cash, challenging valuation assumptions, and testing for undisclosed support.

**Related Topics**

- IFRS 10 control assessment: delegated power, principal-agent analysis, and investment entities
- ASC 810 VIE model: primary beneficiary analysis, related-party tiebreakers, and fee arrangements
- Securitization accounting under ASC 860 and IFRS 9 derecognition
- Valuation of retained interests, servicing rights, and beneficial interests
- Collateralized financing entities and ASU 2014-13
- Investment entities and fund consolidation
- Off-balance-sheet financing: leases, supply chain finance, and factoring
- Related-party transactions (IAS 24, ASC 850) and forensic network analysis
- Enron, Parmalat, and Lehman Repo 105 case analyses
- Forensic data analytics for entity completeness and period-end transaction testing
- Regulatory securitization frameworks: risk retention, Basel securitization framework, Regulation AB
- Audit of complex structures: ISA 315, ISA 540, ISA 550, ISA 620, PCAOB AS 2410
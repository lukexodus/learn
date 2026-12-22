## Control under IFRS 10 and Voting Interest Model under ASC 810


### Scope and Purpose

Consolidated financial statements present a parent and its subsidiaries as a single economic entity. Whether one entity must be consolidated into another depends on **control**, and the two major frameworks define it differently.

- **IFRS 10 *Consolidated Financial Statements*** applies one control model to all investees. Control depends on power, exposure to variable returns, and a link between the two.
- **US GAAP (ASC 810, Consolidation)** applies two main models. The **variable interest entity (VIE) model** covers entities whose equity holders cannot control through voting. The **voting interest entity (VOE) model** covers everything else, where control typically comes from a majority voting interest.

A **variable interest entity** is a legal entity whose equity investors lack sufficient equity at risk, or lack the power or economic characteristics of a controlling financial interest. Consolidation of a VIE is decided by identifying a primary beneficiary. A **noncontrolling interest (NCI)** is the equity in a subsidiary not attributable to the parent.

**Key Points**

- IFRS 10 asks whether the investor has power, variable returns, and the ability to use power to affect returns. Voting rights are only one source of power.
- ASC 810 first decides which model applies. The determination of whether a legal entity is a VIE governs the consolidation model the reporting entity must apply. [deloitte](https://www.deloitte.com/us/en/services/audit-assurance/articles/a-roadmap-to-consolidation-identifying-a-controlling-financial-interest.html)
- Under the VOE model, ownership of more than 50% of outstanding voting shares is the usual basis for consolidation. Substantive participating rights held by minority holders can overcome that presumption.
- IFRS 10 can require consolidation of an investee that the investor owns less than 50% of (de facto control, potential voting rights). The ASC 810 VOE model generally does not.
- The details below depend on the facts, the reporting framework and the current version of each standard. Verify paragraph references against the current text.

### IFRS 10: The Control Principle

#### Definition (IFRS 10.5–7)

An investor controls an investee when it is exposed, or has rights, to variable returns from its involvement with the investee and has the ability to affect those returns through its power over the investee. Control requires all three elements:

1. **Power** over the investee: existing rights that give the current ability to direct the relevant activities.
2. **Exposure, or rights, to variable returns** from involvement with the investee.
3. **The ability to use power** over the investee to affect the amount of the investor's returns.

If any one element is missing, the investor does not control the investee. The assessment is also continuous. IFRS 10.8 and B80–B85 require reassessment whenever facts and circumstances indicate a change in any of the three elements.

```mermaid
flowchart TD
    A["Identify investee and its purpose and design"] --> B["Identify relevant activities and how decisions about them are made"]
    B --> C{"Does the investor have power: existing rights giving current ability to direct relevant activities?"}
    C -- "No" --> Z["No control: do not consolidate"]
    C -- "Yes" --> D{"Is the investor exposed to, or does it have rights to, variable returns?"}
    D -- "No" --> Z
    D -- "Yes" --> E{"Can the investor use its power to affect its returns? Is it a principal rather than an agent?"}
    E -- "No, agent" --> Z
    E -- "Yes, principal" --> F["Control: consolidate"]
    F --> G["Reassess if facts and circumstances change"]
```

#### Element 1: Power

**Relevant activities (B11–B13).** These are the activities that significantly affect the investee's returns, such as selling and purchasing goods, managing financial assets, selecting and managing assets, researching and developing products, and determining the funding structure. If different parties direct different relevant activities, the investor assesses which activity most significantly affects returns.

**Rights that give power (B14–B21).** Rights can include:

- Voting rights, or potential voting rights, in the investee
- Rights to appoint, reassign or remove key management personnel
- Rights to appoint or remove another entity that directs the relevant activities
- Rights to direct the investee to enter into, or veto changes to, transactions
- Other rights, such as decision-making rights in a management contract

**Substantive and protective rights (B22–B28).** Only substantive rights count toward power. A right is substantive if the holder has the practical ability to exercise it. Factors include barriers to exercise (financial penalties, exercise price, terms and conditions), whether rights are exercisable by a single party or require agreement among several parties, and whether the holder would benefit from exercising. Protective rights, such as veto rights over fundamental changes designed to protect the holder's interest without giving power over relevant activities, do not give power.

**Voting rights (B34–B50).**

- *Majority of voting rights.* An investor holding more than half of the voting rights has power if the relevant activities are directed by a vote, or if a majority of the governing body is appointed by a vote (B35). A majority is not enough if other factors prevent power, such as a court-appointed administrator or a contractual restriction (B36–B37).
- *Less than a majority (de facto control).* Power can exist without a majority of voting rights. The investor considers the size of its holding relative to the size and dispersion of other holders, potential voting rights, rights arising from other contractual arrangements, and other facts such as voting patterns at previous shareholder meetings (B38–B46).
- *Potential voting rights (B47–B50).* Options, forward contracts and convertible instruments are considered if they are substantive. Management's intention to exercise and the financial ability to do so are generally not determinative. The question is whether the rights are currently exercisable and practically exercisable.
- *Power when voting rights do not have a significant effect on returns (B51–B54).* For structured entities, where voting rights relate only to administrative tasks and relevant activities are directed by contractual arrangements, the investor focuses on the purpose and design of the entity and its involvement in setting it up.

#### Element 2: Variable Returns (B55–B57)

Returns are variable if they have the potential to vary with the investee's performance. They can be positive (dividends, fees, interest, synergies, residual interests), negative (obligation to fund losses, guarantees), or both. Returns are assessed by their variability, not by their form, so a fixed-fee contract can still expose the investor to variability through credit risk.

#### Element 3: Link Between Power and Returns (B58–B79)

**Principal vs. agent (B58–B72).** A decision-maker with delegated power must decide whether it is acting as a principal or as an agent for other parties. An agent does not control the investee. The assessment weighs the following factors:

- The scope of its decision-making authority over the investee
- Rights held by other parties, such as removal rights (kick-out rights) and the number of parties needed to exercise them
- The remuneration to which it is entitled, in proportion to the services provided and on arm's-length terms
- Its exposure to variability of returns from other interests it holds, relative to the total variability of the investee's returns

If a single party can remove the decision-maker without cause, that alone may indicate the decision-maker is an agent. The weight of the factors depends on the facts.

**De facto agents (B73–B75).** When assessing control, an investor considers the nature of its relationship with other parties that act on its behalf, such as related parties or those that received an interest as a contribution or loan from the investor.

**Silos (B76–B79).** An investor assesses control of specified assets and related liabilities of an investee (a silo) as a separate deemed entity only if those assets are the only source of repayment for specified liabilities and no other party has rights to the silo's assets or residual cash flows.

#### Investment Entity Exception (IFRS 10.27–33, B85A–B85W)

An investment entity does not consolidate its subsidiaries but measures them at fair value through profit or loss. An entity qualifies if it obtains funds from investors to provide investment management services, commits that its business purpose is returns from capital appreciation or investment income, and measures substantially all investments at fair value. An investment entity still consolidates a subsidiary that provides services related to its investment activities.

#### Accounting Requirements (B86–B99)

- The parent and subsidiaries use uniform accounting policies for like transactions (B87).
- Financial statements used for consolidation should be as of the same reporting date, or the difference should be no more than three months, with adjustments for significant events (B92–B93).
- NCI is presented within equity, separately from the parent's equity (IFRS 10.22). Changes in ownership that do not result in loss of control are equity transactions (B96).
- On loss of control, the parent derecognizes the subsidiary's assets, liabilities and NCI, recognizes any retained investment at fair value, and recognizes the resulting gain or loss in profit or loss (B97–B99).

### ASC 810: Voting Interest Entity Model

#### Model Selection

ASC 810 requires a sequence of questions before any control assessment.

1. **Is there a scope exception?** Examples are employee benefit plans, certain investment companies under ASC 946, and certain governmental organizations (ASC 810-10-15-12).
2. **Is the entity a legal entity?** The model applies to legal entities. [Inference] Arrangements without a legal entity are generally evaluated under other guidance.
3. **Is the entity a VIE?** A legal entity is a VIE if it meets any of the characteristics in ASC 810-10-15-14. Typical triggers are insufficient equity at risk to finance activities without additional subordinated support, equity holders as a group lacking power to direct the most significant activities (or lacking the obligation to absorb losses or right to receive residual returns), or voting rights that are not proportional to economic interests when substantially all activities are conducted for a holder with disproportionately few votes.
4. **If the entity is not a VIE, it is a VOE.** The VOE model applies.

```mermaid
flowchart TD
    A["Legal entity under evaluation"] --> B{"Scope exception applies?"}
    B -- "Yes" --> S["Stop: other guidance"]
    B -- "No" --> C{"Does the reporting entity hold a variable interest?"}
    C -- "No" --> V["Evaluate under voting interest entity model"]
    C -- "Yes" --> D{"Is the legal entity a VIE?"}
    D -- "No" --> V
    D -- "Yes" --> E["VIE model: identify the primary beneficiary"]
    V --> F{"Majority voting interest or majority of LP kick-out rights?"}
    F -- "No" --> G["No consolidation under VOE model"]
    F -- "Yes" --> H{"Do noncontrolling holders have substantive participating rights?"}
    H -- "Yes" --> G
    H -- "No" --> I["Consolidate"]
```

#### The Controlling Financial Interest

Under ASC 810-10-15-8, the usual condition for a controlling financial interest is ownership of a majority voting interest, meaning more than 50% of the outstanding voting shares, held directly or indirectly. The following refinements apply.

- **Corporations.** Control is generally assessed by ownership of more than half of the outstanding voting shares. Indirect ownership through consolidated subsidiaries counts.
- **Limited partnerships and similar entities (as amended by ASU 2015-02).** The general partner is presumed to control a limited partnership unless the limited partners have substantive rights. In a partnership that is a VOE, the usual condition for consolidation is a majority of the kick-out rights, held through voting interests, that can be exercised without cause. A limited partner that holds a majority of such rights consolidates, and the general partner does not. A partnership in which limited partners lack substantive kick-out or participating rights is typically a VIE. Under the VOE model the usual condition for consolidation is ownership of a majority voting interest or majority of the limited partnership's kick-out rights. [deloitte](https://www.deloitte.com/us/en/services/audit-assurance/articles/a-roadmap-to-consolidation-identifying-a-controlling-financial-interest.html)
- **Limited liability companies.** The analysis follows the entity's governance. An LLC with a structure like a corporation is evaluated like one. An LLC with a managing member and similar governance to a partnership is evaluated like a limited partnership. [Inference] The classification depends on the operating agreement.
- **Control by contract.** ASC 810 has separate Subsections for entities controlled by contract, for example certain physician practice management arrangements, with specific criteria.

#### Noncontrolling Rights: Participating vs. Protective

A majority voting holder does not consolidate if other holders have **substantive participating rights**. These are rights that allow the holder to block or participate in significant decisions made in the ordinary course of business (ASC 810-10-25-2 through 25-14). Examples are rights to:

- Select, terminate, and set the compensation of management responsible for implementing the investee's policies and procedures
- Establish operating and capital decisions of the investee, including budgets, in the ordinary course of business

**Protective rights** protect the holder's investment without participating in ordinary operating decisions. Examples are approval of amendments to articles, issuance of additional securities, liquidation, or sale of substantially all assets. They do not overcome the presumption of consolidation. For participating rights to be substantive, the holder must have a practical ability to exercise them. Factors include whether the rights are exercisable only on the occurrence of future events and whether the holder faces barriers to exercise.

#### Exceptions to the Majority Rule

ASC 810-10-15-10 states that a majority-owned subsidiary is not consolidated if control does not rest with the majority owner. Examples include an entity in legal reorganization or bankruptcy, or an entity operating under foreign exchange restrictions, controls, or other governmentally imposed uncertainties that are severe enough to cast significant doubt on the parent's ability to control. [Inference] Application is rare and fact-specific.

#### Treatment of Potential Voting Rights and De Facto Control

The ASC 810 VOE test looks to currently outstanding voting shares. Options, warrants, convertibles and other potential voting rights are not added to the majority test, in contrast to IFRS 10. They may matter for other purposes, such as whether they are variable interests in a VIE, or for accounting for the instruments themselves under ASC 815 or ASC 323. ASC 810 also has no direct equivalent of IFRS 10 de facto control for entities that are VOEs. Control through other means is generally analyzed under the VIE model.

#### Accounting Requirements

- NCI is reported in equity, separately from the parent's equity (ASC 810-10-45).
- Changes in the parent's ownership interest while it retains control are equity transactions (ASC 810-10-45-23).
- On loss of control, the parent deconsolidates the subsidiary, measures any retained noncontrolling investment at fair value, and recognizes a gain or loss in earnings (ASC 810-10-40-4 and 40-5).
- Specialized industry accounting principles of the subsidiary are generally retained in consolidation (ASC 810-10-25-15). IFRS 10 instead requires uniform policies.

### Comparison of IFRS 10 and ASC 810

| Topic | IFRS 10 | ASC 810 (VOE model unless stated) |
| --- | --- | --- |
| Number of models | Single control model | Two: VOE and VIE (plus entities controlled by contract) |
| Core test | Power, variable returns, ability to use power to affect returns | Typically majority voting interest (or majority of LP kick-out rights) |
| Potential voting rights | Considered if substantive | Generally not considered in the majority test |
| De facto control (less than 50%) | Possible | Generally not recognized under VOE. Other control is assessed under the VIE model. |
| Minority veto or participating rights | May prevent power or indicate joint control (IFRS 11) | Substantive participating rights preclude consolidation |
| Related parties and de facto agents | Considered | Not considered under VOE. Considered under the VIE model. |
| Agent vs. principal | Explicit assessment (B58–B72) | Evaluated under VIE guidance (fees, kick-out rights). Less relevant under VOE. |
| Uniform accounting policies | Required | Not required. Industry-specific policies retained. |
| Investment companies | Investment entity exception, FVTPL | Industry guidance in ASC 946 |

Because it is easier to demonstrate relative power than absolute power, the VIE model may result in consolidation more often than the voting interest entity model. The practical effect is that the two frameworks can produce different consolidation conclusions for the same structure, and consolidation under one framework does not imply consolidation under the other. [deloitte](https://www2.deloitte.com/content/dam/Deloitte/us/Documents/audit/us-on-the-radar-consol-2024.pdf)

### Diagram

The following diagram shows the three elements of IFRS 10 control.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img">
<title>IFRS 10 Control: Three Elements (svg_diagram)</title>
<text x="300" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">IFRS 10 Control: Three Elements (svg_diagram)</text>
<rect x="20" y="50" width="170" height="90" rx="8" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="105" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">1. Power</text>
<text x="105" y="98" text-anchor="middle" font-size="11" fill="#1a1a1a">Existing rights to direct</text>
<text x="105" y="114" text-anchor="middle" font-size="11" fill="#1a1a1a">relevant activities</text>
<rect x="215" y="50" width="170" height="90" rx="8" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="300" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">2. Variable returns</text>
<text x="300" y="98" text-anchor="middle" font-size="11" fill="#1a1a1a">Exposure or rights to</text>
<text x="300" y="114" text-anchor="middle" font-size="11" fill="#1a1a1a">returns that vary</text>
<rect x="410" y="50" width="170" height="90" rx="8" fill="#ffd9b3" stroke="#1a1a1a" />
<text x="495" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">3. Link</text>
<text x="495" y="98" text-anchor="middle" font-size="11" fill="#1a1a1a">Power used to affect</text>
<text x="495" y="114" text-anchor="middle" font-size="11" fill="#1a1a1a">returns (principal vs agent)</text>
<line x1="105" y1="140" x2="105" y2="185" stroke="currentColor" stroke-width="1.5" />
<line x1="300" y1="140" x2="300" y2="185" stroke="currentColor" stroke-width="1.5" />
<line x1="495" y1="140" x2="495" y2="185" stroke="currentColor" stroke-width="1.5" />
<line x1="105" y1="185" x2="495" y2="185" stroke="currentColor" stroke-width="1.5" />
<line x1="300" y1="185" x2="300" y2="210" stroke="currentColor" stroke-width="1.5" />
<rect x="210" y="210" width="180" height="50" rx="8" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="300" y="232" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">All three present</text>
<text x="300" y="249" text-anchor="middle" font-size="11" fill="#1a1a1a">Investor controls: consolidate</text>
<text x="300" y="290" text-anchor="middle" font-size="11" fill="currentColor">Any element missing means no control</text>
<text x="300" y="310" text-anchor="middle" font-size="11" fill="currentColor">Reassess when facts and circumstances change (IFRS 10.8)</text>
</svg>

### Worked Examples

#### Example 1: De Facto Control under IFRS 10

Investor A holds 45% of the voting shares of Investee Z. The remaining 55% is held by 1,000 shareholders, none owning more than 0.1%. There are no shareholder agreements. Z's relevant activities are directed by a board elected by simple majority vote. At each of the last two annual meetings, other shareholders cast a combined 28 votes per 100 outstanding votes. Investor A cast its 45 votes.

**Analysis**

- To outvote A, other holders would need more than 45 of their 55 votes.
- $$\frac{45}{55} \approx 81.8\%$$ of the other holders' votes would need to attend and vote together.
- Actual participation by other holders was $\frac{28}{55} \approx 50.9\%$ of their combined votes.
- The other holders are widely dispersed, with no organizing party, so coordinated opposition is unlikely.

**Output:** Under IFRS 10 B42–B46, A likely has power through its relatively large holding compared with the dispersion of other holders and past voting patterns. If A also has exposure to variable returns and can use its power to affect them, A consolidates Z. [Inference] The conclusion depends on whether participation could change, for example because of a contested vote or a significant event. Under the ASC 810 VOE model, A owns less than 50% of the voting shares and does not consolidate on this basis alone. A would assess equity-method accounting under ASC 323 and evaluate whether Z is a VIE.

#### Example 2: Potential Voting Rights

Investor A holds 40% of Entity E's voting shares. B holds 35% and C holds 25%. A also holds a call option, currently exercisable at fair value, to buy 12% of E's voting shares from C. If exercised, A would hold 52%. Relevant activities are directed by majority vote.

**IFRS 10 analysis**

- A considers whether the option is substantive (B47–B50). Factors include current exercisability, exercise price relative to fair value, barriers to exercise, and A's practical ability to exercise.
- The option is currently exercisable and priced at fair value. A's intention to exercise is generally not the test.
- If the option is substantive, A has 40% voting rights plus the ability to reach 52% at will. Together with the dispersion of other holders, A likely has power. [Inference] The conclusion would change if B and C had agreed to vote together on all relevant activities or if the option were deeply out of the money and uneconomic.

**ASC 810 VOE analysis**

- A owns 40% of the outstanding voting shares, which is below the majority threshold.
- Potential voting rights are not counted in the majority test. A would not consolidate E under the VOE model while holding only the option.
- The option may be accounted for as a derivative under ASC 815 or as part of the equity-method investment, depending on its terms. Consolidation would be reassessed on exercise.

**Output:** The same facts can lead to consolidation under IFRS 10 and equity-method accounting under US GAAP.

#### Example 3: Substantive Participating Rights

Parent P holds 70% of the voting shares of Subsidiary S. The remaining 30% is held by Partner Q. Under the shareholders' agreement, Q must approve the annual operating budget, the appointment of the chief executive, and capital expenditures above a threshold. Q has a practical ability to block each decision.

**ASC 810 analysis**

- P holds a majority voting interest, which normally results in consolidation.
- Q's rights over the budget, the chief executive, and capital decisions in the ordinary course are substantive participating rights (ASC 810-10-25-2 through 25-14).
- These rights overcome the presumption of consolidation. P does not consolidate S.
- P applies the equity method (ASC 323). [Inference] If S were a joint venture, other guidance on joint ventures could also apply.

**IFRS analysis**

- P holds a majority of the voting rights, but Q's rights relate to relevant activities and appear substantive rather than protective.
- If decisions about relevant activities require the consent of both parties, P cannot direct them alone. P lacks power, and the arrangement may be a joint arrangement under IFRS 11, where joint control exists.
- If Q's rights are only protective, P would still have power and would consolidate.

**Output:** Under both frameworks, veto rights over the budget and management appointments typically prevent unilateral control. The classification of each right as participating or protective drives the result.

#### Example 4: Limited Partnership under the VOE Model

Fund F is a limited partnership. The general partner (GP) holds 1% and manages investments. Limited partner (LP) X holds 60%. The remaining LPs hold 39% in small amounts. LPs holding a simple majority of the LP interests can remove the GP without cause, and there are no barriers to exercising that right.

**Analysis**

- The kick-out rights are substantive because they can be exercised without cause by a simple majority of the LP interests.
- F is likely a VOE because the equity holders as a group have substantive kick-out rights. [Inference] Other VIE characteristics must also be evaluated.
- X holds 60% of the LP interests, which is a majority of the kick-out rights. X consolidates F, and the GP does not.

**Output:** If the kick-out threshold were instead 85% of the LP interests, X could not remove the GP alone and F would more likely be a VIE. The VIE model would then determine the primary beneficiary using power and economics.

#### Example 5: Principal or Agent under IFRS 10

A fund manager manages Fund G (assets of 100 million USD). The manager earns a fixed 1.0 million USD annual fee, a performance fee of 20% of returns above a 6% hurdle, and holds 15% of the fund's units. Investors, by simple majority of units, can remove the manager without cause. The manager's decisions cover investment selection within a defined mandate.

**Returns under four scenarios (millions of USD)**

| Fund return | Total fund return | Manager's fixed fee | Performance fee | 15% share of return | **Manager's total** |
| --- | --- | --- | --- | --- | --- |
| -10% | -10.0 | 1.0 | 0.0 | -1.5 | **-0.5** |
| 0% | 0.0 | 1.0 | 0.0 | 0.0 | **1.0** |
| +10% | 10.0 | 1.0 | 0.8 | 1.5 | **3.3** |
| +20% | 20.0 | 1.0 | 2.8 | 3.0 | **6.8** |

$$\text{Relative exposure} = \frac{\text{Range of manager's returns}}{\text{Range of total fund returns}} = \frac{6.8 - (-0.5)}{20.0 - (-10.0)} = \frac{7.3}{30.0} \approx 24\%$$

**Analysis**

- The manager has broad decision-making authority within the mandate (supports principal).
- Investors can remove the manager by a simple majority vote without cause. A single removal right held by dispersed parties still carries substantial weight where the threshold is low (supports agent).
- The fee is typical and on arm's-length terms.
- The manager's exposure to variability is roughly a quarter of the fund's total variability, which is meaningful but not dominant.

**Output:** [Inference] On these facts, the manager is likely an agent and does not consolidate. Raising the removal threshold to 90% of units, or increasing the manager's stake substantially, could change the conclusion. The judgment weighs all factors together rather than relying on any one number.

### Forensic Accounting Perspective

Consolidation boundaries are a recurring theme in financial reporting fraud and aggressive reporting. A subsidiary that is not consolidated can hold debt, losses or related-party transactions off the group's balance sheet.

**Common structuring techniques**

- **Holding at or just below the threshold.** Ownership is kept at 49.9% or below while side agreements, options or nominee shareholders preserve control in substance.
- **Non-substantive rights.** Kick-out or participating rights are written into agreements but cannot practically be exercised, or are drafted to look substantive when they are not.
- **Nominees and related parties.** Ownership is placed with relatives, friends, employees or shell entities that vote as directed (de facto agents).
- **Special-purpose entities.** Entities are designed to meet equity-at-risk or outside-investor thresholds nominally. Historical cases such as the Enron special-purpose entities showed how this can keep debt off balance sheet. Those cases led US standard-setters to adopt the VIE guidance.
- **Round-trip funding.** The sponsor funds the supposedly independent equity investor through loans, guarantees or side arrangements.
- **Contractual control structures.** Operating entities that are legally owned by third parties are consolidated through contracts, as in some cross-border VIE structures. The reverse, claiming no control while exercising it, is the mirror-image risk.
- **Timing games.** Disposal of shares or changes in rights are timed to avoid consolidating losses at a reporting date, or to trigger deconsolidation gains.

**Forensic procedures**

1. Obtain constitutional documents, shareholder agreements, side letters, option agreements, powers of attorney and proxies, and compare them with the representations made to auditors.
2. Map the legal and beneficial ownership chain, including nominees and related parties.
3. Review board and shareholder meeting minutes and voting records for actual decision patterns.
4. Test whether stated participating, protective or kick-out rights are substantive in practice by reviewing whether they have ever been exercised.
5. Trace the source of funds for each equity investment to detect round-tripping.
6. Re-perform the VIE determination and primary beneficiary or principal-versus-agent analysis independently of management's workpapers.
7. Analyze related-party disclosures (ASC 850, IAS 24) and transactions with unconsolidated entities for unusual pricing or flows.
8. Review disclosure of significant judgments about control (IFRS 12.7–9) and VIE and consolidation disclosures under ASC 810 for completeness.

### Disclosure Requirements

**IFRS 12 (paragraphs 7–9)** requires disclosure of significant judgments and assumptions made in determining control, including:

- Control of another entity despite holding less than half of its voting rights
- No control despite holding more than half of its voting rights
- Whether the entity acts as an agent or principal
- Classification as an investment entity

IFRS 12 also requires information on NCI, significant restrictions, and interests in unconsolidated structured entities.

**ASC 810** requires disclosures about consolidated and unconsolidated VIEs, the basis for conclusions on the primary beneficiary, and amounts relating to NCI in subsidiaries (ASC 810-10-50). Disclosures for VOE subsidiaries are more limited, including those about subsidiaries that are not wholly owned.

### Common Pitfalls

- Assuming ownership above 50% always means consolidation under IFRS 10, ignoring minority rights or other power-limiting factors
- Ignoring potential voting rights and de facto control when assessing IFRS 10 power
- Applying the ASC 810 VOE model before determining whether the entity is a VIE
- Treating protective rights as participating rights (or the reverse) without examining substance
- Failing to reassess control after a change in facts, such as new agreements, lapse of rights, or changes in other holders
- Treating a fund manager's fee as determinative without evaluating kick-out rights and exposure to variability
- Assuming IFRS and US GAAP conclusions are the same for the same structure

### Recent Developments

- The FASB has been looking at whether a single consolidation model can be developed. It removed its project to reorganize ASC 810 from the technical agenda in April 2022 and added a research project on whether a single model could be created. At its January 28, 2026 meeting, the Board directed its staff to research how the VIE and voting interest entity models might be harmonized. [deloitte](https://www2.deloitte.com/content/dam/Deloitte/us/Documents/audit/us-on-the-radar-consol-2024.pdf)[deloitte](https://dart.deloitte.com/USDART/home/news/all-news/2026/jan/fasb-holds-jan-28-meeting)
- ASU 2025-03 changed how the accounting acquirer is determined in an acquisition of a VIE that is a business. [Unverified] Confirm the effective date and scope in the current Codification.
- Earlier ASC 810 changes include ASU 2015-02 (limited partnership and VIE analysis), ASU 2016-17 (related parties under common control and primary beneficiary determination), and ASU 2018-17 (private company common control leasing and VIE guidance).
- The IASB completed its post-implementation review of IFRS 10, IFRS 11 and IFRS 12 in 2022. [Unverified] Check ifrs.org for the current status of any related standard-setting work.

**Conclusion**

IFRS 10 uses one principle-based control model built on power, variable returns and their link, and it can capture control without a voting majority. ASC 810 first sorts entities into VIEs and VOEs, and under the VOE model a majority voting interest is the usual basis for control, tempered by substantive participating rights. The two frameworks therefore diverge on potential voting rights, de facto control, minority rights and related-party effects. For forensic work, the highest-risk areas are the substance of rights, hidden relationships, and structures designed to sit just outside a consolidation threshold.

**Related Topics**

- Variable interest entity model and primary beneficiary determination (ASC 810-10)
- IFRS 11 joint arrangements and the equity method (IAS 28, ASC 323)
- IFRS 12 disclosures of interests in other entities
- Principal vs. agent and kick-out rights in asset management
- Noncontrolling interests: measurement, attribution and changes in ownership
- Loss of control and deconsolidation accounting
- Investment entities and investment company accounting (IFRS 10, ASC 946)
- Consolidation procedures: intragroup eliminations and uniform policies
- Related party disclosures (IAS 24, ASC 850) and detecting off-balance-sheet structures
- Common control transactions and push down accounting
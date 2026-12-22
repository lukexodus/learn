## Identifying the Acquirer and Acquisition Method Steps


### Scope and Authoritative Framework

A **business combination** is a transaction or other event in which an acquirer obtains control of one or more businesses. Both IFRS and US GAAP require the **acquisition method** for such transactions. This material is a technical reference. Standards are amended periodically and local adoptions vary, so confirm the current text for the reporting jurisdiction and period.

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Core business combination standard | IFRS 3 *Business Combinations* | ASC 805 *Business Combinations* (805-10, 805-20, 805-30, 805-40) |
| Control and consolidation | IFRS 10 *Consolidated Financial Statements* | ASC 810 *Consolidation* (voting interest and variable interest models) |
| Fair value measurement | IFRS 13 | ASC 820 |
| Goodwill after acquisition | IAS 36 (cash-generating units) | ASC 350 (reporting units) |
| Income taxes | IAS 12 | ASC 740 |

Two concepts recur throughout:

- **Control** means the power to direct the relevant activities of an entity, combined with exposure to its variable returns and the ability to use that power to affect those returns.
- **Fair value** is the price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date.

#### Transactions Outside the Acquisition Method

| Transaction | Accounting consequence |
| --- | --- |
| Formation of a joint venture | Outside IFRS 3 and ASC 805 scope. The accounting follows joint arrangement or joint venture guidance. |
| Acquisition of an asset or group of assets that is not a business | Cost is allocated to individual assets and liabilities, generally by relative fair value. There is no goodwill, and transaction costs are typically capitalized. |
| Combination of entities under common control | Excluded from IFRS 3. IFRS has no specific guidance, so an accounting policy is applied, often predecessor or carrying-amount accounting. US GAAP (ASC 805-50) generally uses carrying amounts. |
| Acquisition by an investment entity of an investee measured at fair value | Falls under investment entity guidance. |

### The Acquisition Method at a Glance

IFRS 3 (paragraph 5) states the acquisition method in four formal steps. Many curricula add a preliminary gateway question, producing a common five-step teaching sequence.

| Teaching step | Formal requirement | Core question |
| --- | --- | --- |
| 0 (gateway) | Scope assessment | Is the acquiree a business, and is the transaction within scope? |
| 1 | Identify the acquirer | Which combining entity obtains control? |
| 2 | Determine the acquisition date | On what date does the acquirer obtain control? |
| 3 | Recognize and measure identifiable assets acquired, liabilities assumed, and any non-controlling interest (NCI) | What was acquired, and at what amounts? |
| 4 | Recognize and measure goodwill or a gain from a bargain purchase | What is the residual after comparing consideration to net identifiable assets? |

```mermaid
flowchart TD
    A["Transaction identified"] --> B{"Does the acquiree meet the definition of a business?"}
    B -- "No" --> C["Asset acquisition: cost allocation, no goodwill"]
    B -- "Yes" --> D{"Within scope? Not a JV formation or common control transaction"}
    D -- "No" --> E["Apply other guidance"]
    D -- "Yes" --> F["Step 1: Identify the acquirer"]
    F --> G["Step 2: Determine the acquisition date"]
    G --> H["Step 3: Recognize and measure identifiable assets, liabilities, and NCI"]
    H --> I["Step 4: Recognize and measure goodwill or bargain purchase gain"]
    I --> J["Measurement period of up to 12 months: finalize provisional amounts"]
```

### Gateway: Business Combination or Asset Acquisition

#### Definition of a Business

A **business** is an integrated set of activities and assets capable of being conducted and managed to provide goods or services to customers, generate investment income, or generate other income from ordinary activities. The elements are:

- **Inputs**: economic resources that create or can contribute to outputs, such as non-current assets, intellectual property, and employees.
- **Process**: a system, standard, protocol, convention, or rule that, when applied to inputs, creates or contributes to outputs.
- **Outputs**: the result of inputs and processes that provide goods or services to customers or generate investment or other income.

#### Concentration (Screen) Test

If substantially all of the fair value of the gross assets acquired is concentrated in a single identifiable asset or a group of similar identifiable assets, the set is not a business.

- Under US GAAP (ASC 805-10-55, following ASU 2017-01), applying the screen is mandatory.
- Under IFRS 3 (following the 2018 amendments), applying the concentration test is optional.

#### Why the Distinction Matters

| Feature | Business combination | Asset acquisition |
| --- | --- | --- |
| Measurement basis | Identifiable assets and liabilities at fair value (with exceptions) | Cost allocated by relative fair value |
| Goodwill | Recognized as a residual | Not recognized |
| Bargain purchase gain | Possible | Not recognized (excess allocated pro rata) |
| Transaction costs | Expensed as incurred | Generally capitalized into cost |
| Contingent consideration | Fair value at acquisition date, remeasured | Generally recognized when probable or per applicable guidance |
| NCI | Fair value (or proportionate share under an IFRS option) | Typically carrying-amount based |

**Key Points**

- The business determination is the first judgment and a frequent area of structuring. Characterizing a business as an asset purchase can avoid fair-value gross-up, goodwill, and expensing of transaction costs.
- A set that lacks a substantive process may fail the business definition even when it holds valuable assets.

### Step 1: Identifying the Acquirer

#### The Control Principle

The acquirer is the combining entity that **obtains control** of the acquiree. IFRS 3 (paragraphs 6–7) directs the preparer to the control guidance in IFRS 10, and ASC 805-10-25-4 and 25-5 direct the preparer to ASC 810.

**IFRS 10 control model.** An investor controls an investee if it has all three of the following:

1. Power over the investee through existing rights that give the current ability to direct the relevant activities.
2. Exposure, or rights, to variable returns from involvement with the investee.
3. The ability to use its power over the investee to affect the amount of its returns.

**US GAAP (ASC 810) has two models:**

- **Voting interest model**: control generally arises from a majority voting interest.
- **Variable interest entity (VIE) model**: a VIE is consolidated by its *primary beneficiary*, the party that has (a) the power to direct the activities that most significantly affect the VIE's economic performance and (b) the obligation to absorb losses, or right to receive benefits, that could be potentially significant to the VIE.

#### Supplementary Indicators When Control Is Unclear

If the control analysis does not clearly identify the acquirer, IFRS 3 (B13–B18) and ASC 805-10-55-11 through 55-15 provide additional indicators:

| Indicator | Typical presumption | Caution |
| --- | --- | --- |
| Form of consideration | The entity that transfers cash or other assets, or incurs liabilities, is usually the acquirer. | If equity is exchanged, the issuer is usually the acquirer, but a reverse acquisition may exist. |
| Relative voting rights in the combined entity | The owner group with the largest share of voting rights is usually the acquirer. | Consider options, warrants, convertibles, and voting agreements. |
| Large minority voting interest | The entity whose owners hold the largest minority interest, when no other owner or organized group has a significant interest, is usually the acquirer. | Dispersed versus concentrated ownership matters. |
| Composition of the governing body | The entity whose owners can elect, appoint, or remove a majority of the board is usually the acquirer. | Check shareholder agreements and nomination rights. |
| Composition of senior management | The entity whose former management dominates the combined senior management is usually the acquirer. | Post-closing management changes can contradict the pre-closing narrative. |
| Terms of the exchange of equity interests | The entity that pays a premium over the pre-combination fair value of the other entity is usually the acquirer. | Premiums require reliable pre-announcement values. |
| Relative size (assets, revenues, or earnings) | The significantly larger entity is usually the acquirer. | Size alone is not decisive. |
| Initiation (for combinations of more than two entities) | The entity that initiated the combination, together with relative size, informs the judgment. | Banker and sponsor roles can mislead. |

No single indicator is determinative. The conclusion rests on the weight of all facts and circumstances, and the reasoning must be documented.

#### Special Structures

- **New entity (NewCo) formed to effect the combination.** NewCo is not automatically the acquirer. If NewCo issues only equity, one of the existing combining entities is identified as the acquirer using the indicators. If NewCo transfers cash or other assets, or incurs liabilities, it may be the acquirer.
- **More than two entities.** The acquirer is identified using the indicators, with particular attention to which entity initiated the combination and to relative sizes.
- **Combinations by contract alone.** Examples are dual-listed arrangements and stapled structures with no transfer of equity. The acquirer is still identified, and the acquiree's equity is attributed to its owners as NCI.
- **Mutual entities.** The acquisition method applies. The acquirer measures the acquiree's fair value using valuation techniques if no consideration is transferred in equity.
- **SPAC mergers.** The treatment depends on whether the special purpose acquisition company (SPAC) is a business and on the framework.
  - Under US GAAP, a SPAC that is not a business typically results in a **reverse recapitalization**. The operating company is the accounting acquirer, the SPAC's net assets are recorded at carrying amount, there is no goodwill or step-up, and transaction costs are charged against equity.
  - Under IFRS, the excess of the fair value of shares issued to the SPAC's holders over the identifiable net assets received is commonly treated as a share-based payment (IFRS 2) listing expense. Application varies by facts.
- **Acquisition of a variable interest entity (VIE).**
  - Historically, under US GAAP the primary beneficiary of a VIE that is a business was always the accounting acquirer.
  - ASU 2025-03 changes this for acquisitions of a VIE that is a business effected primarily through exchange of equity interests. The entity applies the same acquirer indicators used for non-VIE acquirees rather than defaulting to the primary beneficiary.
  - [Unverified] The effective date (annual periods beginning after December 15, 2026), prospective transition, and early-adoption provisions should be confirmed against the current FASB text.

```mermaid
flowchart TD
    S["Combination of two or more entities"] --> V{"Is the acquiree a VIE that is a business?"}
    V -- "Yes" --> V1["Apply VIE guidance, including acquirer indicators where the amended US GAAP applies"]
    V -- "No" --> C{"Does one entity obtain control under IFRS 10 or ASC 810?"}
    C -- "Yes, clearly" --> A1["That entity is the acquirer"]
    C -- "Unclear" --> F["Evaluate indicators: consideration form, voting rights, governing body, management, premium, relative size, initiator"]
    F --> R{"Is equity issued by the legal acquirer, with former owners of the legal acquiree holding the majority?"}
    R -- "Yes" --> RA["Reverse acquisition: legal acquiree is the accounting acquirer"]
    R -- "No" --> A2["Entity indicated by the weight of evidence is the acquirer"]
    V1 --> D["Document judgments and proceed to the acquisition date"]
    A1 --> D
    RA --> D
    A2 --> D
```

#### Reverse Acquisitions

A **reverse acquisition** occurs when the entity that issues securities (the *legal acquirer*) is identified as the acquiree for accounting purposes, because the owners of the legal acquiree end up controlling the combined entity. The *accounting acquirer* is the legal subsidiary.

**Accounting mechanics (IFRS 3 B19–B27; ASC 805-40):**

- The consolidated financial statements are issued in the legal parent's name but are a continuation of the accounting acquirer's financial statements.
- The accounting acquirer's assets and liabilities remain at **pre-combination carrying amounts**.
- The accounting acquiree's identifiable assets and liabilities (the legal parent's) are recognized at **fair value**, and goodwill or a bargain purchase gain is computed on them.
- Equity structure (number and type of shares issued) reflects the **legal parent's** capital. The dollar amount of issued equity equals the accounting acquirer's pre-combination equity plus the deemed consideration.
- Comparative information presented is that of the accounting acquirer.
- Consideration is a **deemed amount**: the number of shares the accounting acquirer would have had to issue to give the owners of the legal acquirer the same percentage ownership in the combined entity.

The hypothetical share count is:

$$n_h = n_{AA} \times \left(\frac{1}{p} - 1\right)$$

where $n_{AA}$ is the number of shares of the accounting acquirer outstanding before the combination and $p$ is the proportion of the combined entity owned by the accounting acquirer's former owners. The deemed consideration is $n_h$ multiplied by the fair value per share of the accounting acquirer. If the accounting acquiree's share price is more reliably measurable, deemed consideration may instead be measured as the fair value of the accounting acquiree's shares.

**Example**

Entity B (private, 60 shares outstanding, fair value $40 per share) becomes the legal subsidiary of Entity A (public, 100 shares outstanding, fair value $16 per share). Entity A issues 2.5 of its shares for each B share, 150 new shares in total, to B's owners.

- B's owners hold 150 of 250 shares, which is 60%. A's original owners hold 40%. B's owners control the combined entity, so B is the accounting acquirer.
- Hypothetical shares B would issue: $n_h = 60 \times (1/0.6 - 1) = 40$.
- Deemed consideration: 40 × $40 = $1,600. The cross-check using A's shares gives 100 × $16 = $1,600.
- Entity A's carrying amount of net assets is $1,000, and the fair value of its identifiable net assets is $1,450.
- Goodwill: $1,600 − $1,450 = $150.
- B's pre-combination equity: share capital $800 and retained earnings $2,200, totaling $3,000.

**Output**

| Consolidated equity at acquisition date | Amount |
| --- | --- |
| Share capital (B's $800 + deemed consideration $1,600) | $2,400 |
| Retained earnings (B's pre-combination balance) | $2,200 |
| **Total equity** | **$4,600** |

Balance check: B's net assets at carrying amount ($3,000) + A's identifiable net assets at fair value ($1,450) + goodwill ($150) = $4,600.

**Earnings per share (EPS).** For a year ending 31 December with the acquisition on 1 July, the weighted-average share count is (150 × 6 + 250 × 6) / 12 = 200 shares. The 150 shares issued to B's owners are treated as outstanding from the start of the earliest period presented until the acquisition date, and the 250 actual shares are outstanding thereafter.

**Key Points**

- Legal form (who issues shares) does not determine the accounting acquirer. Economic control does.
- Reverse acquisitions allow an operating company to retain historical cost bases, which avoids fair-value step-ups on its own assets.
- Where some owners of the legal subsidiary do not exchange their shares, an NCI arises and is measured based on the carrying amounts of the accounting acquirer's net assets.

### Step 2: Determining the Acquisition Date

The **acquisition date** is the date on which the acquirer obtains control of the acquiree (IFRS 3 paragraphs 8–9; ASC 805-10-25-6).

- It is generally the **closing date**: the date on which the acquirer legally transfers consideration and acquires the assets and assumes the liabilities.
- It can be earlier or later than closing if a written agreement passes control on a different date.

| Factor | Consideration |
| --- | --- |
| Regulatory or shareholder approvals | Control typically cannot pass before material conditions precedent are satisfied. |
| "Effective date" or "locked box" date in the agreement | A commercial or economic cut-off date for pricing does not by itself move the acquisition date. Control transfer governs. |
| Voting and board rights | The date the acquirer can direct operations and appoint the board is a primary indicator. |
| Escrow and deferred closing mechanics | Evaluate whether control passed before funds are released. |
| Public offers | Evaluate when the offer became unconditional and control was obtained. |

**Consequences of the acquisition date**

- It is the measurement date for the fair value of consideration, identifiable assets and liabilities, and NCI.
- Equity consideration is measured at the **acquisition-date** share price, not the announcement-date price.
- Post-acquisition results of the acquiree are consolidated from this date.
- It is the reference date for classification and designation decisions (for example, lease classification, hedge designation, and embedded derivatives).

**Example**

Alpha issues 200,000 shares. The price at announcement was $14.00, and the price at the acquisition date is $12.00. Measured at the acquisition-date price, equity consideration is $2,400,000. Using the announcement-date price would give $2,800,000, which overstates consideration and goodwill by $400,000.

**Key Points**

- A retrospective or economic "effective date" in a contract is a pricing mechanism and does not determine when consolidation begins.
- The acquisition date drives the period in which revenue, profit, and goodwill first appear. This makes it sensitive to cut-off manipulation.

### Step 3: Recognizing and Measuring Identifiable Assets, Liabilities, and Non-Controlling Interest

#### Recognition Conditions

At the acquisition date, the acquirer recognizes identifiable assets acquired and liabilities assumed separately from goodwill, provided that:

1. They meet the definition of an asset or liability (IFRS: the Conceptual Framework definitions, as referenced in IFRS 3 following the 2020 amendments).
2. They are part of what the acquirer and acquiree exchanged in the business combination, not the result of separate transactions.

This means the acquirer may recognize assets the acquiree never recorded, such as internally generated brands, customer relationships, and technology.

#### Classification and Designation

The acquirer classifies and designates acquired items based on contractual terms and conditions **as of the acquisition date**, for example classification of financial instruments, identification of embedded derivatives, and hedge designations. The main exceptions are lease classification (assessed at lease inception under IFRS 16 or ASC 842) and insurance contract classification.

#### Measurement Principle and Exceptions

The default measurement basis is **acquisition-date fair value**. The standards carve out exceptions:

| Item | Governing guidance | Measurement |
| --- | --- | --- |
| Deferred taxes | IAS 12 / ASC 740 | Based on tax bases and enacted rates, not fair value. No deferred tax is recognized on initial goodwill under IAS 12. |
| Employee benefits | IAS 19 / ASC 710, 712, 715 | Per those standards. |
| Indemnification assets | IFRS 3 / ASC 805-20 | Same basis as the indemnified item, subject to collectibility and contractual limits. |
| Reacquired rights | IFRS 3 / ASC 805-20 | Based on the remaining contractual term, regardless of likely renewals. |
| Share-based payment replacement awards | IFRS 2 / ASC 718 | Market-based measure per those standards. |
| Assets held for sale | IFRS 5 / ASC 360-10 | Fair value less costs to sell. |
| Leases (acquiree as lessee) | IFRS 16 / ASC 842 | Lease liability at the present value of remaining payments as if a new lease. The right-of-use asset is adjusted for favorable or unfavorable terms. Short-term and low-value lease exceptions exist. |
| Contract liabilities (deferred revenue) | US GAAP: ASC 606 as amended by ASU 2021-08. IFRS: no equivalent exception. | US GAAP measures as if the acquirer had originated the contract. IFRS measures at fair value. |
| Contingent liabilities | IFRS 3 / ASC 805-20 | IFRS: recognize a present obligation if its fair value is reliably measurable, even if an outflow is not probable. US GAAP: recognize at fair value if determinable during the measurement period, otherwise apply ASC 450 criteria. |

#### Identifiable Intangible Assets

An intangible is **identifiable** if it is separable (capable of being sold, licensed, or otherwise divided from the entity) or arises from contractual or other legal rights.

| Category | Examples |
| --- | --- |
| Marketing-related | Trademarks, trade names, domain names, non-competition agreements |
| Customer-related | Customer lists, customer contracts and relationships, order backlog |
| Artistic-related | Copyrights, films, music |
| Contract-based | Licensing, franchise, service, and supply contracts |
| Technology-based | Patented and unpatented technology, software, databases, trade secrets |

- An **assembled workforce** is not recognized separately. It is subsumed in goodwill.
- Acquired in-process research and development (IPR&D) is recognized as an indefinite-lived intangible until completion or abandonment.
- Common valuation techniques include the multi-period excess earnings method (MPEEM), relief-from-royalty, with-and-without, and cost approaches. Outputs are highly sensitive to forecasts, discount rates, and contributory asset charges.

#### Measuring the Non-Controlling Interest

| Framework | NCI measurement |
| --- | --- |
| IFRS 3 (paragraph 19) | Per-transaction choice: (a) fair value, giving **full goodwill**, or (b) proportionate share of the acquiree's identifiable net assets, giving **partial goodwill**. The proportionate option is available only for present ownership instruments that entitle holders to a proportionate share of net assets on liquidation. Other NCI components are at fair value. |
| US GAAP (ASC 805-20-30) | Fair value only (full goodwill). |

#### Items That Are Not Part of the Exchange

The acquirer separately accounts for components that do not reflect the exchange for the acquiree:

- **Acquisition-related costs** (advisory, legal, due diligence, finder's fees): expensed as incurred (IFRS 3.53; ASC 805-10-25-23). Debt and equity issuance costs follow the financial instrument guidance. Debt issuance costs reduce the carrying amount of the debt, and equity issuance costs reduce equity.
- **Settlement of pre-existing relationships** (for example, a supply contract between the parties): a gain or loss is recognized separately, generally measured at the lesser of the amount by which the contract is favorable or unfavorable relative to market and any stated settlement amount.
- **Contingent payments to selling shareholders who remain employees:** if payment depends on continued employment, it is generally compensation expense rather than consideration.
- **Replacement share-based awards:** split between consideration (service rendered before the acquisition) and post-combination compensation.
- **Restructuring and integration costs:** recognized as liabilities only if the acquiree has an existing obligation at the acquisition date. Costs of the acquirer's own plans are post-combination expenses.

#### Consideration Transferred

Consideration is the acquisition-date fair value of assets transferred, liabilities incurred to former owners, and equity interests issued by the acquirer.

- **Contingent consideration** is measured at fair value at the acquisition date and classified as a liability or equity under the applicable financial instruments guidance (IAS 32 and IFRS 9, or ASC 480 and 815-40).
- Contingent consideration classified as a **liability** is remeasured to fair value each period, with changes in profit or loss. Contingent consideration classified as **equity** is not remeasured.
- Changes caused by new information about facts that existed at the acquisition date during the measurement period adjust goodwill. Changes caused by post-acquisition events (for example, meeting an earnings target) go to profit or loss.

#### Business Combinations Achieved in Stages

When the acquirer already holds an equity interest in the acquiree, the previously held interest is **remeasured to fair value at the acquisition date**, with any gain or loss recognized in profit or loss. Amounts previously recognized in other comprehensive income are reclassified as if the interest had been disposed of, where applicable.

### Step 4: Recognizing and Measuring Goodwill or a Gain from a Bargain Purchase

Goodwill is a residual:

$$G = C + N + P - I$$

where:

- $C$ is the acquisition-date fair value of consideration transferred.
- $N$ is the amount of NCI recognized.
- $P$ is the acquisition-date fair value of any previously held equity interest.
- $I$ is the net identifiable assets acquired, which is the fair value (or exception-based amount) of identifiable assets minus liabilities assumed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img" aria-labelledby="gwTitle">
<title id="gwTitle">Goodwill Computation Bridge (svg_diagram)</title>
<rect x="0" y="0" width="760" height="230" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111827">Goodwill Computation Bridge (svg_diagram)</text>
<rect x="24" y="60" width="120" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="84" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">Consideration</text>
<text x="84" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">transferred</text>
<text x="84" y="134" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#1d4ed8">C</text>
<text x="158" y="112" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="26" fill="#111827">+</text>
<rect x="172" y="60" width="120" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="232" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">Non-controlling</text>
<text x="232" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">interest</text>
<text x="232" y="134" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#1d4ed8">N</text>
<text x="306" y="112" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="26" fill="#111827">+</text>
<rect x="320" y="60" width="120" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="380" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">Previously held</text>
<text x="380" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">interest at FV</text>
<text x="380" y="134" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#1d4ed8">P</text>
<text x="454" y="112" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="26" fill="#111827">−</text>
<rect x="468" y="60" width="120" height="90" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="528" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">Net identifiable</text>
<text x="528" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">assets at FV</text>
<text x="528" y="134" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#b91c1c">I</text>
<text x="602" y="112" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="26" fill="#111827">=</text>
<rect x="616" y="60" width="120" height="90" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="676" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">Goodwill or</text>
<text x="676" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">bargain gain</text>
<text x="676" y="134" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#15803d">G</text>
<text x="380" y="184" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#374151">Result above zero: goodwill is recognized as an asset.</text>
<text x="380" y="204" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#374151">Result below zero: reassess all measurements, then recognize any remaining excess as a bargain purchase gain in profit or loss.</text>
</svg>

#### Bargain Purchase

If the result is negative, the acquirer must first **reassess** whether it correctly identified all assets acquired and liabilities assumed, and review the procedures used to measure each component and the consideration (IFRS 3.36; ASC 805-30-25-4). Any remaining excess is a **gain on bargain purchase**, recognized in profit or loss on the acquisition date and attributed to the acquirer.

- Legitimate causes include forced or distressed sales, regulatory-driven disposals, and sellers with non-economic motives.
- Bargain purchase gains are a forensic red flag because they can result from understated consideration, overstated asset fair values, or related-party arrangements.

#### Full versus Partial Goodwill

- Under the full goodwill method, goodwill includes the portion attributable to the NCI. NCI is measured at fair value, which may be lower than a pro rata share of the price paid by the controlling party because of a discount for lack of control.
- Under the partial goodwill method (IFRS only), goodwill reflects only the acquirer's share.

#### Subsequent Accounting for Goodwill

| Framework | Subsequent treatment |
| --- | --- |
| IFRS | Not amortized. Tested for impairment at least annually, and whenever there is an indication of impairment, at the cash-generating unit (CGU) level under IAS 36. Impairment losses on goodwill cannot be reversed. |
| US GAAP (public business entities) | Not amortized. Tested at the reporting unit level. An impairment loss is recognized for the excess of carrying amount over fair value, limited to the goodwill balance. |
| US GAAP (private companies, optional alternative) | May elect to amortize goodwill, generally over up to 10 years, with a simplified impairment trigger. |

### The Measurement Period

If the initial accounting is incomplete by the end of the reporting period, the acquirer reports **provisional amounts** for the incomplete items. The **measurement period** ends when the acquirer obtains the information it was seeking, or learns it cannot be obtained, and in any case does not exceed **one year** from the acquisition date.

- Adjustments reflect new information about facts and circumstances that **existed at the acquisition date**.
- Changes arising from post-acquisition events or changes in estimates are not measurement period adjustments.
- Adjustments after the measurement period are accounted for as corrections of errors (IAS 8 / ASC 250), unless they are changes in estimates or post-acquisition events.

| Feature | IFRS 3 | US GAAP (ASC 805, following ASU 2015-16) |
| --- | --- | --- |
| Recognition of adjustments | Retrospective: revise comparatives as if the accounting had been completed at the acquisition date | Recognized in the reporting period in which the adjustment amounts are determined, including the effect on earnings of changes in depreciation, amortization, or other income effects |
| Disclosure | Reasons for and amounts of adjustments | Effect on current period earnings of amounts that would have been recognized in prior periods if the adjustment had been made at the acquisition date |

### Comprehensive Worked Example: Forward Acquisition with NCI

**Example**

Alpha Corp (December year-end) acquires 80% of the voting shares of Beta Ltd on 1 July 20X6 and obtains control. Alpha held no prior interest. The tax rate is 25%, the transaction is a share purchase with no tax basis step-up, and all amounts are in thousands of dollars unless stated.

**Consideration transferred**

| Component | Amount |
| --- | --- |
| Cash | $5,000 |
| 200,000 Alpha shares at the acquisition-date price of $12 | $2,400 |
| Contingent consideration (up to $1,000 cash if Beta's 20X7 EBITDA exceeds $3,000; acquisition-date fair value; classified as a financial liability) | $600 |
| **Total consideration transferred ($C$)** | **$8,000** |

Acquisition-related costs of $250 (legal, advisory, due diligence) are expensed. Share issuance costs reduce equity.

**Beta's identifiable assets and liabilities**

| Item | Carrying amount | Fair value | Note |
| --- | --- | --- | --- |
| Cash | 400 | 400 |  |
| Trade receivables, net | 1,200 | 1,100 | Fair value reflects expected credit losses |
| Inventory | 1,500 | 1,800 | Step-up of 300 |
| Property, plant, and equipment | 4,000 | 4,800 | Average remaining life of 8 years |
| Customer relationships | 0 | 1,500 | Unrecognized internally generated asset; 10-year life |
| Developed technology | 0 | 1,000 | 5-year life |
| **Total identifiable assets** | **7,100** | **10,600** |  |
| Trade payables | (900) | (900) |  |
| Long-term debt | (2,000) | (2,100) | Above-market coupon |
| Litigation contingency | 0 | (200) | Present obligation, reliably measurable |
| Deferred tax liability | 0 | (800) | See calculation |
| **Net identifiable assets ($I$)** | **4,200** | **6,600** |  |

**Deferred tax calculation.** Net taxable temporary difference = (−100 receivables) + 300 inventory + 800 PP&E + 1,500 customer relationships + 1,000 technology − 100 debt − 200 litigation = 3,200. Deferred tax liability = 3,200 × 25% = 800. No deferred tax is recognized on the initial recognition of goodwill.

**NCI and goodwill under both methods**

|  | Full goodwill (NCI at fair value) | Partial goodwill (IFRS only) |
| --- | --- | --- |
| Consideration ($C$) | 8,000 | 8,000 |
| NCI ($N$) | 1,700 (observable fair value of 20%) | 1,320 (20% × 6,600) |
| Previously held interest ($P$) | 0 | 0 |
| Net identifiable assets ($I$) | (6,600) | (6,600) |
| **Goodwill ($G$)** | **3,100** | **2,720** |

Goodwill attributable to the acquirer is 8,000 − (80% × 6,600) = 2,720. Goodwill attributable to the NCI under the full method is 1,700 − (20% × 6,600) = 380, which explains the 380 difference.

**Output (acquisition-date journal entry, full goodwill method)**

| Account | Debit | Credit |
| --- | --- | --- |
| Cash (acquired) | 400 |  |
| Trade receivables | 1,100 |  |
| Inventory | 1,800 |  |
| Property, plant, and equipment | 4,800 |  |
| Customer relationships | 1,500 |  |
| Developed technology | 1,000 |  |
| Goodwill | 3,100 |  |
| Trade payables |  | 900 |
| Long-term debt |  | 2,100 |
| Litigation contingency |  | 200 |
| Deferred tax liability |  | 800 |
| Contingent consideration liability |  | 600 |
| Share capital and additional paid-in capital |  | 2,400 |
| Cash (paid) |  | 5,000 |
| Non-controlling interest |  | 1,700 |
| **Totals** | **13,700** | **13,700** |

Separate entry: Dr Acquisition-related expense 250; Cr Cash 250.

**Post-acquisition effects at 31 December 20X6 (six months)**

| Effect | Pre-tax amount |
| --- | --- |
| Inventory step-up released through cost of sales (assuming all sold) | 300 |
| Customer relationship amortization (1,500 / 10 × 0.5) | 75 |
| Developed technology amortization (1,000 / 5 × 0.5) | 100 |
| Additional PP&E depreciation (800 / 8 × 0.5) | 50 |
| **Subtotal: purchase accounting charges** | **525** |
| Contingent consideration remeasured to $750 (loss in profit or loss; reflects post-acquisition performance expectations) | 150 |
| **Total pre-tax effect** | **675** |

The deferred tax liability unwinds as the temporary differences reverse, giving a deferred tax credit of 525 × 25% = 131.25 on the first row group.

**Forensic sensitivity.** Reallocating $1,000 of value from the 10-year customer relationship (or other amortizing intangibles) to goodwill would reduce annual amortization by $100 and raise annual pre-tax earnings by the same amount. Because goodwill is not amortized, the allocation is a lever for post-acquisition earnings.

### Comparison of IFRS 3 and ASC 805

| Area | IFRS 3 | ASC 805 |
| --- | --- | --- |
| Business definition screen | Concentration test optional | Screen test required before assessing inputs and processes |
| Acquirer identification | IFRS 10 control, then indicators | ASC 810 (voting or VIE model), then indicators; VIE acquirer rules amended by ASU 2025-03 |
| NCI measurement | Choice of fair value or proportionate share (per transaction) | Fair value |
| Contingent liabilities | Recognized if present obligation with reliably measurable fair value | Fair value if determinable in the measurement period, otherwise ASC 450 criteria |
| Contract liabilities | Fair value | ASC 606 basis (ASU 2021-08) |
| Measurement period adjustments | Retrospective restatement of comparatives | Current-period recognition with disclosure |
| Goodwill impairment | CGU-level test (IAS 36); no reversals | Reporting-unit level test; private company amortization alternative |
| Acquisition-related costs | Expensed | Expensed |
| Bargain purchase | Reassess, then gain in profit or loss | Reassess, then gain in earnings |
| Common control transactions | Outside scope; policy choice | ASC 805-50: carrying amounts, retrospective presentation |

### Disclosure Requirements as an Evidentiary Trail

The disclosures required by IFRS 3 (B64–B67) and ASC 805-10-50, 805-20-50, and 805-30-50 provide the primary public evidence base for review:

- Name and description of the acquiree, acquisition date, and percentage of voting equity acquired.
- Primary reasons for the combination and how control was obtained.
- Qualitative description of the factors that make up goodwill.
- Acquisition-date fair value of total consideration and each major class (cash, other assets, equity, contingent consideration).
- Amounts recognized for each major class of assets acquired and liabilities assumed.
- Contingent consideration arrangements and the basis for determining the range of outcomes.
- Amount of goodwill expected to be tax deductible and its allocation to segments or CGUs.
- Revenue and profit or loss of the acquiree since the acquisition date, and supplemental pro forma information.
- Acquisition-related costs and the line item in which they are reported.
- For bargain purchases, the amount of the gain, its line item, and the reasons the transaction resulted in a gain.
- For provisional amounts, the reasons the accounting is incomplete and measurement period adjustments made.

### Forensic Accounting Perspective

#### Common Manipulation Patterns

| Pattern | Accounting mechanism | Forensic test |
| --- | --- | --- |
| Misidentified acquirer or reverse acquisition structuring | Structuring or governance side agreements chosen so the favorable party is the accounting acquirer, to retain historical cost bases or avoid goodwill | Obtain the transaction agreement, shareholder agreements, board minutes, and side letters. Recompute the indicator analysis independently. |
| Business versus asset purchase mischaracterization | Avoiding fair-value gross-up, goodwill, or expensing of costs | Test inputs, processes, and outputs. Review the concentration test inputs. |
| Acquisition date manipulation | Closing dates timed to include or exclude revenue at period end | Verify the closing memo, escrow release, bank evidence of consideration transfer, and registry changes. |
| Acquisition cost capitalization | Costs included in goodwill rather than expensed, inflating earnings and assets | Trace advisor invoices and test classification of costs. |
| Big bath and cookie jar reserves | Overstating assumed liabilities, restructuring accruals, or inventory write-downs at acquisition, then releasing them into earnings | Compare opening balance sheet reserves to subsequent utilization and reversals. Compare post-acquisition margins to pre-acquisition margins. |
| Deferred revenue haircuts | Understating contract liabilities at fair value (IFRS), depressing post-acquisition revenue relative to history | Compare acquired deferred revenue to run-rate billings. |
| Goodwill versus amortizing intangible allocation | Pushing value into goodwill to avoid amortization charges | Benchmark allocation mix against peers. Review valuation reports and useful life assumptions. |
| Earn-out manipulation | Reclassifying compensation as consideration, or reducing the fair value of contingent consideration to generate remeasurement gains | Review employment linkage, forecast support, discount rates, and subsequent remeasurement trends. |
| Inflated bargain purchase gains | Understated consideration, overstated asset values, or related-party roundtripping | Trace funds, test counterparty relationships, and obtain independent valuations. |
| Measurement period abuse | Late adjustments shifting amounts between goodwill and earnings, or adjustments beyond 12 months | Maintain a log of provisional amounts. Test the nature and timing of each adjustment. |
| Inflated target financials | Overstated acquiree performance leading to overpayment and later impairment | Compare acquisition-date forecasts to actual results. Review due diligence work and any subsequent impairment. |

#### Analytical Metrics

- **Goodwill intensity:** $GI = \frac{G}{C + N + P}$. For the example, $GI = 3{,}100 / 9{,}700 \approx 32.0\%$. Compare with industry peers.
- **Intangible allocation mix:** share of total allocated value assigned to amortizing intangibles versus goodwill, tracked by deal and by period.
- **Reserve release ratio:** cumulative releases of acquisition-date reserves divided by the initial reserve balance.
- **Contingent consideration remeasurement trend:** cumulative remeasurement gains and losses relative to the initial fair value.
- **Impairment lag:** time from acquisition to the first goodwill impairment. [Inference] A rapid impairment can indicate overpayment, optimistic initial valuation, or misstatement of the target's results.

#### Illustrative Matters

- In 1998, the then SEC Chairman Arthur Levitt cited "big bath" restructuring charges, creative acquisition accounting, and "cookie jar" reserves as earnings management techniques in his speech *The Numbers Game*.
- HP recorded an impairment of approximately $8.8 billion in 2012 relating to its 2011 acquisition of Autonomy, and attributed a large portion of it to alleged accounting improprieties at the acquiree. The resulting civil and criminal proceedings produced differing outcomes across jurisdictions. The case illustrates how inflated acquiree financials flow through consideration, purchase price allocation, and later impairment.

#### Recommended Forensic Procedures

1. Obtain and read the sale and purchase agreement, side letters, shareholder agreements, and board and committee minutes.
2. Re-perform the business definition, control, and acquirer indicator analyses independently.
3. Trace consideration to bank statements, share registers, and escrow records.
4. Review the purchase price allocation valuation report for scope, assumptions, discount rates, and independence of the specialist.
5. Test fair values against subsequent realized outcomes: inventory sell-through margins, receivable collections, and asset disposals.
6. Evaluate opening balance sheet reserves against subsequent utilization and releases.
7. Track provisional amounts and measurement period adjustments through to finalization.
8. Assess separate transactions: compensation versus consideration, and pre-existing relationships.
9. Review subsequent goodwill impairment testing assumptions against the acquisition model.

### Practitioner Checklist for the Acquisition Accounting Memo

| Section | Required content |
| --- | --- |
| Business assessment | Inputs, processes, outputs, and concentration test conclusion |
| Control analysis | IFRS 10 or ASC 810 evaluation, including potential voting rights and VIE assessment |
| Acquirer indicator matrix | Each indicator weighed with supporting evidence |
| Acquisition date evidence | Closing memo, conditions precedent satisfied, and control transfer |
| Consideration reconciliation | Components, fair value basis, and share price date |
| Purchase price allocation | Valuation report, methods, key assumptions, and tax effects |
| NCI | Measurement basis and supporting valuation |
| Separate transactions | Costs, pre-existing relationships, compensation arrangements, and replacement awards |
| Provisional amounts log | Open items, expected resolution date, and adjustments |
| Disclosures | Completeness against the required disclosure list |

### Common Errors

- Treating the legal acquirer as the accounting acquirer without testing for a reverse acquisition.
- Measuring equity consideration at the announcement-date price rather than the acquisition-date price.
- Capitalizing acquisition-related costs into goodwill.
- Recognizing deferred taxes on the initial recognition of goodwill under IFRS.
- Applying an accounting policy of proportionate NCI under US GAAP, where only fair value is permitted.
- Recording measurement period adjustments that reflect post-acquisition events.
- Treating continuing-employment-linked payments to sellers as consideration.
- Recognizing a bargain purchase gain without documenting the required reassessment.

**Key Points**

- The acquirer is the entity that obtains control, and when control is unclear, the weight of qualitative indicators drives the judgment.
- The acquisition date is when control transfers, not an economic or contractual cut-off date, and it fixes the measurement date for all components.
- Identifiable assets and liabilities are generally measured at fair value, with specific exceptions (deferred taxes, employee benefits, leases, contract liabilities in US GAAP, and others).
- Goodwill is a residual that depends on every upstream judgment. Errors or manipulation in earlier steps accumulate in it.
- The 12-month measurement period is a narrow window for refining provisional amounts, not an open-ended adjustment mechanism.

**Conclusion**

The acquisition method turns a transaction into a series of linked judgments: whether a business exists, who controls it, when control transfers, what was acquired at what value, and what residual remains. Each judgment affects reported assets, earnings, and equity. From a forensic standpoint, the same judgments are the points where bias, structuring, and misstatement are most likely to appear. Rigorous documentation of control analysis, acquisition date evidence, and fair value support is the primary defense against both unintentional error and deliberate manipulation.

**Related Topics**

- Contingent consideration accounting and valuation (earn-outs, Monte Carlo and scenario-based models)
- Purchase price allocation valuation techniques (MPEEM, relief-from-royalty, with-and-without)
- Business combinations achieved in stages and changes in ownership interest without loss of control
- Non-controlling interests and consolidation procedures
- Goodwill impairment testing (IAS 36 and ASC 350) and CGU or reporting unit determination
- Deferred taxes in business combinations
- Common control transactions and predecessor accounting
- SPAC transactions and reverse recapitalizations
- Forensic analysis of earnings management in acquisitions: restructuring reserves and big bath accounting
- [Unverified] IASB project on business combinations disclosures, goodwill, and impairment, and the FASB's evaluation of subsequent goodwill accounting. Confirm current project status.
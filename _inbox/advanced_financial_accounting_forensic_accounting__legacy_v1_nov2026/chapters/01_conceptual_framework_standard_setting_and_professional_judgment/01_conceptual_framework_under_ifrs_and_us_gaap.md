## Conceptual Framework under IFRS and US GAAP


### Overview and Purpose

A **conceptual framework** is a coherent system of objectives and fundamental concepts that guides standard setters when they develop accounting standards. It also guides preparers, auditors, and forensic accountants when they must judge a transaction that no specific standard addresses. It answers four questions:

1. **Why** are financial statements prepared, and for whom? (Objective and users)
2. **What** makes financial information useful? (Qualitative characteristics)
3. **What** do financial statements contain, and when does an item belong in them? (Elements, recognition, derecognition)
4. **How** are items quantified and displayed? (Measurement, presentation, disclosure)

Two frameworks matter in practice:

| Aspect | IFRS Accounting Standards | US GAAP |
| --- | --- | --- |
| Issuer | International Accounting Standards Board (IASB) | Financial Accounting Standards Board (FASB) |
| Document | *Conceptual Framework for Financial Reporting* (issued March 2018; replaces the 1989 Framework and its 2010 revision) | *Concepts Statements* (CON 1–8; CON 8 is the joint-project successor to CON 1 and CON 2) |
| Structure | One integrated document of 8 chapters | A series of separately issued statements, some superseded, some still incomplete |
| Effective date | Immediately for the IASB; for preparers developing accounting policies, annual periods beginning on or after 1 January 2020 | CON 8 Chapters 1 and 3 issued 2010 (Chapter 3 amended 2018); Chapter 8 (Notes) issued 2018; Chapter 4 (Elements) issued 2021 |

Standards are amended regularly. Verify clause-level references against the current IASB and FASB texts before relying on them in an engagement.

### Authority and Status

**IFRS.** The Conceptual Framework is not itself a Standard, and nothing in it overrides a Standard or any requirement in a Standard. Its authority is indirect:

- The IASB uses it when developing and revising Standards.
- Under IAS 8 *Accounting Policies, Changes in Accounting Estimates and Errors* (paragraphs 10–12), when no Standard specifically applies, management must use judgment to develop a policy that gives relevant and reliable information. In doing so, management **must consider**, in descending order, (a) requirements in IFRS dealing with similar and related issues, and (b) the definitions, recognition criteria, and measurement concepts in the Conceptual Framework. Management **may also consider** pronouncements of other standard-setters that use a similar conceptual framework, other accounting literature, and accepted industry practice, to the extent these do not conflict.
- Some Standards cross-reference it directly. For example, IFRS 3 *Business Combinations* refers to the Conceptual Framework's definitions of an asset and a liability for acquisition-date recognition (reference update effective for annual periods beginning on or after 1 January 2022).

**US GAAP.** The FASB Concepts Statements are **nonauthoritative**. They are not part of the authoritative hierarchy in FASB ASC 105 *Generally Accepted Accounting Principles*. Where no authoritative guidance exists for a transaction, a preparer analogizes to guidance on similar issues and may then consider nonauthoritative sources, including the Concepts Statements.

```mermaid
flowchart TD
    A["Transaction or event requires accounting"] --> B{"Does a specific Standard or ASC Topic apply?"}
    B -- "Yes" --> C["Apply the specific requirement"]
    B -- "No" --> D{"Which reporting regime?"}
    D -- "IFRS" --> E["IAS 8.10-12: judgment toward relevant and reliable information"]
    E --> F["1. IFRS dealing with similar and related issues"]
    F --> G["2. Conceptual Framework: definitions, recognition criteria, measurement concepts"]
    G --> H["3. Optional: other standard-setters, literature, industry practice if not conflicting"]
    D -- "US GAAP" --> I["ASC 105: authoritative hierarchy has no direct answer"]
    I --> J["1. Analogize to authoritative guidance on similar issues"]
    J --> K["2. Nonauthoritative sources: FASB Concepts Statements, practice, literature"]
    H --> L["Document judgment and rationale"]
    K --> L
```

### Architecture Comparison

The IASB framework is one 8-chapter document. The FASB framework is a set of Concepts Statements, and several planned chapters have not been finalized.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Conceptual Framework Architecture: IASB vs FASB (svg_diagram)</text>
<text x="190" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">IASB Conceptual Framework (2018)</text>
<text x="570" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">FASB Concepts Statements</text>
<rect x="20" y="62" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 1 Objective of reporting</text>
<rect x="400" y="62" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="570" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 8 Ch 1 Objective</text>
<line x1="360" y1="77" x2="400" y2="77" stroke="#1a3d7c" />
<rect x="20" y="98" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 2 Qualitative characteristics</text>
<rect x="400" y="98" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="570" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 8 Ch 3 Qualitative characteristics</text>
<line x1="360" y1="113" x2="400" y2="113" stroke="#1a3d7c" />
<rect x="20" y="134" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 3 Financial statements and reporting entity</text>
<rect x="400" y="134" width="340" height="30" rx="4" fill="#f5f5f5" stroke="#7a7a7a" stroke-dasharray="5,3" />
<text x="570" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 8 Ch 2 Reporting entity (not issued)</text>
<line x1="360" y1="149" x2="400" y2="149" stroke="#7a7a7a" stroke-dasharray="4,3" />
<rect x="20" y="170" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 4 Elements of financial statements</text>
<rect x="400" y="170" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="570" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 8 Ch 4 Elements (2021; formerly CON 6)</text>
<line x1="360" y1="185" x2="400" y2="185" stroke="#1a3d7c" />
<rect x="20" y="206" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 5 Recognition and derecognition</text>
<rect x="400" y="206" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="570" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 5 Recognition (no derecognition chapter)</text>
<line x1="360" y1="221" x2="400" y2="221" stroke="#1a3d7c" />
<rect x="20" y="242" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 6 Measurement</text>
<rect x="400" y="242" width="340" height="30" rx="4" fill="#f5f5f5" stroke="#7a7a7a" stroke-dasharray="5,3" />
<text x="570" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 5 and CON 7 (Ch 6 not issued)</text>
<line x1="360" y1="257" x2="400" y2="257" stroke="#7a7a7a" stroke-dasharray="4,3" />
<rect x="20" y="278" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 7 Presentation and disclosure</text>
<rect x="400" y="278" width="340" height="30" rx="4" fill="#f5f5f5" stroke="#7a7a7a" stroke-dasharray="5,3" />
<text x="570" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 8 Ch 8 Notes issued; Ch 7 Presentation not</text>
<line x1="360" y1="293" x2="400" y2="293" stroke="#7a7a7a" stroke-dasharray="4,3" />
<rect x="20" y="314" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="190" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ch 8 Concepts of capital and capital maintenance</text>
<rect x="400" y="314" width="340" height="30" rx="4" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="570" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">CON 5 Capital maintenance (financial capital)</text>
<line x1="360" y1="329" x2="400" y2="329" stroke="#1a3d7c" />
<text x="380" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Dashed grey = chapter not finalized as of the knowledge cutoff (June 2026); verify current FASB status</text>
</svg>

### Objective of General Purpose Financial Reporting

Both frameworks state the same core objective: provide financial information about the reporting entity that is **useful to existing and potential investors, lenders, and other creditors** in making decisions about providing resources to the entity. These decisions involve buying, selling, or holding equity and debt instruments and providing or settling loans and other credit.

**Primary users.** Investors, lenders, and other creditors cannot demand information directly from the entity and therefore rely on general purpose financial reports. Management, regulators, and the public are not primary users, although they may find the reports useful.

**Information that serves the objective (IASB Chapter 1):**

- **Economic resources and claims.** The entity's assets, liabilities, and equity, which show financial strengths and weaknesses and liquidity and solvency.
- **Changes in economic resources and claims.** Financial performance, measured on the accrual basis and supplemented by past cash flows, plus other events such as issuing shares or debt.
- **Stewardship.** The 2018 IASB Framework restored an explicit discussion of how efficiently and effectively management has discharged its responsibilities for the entity's economic resources. The FASB framework treats stewardship as part of decision usefulness, not as a separate objective.

**Accrual accounting.** Both frameworks hold that accrual accounting gives a better basis for assessing performance than cash flows alone. It records the effects of transactions in the periods they occur, even when the cash is received or paid in a different period.

### Qualitative Characteristics of Useful Financial Information

**Fundamental characteristics** (information must have both to be useful):

| Characteristic | Meaning | Components |
| --- | --- | --- |
| **Relevance** | Capable of making a difference to users' decisions | Predictive value, confirmatory value; materiality (IASB treats it as an entity-specific aspect of relevance) |
| **Faithful representation** | Represents the substance of the phenomenon, not merely its legal form | Complete, neutral, free from error |

**Enhancing characteristics:** comparability, verifiability, timeliness, understandability.

**Pervasive constraint:** cost. The benefits of reporting information should justify the costs of providing and using it.

```mermaid
flowchart TD
    A["1. Identify the economic phenomenon to be reported"] --> B["2. Identify the information about it that is relevant"]
    B --> C["3. Identify the most faithful representation of that information"]
    C --> D["4. Apply enhancing characteristics: comparability, verifiability, timeliness, understandability"]
    D --> E{"5. Do benefits justify cost?"}
    E -- "Yes" --> F["Report the information"]
    E -- "No" --> G["Revisit steps 2-4 for a less costly alternative"]
    G --> B
```

#### Faithful representation in detail

- **Completeness** means including all information a user needs to understand the phenomenon, including necessary descriptions and explanations.
- **Neutrality** means being without bias in the selection or presentation of information. The 2018 IASB Framework states that neutrality is **supported by the exercise of prudence**, defined as caution when making judgments under uncertainty. Prudence does not imply asymmetry, that is, a need for more persuasive evidence to recognize assets and income than liabilities and expenses.
- **Free from error** does not mean perfectly accurate. It means no errors or omissions in describing the phenomenon, and that the process used to produce the reported information was selected and applied without error. Estimates can be faithful representations if described clearly as estimates and the estimation process is sound.
- **Substance over form.** The 2018 IASB Framework states explicitly that faithful representation means representing the substance of an economic phenomenon, not merely its legal form. The FASB framework reaches a similar position through its discussion of faithful representation, but does not name "substance over form" as a separate concept.

#### Prudence and conservatism

- **IASB 2018:** Prudence was reinstated as a supporting concept after being dropped in 2010. It requires caution under uncertainty and is symmetrical.
- **FASB CON 8:** Conservatism, a "prudent reaction to uncertainty" in the earlier CON 2, is not carried into CON 8 as a qualitative characteristic. US GAAP nonetheless contains asymmetric conservative rules, such as accruing probable loss contingencies while not recognizing gain contingencies, and lower-of-cost-or-market inventory tests.

#### Materiality

- **IASB:** Information is material if omitting, misstating, or obscuring it could reasonably be expected to influence primary users' decisions. It is an entity-specific aspect of relevance, with thresholds set by the entity, not by the standard-setter.
- **FASB:** The 2018 amendment to CON 8 Chapter 3 removed the entity-specific materiality discussion from the qualitative characteristics. This reflects that materiality is treated as a legal concept in the US, drawing on securities-law case law (*TSC Industries v. Northway*; *Basic v. Levinson*) and SEC Staff Accounting Bulletin No. 99, which requires qualitative as well as quantitative assessment.

### Reporting Entity and Underlying Assumption

**IASB Chapter 3** covers two matters:

- **Going concern** is the underlying assumption. Statements are normally prepared assuming the entity will continue in operation for the foreseeable future. If management intends to liquidate or cease trading, a different basis applies, which must be disclosed.
- **Reporting entity** means an entity required, or choosing, to prepare financial statements. It need not be a legal entity. **Consolidated** statements present the parent and its subsidiaries as a single economic entity, based on control. **Unconsolidated** statements provide information about the parent alone.

**FASB.** The reporting entity chapter (CON 8 Chapter 2) has not been finalized [Unverified for periods after the knowledge cutoff]. In practice, consolidation is governed by ASC 810, which uses the voting-interest model and the variable interest entity (VIE) model.

### Elements of Financial Statements

The elements are the building blocks that financial statements report. They connect through the accounting equation:

$$A = L + E$$

| Element | IASB 2018 definition | FASB (CON 6; restated in CON 8 Chapter 4) |
| --- | --- | --- |
| **Asset** | A present economic resource controlled by the entity as a result of past events. An economic resource is a right that has the potential to produce economic benefits. | CON 6: probable future economic benefits obtained or controlled by a particular entity as a result of past transactions or events. |
| **Liability** | A present obligation of the entity to transfer an economic resource as a result of past events. | CON 6: probable future sacrifices of economic benefits arising from present obligations to transfer assets or provide services as a result of past transactions or events. |
| **Equity** | The residual interest in the assets of the entity after deducting all its liabilities. | Residual interest in the assets after deducting liabilities (equity or net assets). |
| **Income** | Increases in assets or decreases in liabilities that result in increases in equity, other than contributions from holders of equity claims. | Revenues, gains, and comprehensive income, defined separately in CON 6. |
| **Expenses** | Decreases in assets or increases in liabilities that result in decreases in equity, other than distributions to holders of equity claims. | Expenses, losses, and comprehensive income, defined separately in CON 6. |

FASB CON 8 Chapter 4 (December 2021) restates the elements and frames assets and liabilities in terms of present rights and present obligations, moving away from the "probable" language [Unverified: confirm exact wording and the extent to which it supersedes CON 6 against the current FASB text].

**Key definitional concepts (IASB):**

- **Control** is the present ability to direct the use of the economic resource and obtain the economic benefits that may flow from it.
- **Potential to produce economic benefits** does not require certainty or even high probability. The 2018 Framework removed the "expected inflow" and "probable" thresholds from the definitions. Probability is addressed only at the recognition stage.
- **Present obligation** requires that the entity has no practical ability to avoid the transfer. This includes legal, constructive, and similar obligations.
- **Unit of account** is the right or group of rights, obligation or group of obligations, or group of rights and obligations to which recognition and measurement criteria are applied.
- **Executory contracts** are contracts under which both parties have so far performed none, or equally partially performed, of their obligations. They establish a combined right and obligation to exchange economic resources, which are treated as a single asset or liability.

**Distinguishing liabilities from equity.** Under the IASB definition, a liability is a present obligation to transfer an economic resource. This drives the classification of instruments, such as puttable shares and mandatorily redeemable preferred stock, in the debt-versus-equity boundary.

### Recognition and Derecognition

**IASB recognition criterion.** An item meeting the definition of an asset, liability, equity, income, or expense is recognized if recognition provides users with:

- **Relevant information** about the asset or liability and about income, expenses, or changes in equity, and
- **A faithful representation** of the asset or liability and of the resulting income, expenses, or changes in equity.

Recognition may be inappropriate when the existence of the item is uncertain, when there is only a low probability of an inflow or outflow, or when measurement uncertainty is so high that the resulting information has little relevance. The cost constraint also applies.

**IASB derecognition.** Derecognition normally occurs when the entity loses control of all or part of a recognized asset, or no longer has a present obligation for a recognized liability. The accounting should faithfully represent both (a) any assets and liabilities **retained** after the transaction, and (b) the **change** in the entity's assets and liabilities as a result of it. The 2018 Framework added a derecognition chapter that the earlier Framework lacked.

**FASB CON 5 recognition criteria.** CON 5 requires that an item meet four fundamental criteria:

1. **Definitions:** it meets the definition of an element.
2. **Measurability:** it has a relevant attribute measurable with sufficient reliability.
3. **Relevance:** the information would make a difference in user decisions.
4. **Reliability:** the information is representationally faithful, verifiable, and neutral.

CON 5 predates CON 8's replacement of "reliability" with "faithful representation" and has not been fully updated for it. The FASB has no framework chapter on derecognition; derecognition rules are standard-specific (for example, ASC 860 for transfers of financial assets).

### Measurement

**IASB Chapter 6** identifies two categories of measurement basis:

| Category | Bases | Description |
| --- | --- | --- |
| **Historical cost** | Historical cost; amortized cost | Price at transaction date, updated for consumption, impairment, and interest accrual |
| **Current value** | Fair value | Exit price in an orderly transaction between market participants (IFRS 13) |
|  | Value in use (assets) and fulfilment value (liabilities) | Entity-specific present value of cash flows the entity expects to derive from use or to fulfil |
|  | Current cost | Cost of an equivalent asset at the measurement date |

**Selection factors:** relevance (characteristics of the item and how it contributes to future cash flows), faithful representation, the enhancing characteristics, and the cost constraint. The Framework does not mandate one basis, and it notes that more than one basis may be used for different items.

**FASB.** CON 5 identifies five measurement attributes: historical cost, current (replacement) cost, current market value, net realizable (settlement) value, and present value of future cash flows. CON 7 provides guidance on using cash flow information and present value in measurements. A finalized CON 8 chapter on measurement has not been issued [Unverified for periods after the knowledge cutoff]. Fair value measurement is governed by ASC 820, which is substantially converged with IFRS 13.

**Measurement uncertainty.** Both frameworks accept that estimates can be faithful representations when the process and its limitations are described. The IASB framework states that a high level of measurement uncertainty does not necessarily prevent an estimate from providing useful information. In some cases it may prevent recognition.

### Presentation and Disclosure

**IASB Chapter 7:**

- **Statement of profit or loss** is the primary source of information about the entity's financial performance for the period. The Framework states that all income and expenses are included there in principle.
- **Other comprehensive income (OCI)** is permitted only when it results in more relevant information or a more faithful representation. The Framework creates a rebuttable presumption that items in OCI are **recycled** to profit or loss in a later period when this results in more relevant information. If there is no clear basis for identifying the period of recycling, the item need not be recycled.
- **Disclosure objectives and principles** are designed to communicate effectively. These include focusing on objectives, avoiding unnecessary duplication, and using consistent aggregation, classification, and presentation.

**FASB.** CON 8 Chapter 8 *Notes to Financial Statements* (issued August 2018) sets out the disclosure framework. Its content decisions are made through the lens of the objective of financial reporting. A chapter on presentation has not been finalized [Unverified for periods after the knowledge cutoff]. In practice, US presentation is governed by ASC 220 (comprehensive income) and ASC 205/210 (presentation and balance sheet).

### Concepts of Capital and Capital Maintenance

Profit is the increase in net assets after maintaining the capital invested. The framework recognizes two concepts.

- **Financial capital maintenance:** capital is the net assets or equity of the entity. Profit is earned only if the closing financial amount of net assets exceeds the opening amount, after excluding owner contributions and distributions. It may be measured in nominal monetary units or in units of constant purchasing power.
- **Physical capital maintenance:** capital is the physical operating capability of the entity. Profit is earned only if the physical productive capacity at the end of the period exceeds that at the beginning.

Under nominal financial capital maintenance:

$$\text{Profit} = (E_{\text{close}} - E_{\text{open}}) - C + D$$

where $E$ is equity, $C$ is contributions from owners, and $D$ is distributions to owners.

**Example**

An entity opens the year with equity of $500,000. During the year, owners contribute $50,000 and the entity pays distributions of $20,000. Closing equity is $620,000. General price inflation for the year is 5%.

**Output**

Nominal financial capital maintenance:

$$\text{Profit} = (620{,}000 - 500{,}000) - 50{,}000 + 20{,}000 = 90{,}000$$

Constant purchasing power financial capital maintenance requires opening equity to be restated by the inflation factor ($500{,}000 \times 1.05 = 525{,}000$):

$$\text{Profit} = (620{,}000 - 525{,}000) - 50{,}000 + 20{,}000 = 65{,}000$$

The $25,000 difference is the portion of nominal profit needed only to maintain purchasing power. This matters in hyperinflationary economies, where IAS 29 requires restatement.

**US GAAP.** CON 5 adopts financial capital maintenance in nominal units. Comprehensive income is the change in equity from non-owner sources, and US GAAP does not permit general price-level restatement in the primary statements.

### How Framework Differences Surface in Standards

The differences between the frameworks show up in specific standard-level outcomes. The framework-level rationale in the right-hand column is interpretive [Inference].

| Issue | IFRS | US GAAP | Framework-level link |
| --- | --- | --- | --- |
| PP&E subsequent measurement | IAS 16 permits the revaluation model | ASC 360 requires historical cost less depreciation and impairment | IASB accepts current value bases where relevant; US practice weights verifiability and reliability |
| Inventory cost formulas | IAS 2 prohibits LIFO | LIFO permitted | IASB emphasizes faithful representation of flows; US tax conformity also influences practice |
| Impairment reversals | Permitted for assets other than goodwill (IAS 36) | Prohibited for assets held and used (ASC 360) | Current value relevance versus verifiability and conservative bias |
| Development costs | Capitalized when IAS 38 criteria are met | Generally expensed (ASC 730), with specific exceptions such as certain software costs | Asset definition applied with different recognition thresholds |
| Provision/contingency threshold | "Probable" means more likely than not (IAS 37) | "Probable" means likely to occur (ASC 450) | Different recognition thresholds applied to the same liability definition |
| Lessee accounting | Single model: right-of-use asset and lease liability for nearly all leases (IFRS 16) | Dual model: finance and operating classification (ASC 842) | Both recognize right-of-use assets under the asset definition; they differ on expense pattern |

**Example: provision measurement**

An entity faces litigation. Counsel advises that payment is likely and the range of outcomes is $4 million to $10 million, with no amount in the range more likely than any other.

**Output**

- **IFRS (IAS 37):** Payment is more likely than not, so a provision is recognized. For a continuous range of equally likely outcomes, the midpoint is used: $7 million.
- **US GAAP (ASC 450):** If payment is probable and no amount in the range is a better estimate, the **minimum** of the range is accrued: $4 million. The additional reasonably possible exposure of up to $6 million is disclosed.

The same facts yield a $3 million difference in liability and expense. A forensic accountant must therefore identify which framework governs before assessing whether a reserve is understated.

### Professional Judgment Under the Framework

When a transaction is novel or contractually complex, a systematic approach reduces the risk of rationalized, biased conclusions.

1. **Identify the unit of account.** Determine which rights, obligations, or combinations the accounting should address (for example, a bundled contract versus its separable components).
2. **Test against the element definitions.** Is there a present economic resource or present obligation? Does the entity control the resource? Has the past event occurred?
3. **Test recognition and derecognition.** Would recognition provide relevant information and a faithful representation? Is measurement uncertainty so high that the information would not be useful?
4. **Select a measurement basis.** Consider how the item contributes to future cash flows and what the user needs to know.
5. **Evaluate substance over form.** Does the legal form match the economic reality?
6. **Test neutrality and completeness.** Are estimates unbiased? Is any relevant information omitted?
7. **Apply the cost constraint last,** not as a first resort to avoid hard accounting.
8. **Document** the alternatives considered, the evidence, and the rationale. Documentation is critical evidence in later disputes.

### Forensic Accounting Applications

A conceptual framework gives the forensic accountant a **principled yardstick** for answering whether a reporting treatment was faithful to economic reality, beyond whether it complied with a rule's wording. Many accounting frauds exploit the gap between literal compliance and faithful representation.

#### Mapping characteristics to manipulation and diagnostics

| Characteristic breached | Typical manipulation | Diagnostic procedures |
| --- | --- | --- |
| **Neutrality** | Cookie-jar reserves; aggressive estimates for useful lives, bad debts, warranty | Reserve roll-forwards; trend analysis of estimate changes; comparison to peers |
| **Completeness** | Unrecorded liabilities; off-balance-sheet obligations; omitted related-party disclosures | Search for unrecorded liabilities; subsequent disbursements testing; confirmations; review of side agreements |
| **Substance over form** | Special-purpose entities, round-tripping, bill-and-hold, sales with hidden repurchase terms | Contract review; assess control and risks and rewards; analyze cash flows to the counterparty |
| **Free from error** | Intentional misstatement disguised as error | Journal entry testing; analytics on unusual postings, round amounts, period-end entries |
| **Comparability** | Unjustified policy changes; shifting classification between line items | Policy change disclosures; restated comparatives; recast statements on a consistent basis |
| **Verifiability** | Unsupported Level 3 fair values; management models without independent inputs | Independent valuation; back-testing; challenge of unobservable inputs |
| **Timeliness** | Delayed recognition of impairments or losses | Compare impairment timing to market and operating deterioration indicators |
| **Cost constraint (misused)** | Management invoking "immateriality" or "cost" to avoid disclosure | Aggregate misstatements; apply qualitative materiality factors (for example SAB 99) |

#### Worked example 1: improper capitalization (asset definition)

A telecom-style company incurs $100 million of line access costs. Management capitalizes them as network assets, depreciates them over 5 years, and records 6 months of depreciation in the first year. Reported pre-tax profit is $140 million.

**Framework test:** Do these costs create a **present economic resource controlled by the entity**? Access costs consumed in generating current-period revenue produce no right with potential to generate future economic benefits beyond the period. They fail the asset definition and must be expensed.

**Overstatement formula:**

$$\text{Overstatement} = C - D, \quad D = \frac{C}{n} \times \frac{m}{12}$$

where $C$ is the amount improperly capitalized, $n$ is the useful life in years, and $m$ is months of depreciation recorded.

**Output**

$$D = \frac{100}{5} \times \frac{6}{12} = 10 \text{ million}$$



$$\text{Overstatement} = 100 - 10 = 90 \text{ million}$$

Corrected pre-tax profit is $140 million − $90 million = $50 million. Reported profit was overstated by 180% of corrected profit. EBITDA is overstated by the full $100 million, because depreciation is excluded from EBITDA. This pattern mirrors the WorldCom line-cost capitalization fraud, although the numbers above are hypothetical.

#### Worked example 2: sale or financing? (derecognition and substance)

A bank holds total assets of $10,000 million and equity of $500 million. At quarter-end it "sells" $1,000 million of securities to a counterparty, with an agreement to repurchase them at a fixed price a few days after the reporting date. The assets are removed from the balance sheet, and the cash proceeds are used to repay short-term debt.

**Framework test:** Derecognition must faithfully represent both what is retained and the change in assets and liabilities. A fixed-price repurchase means the entity keeps control of the economic benefits and risks of the asset, so the substance is a **secured financing**, not a sale.

**Output**

$$\text{Leverage} = \frac{\text{Total Assets}}{\text{Equity}}$$

- Reported leverage after the "sale": $\frac{9{,}000}{500} = 18.0\times$
- Leverage when the transaction is correctly treated as financing: $\frac{10{,}000}{500} = 20.0\times$

The manipulation understates leverage by 2.0 turns at the reporting date. The pattern resembles the Repo 105 transactions examined in the Lehman Brothers bankruptcy examiner's report, which removed tens of billions of dollars from the balance sheet at quarter-ends. The legal-form analysis under the then-applicable sale accounting rules supported the treatment, while the economic substance did not.

**Red flags to look for:**

- Recurring balance sheet reductions concentrated at period-ends, reversing shortly after
- Repurchase agreements or total-return features embedded in "sales"
- Unusual spikes in short-term liabilities settled just before the reporting date
- Gaps between average and period-end balances

#### Worked example 3: Enron-style SPE consolidation

Enron used special-purpose entities (SPEs) to keep debt and underperforming assets off its balance sheet. The accounting rules at the time allowed an SPE to remain unconsolidated if an independent party contributed at least 3% of its capital as at-risk equity. In several structures, this equity was effectively funded or guaranteed by Enron itself.

**Framework test:** Control and exposure to risks and rewards are the substance. Where the sponsor effectively bears the risks and enjoys the returns, the SPE's assets and liabilities belong in the sponsor's consolidated statements. Faithful representation requires that outcome regardless of the formal 3% test. FASB later addressed this through the VIE consolidation model, now in ASC 810.

### Common Pitfalls

- **Treating the Framework as a standard.** Neither framework overrides a specific standard, and the FASB Concepts Statements are nonauthoritative. A framework argument cannot justify departing from a specific requirement.
- **Confusing the IASB and FASB definitions.** The "probable" threshold in the CON 6 definitions is absent from the IASB 2018 definitions. Probability appears only at recognition under the IASB framework.
- **Assuming IFRS and US GAAP "prudence" are identical.** The IASB reinstated prudence in 2018, while the FASB carries no equivalent concept in CON 8, although US GAAP contains conservative rules.
- **Using materiality as a pure percentage rule.** Both the IASB definition and SAB 99 require qualitative consideration, such as whether a misstatement masks a trend, converts a loss to a profit, or affects covenant compliance.
- **Treating legal form as conclusive.** Faithful representation looks to substance, which is where most forensic findings arise.
- **Ignoring the version of the standard in force.** The 2018 Framework applies to Standards developed or amended after its effective date, but existing Standards were developed under earlier frameworks and may not fully reflect the 2018 concepts.

**Key Points**

- Both frameworks share the same core objective: decision-useful information for investors, lenders, and other creditors.
- The IASB Conceptual Framework (2018) is a single, integrated 8-chapter document. The FASB framework is a series of Concepts Statements (CON 8 Chapters 1, 3, 4, and 8; CON 5; CON 7), with some planned chapters not finalized.
- Neither framework overrides a specific standard. The IASB framework has a formal gap-filling role under IAS 8.10–12, and FASB Concepts Statements are nonauthoritative sources under ASC 105.
- Relevance and faithful representation are the fundamental qualitative characteristics. Comparability, verifiability, timeliness, and understandability enhance them, and cost constrains them.
- The 2018 IASB definitions of assets and liabilities are based on present economic resources and present obligations, with no "probable" threshold in the definition. The CON 6 definitions include it.
- IFRS and US GAAP standard-level differences (revaluation, LIFO, impairment reversals, provision thresholds) can be traced to different weightings of relevance, verifiability, and prudence.
- Forensic accountants use the framework as a yardstick for substance, neutrality, and completeness, especially where a transaction's legal form diverges from its economic reality.

**Conclusion**

The conceptual frameworks are the foundation on which the rest of financial reporting rests. They do not dictate answers to specific accounting questions, but they define what a defensible answer must look like: it must satisfy the element definitions, give relevant information, and faithfully represent economic substance with neutrality and completeness. For the forensic accountant, they supply the vocabulary for explaining why a technically compliant treatment still misleads. When standards conflict or are silent, the framework gives a documented, principled path to a conclusion.

**Related Topics**

- IAS 8 hierarchy and accounting policy selection (IFRS) versus ASC 105 hierarchy (US GAAP)
- Materiality: SAB 99, IFRS Practice Statement 2, and qualitative materiality assessments
- Fair value measurement: IFRS 13 and ASC 820 and the Level 1–3 hierarchy
- Consolidation and control: IFRS 10, IFRS 12, ASC 810, and the VIE model
- Derecognition of financial assets: IFRS 9 and ASC 860
- Revenue recognition under IFRS 15 and ASC 606 and the control-based asset-liability approach
- Standard-setting due process, convergence history, and the IASB–FASB Norwalk Agreement
- IFRS 18 *Presentation and Disclosure in Financial Statements* and its interaction with the presentation chapter of the Framework
- ISSB standards (IFRS S1) and their use of Conceptual Framework concepts in sustainability reporting
- Financial statement fraud case studies: Enron, WorldCom, Lehman Brothers, and their conceptual-framework analysis
- Earnings management detection and forensic analytic procedures
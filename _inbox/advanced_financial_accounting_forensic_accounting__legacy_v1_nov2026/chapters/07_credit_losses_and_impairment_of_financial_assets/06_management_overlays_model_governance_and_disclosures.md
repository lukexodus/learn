## Management Overlays, Model Governance, and Disclosures


### Overview and Purpose

Expected credit loss (ECL) estimates under IFRS 9 and CECL under ASC 326 come from models fed by historical data and macroeconomic forecasts. Models are simplifications. They lag structural breaks, miss emerging risks, rely on imperfect data and can fail outside their calibration range. Entities therefore supplement model output with **management overlays**, also called **post-model adjustments (PMAs)**, **post-model overlays (PMOs)**, **management adjustments** or, in US practice, **qualitative factors (Q-factors)**. Because overlays are judgemental, entities surround them and the underlying models with **model governance**. Because the resulting estimates carry significant uncertainty, the standards require extensive **disclosure**.

Refresher: **Expected credit loss** is the probability-weighted, time-value-adjusted shortfall between contractual cash flows due and cash flows expected to be received. **Significant increase in credit risk (SICR)** is the IFRS 9 trigger that moves an exposure from 12-month ECL (Stage 1) to lifetime ECL (Stage 2). **CECL** is the US GAAP model that requires lifetime expected credit losses from initial recognition.

**Key Points**

- A **management overlay** is an adjustment to modelled ECL (or staging) that captures risks not reflected in model output. It must be **supportable, quantified, approved, documented and time-bound**.
- Overlays are legitimate and often necessary, but they are also the most flexible lever for **earnings management** in the allowance. Governance over them should be at least as strong as governance over the models.
- **Model governance** covers the full lifecycle: inventory and tiering, development standards, data controls, independent validation, ongoing monitoring, change control and escalation.
- Governance is delivered through **three lines of defence**, a clear committee structure and key controls that form part of internal control over financial reporting (ICFR).
- **Disclosures** must let users understand how credit risk is managed, which inputs, assumptions and techniques drive ECL, how allowances moved during the period, and how sensitive the estimate is to key judgements.
- Disclosure quality is judged by **specificity** (amounts, scenarios, weights, overlay size and rationale) rather than boilerplate.
- Supervisory expectations on model risk management have recently been revised in the United States, so practitioners should confirm which guidance currently applies to their institution (see the regulatory section below).

### Management Overlays

#### Terminology and Scope

| Term | Typical usage |
| --- | --- |
| Post-model adjustment (PMA) / post-model overlay (PMO) | Common in IFRS 9 reporting by banks, an adjustment to ECL after model run |
| Management overlay | General term used across IFRS and US GAAP preparers |
| Qualitative factor (Q-factor) | US GAAP and community bank practice, an adjustment to model or historical loss rates |
| Staging overlay | Adjustment that moves exposures between stages without model evidence at the individual level (IFRS 9) |
| Top-side adjustment | Informal term for any manual adjustment applied outside model execution; may be an overlay or an error correction |

An overlay is distinct from a **model recalibration** (changing parameters so the model itself captures the effect), a **model fix** (correcting a defect) and an **individual assessment** (specific evaluation of a credit-impaired exposure). Overlays are intended to be **bridging adjustments** until the model or process absorbs the underlying risk.

#### Why Overlays Arise

| Driver | Description | Example |
| --- | --- | --- |
| Model limitation | Model structure or data cannot represent the risk | PD models built on pre-crisis data lack sensitivity to a new shock |
| Emerging or unmodelled risk | Risk exists but has not yet appeared in historical data | Sector stress from a regulatory change, cost-of-living pressure, climate-related physical risk |
| Data deficiency | Data are missing, stale or unreliable | Delayed borrower financial statements; collateral valuations not yet refreshed |
| Macroeconomic uncertainty | Scenarios do not capture the range of plausible outcomes | Unusual combination of inflation, rates and employment signals |
| Structural break | Relationships between macro variables and credit performance have changed | Government support decoupling unemployment from defaults |
| Concentration | Large single-name or sector exposures not reflected in portfolio models | Single borrower with a looming refinancing wall |
| Model timing lag | Model refresh cycle lags the reporting date | Model calibrated quarterly; event occurs after calibration |
| Staging lag | Individual-level evidence of SICR has not yet arrived | Mass layoffs announced at a major employer with borrowers' arrears not yet visible |
| Government or contractual support | Relief measures change observed behaviour | Payment moratoria masking underlying distress |

#### Standards Basis

**IFRS 9.** The entity must use **reasonable and supportable information** available without undue cost or effort, covering past events, current conditions and forecasts. IFRS 9 expects collective assessment where individual evidence lags, and recognises that portfolio-level information may justify moving exposures to lifetime ECL. Overlays are therefore an accepted way to meet the measurement objective when models fall short, provided the result is **unbiased** and **not** simply a prudence buffer.

**ASC 326-20.** The entity must estimate expected credit losses using relevant information about past events, current conditions and reasonable and supportable forecasts, and must adjust historical loss information for differences in current asset-specific risk characteristics and conditions. Qualitative adjustments are the vehicle for this when quantitative models do not capture the differences. Supervisory guidance on allowances lists categories of qualitative factors (lending policy changes, portfolio mix, credit quality trends, collateral values, concentrations, economic conditions and others).

**Key principle.** An overlay must move the estimate toward an **unbiased best estimate**. A deliberate cushion above the best estimate (a "general reserve" or "prudence margin") is not permitted under either framework. Overlays added solely to smooth earnings, or released solely to reach earnings targets, contravene the measurement objective.

#### Overlay Lifecycle

```mermaid
flowchart TD
    A["Identify risk not captured by models, data or scenarios"] --> B["Document rationale and evidence"]
    B --> C["Quantify using agreed method and test for double counting"]
    C --> D["Independent challenge by risk and finance"]
    D --> E["Approval by ECL committee, with audit committee visibility if material"]
    E --> F["Book to ledger and allocate by stage, portfolio and legal entity"]
    F --> G["Register entry: owner, amount, expiry, release triggers"]
    G --> H["Periodic reassessment each reporting date"]
    H --> I{"Risk absorbed by model, crystallised, or reduced?"}
    I -- "Yes" --> J["Release or reduce overlay with documented evidence"]
    I -- "No" --> K["Retain with updated quantification"]
    J --> L["Disclosure of nature, amount and movement"]
    K --> L
```

#### Quantification Approaches

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Sensitivity-based | Apply a stressed parameter (PD, LGD, CCF) to the affected population and compute the difference | Transparent, simple | Parameter choice drives the answer |
| Scenario-based (top-down) | Run the affected segment through an additional or reweighted scenario | Consistent with scenario framework | Needs coherent scenario design |
| Roll-rate / transition-based | Shift migration rates or staging proportions for the affected segment | Intuitive for staging overlays | Assumes stable relationship after the shift |
| Proxy or peer-based | Use loss experience from analogous portfolios or episodes | Useful for new risks with no history | Comparability risk |
| Bottom-up (account-level) | Individually review the largest exposures within the affected population | Most precise for concentrated risks | Resource-intensive |
| Benchmarking | Compare coverage with peers or supervisory expectations | Independent reference | Peer practice may itself be biased |
| Expert judgement panel | Structured elicitation with documented ranges | Usable when data are absent | Highest bias risk; needs strong documentation |

**Core formulas.**

Overlay for a sector with a parameter uplift:

$$Overlay = EAD_{sector} \times \left(PD_{adj}\times LGD_{adj} - PD_{model}\times LGD_{model}\right)$$

Staging overlay from a transfer of a share $\theta$ of Stage 1 exposure to Stage 2:

$$Overlay_{staging} = \theta \times EAD_{S1} \times \left(c_{S2} - c_{S1}\right)$$

where $c_{S1}$ and $c_{S2}$ are the average ECL coverage ratios (ECL divided by exposure) for Stage 1 and Stage 2.

Overlay as a share of the total allowance:

$$OverlayShare = \frac{PostModelAdjustments}{TotalAllowance}$$

Q-factor scorecard (US practice), with factor scores $s_i$, weights $w_i$ and a mapping constant $k$ (basis points per weighted score point):

$$Adj_{bps} = k \times \sum_i w_i\, s_i$$

#### Classification of Overlays

| Dimension | Categories |
| --- | --- |
| Duration | Temporary (bridging, with expiry) versus recurring (signals model deficiency) |
| Mechanism | Measurement overlay (changes ECL amount) versus staging overlay (changes stage allocation) |
| Basis | Evidence-based quantified versus judgement-based with ranges |
| Scope | Portfolio-wide, sector, geography, product or single-name |
| Direction | Increase (more common) versus reduction (requires particularly strong evidence) |

[Inference] Overlays that persist across several reporting periods without a plan to embed the risk in models are commonly treated by supervisors and auditors as an indicator of model weakness and prompt a request for remediation.

#### Double Counting Controls

An overlay must not duplicate an effect already captured by:

- Scenario variables (for example, a spike in unemployment already embedded in the downside scenario)
- Scenario weights (for example, a heavy downside weight already compensating for macro uncertainty)
- Staging rules (for example, a watchlist trigger that already moves exposures to Stage 2)
- Individual assessments for credit-impaired borrowers
- Other overlays covering overlapping populations

Good practice is an **overlap matrix** mapping each overlay to affected portfolios, risk drivers and stages, with a documented statement of residual risk not covered by the model.

#### Overlay Register

| Field | Content |
| --- | --- |
| Identifier and title | Unique reference and short description |
| Owner | Named individual accountable for monitoring |
| Risk description | The risk, population affected and why models do not capture it |
| Evidence | Data, analysis and external information supporting the adjustment |
| Method | Quantification approach and key assumptions |
| Amount | By stage, portfolio, legal entity and currency |
| Sensitivity | Range of reasonable outcomes |
| Approval | Forum, date, and approver |
| Review date and expiry | Dates by which the overlay is reassessed or must be absorbed |
| Release criteria | Observable conditions required for release |
| Remediation plan | Model changes or data actions that will embed the risk |
| Movement history | Opening balance, additions, releases, utilisation |

### Worked Examples: Overlays

#### Example 1: Sector Parameter Overlay

**Example**

A bank has $300,000,000 of exposure to a hospitality sector facing a documented demand shock that the PD model, calibrated on a benign period, does not reflect. Modelled values are PD 3.0% and LGD 40%. Supportable expert and benchmark evidence indicates PD of 4.5% and LGD of 45% (reflecting weaker property values).

$$ModelECL = 300{,}000{,}000 \times 0.03 \times 0.40 = 3{,}600{,}000$$



$$AdjustedECL = 300{,}000{,}000 \times 0.045 \times 0.45 = 6{,}075{,}000$$



$$Overlay = 6{,}075{,}000 - 3{,}600{,}000 = 2{,}475{,}000$$

**Output**

The overlay is $2,475,000. The register entry should record the evidence behind the PD and LGD uplift, the sensitivity range (for example PD 4.0% to 5.0%), the review date and the release trigger, such as recalibration of the model on post-shock data.

#### Example 2: Staging Overlay (IFRS 9)

**Example**

A bank holds $800,000,000 of Stage 1 unsecured consumer loans. A major regional employer announces mass layoffs, and the bank estimates that 12.5% of the exposure is to affected borrowers who will have experienced SICR even though arrears data has not yet moved. Average coverage is 0.40% for Stage 1 and 3.50% for Stage 2.

$$TransferredExposure = 800{,}000{,}000 \times 0.125 = 100{,}000{,}000$$



$$Overlay_{staging} = 100{,}000{,}000 \times (3.50\% - 0.40\%) = 3{,}100{,}000$$

**Output**

The staging overlay is $3,100,000, and $100,000,000 is presented in Stage 2. As individual evidence emerges, accounts are staged individually and the overlay is reduced to avoid double counting.

#### Example 3: Q-factor Scorecard (US GAAP)

**Example**

A $400,000,000 pool has a modelled reserve rate of 1.20%. Qualitative factors are scored from -2 (favourable) to +2 (adverse) and weighted, with a mapping of 10 basis points per weighted score point.

| Factor | Score | Weight | Weighted score |
| --- | --- | --- | --- |
| Underwriting standards | +1 | 25% | 0.25 |
| Past-due trend | +2 | 25% | 0.50 |
| Concentration | +1 | 20% | 0.20 |
| Economic conditions not in forecast | 0 | 20% | 0.00 |
| Collateral values | -1 | 10% | -0.10 |
| **Total** |  | 100% | **0.85** |

$$Adj_{bps} = 10 \times 0.85 = 8.5\ bps$$



$$QFactorAmount = 400{,}000{,}000 \times 0.00085 = 340{,}000$$



$$TotalReserve = 400{,}000{,}000 \times 1.20\% + 340{,}000 = 4{,}800{,}000 + 340{,}000 = 5{,}140{,}000$$

**Output**

The Q-factor adds $340,000, which is 6.6% of the pool's reserve. The scorecard mapping constant is itself a judgement that needs calibration evidence, and it should be tested for overlap with the forecast.

#### Example 4: Double-counting Check

**Example**

The downside scenario already assumes unemployment rising by 3.0 percentage points, and the satellite model sensitivity is 0.18 on the logit of default rate per percentage point. Management proposes an overlay for "labour market stress" equivalent to a further 3.0 percentage point rise.

**Output**

The proposed overlay duplicates the effect already embedded in the downside scenario, because both address the same driver (unemployment) over the same population. Only a risk that differs in nature, such as a non-linear behavioural response not captured by the model's coefficient, or an employer-specific shock concentrated in a sub-segment, could support a separate overlay, and it should be quantified on the residual only.

#### Example 5: Overlay Release Test

**Example**

An overlay of $12,000,000 was established for a delayed model refresh. At the next reporting date, the refreshed model captures the effect and produces a model ECL $9,500,000 higher than the prior version for the same population.

| Item | Amount |
| --- | --- |
| Overlay at prior date | $12,000,000 |
| Increase in model ECL from refresh | $9,500,000 |
| Overlay required after absorption | $2,500,000 |
| Release | $9,500,000 |

**Output**

The overlay is reduced to $2,500,000, and the release equals the amount now captured in the model, so total ECL is unchanged by the model refresh. A release larger than the absorbed amount would reduce total ECL without evidence and should be challenged.

### Model Governance

#### Governance Architecture

| Layer | Roles | Typical responsibilities |
| --- | --- | --- |
| Board and audit committee | Oversight | Approve ECL policy framework, review significant judgements, overlays and model changes, challenge management |
| Executive ECL or provisioning committee | Decision forum | Approve scenarios, weights, overlays, staging criteria and the final allowance; chaired by CFO or CRO |
| Model risk committee | Model oversight | Approve model tiering, validation findings, remediation plans and model use restrictions |
| First line: business and model owners | Ownership and operation | Develop, run and monitor models; document assumptions; propose overlays |
| Second line: independent risk and validation | Challenge | Independently validate models, review overlays, set standards, monitor limit breaches |
| Finance | Accounting and reporting | Own accounting policy, ledger posting, disclosures, reconciliation of ECL to financial statements |
| Third line: internal audit | Assurance | Audit governance, controls, data and compliance with policy |
| External audit | Opinion on the financial statements | Test controls and estimates, assess management bias |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img" aria-label="ECL governance structure">
<title>ECL Governance Structure (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">ECL Governance Structure (svg_diagram)</text>
<rect x="240" y="45" width="300" height="50" rx="8" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="390" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Board and Audit Committee</text>
<text x="390" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Oversight of policy, judgements and overlays</text>
<rect x="240" y="125" width="300" height="50" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="390" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">ECL / Provisioning Committee</text>
<text x="390" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scenarios, weights, overlays, final allowance</text>
<line x1="390" y1="95" x2="390" y2="123" stroke="#333333" stroke-width="2" marker-end="url(#arrGov)" />
<rect x="30" y="230" width="210" height="85" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="135" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">First Line</text>
<text x="135" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Model owners and developers</text>
<text x="135" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Run, monitor, propose overlays</text>
<rect x="285" y="230" width="210" height="85" rx="8" fill="#fdeaea" stroke="#c62828" stroke-width="2" />
<text x="390" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Second Line</text>
<text x="390" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Independent validation and risk</text>
<text x="390" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Challenge models and overlays</text>
<rect x="540" y="230" width="210" height="85" rx="8" fill="#f1e8fb" stroke="#6a1b9a" stroke-width="2" />
<text x="645" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Third Line</text>
<text x="645" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Internal audit</text>
<text x="645" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Assurance over governance and controls</text>
<line x1="300" y1="175" x2="150" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrGov)" />
<line x1="390" y1="175" x2="390" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrGov)" />
<line x1="480" y1="175" x2="630" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrGov)" />
<text x="390" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Finance owns accounting policy, ledger posting and disclosures; external audit tests controls and estimates</text>
<text x="390" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Independence of validation and approval from beneficiaries of lower allowances is a core design principle</text>
</svg>

#### Model Lifecycle

```mermaid
flowchart LR
    A["Inventory and risk tiering"] --> B["Development and documentation"]
    B --> C["Data quality and lineage controls"]
    C --> D["Independent validation"]
    D --> E{"Approved for use?"}
    E -- "No" --> F["Remediate or restrict use with compensating controls"]
    F --> D
    E -- "Yes" --> G["Implementation and testing"]
    G --> H["Production use"]
    H --> I["Ongoing monitoring and back-testing"]
    I --> J{"Thresholds breached or material change?"}
    J -- "Yes" --> K["Escalate, recalibrate, or redevelop"]
    K --> B
    J -- "No" --> L["Periodic revalidation"]
    L --> H
```

#### Model Inventory and Tiering

| Tier | Typical criteria | Governance intensity |
| --- | --- | --- |
| Tier 1 (high) | Material effect on the allowance or capital; complex methodology; high uncertainty; wide use | Full independent validation, frequent monitoring, committee approval |
| Tier 2 (medium) | Moderate materiality or complexity | Proportionate validation and monitoring |
| Tier 3 (low) | Limited materiality, simple methods | Lighter review, periodic confirmation |

The inventory should record the model purpose, owner, developer, version, inputs, outputs, dependencies, known limitations, validation status, last review date and any approved restrictions on use. End-user tools such as spreadsheets that drive ECL numbers belong in the inventory with controls proportional to their materiality, because spreadsheet-based calculations are a common source of undetected error. [Inference]

#### Development Standards and Data Governance

| Area | Expected practice |
| --- | --- |
| Conceptual soundness | Documented theory, methodology, alternatives considered, and rationale for choices |
| Data | Reconciliation to the general ledger and subledgers; completeness, accuracy and timeliness tests; data dictionary; treatment of missing values and outliers |
| Lineage | Traceability from source system to model input to ledger entry; version control of data extracts |
| Sample design | Representative history, including at least one downturn where available; documented exclusions |
| Assumptions | Explicit, evidence-based, with sensitivity ranges |
| Documentation | Sufficient for an independent party to replicate the model |
| Implementation | Testing that production code matches the documented specification; parallel runs |
| Use restrictions | Defined limits of valid application (portfolios, ranges, time horizons) |

#### Independent Validation

| Component | Content |
| --- | --- |
| Conceptual soundness review | Assess design, theory, variable selection, assumptions and fit for purpose |
| Data review | Test input data quality, representativeness and transformations |
| Process verification | Replicate calculations, test code and implementation |
| Outcomes analysis | Back-testing and benchmarking against realised outcomes and challenger models |
| Sensitivity and stress testing | Evaluate behaviour under extreme and out-of-sample inputs |
| Findings management | Rate findings by severity, track remediation, restrict model use where needed |

**Quantitative performance measures.**

Discrimination:

$$Gini = 2\times AUC - 1$$

Calibration (Brier score):

$$Brier = \frac{1}{N}\sum_{i=1}^{N}\left(PD_i - y_i\right)^2$$

Stability (population stability index):

$$PSI = \sum_{j}\left(a_j - e_j\right)\ln\frac{a_j}{e_j}$$

Binomial back-test of a PD estimate, with predicted PD $p$ and $n$ obligors, observed defaults $d$:

$$z = \frac{d - np}{\sqrt{np(1-p)}}$$

Common threshold conventions for PSI (below 0.10 stable, 0.10 to 0.25 moderate shift, above 0.25 significant shift) and for back-test traffic lights are industry conventions rather than standard-setter requirements. [Inference]

#### Ongoing Monitoring

| Monitoring element | Example indicator | Typical escalation trigger |
| --- | --- | --- |
| Input stability | PSI on score or key variables | PSI above an agreed threshold |
| Discriminatory power | Gini, AUC trend | Material deterioration versus development |
| Calibration | Predicted versus observed default and loss rates | Binomial test failure, persistent directional bias |
| Staging performance | Share of defaults that passed through Stage 2 before default | High share of defaults directly from Stage 1 |
| Overlay dependence | Overlay share of allowance | Share above limit or persistent over time |
| Override frequency | Manual overrides as a share of accounts or exposure | Rising frequency or concentration near period end |
| Data quality | Failed reconciliations, missing fields | Any unresolved material break |
| Macro model fit | Residual diagnostics, out-of-sample error | Structural break indicators |

#### Change Management and Accounting Treatment of Changes

| Change type | Examples | Accounting character |
| --- | --- | --- |
| Change in input or parameter | Updated scenario paths, recalibrated PDs | Change in accounting estimate (IAS 8 / ASC 250), recognised prospectively |
| Change in estimation technique | Move from roll-rate to PD/LGD model | Generally a change in estimate, with disclosure of the change and its effect |
| Change in SICR criteria or thresholds | New multiple or rating notch trigger | Generally a change in estimate, with disclosure under IFRS 7 |
| Change in accounting policy | Switching approach for a policy-choice asset class (for example from general to simplified approach for lease receivables) | Change in accounting policy, with retrospective application where required |
| Error correction | Model defect leading to misstatement | Correction of prior-period error where material |

Each material change should have a documented impact assessment, validation sign-off, approval by the appropriate committee and disclosure of the nature and amount of the effect (IAS 8 requires disclosure of the nature and amount of a change in an estimate that has a material effect in the current period or is expected to in future periods).

#### Internal Control over Financial Reporting

| Control objective | Example key control |
| --- | --- |
| Completeness and accuracy of data | Automated reconciliation of model input data to ledger and subledger, with exception review |
| Appropriateness of models | Independent validation sign-off before production use or material change |
| Reasonableness of scenarios and weights | Committee approval with documented comparison to external forecasts |
| Overlay authorisation | Register review and approval by committee, with evidence file |
| Calculation integrity | Re-performance or parallel run of the ECL engine; access controls and change logs |
| Journal entries | Review of manual top-side entries to the allowance and impairment expense, with segregation of duties |
| Disclosure accuracy | Reconciliation of disclosure tables to the ledger and review by finance leadership |
| Management review control | Documented precision of review: thresholds, items investigated, follow-up evidence |

Management review controls over estimates are typically a focus of both audit and regulatory inspection, because their effectiveness depends on the specificity and precision of the review rather than on its existence. [Inference]

#### Third-party and Vendor Models

Vendor or third-party models, including macroeconomic scenario providers and credit scoring software, remain the entity's responsibility. Expected controls include understanding model methodology and limitations, testing outputs against internal data, documenting customisations, monitoring performance, and having contingency plans for vendor changes or discontinuation. Opaque or black-box models limit the validator's ability to assess conceptual soundness, so compensating analysis such as benchmarking and outcomes testing should be strengthened.

#### Machine Learning and Advanced Methods

Machine learning models may improve predictive power but add explainability, stability and data-drift risks. Governance additions include documented feature selection, monotonicity or sensible-sign constraints where economically justified, interpretability analysis, challenger-benchmark comparison with simpler models, drift monitoring and clear fallback procedures. Whether such models fall within a given supervisory framework's definition of "model" or its scope needs to be confirmed for the jurisdiction concerned.

#### Regulatory and Supervisory Context

| Source | Relevance |
| --- | --- |
| Basel Committee guidance on credit risk and accounting for expected credit losses (2015) | Supervisory expectations for governance, validation, use of judgement and disclosure in ECL frameworks |
| EBA guidelines on credit risk management practices and accounting for expected credit losses (EU) | Expectations for ECL methodology, governance, SICR and use of overlays by EU institutions |
| UK PRA model risk management principles for banks | Principles-based expectations for model inventory, tiering, validation and governance |
| US interagency policy statement on allowances for credit losses | Expectations for allowance methodology, governance, and documentation under CECL |
| US interagency model risk management guidance | See below |
| IFRS Foundation educational material and IASB Post-implementation Review of IFRS 9 impairment | Clarifications on overlays and judgement, and review of how the model has worked in practice |

References and current applicability should be confirmed against the issuing authority's text.

**Recent change in US model risk management guidance.** On 17 April 2026, the Federal Reserve, OCC and FDIC issued Revised Guidance on Model Risk Management (SR 26-2), which supersedes SR 11-7 and SR 21-8. The agencies describe it as emphasising a risk-based approach and recognising that practices vary with each organisation's risk profile and model usage. The agencies also state that the guidance does not set enforceable standards or prescriptive requirements. Commentary describes materiality as the organising principle of the new framework, while it retains expectations on development, documentation, validation, monitoring, governance and third-party models. One law-firm summary reports that the revised guidance applies to banking organisations with more than $30 billion in total assets, [Unverified] and applicability thresholds should be confirmed from the agencies' text. For allowance models, the practical implication is that governance is still expected but may be scaled to materiality and complexity, so institutions should document how their ECL model governance is proportionate to the risk the models create. [www.federalreserve.gov +4](https://www.federalreserve.gov/supervisionreg/srletters/sr2602.htm)

#### Audit Considerations

External auditors address ECL under standards for auditing accounting estimates (for example ISA 540 (Revised) and PCAOB AS 2501), which require understanding management's process, testing controls and data, evaluating methods, assumptions and models, using specialists where needed, and evaluating **indicators of management bias** through retrospective review of prior estimates. Overlays and scenario weights attract specific attention because of their subjectivity. Auditors commonly challenge unsupported overlays, test release patterns and compare scenarios with independent forecasts. [Inference]

### Worked Examples: Governance and Monitoring

#### Example 6: Population Stability Index

**Example**

A scorecard's score-band distribution at development (expected) and in the current portfolio (actual) is:

| Band | Expected $e_j$ | Actual $a_j$ | $(a_j-e_j)\ln(a_j/e_j)$ |
| --- | --- | --- | --- |
| 1 | 0.30 | 0.25 | 0.009116 |
| 2 | 0.30 | 0.28 | 0.001380 |
| 3 | 0.25 | 0.27 | 0.001539 |
| 4 | 0.15 | 0.20 | 0.014384 |
| **Total** | 1.00 | 1.00 | **0.026419** |

**Output**

PSI is about 0.026, well below the conventional 0.10 threshold, so no population shift alert arises. A shift toward higher-risk bands would increase PSI and, independently of PSI, would warrant a review of whether the model remains calibrated to the new mix.

#### Example 7: Back-test and Traffic Light

**Example**

A model predicts a 2.0% one-year PD for 1,500 obligors, and 42 defaults are observed.

$$E[d] = 1{,}500 \times 0.02 = 30, \qquad \sigma = \sqrt{1{,}500 \times 0.02 \times 0.98} \approx 5.42$$



$$z = \frac{42 - 30}{5.42} \approx 2.21$$

**Output**

The one-sided p-value is about 0.013. Under a convention of green above 0.05, amber between 0.01 and 0.05, and red below 0.01, the result is **amber**. The test assumes independent defaults, so with positive default correlation the true spread of outcomes is wider and the test is conservative about rejecting the model. An amber result should trigger investigation, not automatic recalibration, and persistence across periods strengthens the evidence of bias.

#### Example 8: Loss Allowance Reconciliation with Overlay Movements (IFRS)

**Example**

A bank reports the following loss allowance movements (in millions of currency units, illustrative):

| Movement | Stage 1 | Stage 2 | Stage 3 | Total |
| --- | --- | --- | --- | --- |
| Opening allowance | 60 | 90 | 150 | 300 |
| Transfers to Stage 1 | 5 | (4) | (1) | 0 |
| Transfers to Stage 2 | (12) | 14 | (2) | 0 |
| Transfers to Stage 3 | (3) | (15) | 18 | 0 |
| Net remeasurement from changes in risk and exposure | 6 | 25 | 30 | 61 |
| New originations | 14 | 0 | 0 | 14 |
| Repayments and derecognitions | (9) | (6) | (10) | (25) |
| Changes in models and risk parameters | 2 | 4 | 0 | 6 |
| Change in management overlays | 1 | 9 | 0 | 10 |
| Write-offs | 0 | 0 | (55) | (55) |
| Foreign exchange and other | (1) | 0 | (2) | (3) |
| **Closing allowance** | **63** | **117** | **128** | **308** |

Stage 1: $60 - 10 + 6 + 14 - 9 + 2 + 1 - 1 = 63$. Stage 2: $90 - 5 + 25 - 6 + 4 + 9 = 117$. Stage 3: $150 + 15 + 30 - 10 - 55 - 2 = 128$.

**Output**

The impairment charge before recoveries is $61 + 14 - 25 + 6 + 10 = 66$. Journal entry: Dr Impairment charge 66 / Cr Loss allowance 66. Write-offs of 55 reduce the gross carrying amount and the allowance and have no profit or loss effect. The foreign exchange movement of 3 is recorded in other comprehensive income (translation reserve) and not in profit or loss. If the closing overlay balance is 22, it represents about 7.1% of the closing allowance (22 / 308), which is a ratio governance and disclosure should track. Transfers are shown here on a pure transfer basis. Entities choose whether remeasurement on transfer is shown within the transfer line or separately and must explain their presentation.

### Disclosures

#### IFRS Disclosure Framework

| Requirement | Reference | Content |
| --- | --- | --- |
| Objective of credit risk disclosures | IFRS 7 paragraphs 35A–35B | Enable users to understand the effect of credit risk on the amount, timing and uncertainty of future cash flows |
| Credit risk management practices | IFRS 7 paragraph 35F | How SICR is assessed, definition of default, credit-impairment criteria, write-off policy, modification policy and how these are applied |
| Inputs, assumptions and estimation techniques | IFRS 7 paragraph 35G | Techniques, inputs and assumptions, how forward-looking information is incorporated, and changes in techniques or significant assumptions with reasons |
| Loss allowance reconciliation | IFRS 7 paragraph 35H | Opening to closing by class, showing movements between 12-month ECL, lifetime ECL, credit-impaired and simplified approach balances |
| Changes in gross carrying amount | IFRS 7 paragraph 35I | Explanation of how significant changes in gross carrying amount contributed to allowance changes |
| Modified assets | IFRS 7 paragraph 35J | Amortised cost before modification and net modification gain or loss, and re-migration to 12-month ECL |
| Collateral and credit enhancements | IFRS 7 paragraph 35K | Narrative and quantitative description and effect on ECL |
| Write-offs under enforcement | IFRS 7 paragraph 35L | Contractual amount outstanding on assets written off but still subject to enforcement |
| Credit risk exposure by grade | IFRS 7 paragraphs 35M | Gross carrying amount (or exposure) by credit risk rating grade, by stage |
| Simplified approach and provision matrix | IFRS 7 paragraph 35N | Credit risk exposure and ECL by ageing, where a provision matrix is used |
| Significant judgements | IAS 1 paragraph 122 | Judgements with the most significant effect, such as SICR criteria and definition of default |
| Sources of estimation uncertainty | IAS 1 paragraph 125 | Key assumptions and sources of uncertainty with significant risk of material adjustment within the next year, with sensitivity and range of reasonably possible outcomes |
| Changes in estimates | IAS 8 paragraph 39 | Nature and amount of changes in estimates with material effect |

Paragraph references should be confirmed against the current IFRS Foundation text.

#### US GAAP Disclosure Framework (ASC 326-20-50)

| Disclosure | Content |
| --- | --- |
| Credit quality indicators | By class of financing receivable and, for term loans, by year of origination |
| Allowance roll-forward | By portfolio segment: opening, credit loss expense, write-offs, recoveries, other, closing |
| Past due and nonaccrual | Ageing, nonaccrual balances and related interest income |
| Collateral-dependent assets | Types and significant changes in collateral |
| Management's judgements | Factors influencing the estimate, including past events, current conditions and forecasts, changes in methods and reasons |
| Forecast and reversion | The reasonable and supportable forecast period and reversion approach |
| Policies | Write-off, accrued interest, nonaccrual, pooling and individual evaluation |
| Modifications to borrowers experiencing financial difficulty | Types, financial effect and subsequent performance |
| Gross write-offs by vintage | For term financing receivables |

Disclosure details should be confirmed against the current codification and applicable relief for smaller entities.

#### Disclosing Overlays

IFRS 7 and ASC 326 do not prescribe a specific overlay disclosure table, but the requirements on inputs, assumptions, judgements and estimation uncertainty bring overlays into scope when they are significant. High-quality disclosure typically includes:

| Element | Content |
| --- | --- |
| Nature | What risk each significant overlay addresses and why models do not capture it |
| Amount | Total overlay and amount by category, stage and portfolio, with prior-period comparatives |
| Proportion | Overlay as a share of total allowance |
| Method | How the overlay was quantified and the key assumptions |
| Movement | Additions, releases and utilisation during the period, with reasons |
| Expected evolution | How and when the risk is expected to be embedded in models or crystallise |
| Sensitivity | Range of reasonably possible outcomes for significant overlays |
| Governance | Who approves overlays and how they are challenged |

#### Disclosing Scenarios and Sensitivity

| Element | Example content |
| --- | --- |
| Scenarios | Description of each scenario and its narrative |
| Key macro variables | Values over the forecast horizon for GDP, unemployment, house prices, rates and other drivers |
| Weights | Probability weights, and changes versus prior period with reasons |
| Sensitivity | ECL under 100% weight on each scenario, or the effect of defined shocks to key variables |
| Horizon and reversion | Length of forecast period, reversion method and period |
| SICR thresholds | Quantitative and qualitative criteria, and sensitivity of staging to threshold changes |

Where ECL is non-linear in the scenarios, weighted ECL differs from base-case ECL, and disclosure of this gap is more informative than a symmetric sensitivity figure. [Inference]

#### Disclosure Quality Assessment

| Quality dimension | Strong practice | Weak practice |
| --- | --- | --- |
| Specificity | Quantified overlays, named scenarios, weights and macro paths | Generic statements about "uncertainty" |
| Consistency | Disclosures align with internal risk reports, stress tests and regulatory returns | Narrative inconsistent with internal data |
| Comparability | Stable definitions across periods, with explained changes | Definitions or groupings change without explanation |
| Linkage | Reconciliation ties disclosures to the balance sheet and income statement | Tables do not reconcile or omit movements |
| Insight on judgement | Explains why judgements were made and how outcomes would change under alternatives | Describes the model mechanics without discussing judgement |
| Forward-looking explanation | States expected evolution of overlays and key sensitivities | Silent on release plans and sensitivities |

### Forensic Accounting Considerations

Overlays, model changes and disclosure choices are three areas where judgement meets limited external verifiability. [Inference] A flexible, unmodelled adjustment applied after the model run is a natural channel for earnings management, particularly where it can be added or released late in the close process.

#### Typical Manipulation Patterns

| Pattern | Mechanism | Red flags |
| --- | --- | --- |
| Overlay as earnings smoother | Building overlays in strong periods and releasing in weak ones | Overlay changes negatively correlated with pre-provision profit |
| Unsupported overlay release | Releasing more than the amount absorbed into models or crystallised | Total ECL falls on a model refresh that should have been neutral |
| Overlay plug | Using a residual overlay to hit a target allowance or coverage ratio | Overlay is a round number, lacks method, or is revised repeatedly during the close |
| Perpetual overlay | Retaining overlays for years with no remediation plan | Same overlay carried forward with unchanged rationale |
| Double counting to build cookie-jar | Overlaying risks already in scenarios to build a reserve for later release | Overlay overlaps scenario variables; overlap matrix absent |
| Release disguised as model change | Recalibrating a model to lower ECL while releasing an overlay under the same explanation | Model change effect and overlay release coincide with earnings targets |
| Scenario-weight drift | Shifting weights to optimistic scenarios without a change in outlook | Weight changes unexplained by documented forecasts |
| Governance bypass | Overlays booked by manual journal outside the committee process | Entries posted by senior staff near period end, missing approval evidence |
| Validator capture | Validation team reporting to business lines that benefit from lower allowances | Validation findings downgraded, delayed or reversed without evidence |
| Late model change | Material model change implemented after preliminary results | Change effective dates cluster around reporting dates |
| Override creep | Frequent manual staging or parameter overrides | Rising override rates, concentrated near period end |
| Boilerplate disclosure | Vague disclosures that obscure the magnitude of overlays or the sensitivity to judgement | Prior-year detail removed, no quantification, sensitivity omitted |
| Disclosure threshold gaming | Redefining disclosure groupings or credit grades to hide deterioration | Stage or grade definitions changing between periods |
| Inconsistent messaging | Disclosures that conflict with investor presentations or regulatory filings | Different overlay sizes or scenario narratives across documents |

#### Forensic Analytical Procedures

1. **Overlay concentration and trend.**

$$OverlayShare_t = \frac{Overlay_t}{ECL_t}$$

Compare across periods and against peers, and examine sudden changes.

2. **Earnings-smoothing test.** Compute the correlation between changes in overlays and pre-provision operating profit:

$$\rho = Corr\left(\Delta Overlay_t,\ PPOP_t\right)$$

A strongly negative correlation, where overlays rise when profits are strong and fall when profits are weak, is consistent with smoothing and warrants investigation. It is a screening signal and does not itself prove intent.

3. **Release attribution.** For each overlay release, trace the release amount to model changes, crystallised losses or improved conditions, and test that the release equals the amount absorbed:

$$ExcessRelease = Release - AbsorbedByModel - CrystallisedLoss$$

A positive excess release indicates a reduction in total ECL not supported by evidence.

4. **Overlay register re-performance.** Reconcile register entries to ledger postings, test authorisation dates, approvers, methodology files and review dates.
5. **Overlap analysis.** Map each overlay to scenario variables, stage rules and other overlays, and test for double counting with an independent estimate of the residual risk.
6. **Model change timeline analysis.** Plot model changes, scenario updates, threshold changes and overlay movements against period-end dates, preliminary results and earnings targets.
7. **Retrospective review.** Compare prior-period allowances, overlays and scenario weights with realised outcomes, and test for directional bias across multiple periods.
8. **Scenario benchmarking.** Compare scenarios and weights against external forecasts and supervisory scenarios, and compare weight changes with documented outlook changes.
9. **Validation independence test.** Review reporting lines, compensation links, resource constraints and the history of findings, including downgrades and unresolved items.
10. **Manual journal testing.** Examine manual entries to the allowance and impairment expense, particularly top-side entries near period end, entries by senior personnel, and those lacking supporting evidence.
11. **Override analysis.** Analyse the frequency, size, timing and direction of manual staging and parameter overrides.
12. **Disclosure reconciliation.** Tie disclosure tables to the ledger and trial balance, and compare narrative and quantitative disclosures with internal risk reports, stress tests, regulatory submissions and investor materials.
13. **Disclosure change analysis.** Compare current and prior-year disclosures to identify removed detail, redefined groupings or altered thresholds.
14. **Data analytics on inputs.** Run first-digit and outlier tests on balances, collateral values and delinquency fields feeding the models:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1, 2, \ldots, 9\}$$

15. **Interview and walkthrough procedures.** Obtain explanations from model developers, validators, finance and credit staff, and corroborate with documentation and system logs.

Behaviour of these indicators varies by institution, portfolio and economic cycle. They are screening signals that require corroboration, and they do not by themselves establish misstatement or intent.

### Common Pitfalls

- Treating overlays as a prudence buffer rather than a bridge to an unbiased estimate.
- Failing to document the evidence, quantification method and sensitivity range for each overlay.
- Double counting overlays with scenario severity, scenario weights, staging rules or other overlays.
- Carrying overlays indefinitely with no remediation plan for the underlying model weakness.
- Releasing overlays by more than the amount absorbed into models or crystallised.
- Booking overlays by manual journal without committee approval or an auditable evidence file.
- Allocating overlays only at total level, without allocating them to stages, portfolios and legal entities as required for reconciliation and disclosure.
- Allowing validators to report to the business lines that benefit from lower allowances.
- Applying a lighter governance standard to spreadsheets and vendor tools that drive material allowance numbers.
- Changing models, thresholds or scenario weights close to period end without validation and committee sign-off.
- Failing to treat model and threshold changes as changes in estimate with appropriate disclosure.
- Assuming a model's exclusion from a formal supervisory definition removes the need for control, since the accounting and audit requirements for reliable estimates still apply.
- Disclosing generic uncertainty statements instead of quantified overlays, scenarios, weights and sensitivities.
- Allowing disclosures to diverge from internal risk reporting, stress tests or investor materials.
- Ignoring regulatory changes in model risk guidance, or failing to document how governance is proportionate to materiality.

**Conclusion**

Management overlays allow entities to meet the ECL measurement objective when models, data or scenarios cannot capture a risk, but they also introduce discretion into the estimate. Sound practice treats overlays as documented, quantified, approved and time-bound bridging adjustments, with explicit controls against double counting and unsupported releases. Model governance (tiering, development standards, data controls, independent validation, monitoring and change control) provides the framework within which both models and overlays are trusted, and it should be proportionate to the materiality and complexity of the models. Disclosures complete the framework by letting users see how credit risk is managed, which judgements drive the allowance and how sensitive it is to alternatives. Because these three areas combine material amounts, subjectivity and limited external verifiability, they are central targets for audit, supervisory and forensic review.

**Related Topics**

- IFRS 9 expected credit loss model and three stage approach
- Current expected credit loss model under ASC 326
- Loss estimation methods and forward looking scenarios
- Significant increase in credit risk assessment
- Qualitative factor frameworks under CECL
- Model validation, back-testing and performance metrics for credit risk models
- Internal control over financial reporting for estimates and judgements
- Audit of accounting estimates and management bias
- Earnings management through loan loss provisioning
- Climate-related and emerging risk overlays in credit loss estimation
- Machine learning model risk in credit loss estimation
- IFRS 7 credit risk disclosures and loss allowance reconciliation
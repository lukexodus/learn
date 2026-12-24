## Greenwashing and Sustainability Reporting Fraud Risks


### Purpose and Scope

Greenwashing is the communication of misleading or unsubstantiated information about an entity's or product's environmental, social or sustainability performance. Sustainability reporting fraud is the intentional misstatement or omission of sustainability information to deceive users. The two overlap. Greenwashing can be a marketing or legal-compliance failure with no intent to deceive. Fraud requires intent and typically involves manipulated data, concealed facts or falsified evidence.

For forensic accountants, auditors and assurance practitioners, sustainability information raises the same questions as financial information, with some differences:

- Much of the data is produced outside the general ledger, in spreadsheets, operational systems and third-party feeds.
- Measurement involves boundaries, estimates and proxy data.
- Claims are often forward-looking (targets, transition plans, pledges).
- Incentives are growing: compensation, financing terms, ratings, subsidies and market positioning depend on sustainability metrics.
- Legal and regulatory exposure is expanding in consumer protection, securities, financial services and corporate law.

This reference covers:

- definitions and typology
- the fraud triangle applied to sustainability reporting
- legal and regulatory landscape (status as of November 2026)
- detection frameworks and red flags
- forensic procedures and quantitative tests
- selected enforcement cases
- internal controls and assurance
- worked numerical examples

**Accuracy note:** Law, regulation and enforcement priorities change quickly and vary by jurisdiction. Items marked [Unverified] or [Inference] are uncertain or based on secondary sources. Case amounts are rounded. Nothing here is legal advice, so confirm current requirements against primary sources and with qualified counsel.

---

### Definitions and Taxonomy

| Term | Meaning |
| --- | --- |
| Greenwashing | Claims, labels, imagery or disclosures that give a more favorable impression of environmental performance than facts support |
| Sustainability reporting fraud | Intentional misstatement or omission in sustainability information (data, narrative, targets), or fabrication of supporting evidence |
| Social washing | The same behavior applied to social claims (labor practices, human rights, diversity, community impact) |
| Greenhushing | Deliberately under-communicating sustainability efforts or targets to avoid scrutiny. This reduces transparency but is not itself a misleading claim. |
| Green rinsing | Repeatedly changing targets, metrics or timelines before they are missed, so that performance is never measured against a fixed commitment |
| Green shifting | Placing responsibility on consumers or others rather than addressing the entity's own impact |
| Green crowding | Hiding within a group of peers (alliances, industry initiatives) so that individual performance is not visible |
| Green labelling | Using names, labels, certifications or fund names that suggest sustainability credentials not supported by the underlying activity or portfolio |
| Assurance washing | Presenting limited, narrow or unclear assurance in a way that implies broader or stronger verification |
| Carbon credit fraud | Creation, sale or retirement of credits that do not represent real, additional, permanent and uniquely claimed emission reductions or removals |

**Intent spectrum:**

| Level | Characteristics | Typical consequences |
| --- | --- | --- |
| Error | Unintentional mistake, weak controls | Correction, control remediation |
| Negligent misleading claim | No intent, but failure to substantiate or verify | Consumer-protection or regulatory action, civil liability |
| Reckless or willful misleading claim | Knowledge or disregard of falsity | Securities or consumer law enforcement, larger penalties |
| Fraud | Deliberate deception, concealment or fabrication | Criminal exposure, civil fraud, personal liability |

Intent is a legal question for the appropriate authority. A forensic accountant gathers and evaluates evidence relevant to intent but does not determine guilt.

---

### Fraud Triangle Applied to Sustainability Reporting

The fraud triangle holds that fraud occurs when pressure or incentive, perceived opportunity and rationalization coincide.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="t4">
<title id="t4">Fraud Triangle Applied to Sustainability Reporting (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Fraud Triangle Applied to Sustainability Reporting (svg_diagram)</text>
<rect x="20" y="50" width="270" height="230" rx="10" fill="#fde8e8" stroke="#b42318" stroke-width="2" />
<text x="155" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Pressure and incentive</text>
<text x="34" y="108" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">ESG-linked executive pay</text>
<text x="34" y="134" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sustainability-linked loan margins</text>
<text x="34" y="160" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ratings and fund-index inclusion</text>
<text x="34" y="186" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Subsidies, tax credits, tenders</text>
<text x="34" y="212" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Investor and customer expectations</text>
<text x="34" y="238" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Regulatory deadlines and public targets</text>
<rect x="315" y="50" width="270" height="230" rx="10" fill="#fff4d6" stroke="#b54708" stroke-width="2" />
<text x="450" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Opportunity</text>
<text x="329" y="108" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Discretion over boundary and methods</text>
<text x="329" y="134" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Estimates and proxy data</text>
<text x="329" y="160" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Weak controls outside the ledger</text>
<text x="329" y="186" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Unverifiable value chain data</text>
<text x="329" y="212" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Limited or narrow assurance scope</text>
<text x="329" y="238" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Narrative claims without metrics</text>
<rect x="610" y="50" width="270" height="230" rx="10" fill="#e8eefc" stroke="#175cd3" stroke-width="2" />
<text x="745" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Rationalization</text>
<text x="624" y="108" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Aspirational, not a promise</text>
<text x="624" y="134" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Peers do the same</text>
<text x="624" y="160" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Data is immature anyway</text>
<text x="624" y="186" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Offsets make it net zero</text>
<text x="624" y="212" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Will be fixed next year</text>
<text x="624" y="238" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Good intentions justify framing</text>
<line x1="155" y1="280" x2="155" y2="320" stroke="#475467" stroke-width="3" />
<line x1="450" y1="280" x2="450" y2="320" stroke="#475467" stroke-width="3" />
<line x1="745" y1="280" x2="745" y2="320" stroke="#475467" stroke-width="3" />
<rect x="20" y="320" width="860" height="80" rx="10" fill="#f1f1f4" stroke="#475467" stroke-width="2" />
<text x="450" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Possible outcomes</text>
<text x="450" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Understated emissions, inflated green revenue, unsupported targets, hidden liabilities, assurance washing</text>
</svg>

---

### Typology of Schemes

#### Data-Level Misstatement

| Scheme | Mechanism | Example indicators |
| --- | --- | --- |
| Fabricated or inflated data | Invented or altered meter readings, headcount or safety records | Data not reconcilable to source records, round numbers, no audit trail |
| Understated emissions or impacts | Omitting sources, sites or periods; unit or conversion "errors" that always favor the entity | Errors consistently in one direction; energy use not consistent with output |
| Cutoff and timing manipulation | Shifting activity or data between periods around reporting or covenant dates | Spikes or dips near period end; late adjustments |
| Selective measurement | Measuring only favorable operations or only periods of good performance | Coverage changes over time without explanation |

#### Boundary and Methodology Manipulation

| Scheme | Mechanism | Example indicators |
| --- | --- | --- |
| Boundary shifts | Changing consolidation approach or excluding high-emitting operations, joint ventures or subsidiaries | Boundary does not match the financial statement consolidation scope |
| Outsourcing and shifting | Moving emitting activities to suppliers or third parties so that they fall out of direct emissions | Direct emissions fall while purchased goods or services emissions are not captured |
| Baseline manipulation | Choosing an unusually high base year or recalculating the base year selectively | Base-year emissions revised only in the entity's favor |
| Factor and standard selection | Switching emission factors, global warming potential (GWP) vintages or estimation methods to improve results | Unexplained methodology changes that reduce the reported total |
| Intensity-only reporting | Highlighting intensity improvements while absolute totals rise | Intensity falls while absolute emissions grow |
| Scope 3 selectivity | Reporting only low-emitting categories or excluding significant categories with qualitative justification | Large categories missing without quantification |
| Offset netting | Netting purchased credits against gross emissions or claiming "neutral" or "net zero" status without reducing emissions | Gross emissions unchanged while "net" claims strengthen |

#### Narrative and Claim-Level Greenwashing

| Pattern | Description |
| --- | --- |
| Vague or generic claims | Terms such as "eco-friendly," "green" or "sustainable" without specifics or substantiation |
| Hidden trade-offs | Emphasizing one attribute (recycled packaging) while omitting a larger harm (high emissions in production) |
| Irrelevant claims | Highlighting a feature that is legally required or common to all products as if distinctive |
| Misleading imagery and labels | Nature imagery, self-created labels or logos that imply third-party certification |
| Unsubstantiated future claims | Net-zero or other targets without a credible, funded implementation plan |
| Cherry-picked metrics | Reporting favorable KPIs while omitting unfavorable ones |
| Selective timeframe | Showing only a period of improvement |
| Misleading comparison | Comparing against a weak baseline or a non-comparable product |

#### Financial and Structural Schemes

| Scheme | Mechanism |
| --- | --- |
| Green and sustainability-linked bond or loan abuse | Proceeds allocated to ineligible assets, double-counted projects, KPIs measured on narrowed boundaries to meet targets, or definitions changed after issuance |
| Taxonomy and "green revenue" inflation | Classifying activities as aligned or eligible without meeting the criteria; allocating shared costs or revenues generously |
| Carbon credit manipulation | Phantom or over-credited projects, inflated baselines, double counting across registries or claims, related-party credit sales or round-trip transactions |
| Fund and product greenwashing | Names or marketing implying ESG strategies that the portfolio does not follow; ESG integration processes claimed but not applied |
| Supply chain and certification abuse | Forged or purchased certificates, manipulated supplier audits, unverifiable origin claims, social washing in labor and human rights |
| Financial statement interplay | Understated environmental provisions, deferred impairments or aggressive useful lives inconsistent with public transition claims; misclassified allowances or credits |
| Assurance washing | Using scope-limited or limited-assurance reports to imply broad verification; selecting an assurance provider for weak procedures |

---

### Legal and Regulatory Landscape (Status as of November 2026)

#### European Union

- **Empowering Consumers for the Green Transition Directive (EU) 2024/825 (EmpCo/ECGT)** amends the Unfair Commercial Practices Directive and the Consumer Rights Directive. Member State transposition was due by 27 March 2026, and the rules apply from 27 September 2026. Application depends on national implementation in each Member State.
  - It covers business-to-consumer practices.
  - It prohibits generic environmental claims (such as "eco-friendly" or "green") unless recognized excellent environmental performance can be demonstrated.
  - It prohibits claims that a product has a neutral, reduced or positive greenhouse gas impact based on offsetting.
  - It restricts sustainability labels that are not based on a certification scheme or established by public authorities.
  - It restricts claims about an entire product or business when they cover only part of it, and presenting legal requirements as distinctive features.
  - It requires future environmental performance claims to be backed by detailed, objective, publicly available and verifiable implementation plans, with regular independent expert verification.
- **Green Claims Directive (proposal):** a separate proposal that would have required pre-approval verification of explicit environmental claims. It was reported as stalled and not adopted as of mid-2026 [Unverified]. EmpCo applies independently.
- **CSRD and ESRS:** sustainability reporting with limited assurance, and the Omnibus I simplification narrowing scope. Reported-information misstatement can interact with national enforcement and liability regimes.
- **ESMA:** has prioritized greenwashing, including its 2024 Final Report on Greenwashing and guidelines on fund names using ESG-related terms. Confirm applicable dates and any thematic notes published in 2026.
- **Financial penalties:** under EU consumer law coordinated enforcement, fines of up to 4% of annual turnover in the Member States concerned may apply for widespread infringements. National regimes vary.

#### United Kingdom

- **Digital Markets, Competition and Consumers Act 2024 (DMCC):** since April 2025, the Competition and Markets Authority (CMA) can directly determine consumer law breaches and impose fines up to the greater of 10% of global turnover or £300,000, without going to court.
- **CMA Green Claims Code (2021)** sets six principles: claims must be truthful and accurate, clear and unambiguous, not omit or hide important information, make fair and meaningful comparisons, consider the full life cycle, and be substantiated. The CMA issued supply chain guidance in January 2026 indicating that retailers and intermediaries repeating unverified third-party claims can face enforcement risk.
- **FCA anti-greenwashing rule** (effective May 2024) applies to all FCA-authorized firms: sustainability-related claims about products and services must be fair, clear, not misleading and consistent with the product's actual sustainability profile. Naming and marketing rules under the Sustainability Disclosure Requirements (SDR) began applying in December 2024.
- **Advertising Standards Authority (ASA)** enforces advertising codes on environmental claims.

#### United States

- **Securities law:** the SEC applies antifraud provisions (Section 17(a) of the Securities Act and Rule 10b-5 under the Exchange Act) to sustainability statements in filings, reports and marketing. The SEC's climate disclosure rules were stayed, and rescission was proposed in May 2026. Existing disclosure and antifraud obligations apply to material climate and ESG statements.
- **SEC Climate and ESG Task Force:** created in 2021 and reported as disbanded in 2024. Enforcement continues under general antifraud authority.
- **FTC Green Guides:** consumer-facing environmental marketing guidance, last revised in 2012, with a review begun in 2022. Confirm current status [Unverified].
- **State consumer protection and attorney general actions;** private class actions under state consumer laws and securities laws.
- **California:** statutes on voluntary carbon market disclosures and on emissions reporting exist; confirm current requirements and litigation status [Unverified].

#### Australia and Other Jurisdictions

- ASIC and the ACCC have brought successful greenwashing actions. Reported civil penalties in 2024 included approximately A$11.3 million against Mercer Superannuation and A$12.9 million against Vanguard Investments Australia. Maximum consumer-law penalties were reported doubled in 2026 [Unverified]; confirm current levels.
- Courts in Europe have ruled against airlines on environmental advertising claims, per reports of decisions involving KLM and Lufthansa [Unverified].
- Many jurisdictions apply general misleading-conduct or advertising law to environmental claims.

---

### Selected Enforcement Examples

| Matter | Summary | Reported outcome |
| --- | --- | --- |
| Vale S.A. (SEC, 2022 complaint, 2023 settlement) | Sustainability reporting touted dam safety while internal information showed dam instability; the Brumadinho dam later collapsed, with about 270 deaths | $55.9 million total ($25 million civil penalty plus $30.9 million disgorgement and interest) |
| DWS Investment Management Americas (SEC, 2023) | ESG integration policies were marketed but not followed in practice, and the firm lacked controls to ensure accuracy of ESG statements | $19 million penalty |
| Goldman Sachs Asset Management (SEC, 2022) | Failure to follow its own ESG research and investment policies for certain funds | $4 million penalty |
| BNY Mellon Investment Adviser (SEC, 2022) | Misstatements about ESG quality reviews of investments | $1.5 million penalty |
| Keurig Dr Pepper (SEC, 2024) | Statements that K-Cup pods could be effectively recycled despite feedback from recyclers that they largely could not | $1.5 million penalty |
| Mercer Superannuation and Vanguard Investments Australia (ASIC) | Misleading claims about sustainable or screened investment options | Penalties of approximately A$11.3 million and A$12.9 million |
| Volkswagen emissions defeat devices (multiple authorities, 2015 onwards) | Deliberate manipulation of environmental performance testing, not sustainability reporting as such, but illustrating intentional environmental data deception | Multi-billion-dollar penalties, settlements and provisions |

**Lessons across cases:**

- The gap between statements and internal knowledge or practice is the central evidentiary question.
- Sustainability reports, websites and marketing materials can be actionable alongside securities filings.
- Absence of controls to ensure claim accuracy is itself a repeated finding.
- Small-dollar penalties can still produce reputational and governance consequences.

---

### Red Flags

#### Claim-Level Red Flags

- Absolute or vague terms ("100% green," "planet-friendly") with no definition or evidence
- Net-zero or neutrality claims that rely mainly on offsets
- Targets with no interim milestones, funding, accountable owner or board oversight
- Claims presented with imagery or labels implying certification that does not exist
- Benefits claimed for a whole product or entity when they apply to one component
- Statements that conflict with other documents (financial statements, regulatory filings, lender covenants, internal strategy papers)

#### Data-Level Red Flags

- Reported performance improvements not explained by operations, capital expenditure or production changes
- Metrics that do not reconcile to ledger quantities (fuel purchases, utility costs, payroll) or to operational records
- Boundary or methodology changes that consistently favor the entity
- Repeated restatements or late adjustments just before reporting or covenant dates
- Heavy reliance on proxy data or supplier declarations that are uniform, rounded or unverifiable
- Missing audit trail, overwritten spreadsheets, access by unauthorized staff, or unexplained manual overrides

#### Governance and Behavioral Red Flags

- Executive compensation, loan margins or ratings tied to metrics prepared by management with little independent review
- Sustainability team reporting to marketing, with no finance, legal or internal audit review
- Pressure on staff or suppliers to deliver favorable numbers; whistleblower complaints
- Resistance to assurance providers' requests for evidence, or frequent changes of assurance provider or scope
- Rapid growth in green financing, subsidies or credits without matching documentation

#### Financial Statement Interplay Red Flags

- Public decarbonization or closure commitments with no corresponding provisions, accelerated depreciation or impairment analysis
- Climate scenarios in sustainability reports that differ from assumptions in impairment tests or budgets
- Environmental restoration or decommissioning provisions that are low relative to peers or asset base
- Carbon credits or certificates carried as assets without observable pricing or registry support

---

### Forensic Methodology

#### Investigation Workflow

```mermaid
flowchart TD
    A["Trigger: whistleblower, regulator inquiry, short-seller report, media, audit finding, internal concern"] --> B["Scope and governance: objectives, legal privilege, independence, evidence preservation"]
    B --> C["Claim inventory: collect public and internal sustainability statements, targets and metrics"]
    C --> D["Evidence mapping: link each claim to data, systems, owners and documents"]
    D --> E["Data forensics: reconcile to ledgers and operational sources, recompute, test boundaries and methods"]
    D --> F["Document and communications review: strategy, board papers, emails, supplier and lender files"]
    E --> G["Interviews: data owners, operations, procurement, finance, legal, sustainability, management"]
    F --> G
    G --> H["Quantify effects: misstatement, financial exposure, covenant, pay and financing impacts"]
    H --> I["Assess intent indicators and control failures"]
    I --> J["Report findings, preserve evidence, recommend remediation and disclosure actions"]
```

#### Claim Substantiation Test

```mermaid
flowchart TD
    A["Environmental or sustainability claim"] --> B{"Specific and measurable?"}
    B -- "No" --> C["High risk: vague or generic claim"]
    B -- "Yes" --> D{"Supported by current, documented evidence?"}
    D -- "No" --> E["High risk: unsubstantiated"]
    D -- "Yes" --> F{"Evidence independent or verified, and traceable to source data?"}
    F -- "No" --> G["Medium risk: management-only evidence"]
    F -- "Yes" --> H{"Consistent with other disclosures, financials and capex?"}
    H -- "No" --> I["Elevated risk: say-do gap"]
    H -- "Yes" --> J{"Full context disclosed, including trade-offs and limitations?"}
    J -- "No" --> K["Medium risk: misleading by omission"]
    J -- "Yes" --> L["Lower risk: retain substantiation file"]
```

#### Core Procedures

1. **Claim and metric inventory:** list all public statements (reports, websites, marketing, investor decks, filings, ratings questionnaires, financing documents) and internal targets. Identify the specific wording and the date.
2. **Say-do analysis:** compare claims to actual capital expenditure, budgets, provisions, procurement, hedging and operational practices.
3. **Data lineage and reconciliation:** trace metrics from the report to calculation files, systems and source records. Reconcile energy, fuel, waste and headcount data to purchase ledgers, utility bills, meter data, payroll and HR systems.
4. **Independent recomputation:** rebuild calculations with independently sourced factors and compare.
5. **Boundary tests:** reconcile the reporting boundary to the asset register, legal entity structure, lease schedules and financial consolidation scope.
6. **Trend and plausibility analytics:** compare changes in reported metrics to production, revenue, headcount and peer benchmarks. Examine period-end patterns, outliers, repeated values and unusual rounding. Statistical digit tests may be considered but are not conclusive alone [Inference].
7. **Text analysis of narrative disclosures:** assess specificity, hedging language, ratio of aspirational statements to quantified commitments, changes in wording across periods, and omission of previously reported metrics [Inference].
8. **Third-party and external verification:** check certificates, registry records, supplier audits, satellite or remote sensing data where relevant [Inference], regulator filings and independent reports.
9. **Carbon credit due diligence:** verify registry status, serial numbers, retirement records, project documentation, additionality and baseline logic, permanence and reversal risk, ownership and double-claiming, and counterparty relationships.
10. **Incentive and governance review:** map metrics to compensation, financing covenants, ratings and subsidies, and test governance over sign-off and overrides.
11. **Interviews:** speak to personnel outside the sustainability function and compare accounts to reported information.
12. **Impact quantification:** estimate misstatement, covenant, penalty, pay or financing consequences and potential liabilities.

#### Quantitative Tests

**Intensity versus absolute change:**

$$\Delta_{abs} = (1 + \Delta_{int})(1 + \Delta_{out}) - 1$$

where $\Delta_{int}$ is the change in emissions intensity and $\Delta_{out}$ is the change in output.

**Certificate coverage ratio (renewable electricity claims):**

$$Coverage = \frac{MWh_{qualifying}}{MWh_{consumed}}$$

**Use-of-proceeds allocation share:**

$$Share_{eligible} = \frac{Allocated_{eligible}}{Proceeds}$$

**Funding adequacy for targets:**

$$Funding\ ratio = \frac{Funded\ decarbonization\ capex}{Required\ capex\ estimate}$$

**Reconciliation of implied activity:** compare the quantity implied by reported emissions ($Q_{implied} = E / EF$) to quantities supported by purchase records.

---

### Worked Examples

**Example A: Intensity Improvement Masking Absolute Growth**

A manufacturer reports emissions intensity down 10% and output up 15%. The baseline absolute emissions are 100,000 tCO₂e.

$$\Delta_{abs} = (1 - 0.10)(1 + 0.15) - 1 = 0.9 \times 1.15 - 1 = 0.035$$

**Output:** Absolute emissions rise 3.5%, to 103,500 tCO₂e. A report that headlines the intensity fall without disclosing the absolute increase may be misleading by omission, depending on context, targets and the framework applied.

**Example B: Net-Zero Claim Based on Offsets**

An entity has gross emissions of 100,000 tCO₂e and retires 100,000 credits, announcing "net zero." Gross emissions are unchanged from the prior year. A review finds 30,000 credits come from projects with weak additionality evidence and unverified baselines.

**Output:** The claim of zero net emissions depends entirely on offsets, with no reduction in gross emissions. If the 30,000 low-integrity credits are disregarded, the adjusted net is 30,000 tCO₂e. Under EU consumer rules effective 27 September 2026, an offset-based neutrality claim about a product can be prohibited. For corporate-level claims, the entity should report gross emissions separately from credits and disclose their quality and use.

**Example C: "100% Renewable Electricity" Claim**

The entity consumed 50,000 MWh and retired certificates for 42,000 MWh. Of these, 8,000 MWh were from a different market or a mismatched period and do not meet the entity's own stated quality criteria.

$$Coverage = \frac{42{,}000 - 8{,}000}{50{,}000} = \frac{34{,}000}{50{,}000} = 68\%$$

**Output:** The claim is overstated by 32 percentage points. The uncovered 16,000 MWh at an illustrative residual mix factor of 0.60 tCO₂e/MWh implies about $16{,}000 \times 0.60 = 9{,}600$ tCO₂e of market-based emissions not reflected in the claim.

**Example D: Green Bond Use of Proceeds**

An issuer raised $500 million and reports "100% allocated to eligible green projects." Forensic review of the allocation ledger:

| Category | Amount | Share |
| --- | --- | --- |
| Eligible green projects | $380 million | 76% |
| Reallocated to non-eligible assets | $70 million | 14% |
| Held unallocated | $50 million | 10% |

**Output:** The allocation claim is overstated by 24 percentage points ($120 million). Further testing would assess whether any eligible project was double-counted, whether eligibility criteria were applied consistently, and whether the use of proceeds framework and legal documentation were breached.

**Example E: Sustainability-Linked Loan KPI Manipulation**

A $400 million loan includes a 5 basis point margin step-up if Scope 1 and 2 intensity exceeds 10.0 tCO₂e per $ million revenue. Revenue is $500 million.

- Reported emissions: 4,900 tCO₂e, giving $4{,}900 / 500 = 9.8$, which meets the target.
- Forensic review finds a facility omitted from the boundary with 150 tCO₂e.
- Corrected emissions: 5,050 tCO₂e, giving $5{,}050 / 500 = 10.1$, which misses the target.

Annual cost of the step-up: $400{,}000{,}000 \times 0.0005 = \$200{,}000$.

**Output:** The omission of 150 tCO₂e (about 3.1% of reported emissions) changes the KPI outcome. This is an incentive-sensitive misstatement even though the quantity is small in absolute terms. The reviewer assesses whether the omission was an error, a boundary decision with weak support, or intentional exclusion.

**Example F: Target Credibility Test**

A company pledges a 50% emissions cut by 2030 from a baseline of 200,000 tCO₂e, implying 100,000 tCO₂e of reduction. An internal engineering estimate (illustrative) puts required capital expenditure at $1,200 per annual tonne reduced.

$$Required\ capex = 100{,}000 \times 1{,}200 = \$120\text{ million}$$

The approved and funded decarbonization capex plan is $30 million.

$$Funding\ ratio = \frac{30}{120} = 25\%$$

**Output:** Only 25% of the estimated required capital is funded, leaving a $90 million gap. The target may still be achievable through other measures, but the disclosure of a detailed, funded implementation plan is not supported, and the gap should be evaluated against both consumer-law and securities-law standards for forward-looking statements.

**Forensic test sketch (Python):**

```python
def absolute_change(intensity_change, output_change):
    return (1 + intensity_change) * (1 + output_change) - 1

def coverage_ratio(qualifying_mwh, consumed_mwh):
    return qualifying_mwh / consumed_mwh

def kpi_test(emissions_t, revenue_musd, target):
    intensity = emissions_t / revenue_musd
    return round(intensity, 2), intensity <= target

def funding_ratio(funded, required):
    return funded / required

print(round(absolute_change(-0.10, 0.15), 3))   # 0.035
print(coverage_ratio(42_000 - 8_000, 50_000))   # 0.68
print(kpi_test(4_900, 500, 10.0))               # (9.8, True)
print(kpi_test(4_900 + 150, 500, 10.0))         # (10.1, False)
print(funding_ratio(30, 100_000 * 1_200 / 1e6)) # 0.25
```

---

### Internal Controls and Prevention

| Control objective | Example controls | Evidence |
| --- | --- | --- |
| Claim accuracy | Claim register with owner, wording, evidence file and expiry; legal and compliance review before publication | Claim register, review sign-offs, substantiation files |
| Data integrity | Defined data owners, system-based collection, reconciliation to ledgers and operations, access controls, change logs, version control for factors and methods | Reconciliations, system logs, methodology documentation |
| Boundary and method governance | Documented boundary and method policy, change approval, consistency review against financial consolidation | Policy, approvals, boundary-to-asset-register reconciliation |
| Estimates and proxies | Documented estimation methods, sensitivity analysis, disclosure of estimation share | Estimation memos, sensitivity files |
| Targets and transition plans | Funded plans, accountable owners, interim milestones, board approval, consistency with budgets and impairment assumptions | Board minutes, capex plans, forecasts |
| Third-party data | Supplier verification, audit rights, certificate and registry checks, sampling of supplier evidence | Verification files, registry extracts |
| Governance and oversight | Audit committee or equivalent oversight, internal audit coverage, disclosure committee, whistleblowing channel | Charters, minutes, internal audit reports |
| Incentive design | Review of KPI definitions, independent verification of KPIs that drive pay or financing, clawback provisions | Remuneration policy, KPI verification reports |
| Assurance | Clear assurance scope, appropriate level, qualified and independent provider | Engagement terms, assurance report |
| Training and culture | Training for marketing, procurement, finance and sustainability teams; escalation channels | Training records, hotline statistics |

#### Role of Assurance and Audit

- **Sustainability assurance:** the International Standard on Sustainability Assurance (ISSA) 5000, effective for periods beginning on or after 15 December 2026, requires practitioners to consider fraud risk factors, respond to identified risks and evaluate indications of management override. Assurance covers only what the engagement scope and level include, so users should read scope and any modifications carefully.
- **Financial statement audit:** auditors consider the interplay between sustainability narrative and financial statements, such as inconsistencies in climate-related assumptions, and read other information for material inconsistency under auditing standards on other information.
- **Limitations:** assurance does not guarantee the absence of fraud. Management collusion, forged documents and falsified third-party evidence can defeat standard procedures.

#### Remediation After Discovery

1. Preserve evidence and engage legal counsel.
2. Contain: withdraw or correct misleading claims and notify relevant parties as required.
3. Assess financial effects: restatements, provisions, covenant or compensation consequences.
4. Evaluate disclosure obligations to regulators, lenders, investors and assurance providers.
5. Investigate root causes: incentives, controls, culture.
6. Remediate controls, governance and, where appropriate, accountability measures.

---

### Interpreting Assurance and Third-Party Evidence: User Checklist

- What exactly was assured, and what was excluded?
- Was assurance limited or reasonable, and under which standard and criteria?
- Is the provider independent and competent?
- Are there qualifications, emphasis-of-matter paragraphs or scope limitations?
- Do the figures and boundary match the entity's financial statement scope and other disclosures?
- Are labels, certifications and ratings issued by credible, independent schemes?
- Is the methodology for any rating or score transparent and consistently applied?

---

**Key Points**

- Greenwashing ranges from unintentional error to deliberate fraud, and the intent spectrum shapes legal and forensic treatment.
- The fraud triangle applies directly: ESG-linked incentives, discretionary measurement outside the ledger and common rationalizations create risk.
- Regulation is tightening. In the EU the Empowering Consumers Directive applies from 27 September 2026. In the UK the CMA has direct fining powers of up to the greater of 10% of global turnover or £300,000. In the US, securities and consumer protection law apply to ESG statements even as climate-specific SEC rules are stayed or proposed for rescission.
- The central forensic questions are the gap between what was claimed and what the evidence and entity knowledge show, and whether data, boundaries and methods are consistent across disclosures.
- Small quantitative misstatements can be material when they cross a KPI threshold tied to pay or financing.
- Strong controls over claim substantiation, data integrity and boundaries, together with clearly scoped assurance, reduce both fraud and greenwashing exposure.

**Conclusion**

Sustainability information is now subject to the same forms of scrutiny, enforcement and litigation as financial reporting, but is produced with less mature controls and more discretion. Effective risk management combines legal and marketing discipline over claims, robust data and boundary governance, aligned incentives, and credible assurance. Forensic accountants add value by testing the gap between statements and evidence, reconciling sustainability data to financial and operational records, and quantifying the financial consequences of misleading information.

**Related Topics**

- Sustainability-linked and green bond and loan reporting, and use-of-proceeds assurance
- Carbon credit integrity, registries and fraud detection
- Greenhouse Gas Protocol boundaries, factors and base-year manipulation
- Sustainability assurance under ISSA 5000 and ISAE 3000
- EU Empowering Consumers Directive and the Green Claims proposal
- UK CMA Green Claims Code, DMCC enforcement and FCA anti-greenwashing rule
- SEC antifraud enforcement involving ESG disclosures
- Social washing, supply chain due diligence and forced labor allegations
- ESG ratings, fund naming rules and ESG fund disclosure
- Whistleblowing, internal investigations and evidence preservation
- Text analytics and data analytics for sustainability disclosure review
- Internal control over sustainability reporting
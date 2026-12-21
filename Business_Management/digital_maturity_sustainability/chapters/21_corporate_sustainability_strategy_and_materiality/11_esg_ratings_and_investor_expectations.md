## ESG Ratings and Investor Expectations


### Overview

An **ESG rating** is a standardized assessment of an organization's environmental, social and governance characteristics, risks or performance, produced by a third-party provider using a defined methodology and sold or distributed to users such as investors, lenders, customers and the rated companies themselves. **Investor expectations** are the broader set of disclosures, governance practices, targets and behaviors that capital providers look for when allocating capital, voting shares, pricing credit or engaging with management. Ratings are one input into those expectations, and a heavily scrutinized one.

Treating the two together matters because:

- Ratings and data products shape **index inclusion, fund eligibility, loan pricing and supplier selection**, so they have real commercial consequences, even though they are imperfect measures.
- Investor expectations are **heterogeneous and shifting**. A company needs a stable, materiality-anchored position and not a reactive response to each rater or each investor.
- The regulatory environment for ESG rating providers is changing, notably in the EU.
- Credible performance and disclosure improve outcomes across all audiences, while score-chasing without substance creates greenwashing risk.

**Key Points**

- ESG ratings are **opinions based on methodology**, not measurements of a single objective quantity. Different providers measure different things in different ways.
- Provider scores **diverge substantially**. Berg, Kölbel and Rigobon (2022) found an average correlation of about 0.54 across six major providers, compared with about 0.99 between two major credit rating agencies. The divergence came mainly from measurement differences, then scope, and least from weighting.
- Rating outcomes depend heavily on **disclosure quantity and quality**, so a disclosure gap often looks like a performance gap.
- Investor expectations center on **financially material, decision-useful, consistent and verifiable** information. Their emphasis varies by investor type, region and mandate.
- The best strategy is to **improve the underlying performance and the evidence**, track a prioritized set of ratings, correct factual errors, and engage investors directly with an integrated equity story.

### Core Concepts and Vocabulary

| Term | Definition |
| --- | --- |
| ESG rating | A standardized assessment of ESG characteristics or risks of an entity, instrument or product, produced with a methodology and provided to third parties |
| ESG score | Often a numeric output (for example 0 to 100) from a rating or data provider. The terms "score" and "rating" are used loosely |
| ESG risk rating | Measures exposure to, and management of, financially relevant ESG risks (a risk lens) |
| ESG performance rating | Measures how well an entity performs on sustainability criteria relative to peers or an absolute standard (a performance lens) |
| Impact rating | Assesses effects of the entity on people and the environment (an impact lens) |
| Absolute vs. relative scoring | Absolute scores compare against fixed reference points. Relative scores compare against industry peers, so a score can change when peers change |
| Key issues / themes | The industry-specific topics a provider selects and weights (for example carbon emissions for utilities, data privacy for software firms) |
| Controversy / incident screening | Adjustments or flags based on news and legal events indicating adverse impacts |
| ESG data provider | Supplies raw or normalized indicators. It may or may not publish a rating |
| ESG index | A benchmark whose constituents are selected or weighted using ESG criteria, often built on ratings |
| Questionnaire-based assessment | Rating based on company-submitted answers and evidence (for example CDP, S&P Global CSA, EcoVadis) |
| Stewardship | Investor use of rights and influence (engagement, voting) to protect and enhance long-term value |
| Fiduciary duty | Legal duty of investment decision-makers to act in the interests of beneficiaries, interpreted differently across jurisdictions |
| Double materiality | Assessment covering financial materiality (effects on the entity) and impact materiality (effects of the entity on people and the environment) |

### Rating and Data Provider Landscape

The table gives representative examples. Scales, names, ownership and methods change, so verify the current methodology documents of each provider. [Unverified]

| Provider / product | Orientation | Typical output | Typical inputs |
| --- | --- | --- | --- |
| MSCI ESG Ratings | Risk and management of financially relevant issues, industry-relative | Letter scale from AAA (leader) to CCC (laggard) | Public disclosures, regulatory data, controversies, alternative data |
| Sustainalytics ESG Risk Ratings (Morningstar) | Unmanaged ESG risk, absolute | Risk score where lower is better, with categories from negligible to severe | Public disclosures, media, company engagement |
| S&P Global Corporate Sustainability Assessment (CSA) | Performance, questionnaire-based, industry-specific | Score from 0 to 100, relative percentile within industry | Company questionnaire responses and documentation, public data |
| ISS ESG Corporate Rating | Performance, relative to industry | Alphabetical scale with "Prime" status thresholds | Public disclosures, questionnaires, media screening |
| FTSE Russell ESG Ratings | Exposure and management | Score on a 0 to 5 scale | Public disclosures |
| CDP | Disclosure and performance on climate, water, forests | Letter scores from A (leadership) down to D-, with F for non-response | Annual company questionnaires |
| EcoVadis | Supplier sustainability, customer-driven | Score out of 100 with medal tiers | Questionnaire and documents, verified by analysts |
| Bloomberg ESG disclosure scores | Disclosure breadth | Disclosure score | Public data fields |
| LSEG ESG scores | Performance and controversies | Score from 0 to 100 | Public disclosures |

Credit rating agencies also publish ESG relevance or credit impact indicators. These describe how ESG factors affect credit analysis and are different from standalone ESG ratings.

### How Ratings Are Built

Most providers follow a similar pipeline:

1. **Universe and industry classification:** group companies into peer sets.
2. **Key issue selection and weighting:** identify material issues per industry, and assign weights, sometimes informed by frameworks such as SASB.
3. **Indicator collection:** gather data from disclosures, questionnaires, regulators, media and alternative data. Missing data is imputed, penalized or modeled.
4. **Scoring:** convert indicators into issue-level scores using thresholds, rules or models.
5. **Aggregation and adjustment:** combine into pillar and overall scores, apply controversy adjustments, and normalize against peers.
6. **Review and publication:** quality checks, optional company review windows, and periodic updates.

A generic aggregation for company $i$ with provider $p$:

$$R_i^{p} = \sum_{k \in K_p} w_k^{p} \, m_{ik}^{p}$$

where $K_p$ is the set of key issues in provider $p$'s scope, $w_k^{p}$ is the weight of issue $k$, and $m_{ik}^{p}$ is the measured score of company $i$ on issue $k$. The three sources of divergence correspond to differences in **scope** ($K_p$), **weights** ($w_k^p$) and **measurement** ($m_{ik}^p$).

Industry-relative normalization of a score uses a standardized value:

$$z_i = \frac{R_i - \mu_I}{\sigma_I}$$

with industry mean $\mu_I$ and standard deviation $\sigma_I$. A relative rating can fall even when a company improves in absolute terms if peers improve faster, and it can rise if peers deteriorate.

To compare providers, convert each rating to a common 0 to 1 scale with orientation aligned so that higher always means better. For a provider where lower is better, such as a risk score $x$ with an assumed cap $x_{max}$:

$$\tilde{R} = 1 - \frac{\min(x, x_{max})}{x_{max}}$$

The choice of cap is arbitrary, and rank-based comparisons avoid some of this distortion.

### Why Ratings Diverge

| Source | Explanation | Example |
| --- | --- | --- |
| Scope | Providers include different attributes | One covers lobbying and tax, another does not |
| Measurement | Same attribute measured with different indicators or treatment of missing data | Employee turnover versus training hours as a proxy for human capital |
| Weighting | Different importance placed on issues | Carbon weighted heavily by one provider, governance by another |
| Rater effect | A positive overall impression influences scores on individual items (a "halo" effect) | Strong governance scores lifting environmental scores |
| Disclosure bias | Ratings reward disclosure, so larger, better-resourced firms often score higher | Large firms with extensive reporting outscore equally capable small firms |
| Timing and methodology change | Methods and update cycles differ | A methodology revision shifts a whole sector |
| Relative vs. absolute design | Peer-relative scores respond to peer changes | Score drops after peer improvements |

A practical consequence is that **a rating is a diagnostic signal, not an authoritative verdict**. Divergence across providers should prompt investigation of the underlying evidence, not averaging into a false precision. The empirical link between ESG ratings and financial performance or cost of capital is mixed and depends on region, period, rating and method, so avoid claiming a fixed effect size. [Unverified]

### Regulation of ESG Ratings

#### EU ESG Ratings Regulation

- Regulation (EU) 2024/3005 applies directly in all EU member states from 2 July 2026, and from that date ESG ratings may generally only be provided and published in the EU by regulated providers. EU-established providers need ESMA authorization, while small providers can use a three-year transition rule and initially only register. [fma](https://www.fma.gv.at/en/?p=41399150)[fma](https://www.fma.gv.at/en/?p=41399150)
- Providers already operating in the EU on 2 January 2025 had to notify ESMA by 2 August 2026 if they wished to continue, and must apply for authorization or recognition within four months of 2 July 2026, or cease EU activities. That places the application deadline at 2 November 2026. [charlesrussellspeechlys](https://www.charlesrussellspeechlys.com/en/insights/expert-insights/dispute-resolution/2026/eu-esg-ratings-regulation-what-providers-need-to-know-ahead-of-the-july-2026-deadline/)
- Non-EU providers can be covered through recognition (requiring an EU legal representative and submission to ESMA oversight) or through endorsement of ratings by an ESMA-authorized EU provider in the same group. [onestopesg](https://onestopesg.com/esg-resources/eu-esg-rating-regulation-live)
- Providers must avoid conflicts of interest, manage unavoidable ones and disclose them, and ESMA can require mitigation measures or cessation of conflicting activity. ESMA can inspect on site, suspend or withdraw authorization, issue public notices and impose fines. [onestopesg](https://onestopesg.com/esg-resources/eu-esg-rating-regulation-live)[matheson](https://www.matheson.com/insights/esg-ratings-a-significant-development/)
- As of the start of application, no providers had yet been authorized, and on 1 July 2026 ESMA issued a statement confirming that third parties such as fund managers may continue to publish or distribute ratings from existing but not-yet-authorized providers during the transitional period. [mondaq](https://www.mondaq.com/esg-ratings-regulation-key-considerations-for-eu-fund-managers/1816486)
- Internal ESG scoring models, portfolio-level sustainability analytics and disclosure-driven metrics generated under other regimes are not treated as "ESG ratings" under the Regulation. [stibbe](https://www.stibbe.com/publications-and-insights/esg-ratings-and-new-eu-supervision-as-of-2-july-2026)

The status of individual providers changes through the transition, so check ESMA's public register before relying on or advertising a rating in the EU. [Unverified for the position after early July 2026]

Practical implications for rated companies:

- Inventory every ESG rating used in investor materials, websites, sales decks and tenders, and confirm each provider's authorization or recognition path.
- Expect more **methodology transparency** from providers, which helps in diagnosing gaps.
- Use the conflict-of-interest provisions as a prompt to review any purchase of advisory services from a rating provider that also rates the company.

#### Other Initiatives

- **IOSCO recommendations (2021)** on ESG ratings and data providers: transparency of methodologies, management of conflicts, and engagement with rated entities.
- **UK:** the FCA has consulted on rules for ESG ratings providers, and an industry code of conduct for ESG ratings and data product providers exists on a voluntary basis. [Unverified for current status]
- **Fund naming and labeling rules** (for example ESMA guidelines on ESG-related fund names) influence which ratings and criteria asset managers use for exclusions and thresholds.

### Investor Landscape

| Investor type | Primary use of ESG information | Typical expectations of companies |
| --- | --- | --- |
| Asset owners (pension funds, sovereign funds, insurers, endowments) | Long-horizon risk and return, beneficiary mandates, stewardship policies | Board accountability, climate and nature risk management, human capital, transparent reporting |
| Active asset managers | Integration into valuation and security selection; engagement | Material ESG issues linked to strategy, financial effects, comparable metrics |
| Passive and index managers | Stewardship through voting and engagement; index rules based on ratings or exclusions | Governance basics, disclosure, responsiveness to votes |
| Banks and lenders | Credit assessment, sustainability-linked loans, financed emissions | Borrower emissions and transition data, KPI integrity, covenant compliance |
| Insurers | Underwriting and investment | Physical risk data, controls, governance |
| Credit rating agencies | ESG factors in credit analysis | Evidence on risk management, liabilities, transition costs |
| Proxy advisors | Voting recommendations or research | Policy-based criteria on governance, pay, shareholder proposals |
| Customers and supply chain buyers | Supplier selection and scorecards | Questionnaire responses, certifications, ratings such as EcoVadis |
| Activist and civil-society investors | Pressure on strategy and conduct | Targeted demands, public campaigns, resolutions |

### Investor Expectation Themes

| Theme | What investors typically look for | Evidence that helps |
| --- | --- | --- |
| Material ESG integration | Link between material issues, strategy, risk and financial performance | Materiality assessment, risk register linkage, financial effects disclosure |
| Governance and oversight | Independent, skilled board; clear accountability; remuneration alignment | Board and committee charters, skills matrix, incentive design, voting results |
| Climate | Targets, transition plan, capex alignment, Scope 3 approach, scenario analysis | Validated targets where applicable, transition plan, capex tagging, scenario results |
| Nature and water | Dependencies, priority locations, targets for land and freshwater | Location data, commodity traceability, risk assessment |
| Human capital and supply chain | Safety, retention, fair pay, human rights due diligence, supplier standards | Outcome metrics, audits, remediation records, grievance data |
| Data quality and assurance | Consistent, comparable, assured metrics | Metric dictionary, controls, assurance statements |
| Disclosure alignment | Reporting aligned with IFRS S1/S2, SASB, ESRS, GRI | Cross-reference index, consistent boundaries |
| Technology governance | AI oversight, cybersecurity, privacy | Policy, incident disclosure, board oversight |
| Consistency and integrity | Claims match actions, including lobbying and political spending | Alignment review, responses to controversies |

#### Current Dynamics

Investor positions are **fragmenting**, with notable divergence between the US and the EU and UK, so a company with multinational ownership should expect contrasting messages.

- A US executive order of 11 December 2025 directed the SEC, FTC and Department of Labor to review the rules governing proxy advisors, arguing that their ESG and DEI-related policies conflict with fiduciary duties. In response, ISS introduced a recommendation-free research option, and Glass Lewis plans to drop its house policy from 2027. [harvard](https://corpgov.law.harvard.edu/2026/01/page/3/)
- For 2026, ISS evaluates shareholder proposals on climate change and GHG emissions, diversity, human rights and political contributions case by case, instead of generally recommending support. [harvard](https://corpgov.law.harvard.edu/2026/01/09/new-year-new-proxy-voting-landscape/)
- Early 2026 ISS data indicated that traditional governance and environmental proposals were increasing while anti-ESG proposals declined, and that proxy decision-making was becoming more fragmented. [bclplaw](https://www.bclplaw.com/en-US/events-insights-news/iss-identifies-early-trends-in-2026-proxy-season.html)
- BlackRock's 2026 US stewardship guidelines emphasize long-term financial value and take a more pragmatic tone on environmental policies, while climate-related disclosure remains part of its expectations. The guidelines state that proxy research informs its analysis but does not determine voting outcomes. [governance-intelligence](https://www.governance-intelligence.com/boardroom/material-focus-blackrock-refocuses-its-2026-voting-stance-tumultuous-proxy-landscape)
- In the EU and UK, expectations are shaped by regulated disclosure (ISSB-based or ESRS-based regimes, with scope under revision), supervisory expectations on financial institutions, and fund labeling rules. EU scope for CSRD reporting has been narrowed, but investors can still request the same information voluntarily. [Unverified for national transposition]

A robust response is to anchor the equity story in **financially material, evidence-backed information**, maintain consistent disclosures, and tailor engagement to each investor's stated policy.

### How Investors Use ESG Information

| Approach | Description | Role of ratings |
| --- | --- | --- |
| Integration | ESG factors considered in valuation and risk models alongside financial analysis | Input, often alongside proprietary analysis |
| Negative screening / exclusions | Excluding sectors or conduct (for example controversial weapons, thermal coal thresholds) | Revenue and involvement data, controversy flags |
| Best-in-class / positive screening | Selecting leaders within each sector | Relative ratings drive eligibility |
| Thematic investing | Targeting themes such as energy transition or water | Revenue alignment data, taxonomy mapping |
| Engagement | Dialogue with management to change practice | Ratings highlight discussion topics, but engagement is typically based on issue-specific analysis |
| Voting | Using proxy votes to support or oppose directors and proposals | Own policies, proxy research |
| Lending and credit | ESG-linked margins, covenants, credit analysis | KPIs, borrower data, credit-focused ESG factors |

Sustainability-linked loans and bonds tie financial terms to **KPIs and sustainability performance targets**. Investors expect the KPIs to be material, ambitious, externally verifiable and consequential, consistent with market principles for such instruments.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="100%" role="img" aria-label="ESG information flow between companies, providers and investors (svg_diagram)">

<text x="430" y="28" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="`#264653`">ESG Information Flow (svg_diagram)</text>

<rect x="20" y="90" width="170" height="90" rx="8" fill="`#e9f5db`" stroke="`#264653`" stroke-width="1.5" />

<text x="105" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#264653`">Company</text>

<text x="105" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">Reports, filings,</text>

<text x="105" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">questionnaires</text>

<rect x="235" y="90" width="170" height="90" rx="8" fill="`#cfe8f3`" stroke="`#264653`" stroke-width="1.5" />

<text x="320" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#264653`">Rating and</text>

<text x="320" y="143" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#264653`">data providers</text>

<text x="320" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">Methodology, scores</text>

<rect x="450" y="90" width="170" height="90" rx="8" fill="`#fde8c8`" stroke="`#264653`" stroke-width="1.5" />

<text x="535" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#264653`">Investors and</text>

<text x="535" y="143" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#264653`">lenders</text>

<text x="535" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">Analysis, mandates</text>

<rect x="665" y="90" width="175" height="90" rx="8" fill="`#f4d6d6`" stroke="`#264653`" stroke-width="1.5" />

<text x="752" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#264653`">Capital outcomes</text>

<text x="752" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">Allocation, pricing,</text>

<text x="752" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">voting, engagement</text>

<line x1="190" y1="135" x2="233" y2="135" stroke="`#264653`" stroke-width="2" marker-end="url(#arr)" />

<line x1="405" y1="135" x2="448" y2="135" stroke="`#264653`" stroke-width="2" marker-end="url(#arr)" />

<line x1="620" y1="135" x2="663" y2="135" stroke="`#264653`" stroke-width="2" marker-end="url(#arr)" />

<path d="M752 180 L752 250 L105 250 L105 182" fill="none" stroke="`#264653`" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />

<text x="430" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">Feedback: engagement, votes, data requests, cost of capital</text>

<path d="M535 90 L535 60 L320 60 L320 88" fill="none" stroke="`#264653`" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#arr)" />

<text x="430" y="52" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#264653`">Investors purchase and use ratings</text>

<text x="430" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#264653`">Disclosure quality affects the whole chain, so the company controls its own inputs</text>

</svg>

### Managing Ratings and Investor Relations

```mermaid
flowchart TD
    A["Map who uses which ratings and what investors ask"] --> B["Prioritize ratings and investor requests by influence and relevance"]
    B --> C["Gap analysis against rating criteria and investor policies"]
    C --> D{"Gap type?"}
    D -- "Performance gap" --> E["Fix root cause: policy, targets, controls, investment"]
    D -- "Disclosure gap" --> F["Improve evidence and public reporting"]
    D -- "Data error" --> G["Submit corrections with evidence to provider"]
    E --> H["Update disclosures and data pack"]
    F --> H
    G --> H
    H --> I["Submit questionnaires and review draft ratings"]
    I --> J["Engage investors with integrated equity story"]
    J --> K["Collect feedback, votes and rating changes"]
    K --> L["Review materiality and strategy"]
    L --> A
```

#### Step-by-Step Methodology

1. **Inventory and prioritize.** List all ratings, indices, questionnaires and investor data requests received. Estimate each one's influence using a simple priority index:

$$P_j = u_j \times a_j \times (1 - c_j)$$

where $u_j$ is the use or influence of rating or request $j$ (for example share of top shareholders, lenders or customers who use it), $a_j$ is how actionable the criteria are, and $c_j$ is the current coverage or performance (0 to 1). High priority means widely used, actionable and with a large gap. The index is a prioritization aid and the weights should be judged, not treated as precise. [Inference]

2. **Map criteria to the materiality assessment.** Focus on topics that are material to the business. Criteria that do not matter for the company's strategy can be addressed through disclosure rather than costly programs.
3. **Run a gap analysis.** Compare current performance and evidence against rating criteria and investor policies. Classify each gap as performance, disclosure, data error, or methodology mismatch.
4. **Fix the root cause.** Where the gap is real (for example no board oversight of climate, no supplier due diligence, weak safety performance), address it with policy, controls, targets and resources. Where it is disclosure, publish accurate, structured evidence. Where it is a provider error, submit a correction with documentation.
5. **Manage the questionnaire load.** Maintain one **master data pack** with approved answers and evidence, and reuse it across questionnaires. Decline or deprioritize low-value requests where policy allows.
6. **Review draft ratings and reports.** Use any factual-accuracy review window, record the evidence supplied, and track provider responses. Do not attempt to negotiate scores. Challenge facts and methodology application.
7. **Engage investors.** Prepare an integrated narrative covering strategy, materiality, risks, targets, progress and setbacks. Tailor to each investor's published policy. Document questions, commitments and follow-up.
8. **Close the loop.** Track rating movements, voting outcomes and feedback, and feed them into strategy and disclosure reviews.

#### Rating Readiness Matrix

| Typical criteria area | Common indicators raters seek | Typical evidence |
| --- | --- | --- |
| Climate | GHG inventory (Scopes 1, 2, 3), targets, transition plan, energy and renewable share | Verified inventory, target documentation, capex alignment |
| Environment (other) | Water withdrawal, waste, pollution incidents, biodiversity policy | Site data, permits, incident logs, nature risk assessment |
| Human capital | Safety rates, turnover, training, pay equity, engagement | HR system data, policy, audit evidence |
| Supply chain | Supplier code, assessment coverage, audits, remediation | Supplier register, assessment records |
| Product and customers | Product safety, data privacy, cybersecurity, responsible marketing | Policies, certifications, incident disclosures |
| Governance | Board independence and skills, committee structure, pay design, audit independence, ethics and anti-corruption, tax transparency | Charters, proxy statement, codes, training records |
| Controversies | Legal cases, accidents, regulatory actions | Response record, remediation, board oversight |

### Digital Enablers

- **ESG data hub:** a governed repository of metrics with owner, definition, boundary, method, source and approval status. One dataset feeds disclosures, rating submissions and investor packs.
- **Provider tracker:** register of ratings and requests, deadlines, owners, submitted evidence, score history and correction requests.
- **Criteria mapping:** machine-readable mapping of rating questions and investor policies to internal metrics, to find gaps and reuse answers.
- **Document and evidence management:** version-controlled policies, certificates and data with audit trails.
- **Analytics:** normalization, dispersion and peer comparison, as in the example below.
- **Controls:** consistency checks so that figures submitted to raters match published reports and assurance scope.

**Example**

A Python script that normalizes four providers' outputs for five peer companies (invented data) to a common 0 to 1 scale, then calculates cross-provider dispersion and rank correlations to flag companies and providers that need investigation.

```python
import pandas as pd
import numpy as np

msci_scale = {"CCC": 0, "B": 1, "BB": 2, "BBB": 3, "A": 4, "AA": 5, "AAA": 6}
cdp_scale = {"D-": 0, "D": 1, "C-": 2, "C": 3, "B-": 4, "B": 5, "A-": 6, "A": 7}

raw = pd.DataFrame({
    "company": ["Alpha", "Beta", "Gamma", "Delta", "Epsilon"],
    "msci": ["A", "AA", "BBB", "BB", "AAA"],
    "sustainalytics_risk": [18.0, 31.0, 24.0, 36.0, 12.0],   # lower is better
    "csa": [70, 48, 74, 38, 80],                              # 0-100, higher is better
    "cdp": ["B", "A-", "A", "C", "B-"],
}).set_index("company")

norm = pd.DataFrame(index=raw.index)
norm["msci"] = raw["msci"].map(msci_scale) / 6
norm["sustainalytics"] = 1 - raw["sustainalytics_risk"].clip(upper=50) / 50
norm["csa"] = raw["csa"] / 100
norm["cdp"] = raw["cdp"].map(cdp_scale) / 7

summary = pd.DataFrame({
    "composite": norm.mean(axis=1),
    "dispersion": norm.std(axis=1),        # sample standard deviation across providers
})
summary["flag"] = np.where(summary["dispersion"] > 0.15, "review", "")

rank_corr = norm.corr(method="spearman")
pairs = rank_corr.values[np.triu_indices_from(rank_corr, k=1)]

print(summary.round(2))
print(rank_corr.round(2))
print(f"Mean pairwise rank correlation: {pairs.mean():.2f}")
```

**Output**

Values are rounded and the layout may differ slightly by environment.



```
         composite  dispersion    flag
company
Alpha         0.68        0.03
Beta          0.64        0.24  review
Gamma         0.69        0.23  review
Delta         0.36        0.06
Epsilon       0.78        0.18  review
```



```
                msci  sustainalytics   csa   cdp
msci            1.00            0.70  0.60  0.10
sustainalytics  0.70            1.00  0.90  0.10
csa             0.60            0.90  1.00  0.30
cdp             0.10            0.10  0.30  1.00
Mean pairwise rank correlation: 0.45
```

Beta, Gamma and Epsilon show high dispersion, so the team compares the underlying indicators. CDP diverges from the other providers, which is plausible because it measures climate disclosure and performance only. Dispersion is a prompt for investigation and not a measure of which rating is correct. With only five companies and four providers, correlations are unstable and illustrative only. [Inference]

### Worked Scenario

**Example**

A listed European packaging manufacturer with 7,000 employees sees mixed signals: a strong MSCI-style rating, a weak CDP score, and an investor letter asking for a climate transition plan and supplier due diligence evidence.

1. **Inventory:** the investor relations (IR) and sustainability teams list 11 ratings and 40 recurring questionnaires, and rank them by influence. Four ratings and two customer scorecards account for most use by key shareholders and customers.
2. **Gap analysis:** the CDP gap is a disclosure gap (no Scope 3 category breakdown, no board oversight description). The investor request reveals a performance gap (no formal supplier assessment program).
3. **Fix root causes:** the company adopts a supplier assessment program covering high-risk categories, completes a Scope 3 screening, and documents board committee oversight of climate.
4. **Master data pack:** one approved dataset and evidence library replaces repeated manual responses.
5. **Provider engagement:** the team reviews a draft rating report and submits evidence for two factual errors (a facility count and a safety statistic).
6. **Regulatory check:** the team confirms which providers have notified or applied to ESMA and updates marketing language that cited ratings.
7. **Investor engagement:** the CFO and CSO present a transition plan summary, capex alignment, targets and a candid account of Scope 3 data limits. Questions and commitments are logged.
8. **Review:** rating changes, voting results and feedback are reviewed at the sustainability steering committee, and findings feed back into the materiality update.

### Maturity Model

An illustrative progression synthesized for teaching purposes. [Inference]

| Level | Description | Evidence |
| --- | --- | --- |
| 1. Reactive | Responds to questionnaires ad hoc; no priority; high duplication | Multiple uncoordinated teams; inconsistent answers |
| 2. Coordinated | Central inventory and master answers; basic gap tracking | Provider tracker; shared evidence library |
| 3. Strategic | Ratings prioritized by influence; criteria mapped to materiality; root-cause fixes | Priority index; gap closure plans; correction process |
| 4. Integrated | Ratings, disclosure, investor engagement and governance linked; assured data | Single data hub; IR and sustainability joint plan; assurance on key metrics |
| 5. Leading | Anticipates methodology and regulatory change; transparent, consistent narrative; collaborates on standards | Stable multi-year disclosure; constructive provider and investor dialogue |

### Measuring Effectiveness

| Indicator | Why it matters |
| --- | --- |
| Number of ratings and requests tracked and prioritized | Tests control of the portfolio |
| Time spent on questionnaires (hours per year) | Tests efficiency and reuse |
| Share of data errors corrected and accepted by providers | Tests factual accuracy of external profiles |
| Cross-provider dispersion and trend | Tests how consistent the external picture is |
| Share of top shareholders engaged on ESG topics | Tests coverage |
| Share of investor commitments closed on time | Tests follow-through |
| Voting support on say-on-pay, directors and ESG proposals | Tests investor confidence |
| Consistency between submitted data and published reports | Tests data integrity |

### Common Pitfalls

- **Score-chasing:** optimizing for rating criteria instead of material issues, which can divert resources and create greenwashing risk.
- **Treating one rating as truth:** ignoring methodology, scope and peer-relativity, and so misreading changes.
- **Inconsistent numbers:** different values in questionnaires, annual reports and investor decks create credibility and assurance issues.
- **Over-disclosure without substance:** volume of disclosure is rewarded by some raters, but investors penalize unsupported claims.
- **Ignoring controversies:** a single serious incident can outweigh years of policy work in rating adjustments and investor sentiment.
- **Over-reliance on paid advisory services from raters:** can create perceived or actual conflicts, and regulators now scrutinize provider independence.
- **One-size-fits-all investor messaging:** investors differ by mandate, region and stewardship policy, particularly given the divergence between US and European practice.
- **Ignoring regulation of providers:** citing ratings from providers whose regulatory status is unclear in a given market.
- **No feedback loop:** failing to translate ratings and investor feedback into strategy, targets and governance changes.

**Conclusion**

ESG ratings and investor expectations form part of a single information system between a company and its capital providers. Ratings are useful but imperfect opinions that diverge widely, so they should be used as diagnostics, with priority given to the few that matter to key stakeholders. Durable results come from fixing underlying performance, publishing consistent and verifiable evidence, correcting errors, and engaging investors with a materiality-anchored narrative. The environment is changing quickly: EU rating providers are moving under ESMA supervision, and proxy advisor and investor stewardship policies in the US are shifting, so companies should maintain a small, well-governed data and engagement capability and not rely on any single provider's or investor's current stance.

**Next Steps**

- Build an inventory of all ratings, indices, questionnaires and investor requests, and rank them with a priority index.
- Check the ESMA register and provider statements to confirm the regulatory status of each rating used in EU communications.
- Map the top rating criteria and investor policies to the materiality assessment and internal metrics, and close the highest-value gaps.
- Create a master data pack and evidence library with owners, versions and approval workflow.
- Prepare an integrated investor narrative with a consistent metric set, and schedule engagement with the top holders and lenders.
- Establish a quarterly review of rating movements, dispersion, votes and feedback with the sustainability steering committee.

**Related Topics**

- ESG rating methodologies and key issue weighting
- EU ESG Ratings Regulation and ESMA supervision
- IFRS S1 and S2 as a basis for investor-focused disclosure
- Double materiality assessment and investor materiality
- Stewardship codes, proxy voting and shareholder engagement
- Sustainability-linked loans and bonds: KPI and SPT design
- ESG data governance, assurance and internal controls
- CDP, EcoVadis and supplier sustainability scorecards
- Fund labeling, SFDR and investor product classification
- Greenwashing risk and substantiation of sustainability claims
- ESG data convergence for private markets
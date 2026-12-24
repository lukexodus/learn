## Executive Remuneration and Sustainability Linkage


### Overview

**Executive remuneration and sustainability linkage** means tying part of senior executives' pay (annual bonus, long-term incentives, or both) to measurable environmental, social, and governance (ESG) outcomes, so that leadership incentives match the organisation's sustainability strategy. In digitally maturing organisations the link also covers digital-era outcomes such as cyber-resilience, data stewardship, energy-efficient IT, and the reliability of the sustainability data itself.

**Key Points**

- Pay is a governance lever that signals what the board treats as strategically material.
- The link is built from three decisions: which pay element carries ESG exposure, which KPIs are used, and how targets and payout curves are calibrated.
- Credibility depends on data integrity: if KPI data cannot be traced, controlled, and assured, the link is weak however well it is designed.
- The aim is to avoid both "ESG-washing" (soft, symbolic targets) and perverse incentives (metric gaming).

**Refresher on dependent concepts**

- **Double materiality:** assessing sustainability topics both for their financial impact on the company and for the company's impact on people and the environment.
- **Scope 1/2/3 emissions:** direct emissions, purchased-energy emissions, and value-chain emissions, respectively.
- **Say-on-pay:** a shareholder vote on a company's executive pay policy and/or pay report.
- **Remuneration Committee (RemCo):** the board committee that designs and approves executive pay.

### Rationale and Theoretical Basis

| Perspective | Argument for linkage | Main critique |
| --- | --- | --- |
| Agency theory | Incentives align self-interested managers with long-term stakeholder and shareholder value | Managers may game the metrics |
| Stakeholder theory | Pay should reward value to employees, communities, and the environment, not only investors | Trade-offs between stakeholders are hard to weight |
| Risk management | ESG KPIs push attention to climate, safety, cyber, and ethics risks | Risks may be rewarded only partially, or after the fact |
| Signalling and legitimacy | Visible linkage tells investors and regulators the commitments are serious | Risk of symbolic or low-weight "tick-box" adoption |

[Unverified] Empirical studies on whether ESG-linked pay improves ESG outcomes are mixed. Results vary with metric quality, weighting, and the rigour of target setting.

### Executive Pay Architecture

| Element | Horizon | Typical ESG treatment |
| --- | --- | --- |
| Base salary | Fixed | Not linked, but benchmarked against the wider workforce |
| Short-term incentive (STI / annual bonus) | 1 year | ESG scorecard section, gate, or modifier |
| Long-term incentive (LTI / performance shares) | 3–5 years | ESG weighting in vesting conditions, usually for multi-year goals (e.g. emissions intensity) |
| Deferral and holding requirements | Multi-year | Extends exposure to long-term consequences |
| Malus and clawback | Post-award | Reduce or recover pay after ESG failures (serious safety, compliance, or reporting breaches) |

### Linkage Mechanisms

1. **Weighted scorecard:** ESG metrics carry explicit weights within the STI or LTI, as in the formula below.
2. **Modifier:** a multiplier (e.g. 0.8×–1.2×) applied to a financially determined payout, based on overall ESG performance.
3. **Gate or underpin:** a minimum ESG or conduct condition (e.g. no fatal incident, no major regulatory breach) that must be met before any payout.
4. **Standalone ESG LTI tranche:** a separate vesting condition tied to multi-year transition goals.
5. **Discretionary adjustment:** RemCo judgement, disclosed and justified, to correct outcomes that ignore material ESG events.

### Scorecard and Payout Mathematics

**Weighted scorecard.** Let $B$ be the target bonus (base salary × target percentage), $w_i$ the weight of KPI $i$ with $\sum_{i=1}^{n} w_i = 1$, and $p_i$ the payout factor for KPI $i$:

$$S = \sum_{i=1}^{n} w_i \, p_i, \qquad \text{Payout} = B \cdot S$$

**Modifier form.** With an ESG score $S_{ESG} \in [0,1]$ and a bounded multiplier:

$$M = M_{min} + (M_{max} - M_{min}) \cdot S_{ESG}, \qquad \text{Payout} = B_{fin} \cdot M$$

**Piecewise-linear payout curve.** For a measured result $x$ with threshold $x_{th}$, target $x_{t}$, and maximum $x_{max}$, and payout factors $v_{th}$, $v_{t}$, $v_{max}$:

$$p(x)=
\begin{cases}
0 & x < x_{th}\\
v_{th} + (v_t - v_{th})\dfrac{x - x_{th}}{x_t - x_{th}} & x_{th} \le x < x_t\\
v_t + (v_{max} - v_t)\dfrac{x - x_t}{x_{max} - x_t} & x_t \le x \le x_{max}\\
v_{max} & x > x_{max}
\end{cases}$$

**Carbon intensity metric.** With emissions $E_{S1+S2}$ (tCO₂e) and revenue $R$ (USD million):

$$CI = \frac{E_{S1+S2}}{R}, \qquad \Delta = \frac{CI_{base} - CI_{t}}{CI_{base}}$$

**Effective ESG exposure.** The share of total target pay that depends on ESG outcomes:

$$\text{ESG share} = \frac{w^{STI}_{ESG}\cdot STI_{target} + w^{LTI}_{ESG}\cdot LTI_{target}}{\text{Total target pay}}$$

**Internal equity metric (social dimension).** The CEO pay ratio compares CEO pay with the median employee's pay:

$$R_{pay} = \frac{P_{CEO}}{\operatorname{median}(P_{employees})}$$

### KPI Design

A good KPI is **material** (from the double materiality assessment), **measurable**, **attributable** to executive decisions, **time-bound**, **stretching** (set against a baseline and science-based or strategic pathway), and **auditable**.

| Dimension | Example KPIs | Notes |
| --- | --- | --- |
| Environmental | Scope 1+2 absolute or intensity reduction, renewable energy share, energy and water intensity, waste diversion | Prefer multi-year LTI for transition metrics |
| Social | Total recordable incident rate, engagement score, gender and pay-equity indicators, training hours, supply-chain labour audits | Safety is often a gate as well as a KPI |
| Governance | Ethics and compliance outcomes, whistleblowing resolution time, board diversity, tax and political-engagement transparency | Often a gate or malus trigger |
| Digital maturity and sustainability | Cybersecurity incident severity and recovery time, data privacy compliance, ESG data quality and assurance results, data-centre PUE, cloud workload carbon intensity, e-waste reuse rate, workforce digital-skills coverage | Reward both digital value creation and digital risk and footprint control |

**Pitfalls**

- **Too many KPIs:** diluting each one's weight and signalling lack of priorities.
- **Low weighting:** an ESG weight of a few percent is unlikely to change behaviour [Inference].
- **Soft targets:** goals already on track to be achieved, or baselines reset after the fact.
- **Double-dipping:** rewarding the same outcome in both the STI and LTI.
- **Uncontrollable metrics:** outcomes executives cannot influence, which reduce incentive strength.
- **Perverse incentives:** e.g. a narrow emissions target met by outsourcing emitting activities.
- **Opaque disclosure:** no stated targets, weights, or outcomes in the remuneration report.

### Governance and Data Integrity

- **Committee roles:** the RemCo owns pay design; a sustainability, audit, or risk committee validates KPI relevance and data reliability; joint sessions reduce blind spots.
- **Independent advice:** use independent remuneration and sustainability advisers, and disclose them.
- **Digital KPI data pipeline:** an ESG data platform with source-system integration, automated calculations, lineage and audit trail, role-based access, and change logs.
- **Internal controls:** documented methodologies, reconciliations, segregation of duties, and management sign-off over KPI data, analogous to controls over financial reporting.
- **Assurance:** limited or reasonable external assurance on the KPIs that drive pay, so that payouts rest on verified numbers.
- **Discretion protocol:** pre-defined conditions for RemCo adjustments, with disclosed rationale.
- **Shareholder engagement:** consult major investors on new ESG metrics and respond to say-on-pay results.

**Diagram: Lifecycle of the linkage**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 285" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Executive Pay–Sustainability Linkage Lifecycle (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Pay–Sustainability Linkage Lifecycle (svg_diagram)</text>
<rect x="30" y="60" width="210" height="60" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="135" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">1. Strategy &amp; Materiality</text>
<text x="135" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">double materiality, digital goals</text>
<rect x="275" y="60" width="210" height="60" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="380" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">2. KPI Selection</text>
<text x="380" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">E, S, G and digital metrics</text>
<rect x="520" y="60" width="210" height="60" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="625" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">3. Target Calibration</text>
<text x="625" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">threshold, target, maximum</text>
<rect x="520" y="180" width="210" height="60" rx="8" fill="#eaf6ea" stroke="#3f8a3f" />
<text x="625" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">4. Measurement &amp; Assurance</text>
<text x="625" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">data lineage, controls, audit</text>
<rect x="275" y="180" width="210" height="60" rx="8" fill="#eaf6ea" stroke="#3f8a3f" />
<text x="380" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">5. RemCo Review &amp; Payout</text>
<text x="380" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">judgement, malus, clawback</text>
<rect x="30" y="180" width="210" height="60" rx="8" fill="#eaf6ea" stroke="#3f8a3f" />
<text x="135" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">6. Disclosure &amp; Engagement</text>
<text x="135" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">pay report, say-on-pay vote</text>
<line x1="240" y1="90" x2="273" y2="90" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="485" y1="90" x2="518" y2="90" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="625" y1="120" x2="625" y2="178" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="210" x2="487" y2="210" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="275" y1="210" x2="242" y2="210" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<path d="M30 210 H12 V90 H28" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="380" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Dashed arrow: shareholder feedback and lessons learned reshape next cycle's strategy and KPIs</text>
</svg>

**Diagram: Governance and payout decision flow**

```mermaid
flowchart TD
    A["Board strategy and risk appetite"] --> B["Sustainability or Audit Committee validates KPIs"]
    B --> C["Remuneration Committee designs pay"]
    C --> D["Annual bonus scorecard"]
    C --> E["Long-term incentive plan"]
    F["Digital ESG data platform"] --> G["Internal controls and external assurance"]
    G --> H["Verified KPI outcomes"]
    H --> I{"Gate: safety, compliance, ethics met?"}
    D --> I
    E --> I
    I -- Yes --> J["Payout or vesting"]
    I -- No --> K["Reduce, defer, forfeit; apply malus or clawback"]
    J --> L["Remuneration report and shareholder vote"]
    K --> L
```

### Regulatory and Standards Landscape

Requirements change frequently; verify current status before relying on the points below.

- **EU Shareholder Rights Directive II (Directive (EU) 2017/828):** requires listed companies' remuneration policies to explain their contribution to long-term interests and sustainability, and variable pay criteria to include non-financial criteria where appropriate. It also provides for shareholder votes on the policy and report. The European Commission opened a consultation on revising this directive, with the review expected in the fourth quarter of 2026. A consultation on a possible revision of the Shareholder Rights Directive was launched, with a Q4 2026 expectation. [euronext](https://live.euronext.com/en/news/developments-related-omnibus-esrs-review-and-other-measures)
- **CSRD and ESRS:** the 2023 ESRS 2 includes a governance disclosure (GOV-3) on whether and how sustainability performance is integrated into incentive schemes, including the share of variable pay it determines. Omnibus I (Directive (EU) 2026/470) entered into force on 18 March 2026 and amended the CSRD and CSDDD. Reported effects include a substantial narrowing of CSRD scope and a large cut in mandatory datapoints. A draft delegated act with the revised ESRS was published on 6 May 2026 for consultation, and the revised standards apply by default to financial years starting on or after 1 January 2027, with an early-adoption option for some existing reporters. [Unverified] Whether and how the incentive-scheme disclosure is restructured in the final revised ESRS should be checked against the adopted text. [Italian Sustainable Investment Forum +2](https://live.euronext.com/en/news/developments-related-omnibus-esrs-review-and-other-measures)
- **IFRS S1 and S2 (ISSB):** S1 governance disclosures cover how remuneration policies relate to sustainability-related performance. S2 asks whether and how climate considerations are factored into executive pay, and the percentage of executive remuneration linked to them.
- **EU CSDDD:** the original text linked directors' variable pay to climate transition plan delivery in some cases. [Unverified] The scope and status of this provision after Omnibus I should be verified.
- **United States:** say-on-pay votes, CEO pay ratio disclosure, and pay-versus-performance disclosure apply. The latter is financial-performance-oriented, so ESG metrics appear in proxy statements through voluntary disclosure. [Unverified] The status of the SEC's 2024 climate disclosure rule should be checked, as it has faced litigation and a changed enforcement posture.
- **United Kingdom and other markets:** governance codes and investor guidelines generally expect ESG metrics in pay to be material, measurable, transparent, and not rewarding baseline compliance. Details vary by jurisdiction and investor.

### Maturity Model for the Linkage

| Level | Description | Typical traits |
| --- | --- | --- |
| 1. Ad hoc | No formal link | ESG discussed in narrative only |
| 2. Emerging | Small discretionary ESG component | Few KPIs, manual data, no assurance |
| 3. Defined | Weighted ESG scorecard in STI | Material KPIs, documented methodology, some assurance |
| 4. Integrated | ESG in STI and LTI with gates and malus | Automated data pipeline, assured KPIs, shareholder engagement |
| 5. Optimised | Dynamic, strategy-aligned linkage | Continuous KPI review, digital twins or analytics for target setting, cascade to wider management |

### Implementation Steps

1. Run or refresh the double materiality assessment and map material topics to executive accountabilities.
2. Shortlist KPIs and test each against the design criteria (material, measurable, attributable, auditable).
3. Decide the mechanism (scorecard, modifier, gate, LTI tranche) and weights; avoid duplicating KPIs across plans.
4. Set baselines, thresholds, targets, and maximums, with payout curves and a documented rationale.
5. Build or confirm the data pipeline, controls, and assurance scope before the performance period starts.
6. Define malus, clawback, and discretion rules in advance.
7. Engage with major shareholders, then publish policy and rationale.
8. After the period, verify outcomes, apply the gate, determine payouts, and disclose targets and results transparently.
9. Review effectiveness and refresh the KPIs for the next cycle.

**Example**

A listed manufacturer is digitising its operations. Base salary is USD 1,200,000, target STI is 120% of base, and target LTI is USD 3,600,000.

**STI scorecard (target bonus $B$ = USD 1,440,000):**

| KPI | Weight $w_i$ | Payout factor $p_i$ | Contribution $w_i p_i$ |
| --- | --- | --- | --- |
| Operating profit (EBIT) | 0.60 | 1.10 | 0.660 |
| Customer and operational excellence | 0.10 | 0.90 | 0.090 |
| Scope 1+2 emissions intensity reduction | 0.10 | 1.00 | 0.100 |
| Total recordable incident rate | 0.10 | 0.50 | 0.050 |
| Cyber-resilience and ESG data assurance index | 0.10 | 1.20 | 0.120 |

$$S = 0.660 + 0.090 + 0.100 + 0.050 + 0.120 = 1.02$$



$$\text{Payout} = 1{,}440{,}000 \times 1.02 = 1{,}468{,}800 \text{ USD}$$

**LTI emissions-intensity tranche:** the baseline is $CI_{base} = 80$ tCO₂e per USD million revenue and the year-three result is $CI_t = 68$. Then:

$$\Delta = \frac{80 - 68}{80} = 0.15$$

With threshold 8% (payout factor 0.5), target 12% (1.0), and maximum 20% (2.0), the result falls between target and maximum:

$$p = 1.0 + (2.0 - 1.0)\cdot\frac{0.15 - 0.12}{0.20 - 0.12} = 1.375$$

**ESG exposure:** with ESG weights of 30% in the STI and 20% in the LTI, and total target pay of USD 6,240,000:

$$\text{ESG share} = \frac{0.30\times 1.44 + 0.20\times 3.6}{6.24} = \frac{1.152}{6.24} \approx 0.1846$$

**Output**

- STI payout: USD 1,468,800 (102% of target).
- LTI emissions-intensity tranche payout factor: 1.375.
- About 18.5% of target pay depends on ESG outcomes.

The safety shortfall (payout factor 0.5) reduced the bonus even though the financial result exceeded target, showing the ESG component has real consequences. The cyber and data-assurance KPI shows how digital-maturity outcomes can be built into the same scorecard.

### Evaluating Effectiveness

- **Outcome tests:** did the targeted metrics improve beyond the pre-existing trend?
- **Stretch tests:** how often were maximums reached, and were targets above business-as-usual?
- **Transparency tests:** are targets, weights, results, and discretion disclosed?
- **Assurance tests:** were pay-driving KPIs externally assured and restated only with explanation?
- **Stakeholder tests:** are say-on-pay support levels and investor feedback acceptable?
- **Cultural tests:** are ESG goals cascaded to senior management and reflected in workforce metrics?

**Conclusion**

Linking executive pay to sustainability is a governance mechanism that works only when the metrics are material, the targets are stretching, the weights are meaningful, and the data behind them is reliable and assured. Digital maturity supports this through automated, traceable ESG data, and also adds its own pay-relevant outcomes, such as cyber-resilience, data governance, and IT footprint. Done well, it turns sustainability commitments into accountable leadership behaviour. Done poorly, it becomes symbolic or distorts decisions.

**Related Topics**

- Double materiality assessment and KPI selection
- Say-on-pay, shareholder engagement, and proxy advisor policies
- Malus and clawback policy design
- Science-based targets and climate transition plans
- ESG data governance, internal controls, and sustainability assurance
- Pay equity, CEO pay ratio, and wider workforce remuneration
- Board composition, sustainability committees, and oversight
- Greenwashing risk and disclosure integrity
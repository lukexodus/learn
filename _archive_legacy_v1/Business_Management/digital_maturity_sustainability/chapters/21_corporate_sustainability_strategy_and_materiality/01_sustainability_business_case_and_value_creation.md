## Sustainability Business Case and Value Creation


### Definition and Purpose

A **sustainability business case** is a structured, quantified argument that a sustainability initiative creates or protects enterprise value relative to a defined baseline. It translates environmental, social and governance (ESG) objectives into the language of capital allocation: cash flows, risk, cost of capital and strategic positioning.

**Value creation** means a sustained increase in the present value of future cash flows to the firm and its stakeholders. Enterprise value can be expressed as:

$$V = \sum_{t=1}^{N} \frac{FCF_t}{(1 + WACC)^t} + \frac{TV}{(1 + WACC)^N}$$

- $FCF_t$: free cash flow in year $t$
- $WACC$: weighted average cost of capital
- $TV$: terminal value

Sustainability can influence every term: it can raise revenue (growth, pricing), reduce costs and capex, lower taxes or levies, and change risk and therefore $WACC$ and $TV$.

The case is not limited to "doing well by doing good". A credible case also documents trade-offs, costs, uncertainty and the conditions under which the initiative does *not* pay back. Reporting frameworks such as IFRS S1/S2 and the ESRS expect disclosure of the anticipated financial effects of sustainability-related risks and opportunities, so the business case also supports external reporting.

### Value Creation Levers

| Lever | Mechanism | Example initiatives | Typical metrics |
| --- | --- | --- | --- |
| Revenue growth | New products, market access, price premium, customer retention | Low-carbon product lines, eco-labelled products, access to green procurement | Revenue from sustainable products, win rate in sustainability-scored tenders, churn |
| Cost reduction | Lower resource, energy, waste and compliance cost | Energy efficiency, process electrification, circular material use | Energy intensity, waste per unit, material cost per unit |
| Risk reduction | Lower probability or severity of losses | Climate adaptation, supply chain diversification, safety programmes | Expected annual loss, incident rates, insurance premium |
| Regulatory and licence to operate | Avoided penalties, faster permitting, reduced carbon liabilities | Emissions monitoring, due diligence systems | Compliance findings, carbon cost exposure |
| Productivity and talent | Engagement, retention, lower recruiting cost | Health and safety, inclusive workplace, skills development | Turnover rate, absenteeism, productivity per employee |
| Capital and financing | Lower cost of capital, broader investor base | Sustainability-linked loans, green bonds | Margin ratchet outcome, financing spread, share of sustainable financing |
| Asset value and resilience | Protection and enhancement of tangible and intangible assets | Resilient facilities, brand and reputation management | Asset impairment risk, brand value indicators |

The size of each lever depends on sector, geography, business model and value chain position. Treat generic benchmarks as hypotheses to test, not as facts.

### Evidence Base and Its Limits

- Large meta-analyses of academic studies (the best-known covers roughly 2,000 empirical studies) report that the majority find a non-negative relationship between ESG performance and corporate financial performance (verify citation details before use).
- Correlation is not causation: well-run firms may be better at both sustainability and profitability.
- Effects vary by issue, industry and time horizon, and the evidence for a financing "greenium" is mixed [Inference].
- Avoid claims such as "sustainability always pays". Use evidence to frame hypotheses, then quantify using the organisation's own data.

### Link to Materiality

**Materiality assessment** identifies the sustainability topics that matter to the enterprise and its stakeholders. *Financial materiality* concerns effects on enterprise value. *Impact materiality* concerns effects on people and the environment. The business case is the quantification step that connects a financially material topic to specific cash-flow and risk effects, and to the capital needed to address it. Topics that are impact-material but not financially material may still require action for regulatory, ethical or licence-to-operate reasons, and the business case should say so explicitly.

### Building the Business Case

```mermaid
flowchart TD
    A["1. Anchor to strategy and material topics"] --> B["2. Define baseline and scope"]
    B --> C["3. Identify value levers and costs"]
    C --> D["4. Quantify: cash flows, risk, intangibles"]
    D --> E["5. Select method: NPV, IRR, payback, MAC"]
    E --> F["6. Stress test: sensitivity and scenarios"]
    F --> G{"Meets hurdle or strategic criteria?"}
    G -- "Yes" --> H["7. Approve, fund and assign owners"]
    G -- "No" --> I["Redesign, phase or reject"]
    I --> C
    H --> J["8. Track KPIs and benefits realisation"]
    J --> K["9. Re-baseline and feed learnings back"]
    K -.-> A
```

**Step guidance**

1. **Anchor to strategy:** link the initiative to a material topic, a target or a regulatory driver.
2. **Baseline:** define the counterfactual ("business as usual") including expected regulatory and price changes. Without a credible baseline, benefits cannot be attributed.
3. **Levers and costs:** list all benefits and all costs, including data, assurance, training and change management.
4. **Quantify:** convert physical changes (kWh, tonnes, hours) to monetary effects using documented prices and assumptions.
5. **Method:** choose appropriate financial metrics (see below).
6. **Stress test:** vary carbon price, energy price, adoption rate, discount rate and delay.
7. **Decide and fund:** integrate into the normal capital allocation process rather than a separate "sustainability budget" where possible.
8. **Track:** measure realised benefits against the plan and learn from variances.

### Quantification Methods

| Method | Use | Notes |
| --- | --- | --- |
| Net present value (NPV) | Primary investment test | Needs a defensible discount rate |
| Internal rate of return (IRR) | Compare against a hurdle rate | Can mislead with non-conventional cash flows |
| Payback period | Liquidity screen | Ignores value beyond payback |
| Total cost of ownership (TCO) | Compare alternatives over asset life | Include energy, maintenance, end-of-life |
| Marginal abatement cost (MAC) | Rank decarbonisation options by cost per tonne | Negative MAC means net savings |
| Internal carbon price | Embed climate cost in decisions | Shadow price (analytical), internal fee (charged), or implicit price (derived from past decisions) |
| Scenario analysis | Test robustness to regulatory, market and physical climate paths | Aligns with disclosure expectations |
| Real options | Value flexibility to stage or defer | Useful under high uncertainty |
| Social return on investment (SROI) | Monetise social outcomes | Highly assumption-dependent [Inference] |

**Core formulas**

$$NPV = -C_0 + \sum_{t=1}^{N} \frac{B_t - C_t}{(1 + r)^t}$$



$$CRF = \frac{r(1 + r)^N}{(1 + r)^N - 1}$$



$$MAC = \frac{C_0 \times CRF - S_{annual}}{A_{annual}}$$

- $C_0$: initial investment
- $B_t, C_t$: benefits and ongoing costs in year $t$
- $r$: discount rate
- $S_{annual}$: net annual savings
- $A_{annual}$: annual abatement (tCO₂e)

The **break-even carbon price** is the initial carbon price at which NPV equals zero, holding other assumptions fixed:

$$P^{*} = \frac{-NPV_{fin}}{\sum_{t=1}^{N} \dfrac{A \times (1 + g)^{t-1}}{(1 + r)^t}}$$

where $NPV_{fin}$ is the NPV excluding carbon benefits and $g$ is the assumed annual carbon price growth.

### Worked Example: Energy Efficiency Retrofit

**Example**

All inputs are hypothetical.

- Investment: EUR 1,200,000
- Net energy savings: EUR 180,000 per year, less EUR 20,000 per year extra maintenance
- Abatement: 600 tCO₂e per year
- Carbon price: EUR 80 per tCO₂e in year 1, growing 5% per year
- Avoided disruption losses (risk reduction): EUR 25,000 per year
- Discount rate: 8%, horizon: 10 years

```python
CAPEX = 1_200_000
ENERGY_SAVING = 180_000
MAINTENANCE = 20_000
ABATEMENT_T = 600
CARBON_PRICE_0 = 80.0
CARBON_GROWTH = 0.05
RISK_AVOIDED = 25_000
RATE = 0.08
YEARS = 10

def pv(cashflows, r):
    return sum(cf / (1 + r) ** t for t, cf in enumerate(cashflows, start=1))

financial = [ENERGY_SAVING - MAINTENANCE] * YEARS
carbon = [ABATEMENT_T * CARBON_PRICE_0 * (1 + CARBON_GROWTH) ** (t - 1) for t in range(1, YEARS + 1)]
risk = [RISK_AVOIDED] * YEARS

pv_fin = pv(financial, RATE)
pv_carbon = pv(carbon, RATE)
pv_risk = pv(risk, RATE)

npv_fin = pv_fin - CAPEX
npv_full = pv_fin + pv_carbon + pv_risk - CAPEX

crf = RATE * (1 + RATE) ** YEARS / ((1 + RATE) ** YEARS - 1)
mac = (CAPEX * crf - (ENERGY_SAVING - MAINTENANCE)) / ABATEMENT_T

# break-even initial carbon price for NPV = 0 (risk benefit excluded)
unit_pv = pv([ABATEMENT_T * (1 + CARBON_GROWTH) ** (t - 1) for t in range(1, YEARS + 1)], RATE)
be_price = -npv_fin / unit_pv

print(f"PV financial savings (net)   : {pv_fin:12,.0f}")
print(f"PV avoided carbon cost       : {pv_carbon:12,.0f}")
print(f"PV avoided disruption losses : {pv_risk:12,.0f}")
print(f"NPV (financial only)         : {npv_fin:12,.0f}")
print(f"NPV (with carbon and risk)   : {npv_full:12,.0f}")
print(f"CRF                          : {crf:12.4f}")
print(f"Marginal abatement cost      : {mac:12.2f} EUR/tCO2e")
print(f"Break-even carbon price (t=1): {be_price:12.2f} EUR/tCO2e")
```

**Output**



```
PV financial savings (net)   :    1,073,613
PV avoided carbon cost       :      392,811
PV avoided disruption losses :      167,752
NPV (financial only)         :     -126,387
NPV (with carbon and risk)   :      434,176
CRF                          :       0.1490
Marginal abatement cost      :        31.39 EUR/tCO2e
Break-even carbon price (t=1):        25.74 EUR/tCO2e
```

**Interpretation**

- On energy savings alone the project destroys EUR 126,387 of value. It only passes the hurdle once carbon cost and avoided disruption are included.
- The marginal abatement cost is about EUR 31 per tonne, well below the assumed EUR 80 carbon price, so the project ranks as a relatively cheap abatement option.
- The break-even initial carbon price is about EUR 25.74 per tonne. This is the key sensitivity: the case holds as long as the effective carbon cost stays above that level, even without the risk benefit.
- The carbon benefit is real cash only if the firm actually faces that price (through a tax, ETS exposure, border charge or customer requirement) or if the price is a deliberate internal fee. If it is a purely analytical shadow price, present it separately from hard cash savings.

**Simplifications:** end-of-year cash flows, no taxes, no residual value, no capex phasing and no financing effects. Real models require a documented treatment of each. This is an illustration, not investment advice.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 345" width="720" height="345" role="img">
<rect x="0" y="0" width="720" height="345" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">NPV Value Bridge, EUR (svg_diagram)</text>
<line x1="50" y1="122.5" x2="660" y2="122.5" stroke="#444444" stroke-width="1.5" />
<text x="46" y="126" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">0</text>
<rect x="70" y="122.5" width="80" height="150" fill="#e6b0aa" stroke="#a93226" stroke-width="1" />
<rect x="190" y="138.3" width="80" height="134.2" fill="#a9dfbf" stroke="#1e8449" stroke-width="1" />
<rect x="310" y="89.2" width="80" height="49.1" fill="#a9dfbf" stroke="#1e8449" stroke-width="1" />
<rect x="430" y="68.2" width="80" height="21" fill="#a9dfbf" stroke="#1e8449" stroke-width="1" />
<rect x="550" y="68.2" width="80" height="54.3" fill="#85c1e9" stroke="#2874a6" stroke-width="1" />
<g font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="110" y="288">-1,200,000</text>
<text x="230" y="132">+1,073,613</text>
<text x="350" y="83">+392,811</text>
<text x="470" y="62">+167,752</text>
<text x="590" y="62">434,176</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="110" y="312">Capex</text>
<text x="230" y="312">PV net savings</text>
<text x="350" y="312">PV avoided carbon</text>
<text x="470" y="312">PV avoided risk</text>
<text x="590" y="312">NPV (full)</text>
</g>
<text x="360" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Hypothetical retrofit, 8% discount rate, 10 years. Bars run from the cumulative level before each step.</text>
</svg>

### Structuring the Value Story for Different Audiences

| Audience | Primary question | What to emphasise |
| --- | --- | --- |
| Board and CFO | Does it clear hurdle rates and fit risk appetite? | NPV, IRR, downside scenarios, capital intensity |
| Operations | Is it deliverable and what changes? | Process impact, timeline, dependencies |
| Procurement and sales | Does it win or protect business? | Customer requirements, tender scoring, supply security |
| Investors and lenders | How does it affect risk and returns? | Transition plan credibility, cost of capital, disclosure alignment |
| Employees | What does it mean for us? | Safety, skills, purpose, workload |

### Digital Maturity Dimension

A repeatable business case depends on trustworthy data and model governance.

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Standalone spreadsheets, undocumented assumptions, manual data |
| 2. Standardised | Common template, shared assumption sheet (prices, discount rate, emission factors) |
| 3. Integrated | Cases link to ERP, energy and emissions data; assumptions versioned |
| 4. Automated | Scenario engine, automatic sensitivity runs, benefits-realisation dashboards |
| 5. Optimised | Portfolio-level optimisation across initiatives, continuous re-baselining from live data |

Good practice:

- Maintain a single, versioned **assumptions register** (carbon price paths, energy prices, discount rates, emission factors) with owners and review dates.
- Keep model logic separate from inputs and record each change with an audit trail.
- Reconcile realised benefits to finance ledgers to prevent unverifiable claims.
- Define data quality and assurance expectations for any figure that feeds a disclosed number.

### KPIs for Benefits Realisation

| KPI | Definition |
| --- | --- |
| Realised versus planned benefit | $\dfrac{Realised\ benefit}{Planned\ benefit}$ per initiative and per period |
| Return on sustainability capex | Net annual benefit divided by capital invested |
| Abatement cost realised | Actual cost per tonne reduced |
| Share of capex aligned to targets | Capex in initiatives linked to material topics, over total capex |
| Risk indicators | Expected loss, incident frequency, supplier risk scores |
| Financing outcomes | Spread or margin effect from sustainability-linked instruments |

### Common Pitfalls

**Key Points**

- **Double counting:** do not count a saving once as cost reduction and again as risk reduction or carbon value.
- **Weak baseline:** benefits measured against an unrealistic status quo are overstated; benefits that would have occurred anyway lack additionality.
- **Unrealistic carbon price:** state whether the price is a real cash exposure, a deliberate internal fee or an analytical shadow price, and justify the path.
- **Wrong discount rate:** a rate that ignores project risk can distort NPV in either direction; test a range.
- **Ignoring costs:** include data collection, verification, training and change management.
- **Unquantified intangibles:** note them as qualitative upside rather than forcing weak numbers into the model.
- **Optimism bias:** use ranges, historical benefit-realisation data and independent review for large cases.
- **Overclaiming:** unsubstantiated sustainability claims create legal and reputational risk (greenwashing); keep claims traceable to the model and data.
- **Static view:** regulation, prices and technology costs change; schedule re-evaluation.

### Governance and Integration

- Embed sustainability criteria in the standard capital approval process, with the same financial discipline as other investments.
- Assign a named benefit owner for every initiative and review realisation in management and board reporting.
- Link incentives and targets to the underlying drivers, avoiding metrics that can be improved without genuine value creation.
- Maintain consistency between the internal business case, public targets and disclosures so that financial effects reported externally reconcile to internal models.

### Conclusion

A sustainability business case connects material topics to value through explicit assumptions, a defensible baseline and transparent quantification. Its credibility depends on separating hard cash effects from analytical ones, stress-testing the result and tracking realised benefits against the plan. In the worked example, the retrofit fails on energy savings alone and succeeds once carbon exposure and avoided disruption are included, showing why assumptions about external prices and risk must be explicit and tested. Strong programmes pair rigorous financial analysis with good data governance, so that each initiative is funded, owned and measured like any other strategic investment.

**Related Topics**

- Double materiality assessment methodology
- Internal carbon pricing design and governance
- Marginal abatement cost curves for decarbonisation roadmaps
- Climate scenario analysis and financial impact quantification
- Sustainability-linked finance (loans, bonds, margin ratchets)
- Capital allocation and strategy integration
- Natural capital and social value accounting
- Benefits realisation management and ESG KPI governance
- Greenwashing risk and substantiation of sustainability claims
- Executive compensation and sustainability targets
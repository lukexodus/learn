## Climate Scenario Analysis and Stress Testing


### Overview

Climate scenario analysis is a structured way to explore how an organisation, portfolio, or economy might perform under several internally consistent, plausible futures. Each future is defined by assumptions about climate policy, technology, energy markets, socioeconomic development, and the physical climate. Climate stress testing applies a severe but plausible scenario to a defined balance sheet or business model and measures the loss, capital depletion, or strategic impact.

The two are related but not identical:

| Concept | Question answered | Typical output | Horizon |
| --- | --- | --- | --- |
| Forecast | What is most likely to happen? | A point estimate with confidence bands | Short |
| Sensitivity analysis | What if one variable moves by X? | $\partial \text{Loss}/\partial x$ | Any |
| Scenario analysis | How would we fare in several coherent futures? | Qualitative and quantitative narratives | 5-80 years |
| Stress test | Are we resilient to a severe scenario? | Losses, capital ratios, pass/fail | 1-30 years |
| Reverse stress test | What scenario breaks us? | Threshold values and breakpoints | Any |

**Key Points**

- Climate risk is deeply uncertain and non-stationary. Historical loss data is a poor guide to future losses, so forward-looking scenarios replace backward-looking statistics.
- Scenarios are not predictions and carry no probabilities. They are tools for exploring resilience and the range of outcomes.
- The exercise is only as good as the data and models behind it. Digital maturity (geocoded asset data, emissions data, reproducible pipelines, model governance) largely determines analytical quality.
- Use cases include strategy resilience, risk appetite, capital planning (ICAAP/ORSA), credit and underwriting policy, portfolio alignment, and regulatory disclosure.

### Climate-Related Financial Risk Taxonomy

**Physical risk** arises from the climate itself.

- *Acute*: extreme events such as floods, tropical cyclones, wildfires, and heatwaves.
- *Chronic*: slow shifts such as sea-level rise, temperature change, water stress, and changing precipitation.

**Transition risk** arises from the shift to a low-carbon economy.

- *Policy and legal*: carbon pricing, emissions standards, litigation.
- *Technology*: substitution of high-carbon products and processes.
- *Market*: shifts in demand, commodity prices, and cost of capital.
- *Reputation*: stakeholder and customer sentiment.

**Liability risk** is the cost of claims from parties who suffered climate-related losses. It is sometimes treated as a sub-type of transition risk.

**Double materiality** is the principle that an entity must consider both how climate change affects the entity (financial materiality) and how the entity affects the climate (impact materiality). Stress testing focuses mainly on the first, but alignment metrics touch the second.

```mermaid
flowchart LR
    subgraph Drivers
        P[Physical hazards]
        T[Transition drivers]
    end
    subgraph Micro_Channels
        C1[Revenue and demand]
        C2[Costs and capex]
        C3[Asset values and collateral]
        C4[Insurance claims]
    end
    subgraph Risk_Types
        R1[Credit risk]
        R2[Market risk]
        R3[Operational risk]
        R4[Underwriting risk]
        R5[Liquidity risk]
    end
    subgraph Macro_Channels
        M1[GDP and productivity]
        M2[Inflation and rates]
        M3[Sovereign and FX stress]
    end
    P --> C1
    P --> C3
    P --> C4
    T --> C1
    T --> C2
    T --> C3
    C1 --> R1
    C2 --> R1
    C3 --> R1
    C3 --> R2
    C4 --> R4
    P --> R3
    R1 --> R5
    R2 --> R5
    P --> M1
    T --> M2
    M1 --> M3
    M2 --> M3
    M3 --> R2
```

### Building Blocks of a Scenario

A climate scenario chains together several model layers.

1. **Socioeconomic pathways.** The Shared Socioeconomic Pathways (SSP1-SSP5) describe population, GDP, urbanisation, and technology trends.
2. **Climate forcing and physical pathways.** Representative concentration or forcing pathways (for example RCP2.6, RCP4.5, RCP8.5) link emissions to temperature and hazards.
3. **Integrated Assessment Models (IAMs).** Models such as REMIND-MAgPIE, GCAM, and MESSAGEix-GLOBIOM simulate energy, land use, and the economy to produce emissions, carbon price, and technology pathways.
4. **Macroeconomic models.** Models such as NiGEM translate IAM output into GDP, inflation, interest rates, and unemployment.
5. **Damage functions.** These map temperature and hazard intensity to economic losses. They are a major source of uncertainty and controversy.
6. **Downscaling to sector, region, and asset.** Global pathways are translated into variables a bank, insurer, or company can use: sector output, energy prices, local flood depth.

### The NGFS Reference Scenarios

The Network for Greening the Financial System (NGFS) is a network of central banks and supervisors. Its climate scenarios are the most widely used reference set in the financial sector. They are organised in four families along two axes: how orderly the transition is, and how large the physical risk is.

| Family | Scenarios (Phase V, Nov 2024) | Idea |
| --- | --- | --- |
| Orderly | Net Zero 2050, Low Demand, Below 2°C | Early, smooth policy; limited physical risk |
| Disorderly | Delayed Transition | Policy delayed to about 2030, then abrupt and severe |
| Too little, too late | Fragmented World | Uneven, fragmented policy; high physical and transition risk |
| Hot house world | Nationally Determined Contributions (NDCs), Current Policies | Little additional action; high physical risk |

Approximate end-of-century warming ranges from about 1.4°C (Net Zero 2050, Low Demand) up to roughly 3°C or more (Current Policies). Exact values differ by vintage and model. The scenario set changes between vintages (for example, earlier vintages included a Divergent Net Zero scenario), so check the NGFS Scenarios Portal for the current list.

**Recent developments (verify against the NGFS portal):**

- NGFS Phase V (November 2024) introduced a new physical-risk damage function that produced materially larger projected GDP losses than earlier vintages.
- NGFS issued a notice to readers about the physical-risk estimates in Phase V. The academic paper underpinning the damage function (Kotz et al., 2024) was reported as retracted [Unverified: confirm the details and the current NGFS guidance on the portal]. Practitioners should treat Phase V physical-risk GDP numbers cautiously and consider sensitivity ranges.
- NGFS has also published short-term scenarios (first released in 2025) for a 3-5 year horizon that combine physical and transition shocks. They fit supervisory stress testing better than 30-year pathways.
- The next long-term vintage (Phase VI) was planned for release in 2026, so check the portal for its status.

**Other scenario sources**

- IEA World Energy Outlook (Stated Policies, Announced Pledges, Net Zero Emissions by 2050).
- IPCC SSP-RCP combinations.
- Supervisor-specific designs such as the Bank of England's Climate Biennial Exploratory Scenario (Early Action, Late Action, No Additional Action).
- Institution-specific scenarios built from internal strategy views.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" font-family="Arial, sans-serif" font-size="12">
<title>NGFS Scenario Positioning (svg_diagram)</title>
<rect x="0" y="0" width="640" height="420" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Scenario Positioning: Transition vs Physical Risk (svg_diagram)</text>
<rect x="80" y="50" width="520" height="310" fill="#fafafa" stroke="#888" />
<line x1="340" y1="50" x2="340" y2="360" stroke="#ccc" stroke-dasharray="4 4" />
<line x1="80" y1="205" x2="600" y2="205" stroke="#ccc" stroke-dasharray="4 4" />
<text x="90" y="68" fill="#999">High physical, low transition</text>
<text x="590" y="68" text-anchor="end" fill="#999">High physical, high transition</text>
<text x="90" y="352" fill="#999">Low physical, low transition</text>
<text x="590" y="352" text-anchor="end" fill="#999">Low physical, high transition</text>
<text x="340" y="392" text-anchor="middle" fill="#222">Transition risk (low to high)</text>
<text x="26" y="205" text-anchor="middle" fill="#222" transform="rotate(-90 26 205)">Physical risk (low to high)</text>
<circle cx="480" cy="300" r="7" fill="#2e9e5b" />
<text x="492" y="304" fill="#222">Net Zero 2050</text>
<circle cx="400" cy="320" r="7" fill="#2e9e5b" />
<text x="388" y="324" text-anchor="end" fill="#222">Low Demand</text>
<circle cx="360" cy="290" r="7" fill="#2e9e5b" />
<text x="348" y="294" text-anchor="end" fill="#222">Below 2°C</text>
<circle cx="540" cy="240" r="7" fill="#e08a1e" />
<text x="540" y="226" text-anchor="middle" fill="#222">Delayed Transition</text>
<circle cx="470" cy="170" r="7" fill="#7b4fb8" />
<text x="482" y="174" fill="#222">Fragmented World</text>
<circle cx="260" cy="150" r="7" fill="#d13b3b" />
<text x="272" y="154" fill="#222">NDCs</text>
<circle cx="130" cy="85" r="7" fill="#d13b3b" />
<text x="142" y="89" fill="#222">Current Policies</text>
<circle cx="110" cy="380" r="5" fill="#2e9e5b" /><text x="120" y="384" fill="#222">Orderly</text>
<circle cx="190" cy="380" r="5" fill="#e08a1e" /><text x="200" y="384" fill="#222">Disorderly</text>
<circle cx="280" cy="380" r="5" fill="#7b4fb8" /><text x="290" y="384" fill="#222">Too little, too late</text>
<circle cx="410" cy="380" r="5" fill="#d13b3b" /><text x="420" y="384" fill="#222">Hot house</text>
<text x="590" y="404" text-anchor="end" font-size="10" fill="#777">Qualitative positioning only; not to scale</text>
</svg>

### The Scenario Analysis and Stress Testing Workflow

```mermaid
flowchart TD
    A[1. Define objectives, scope, materiality] --> B[2. Select scenarios and horizons]
    B --> C[3. Translate to sector, region, asset variables]
    C --> D[4. Map exposures: geolocation, sector, emissions]
    D --> E[5. Apply transmission models]
    E --> F[6. Aggregate: P&L, EL, capital, solvency]
    F --> G[7. Test management actions and sensitivities]
    G --> H[8. Govern, disclose, embed in decisions]
    H -.feedback.-> A
```

**Step details**

1. **Objectives and scope.** Decide the purpose (strategy, capital, disclosure, supervisory submission), the portfolio perimeter, the risk types in scope, and the materiality threshold.
2. **Scenario and horizon selection.** Pick scenarios that span a range (at least one orderly, one disorderly, one hot-house case). Match the horizon to the decision: 3-5 years for capital planning, 10-30 years for strategy and long-dated lending.
3. **Translation.** Convert global variables (carbon price, energy mix, GDP) into variables relevant to the entity, such as sector value added, power prices, and local hazard intensity.
4. **Exposure mapping.** Collect counterparty sector codes, facility geolocation, emissions (Scope 1, 2, 3), and collateral locations. PCAF (the Partnership for Carbon Accounting Financials) provides a standard methodology for financed emissions and data-quality scoring.
5. **Transmission modelling.** Convert shocks into financial effects (see the formulas below).
6. **Aggregation.** Roll results up to portfolio and entity level: expected loss, capital ratio, solvency ratio, earnings.
7. **Management actions.** Model realistic responses (repricing, divestment, hedging, reinsurance) and document them separately from the pre-action results.
8. **Governance.** Obtain board sign-off, run model validation, document limitations, and feed results into risk appetite and disclosure.

### Transmission Models and Formulas

**Transition cost shock at firm level.** Let $\tau_t$ be the scenario carbon price, $\tau_0$ the price already embedded in the baseline, $E_{t}$ the emissions after abatement, and $\pi$ the share of the cost passed through to customers.

$$\Delta \text{EBITDA}_t = -(\tau_t - \tau_0)\,E_t\,(1-\pi) - \text{Capex}_{\text{abatement},t} \cdot k + \Delta \text{Margin}_t$$

Here $k$ is a financing or depreciation factor, and $\Delta \text{Margin}_t$ captures demand and relative-price effects.

**Merton-style structural credit model.** The Merton model treats equity as a call option on firm asset value $V$ with debt $D$ as the strike. Distance to default $DD$ and probability of default $PD$ are:

$$DD = \frac{\ln(V/D) + (\mu - \tfrac{1}{2}\sigma^2)T}{\sigma\sqrt{T}}, \qquad PD = \Phi(-DD)$$

Climate shocks enter through $V$, for example $V_t = M \cdot \text{EBITDA}_t$ with a valuation multiple $M$. $\Phi$ is the standard normal cumulative distribution function.

**Expected loss and climate adjustment.**

$$EL = PD \times LGD \times EAD, \qquad EL^{c}_t = PD^{c}_t \times LGD^{c}_t \times EAD_t$$

Climate shocks raise $PD$ (through earnings and leverage) and $LGD$ (through collateral devaluation, for example flood-exposed real estate).

**Physical damage.** Loss is commonly modelled as hazard, exposure, and vulnerability:

$$L = \sum_{h}\sum_{a} H_{h}(\text{location}_a)\cdot \text{Exposure}_a \cdot V_{h}(\text{intensity})$$

where $V_h(\cdot)$ is a vulnerability (damage) function for hazard $h$ and asset $a$.

**Capital impact.**

$$\text{CET1 ratio}_{t} = \frac{\text{CET1}_{0} + \sum_{s\le t}(\text{PPNR}_s - \Delta EL^c_s) (1-\text{tax})}{\text{RWA}_t}$$

PPNR is pre-provision net revenue. Static balance-sheet exercises hold $\text{RWA}$ and portfolio composition fixed. Dynamic exercises let them evolve with business decisions.

**Climate Value-at-Risk (Climate VaR).** Several data vendors define a valuation-based measure:

$$\text{Climate VaR} = PV(\text{policy cost}) + PV(\text{technology opportunity}) + PV(\text{physical impact})$$

This is expressed as a percentage of portfolio value, with sign convention dependent on the vendor.

**Reverse stress test breakpoint.** Solve for the carbon price $\tau^{*}$ at which a target metric is breached, for example CET1 equal to a regulatory minimum:

$$\tau^{*} = \min\{\tau : \text{CET1}(\tau) \le \text{CET1}_{\min}\}$$

### Worked Example: Corporate Borrower Under Three Scenarios

Take a heavy-industry borrower with baseline EBITDA of $400m, emissions of 2.0 MtCO2/year, debt of $1,200m, an EV/EBITDA multiple of 7, a cost pass-through of 40%, and an already-embedded carbon price of $25/t. The loan has EAD of $1,000m and LGD of 45%. All inputs are illustrative and not NGFS values.

*Hand calculation, Orderly scenario, 2030* (carbon price $100/t, abatement 10%, physical loss 1% of baseline EBITDA):

- Emissions after abatement: $2.0 \times 0.9 = 1.8$ Mt.
- Unrecovered carbon cost: $(100-25)\times 1.8 \times 0.6 = \$81$m.
- Physical loss: $0.01 \times 400 = $4$m.
- Stressed EBITDA: $400 - 81 - 4 = $315$m, so leverage is $1200/315 \approx 3.81\times$.

**Example (Python)**

```python
import numpy as np
import pandas as pd
from scipy.stats import norm

# Illustrative (NOT NGFS) assumptions
carbon_price = {  # USD/tCO2
    "Orderly":    {2030: 100, 2040: 180, 2050: 250},
    "Disorderly": {2030:  25, 2040: 220, 2050: 300},
    "Hot House":  {2030:  20, 2040:  30, 2050:  40},
}
phys_ebitda_loss = {  # share of baseline EBITDA lost to physical hazards
    "Orderly":    {2030: 0.01, 2040: 0.02, 2050: 0.03},
    "Disorderly": {2030: 0.01, 2040: 0.03, 2050: 0.05},
    "Hot House":  {2030: 0.02, 2040: 0.08, 2050: 0.15},
}
abatement = {2030: 0.10, 2040: 0.30, 2050: 0.50}  # same in all scenarios (simplification)

firm = dict(ebitda0=400.0, emissions=2.0, pass_through=0.40, ev_multiple=7.0,
            debt=1200.0, sigma=0.25, mu=0.05, lgd=0.45, ead=1000.0)
base_price = 25.0

def merton_pd(V, D, mu, sigma, T=1.0):
    dd = (np.log(V / D) + (mu - 0.5 * sigma**2) * T) / (sigma * np.sqrt(T))
    return norm.cdf(-dd), dd

pd0, dd0 = merton_pd(firm["ev_multiple"] * firm["ebitda0"], firm["debt"],
                     firm["mu"], firm["sigma"])
rows = []
for scen in carbon_price:
    for y in (2030, 2040, 2050):
        e = firm["emissions"] * (1 - abatement[y])
        d_cost = (carbon_price[scen][y] - base_price) * e * (1 - firm["pass_through"])
        phys = phys_ebitda_loss[scen][y] * firm["ebitda0"]
        ebitda = firm["ebitda0"] - d_cost - phys
        V = firm["ev_multiple"] * ebitda
        pdc, dd = merton_pd(V, firm["debt"], firm["mu"], firm["sigma"])
        el = pdc * firm["lgd"] * firm["ead"]
        rows.append(dict(scenario=scen, year=y, ebitda=round(ebitda, 1),
                         lev=round(firm["debt"] / ebitda, 2), DD=round(dd, 2),
                         PD_pct=round(100 * pdc, 2), EL_musd=round(el, 2)))
df = pd.DataFrame(rows)
print(f"Baseline: DD={dd0:.2f} PD={100*pd0:.2f}% EL={pd0*firm['lgd']*firm['ead']:.2f}")
print(df.to_string(index=False))
```

**Output**

```text
Baseline: DD=3.46 PD=0.03% EL=0.12
  scenario  year  ebitda  lev   DD  PD_pct  EL_musd
   Orderly  2030   315.0 3.81 2.51    0.61     2.73
   Orderly  2040   261.8 4.58 1.77    3.85    17.31
   Orderly  2050   253.0 4.74 1.63    5.14    23.11
Disorderly  2030   396.0 3.03 3.42    0.03     0.14
Disorderly  2040   224.2 5.35 1.15   12.54    56.42
Disorderly  2050   215.0 5.58 0.98   16.33    73.50
 Hot House  2030   397.4 3.02 3.44    0.03     0.13
 Hot House  2040   363.8 3.30 3.08    0.10     0.46
 Hot House  2050   331.0 3.63 2.71    0.34     1.53
```

**Conclusion**

- The Disorderly scenario is benign in 2030 and the worst by 2040, because policy arrives late and abruptly. A single-year or single-scenario test would miss this timing effect.
- The Hot House scenario looks benign for this borrower, but its losses come from physical risk and would be much larger for a coastal real-estate portfolio. Always read results against the exposure type.
- Orderly paths still produce real credit deterioration for high-emitting borrowers. "Orderly" describes the process, not the absence of cost.

### Physical Risk Modelling in Practice

- **Hazard layers.** Use gridded hazard data for flood, wind, heat, drought, and wildfire at multiple return periods (for example 1-in-10 to 1-in-1000 years) and under climate-conditioned projections.
- **Asset geolocation.** Precise facility coordinates matter, because hazard varies at the scale of a few hundred metres. Headquarters addresses are a weak proxy for operating assets.
- **Vulnerability functions.** Depth-damage curves for floods, wind-damage curves for cyclones, and productivity-loss curves for heat stress translate intensity into loss.
- **Insurance and collateral interplay.** Insurance availability and pricing determine whether physical losses fall on the insurer, the borrower, or the lender. Stress tests should model insurance protection gaps and potential repricing or withdrawal of cover.
- **Open tooling.** Open-source options include CLIMADA (ETH Zurich) for catastrophe-risk modelling, OS-Climate physical-risk libraries, and the Oasis Loss Modelling Framework. Scenario data from integrated assessment models is commonly handled with the `pyam` Python package.

### Transition Risk Modelling in Practice

- **Sector granularity.** Power, oil and gas, coal, cement, steel, chemicals, aviation, shipping, road transport, agriculture, and real estate have very different carbon intensity and abatement options. Group exposures by transition-vulnerable sector.
- **Pass-through and competitiveness.** Ability to pass costs through depends on market structure, trade exposure, and regulatory protection such as carbon border adjustments.
- **Stranded assets.** Fossil reserves, coal plants, and inefficient buildings may be written down or retired early. Model asset lives against the scenario's phase-out profile.
- **Scope 3 and value chains.** Downstream demand shocks can dominate for fuel producers, while upstream costs dominate for manufacturers.
- **Macro feedback.** Carbon pricing affects inflation, interest rates, and sovereign credit. Include these where the exercise is macro-financial.

### Regulatory and Disclosure Landscape

| Framework | Role of scenario analysis |
| --- | --- |
| TCFD recommendations (2017) | Recommended disclosure of strategy resilience under multiple scenarios, including a 2°C or lower scenario. The TCFD was disbanded in 2023, and monitoring passed to the ISSB. |
| IFRS S2 (ISSB) | Requires an entity to assess climate resilience using scenario analysis commensurate with its circumstances. |
| EU CSRD / ESRS | Requires resilience analysis of strategy and business model against climate scenarios. Scope and timing have been revised through the EU Omnibus simplification, so check the current rules. |
| Basel Committee (2022) | Principles for managing and supervising climate-related financial risks, including scenario analysis in internal processes. |
| ECB | 2022 climate risk stress test (bottom-up with 104 banks, plus top-down) and supervisory expectations on climate and environmental risks. |
| EBA | Guidelines on ESG risk management and a one-off Fit-for-55 climate risk scenario analysis. |
| Bank of England | 2021 Climate Biennial Exploratory Scenario for banks and insurers. |
| EIOPA | Climate scenarios in insurer ORSA, plus sector stress tests. |
| MAS, HKMA, APRA | Industry-wide climate stress tests or vulnerability assessments (for example MAS 2022, APRA 2022). |
| US federal bank regulators | A 2023 Federal Reserve pilot climate scenario analysis was run, but US federal climate-related supervisory initiatives have been scaled back since 2025 [verify current status]. |

### Metrics and Outputs

- **Credit:** change in $PD$, $LGD$, $EL$, and rating migration; cost of risk; stage-2 migration under IFRS 9.
- **Capital and earnings:** CET1 depletion, change in $RWA$, PPNR impact.
- **Insurance:** change in combined ratio, solvency ratio impact, reinsurance cost, protection gap.
- **Asset owners:** portfolio return impact, Climate VaR, sector contribution to loss.
- **Corporates:** EBITDA at risk, NPV of capex needs, asset impairment, stranded asset value.
- **Alignment metrics:** implied temperature rise, financed emissions, share of portfolio with credible transition plans.

### Limitations, Pitfalls, and Good Practice

**Key Points**

- **Damage-function uncertainty.** Physical-risk losses depend on contested damage functions, and recent revisions to widely used estimates show the sensitivity. Run a range of damage assumptions.
- **Missing tail dynamics.** Most scenarios omit tipping points, compound and cascading events, and large social or political disruptions. Results may understate tail risk.
- **Static balance sheets.** Static assumptions overstate losses when firms adapt and understate them when markets reprice sharply. Present static and dynamic results separately.
- **Horizon mismatch.** Loan books reprice over 3-5 years, while climate effects unfold over decades. Use both short-term scenarios and long-term strategic scenarios.
- **Data gaps.** Scope 3 emissions, asset locations, and transition plans are often estimated. Record data-quality scores (for example PCAF scores 1-5) alongside results.
- **Double counting and omissions.** Avoid counting the same loss through both credit and market channels, and avoid ignoring correlations among sectors and regions.
- **Scenario misuse.** Reporting a single scenario as a "forecast", or selecting only favourable scenarios, undermines credibility.
- **Model risk.** Apply independent validation, version control, and documented assumptions to climate models as for any other risk model.

**Good practice checklist**

1. State the decision the analysis supports before choosing scenarios.
2. Use multiple scenarios and show results by time step, not only the end point.
3. Keep scenario assumptions, exposure data, and model code in versioned, reproducible pipelines.
4. Report data quality, limitations, and sensitivity ranges with every headline number.
5. Separate pre-management-action and post-management-action results.
6. Link outputs to concrete decisions: limits, pricing, engagement, divestment, capital buffers.
7. Re-run when new scenario vintages, data, or policies appear.

### Digital Maturity Considerations

- **Data foundation.** A governed data layer that links counterparties, facilities, geocoordinates, emissions, and collateral is the main bottleneck. Master data management and lineage tracking are prerequisites.
- **Computation.** Hazard overlays and portfolio-wide simulations are compute-intensive and typically run on cloud or distributed infrastructure.
- **Automation.** Parameterised scenario runs (scenario ID, year, region, sector) allow repeatable exercises and rapid response to new regulatory scenarios.
- **Explainability and audit.** Decision-makers and supervisors need traceable results, so retain inputs, parameters, and code versions with every run.
- **Capability maturity.** Early stage: spreadsheet-based, sector-level, single scenario. Intermediate: asset-level data, several scenarios, integrated with credit models. Advanced: dynamic balance sheet, automated pipelines, scenario results embedded in pricing, limits, and strategy.

**Related Topics**

- Network for Greening the Financial System (NGFS) scenario architecture and data access
- Integrated Assessment Models and damage functions
- Physical risk modelling and catastrophe models
- Transition risk modelling and carbon pricing pathways
- Climate-adjusted credit risk (PD, LGD, IFRS 9 staging)
- PCAF financed emissions accounting
- Climate VaR and portfolio alignment metrics
- Reverse stress testing and tipping-point analysis
- TCFD, ISSB IFRS S2, and ESRS resilience disclosure
- Supervisory climate stress tests (ECB, EBA, Bank of England, MAS, APRA)
- Transition plans and net-zero target setting
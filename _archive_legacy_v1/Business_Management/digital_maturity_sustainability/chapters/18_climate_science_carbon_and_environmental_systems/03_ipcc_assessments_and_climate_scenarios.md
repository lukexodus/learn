## IPCC Assessments and Climate Scenarios


### Overview

The **Intergovernmental Panel on Climate Change (IPCC)** is the UN body that periodically assesses the scientific literature on climate change. Its reports are the common scientific baseline for climate policy, national inventories, corporate disclosure and sustainability strategy. **Climate scenarios** are structured, internally consistent descriptions of possible futures, covering socioeconomic development, emissions and land use, which drive climate models. The IPCC does not run most scenarios itself. It assesses scenarios that the research community publishes, and the climate-modelling community runs them.

This reference covers how the IPCC is organized and how it produces assessments, the history of its reports and scenario generations, the SSP-RCP framework used in the Sixth Assessment Report (AR6), the CMIP7 scenario set designed for the Seventh Assessment Report (AR7), and how practitioners should use scenarios in digital sustainability work.

**Key Points**

- The IPCC assesses; it does not conduct research or prescribe policy. Its summaries are approved line by line by member governments.
- An assessment cycle produces three Working Group reports, a Synthesis Report, and often Special and Methodology Reports.
- Scenarios are conditional "what if" pathways, not forecasts, and carry no assigned probabilities.
- Scenario generations (IS92, SRES, RCP, SSP-RCP, CMIP7) differ in design logic, labels and plausibility ranges, so figures from different generations must not be mixed.
- The AR7 timeline and scenario landscape are changing during 2026. Verify current status at ipcc.ch and wcrp-cmip.org before relying on dates.

### The IPCC: Mandate and Structure

The IPCC was established in 1988 by the World Meteorological Organization (WMO) and the UN Environment Programme (UNEP). Its mandate is to provide **policy-relevant but policy-neutral** assessments. It does not monitor the climate itself, and it relies on peer-reviewed and other published literature.

| Body | Role |
| --- | --- |
| **Plenary (the Panel)** | Government delegates who approve reports, work programmes, budgets and procedures; decisions are by consensus |
| **Bureau** | Elected scientists who guide the work, including the Chair and Working Group co-chairs |
| **Working Group I (WGI)** | The Physical Science Basis: observed change, attribution, climate sensitivity, projections |
| **Working Group II (WGII)** | Impacts, Adaptation and Vulnerability: ecosystems, human systems, risk |
| **Working Group III (WGIII)** | Mitigation of Climate Change: emissions pathways, sectors, policies, finance |
| **Task Force on National Greenhouse Gas Inventories (TFI)** | Methodology reports and inventory guidelines (for example the 2006 Guidelines and the 2019 Refinement) |
| **Secretariat** | Permanent office in Geneva hosted by WMO |

**Product types**

- **Assessment Reports (AR):** the main multi-volume cycle output (three Working Group contributions plus a Synthesis Report).
- **Special Reports:** focused assessments on a requested topic (for example *Global Warming of 1.5°C*, 2018).
- **Methodology Reports:** guidance for national GHG inventories and related methods.
- **Summary for Policymakers (SPM):** the government-approved summary of each report, which carries the headline findings.

### Assessment Process

Report production runs through staged expert and government review. Authors are Coordinating Lead Authors, Lead Authors and Review Editors, supported by Contributing Authors.

```mermaid
flowchart TD
    A["Plenary scopes the report and approves the outline"] --> B["Author team nominated and selected"]
    B --> C["First Order Draft: expert review"]
    C --> D["Second Order Draft: expert and government review"]
    D --> E["Final Government Draft of the Summary for Policymakers"]
    E --> F["Approval session: line-by-line SPM approval, report acceptance"]
    F --> G["Publication and data release"]
```

Because governments approve the SPM text line by line, wording reflects both the underlying science and a consensus on how it is presented. The underlying chapters are *accepted*, not negotiated.

### Calibrated Uncertainty Language

IPCC authors express confidence and likelihood in standardized terms, so "likely" or "very likely" carry defined probability ranges.

| Likelihood term | Probability of outcome |
| --- | --- |
| Virtually certain | 99–100% |
| Very likely | 90–100% |
| Likely | 66–100% |
| About as likely as not | 33–66% |
| Unlikely | 0–33% |
| Very unlikely | 0–10% |
| Exceptionally unlikely | 0–1% |

**Confidence** is a separate qualitative scale (very low, low, medium, high, very high) based on the type, amount, quality and consistency of evidence and the degree of agreement. Likelihood terms are applied only where there is enough evidence to quantify.

### Assessment History

| Report | Year | Notes |
| --- | --- | --- |
| First Assessment Report (FAR) | 1990 | Informed the creation of the UNFCCC (1992) |
| Second Assessment Report (SAR) | 1995 | Informed the Kyoto Protocol (1997); source of widely used early GWP values |
| Third Assessment Report (TAR) | 2001 | Strengthened attribution; relied on SRES scenarios |
| Fourth Assessment Report (AR4) | 2007 | Concluded warming is unequivocal; IPCC shared the 2007 Nobel Peace Prize |
| Fifth Assessment Report (AR5) | 2013–2014 | Introduced RCPs; concluded human influence was the dominant cause of warming since the mid-20th century; informed the Paris Agreement |
| Special Report on 1.5°C (SR1.5) | 2018 | Compared 1.5°C and 2°C outcomes and pathways |
| Special Reports on Land (SRCCL) and Ocean and Cryosphere (SROCC) | 2019 | Focused assessments requested by governments |
| Sixth Assessment Report (AR6) | 2021–2023 | SSP-RCP scenario framework; WGI (Aug 2021), WGII (Feb 2022), WGIII (Apr 2022), Synthesis (Mar 2023) |
| Seventh Assessment Report (AR7) | cycle began 2023 | In progress (see AR7 status below) |

**Selected AR6 findings** (WGI, WGIII and the Synthesis Report)

- It is unequivocal that human influence has warmed the atmosphere, ocean and land.
- Global surface temperature in 2011–2020 was about 1.09°C (likely 0.95–1.20°C) above 1850–1900.
- Net anthropogenic GHG emissions were about 59 GtCO₂e in 2019 (uncertainty about ±6.6 Gt).
- **Equilibrium climate sensitivity (ECS)**, the long-term warming for a doubling of CO₂, has a best estimate of 3°C, a likely range of 2.5–4°C and a very likely range of 2–5°C.
- The **transient climate response to cumulative CO₂ emissions (TCRE)** has a best estimate of about 0.45°C per 1,000 GtCO₂ (likely 0.27–0.63°C).
- In the near term (2021–2040), global warming is more likely than not to reach 1.5°C even under the very low emissions scenario, and likely or very likely to reach it under higher ones.

These values are rounded summaries. Cite the original report tables for formal work.

### Climate Scenarios: Concepts

| Term | Meaning |
| --- | --- |
| **Scenario** | A coherent, conditional description of a possible future (assumptions about population, economy, technology, policy, land use) |
| **Projection** | The climate response computed by a model given a scenario |
| **Prediction / forecast** | A claim about the most likely actual outcome; scenarios are *not* this |
| **Pathway** | The trajectory over time of a variable such as emissions or forcing |
| **Radiative forcing** | Change in net energy flux at the top of the atmosphere (W m⁻²) caused by a perturbation |
| **Overshoot** | Temporarily exceeding a temperature level and later returning below it, usually through net-negative CO₂ emissions |
| **Net-zero CO₂** | Anthropogenic CO₂ emissions balanced by anthropogenic removals over a period |

The **Kaya identity** is a common way to decompose emission drivers in scenario design:

$$CO_2 = P \times \frac{GDP}{P} \times \frac{E}{GDP} \times \frac{CO_2}{E}$$

where $P$ is population, $GDP/P$ is income per person, $E/GDP$ is energy intensity of the economy and $CO_2/E$ is the carbon intensity of energy. Scenario narratives vary these terms, and policy assumptions then constrain them.

**Scenario production pipeline**

```mermaid
flowchart LR
    A["Socioeconomic storylines: SSP narratives"] --> B["Integrated assessment models"]
    B --> C["Emissions and land-use pathways"]
    C --> D["Harmonization to historical data"]
    D --> E["Emulators and Earth system models"]
    E --> F["Concentrations, forcing, temperature, sea level"]
    F --> G["Impact, adaptation and risk assessment"]
    G -. "feedback to storyline and policy design" .-> A
```

**Integrated assessment models (IAMs)** couple energy, land, economy and simple climate modules. The original SSP marker models were IMAGE (SSP1), MESSAGE-GLOBIOM (SSP2), AIM/CGE (SSP3), GCAM (SSP4) and REMIND-MAgPIE (SSP5). **Earth system models (ESMs)** simulate the physical climate. **Emulators** (simple climate models such as FaIR or MAGICC) approximate ESM behavior cheaply, and WGIII uses them to classify thousands of mitigation pathways.

### Evolution of Scenario Generations

| Generation | Used in | Design logic | Labels |
| --- | --- | --- | --- |
| **IS92** | Early assessments (1992) | Six "business-as-usual-type" emissions scenarios | IS92a–f |
| **SRES** | TAR, AR4 | Four storyline families, no explicit climate policy | A1 (A1FI, A1B, A1T), A2, B1, B2 |
| **RCPs** | AR5 | Four forcing-level pathways, with socioeconomics decoupled | RCP2.6, 4.5, 6.0, 8.5 (W m⁻² in 2100) |
| **SSP-RCP matrix** | AR6 | Socioeconomic pathways combined with forcing levels | SSP1-1.9 ... SSP5-8.5 |
| **CMIP7 ScenarioMIP** | AR7 modelling | Seven emissions-trajectory scenarios, with explicit overshoot and revised high end | High, Medium, Low, Very Low and others (see below) |

The SSP-RCP matrix treats the socioeconomic storyline (SSP) and the climate target (forcing in 2100) as two axes. A label like **SSP2-4.5** means the SSP2 storyline reaching about 4.5 W m⁻² by 2100.

### Shared Socioeconomic Pathways (SSPs)

| SSP | Name | Narrative | Mitigation challenge | Adaptation challenge |
| --- | --- | --- | --- | --- |
| SSP1 | Sustainability | Inclusive development, lower resource and energy intensity | Low | Low |
| SSP2 | Middle of the Road | Historical trends continue | Medium | Medium |
| SSP3 | Regional Rivalry | Fragmentation, nationalism, slow development | High | High |
| SSP4 | Inequality | Large gaps within and between countries | Low | High |
| SSP5 | Fossil-fueled Development | Rapid growth driven by fossil energy | High | Low |

### AR6 Warming Outcomes by Scenario

Global surface air temperature change relative to 1850–1900, with best estimate and very likely range (AR6 WGI), is shown below for five core scenarios.

| Scenario | 2021–2040 | 2041–2060 | 2081–2100 |
| --- | --- | --- | --- |
| SSP1-1.9 | 1.5°C | 1.6°C | 1.4°C (1.0–1.8) |
| SSP1-2.6 | 1.5°C | 1.7°C | 1.8°C (1.3–2.4) |
| SSP2-4.5 | 1.5°C | 2.0°C | 2.7°C (2.1–3.5) |
| SSP3-7.0 | 1.5°C | 2.1°C | 3.6°C (2.8–4.6) |
| SSP5-8.5 | 1.6°C | 2.4°C | 4.4°C (3.3–5.7) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 370" width="640" height="370" role="img">
<rect width="640" height="370" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">AR6 Projected Warming by 2081-2100 (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="290" x2="610" y2="290" />
<line x1="70" y1="251.7" x2="610" y2="251.7" />
<line x1="70" y1="213.3" x2="610" y2="213.3" />
<line x1="70" y1="175" x2="610" y2="175" />
<line x1="70" y1="136.7" x2="610" y2="136.7" />
<line x1="70" y1="98.3" x2="610" y2="98.3" />
<line x1="70" y1="60" x2="610" y2="60" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#333333" text-anchor="end">
<text x="62" y="294">0</text>
<text x="62" y="255.7">1</text>
<text x="62" y="217.3">2</text>
<text x="62" y="179">3</text>
<text x="62" y="140.7">4</text>
<text x="62" y="102.3">5</text>
<text x="62" y="64">6</text>
</g>
<line x1="70" y1="232.5" x2="610" y2="232.5" stroke="#555555" stroke-width="1.5" stroke-dasharray="6,5" />
<text x="608" y="227" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#555555">1.5°C reference</text>
<rect x="106" y="221.0" width="36" height="30.7" fill="#00a9cf" />
<rect x="214" y="198.0" width="36" height="42.2" fill="#003466" />
<rect x="322" y="155.8" width="36" height="53.7" fill="#f69320" />
<rect x="430" y="113.7" width="36" height="69.0" fill="#df0000" />
<rect x="538" y="71.5" width="36" height="92.0" fill="#980002" />
<g stroke="#ffffff" stroke-width="3">
<line x1="106" y1="236.3" x2="142" y2="236.3" />
<line x1="214" y1="221.0" x2="250" y2="221.0" />
<line x1="322" y1="186.5" x2="358" y2="186.5" />
<line x1="430" y1="152.0" x2="466" y2="152.0" />
<line x1="538" y1="121.3" x2="574" y2="121.3" />
</g>
<g font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="124" y="215">1.4</text>
<text x="232" y="192">1.8</text>
<text x="340" y="150">2.7</text>
<text x="448" y="108">3.6</text>
<text x="556" y="66">4.4</text>
</g>
<line x1="70" y1="60" x2="70" y2="290" stroke="#333333" stroke-width="2" />
<line x1="70" y1="290" x2="610" y2="290" stroke="#333333" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="124" y="308">SSP1-1.9</text>
<text x="232" y="308">SSP1-2.6</text>
<text x="340" y="308">SSP2-4.5</text>
<text x="448" y="308">SSP3-7.0</text>
<text x="556" y="308">SSP5-8.5</text>
</g>
<text x="20" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 20 175)">Warming vs 1850-1900 (°C)</text>
<text x="340" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Bar = very likely range; white tick = best estimate</text>
<text x="340" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Source values: IPCC AR6 WGI</text>
</svg>

### AR6 Mitigation Pathway Categories (WGIII)

WGIII classified a large database of published scenarios (hosted by IIASA as the AR6 Scenario Explorer) by the temperature outcome they imply.

| Category | Description |
| --- | --- |
| C1 | Limit warming to 1.5°C (>50%) with no or limited overshoot |
| C2 | Return to 1.5°C (>50%) after a high overshoot |
| C3 | Limit warming to 2°C (>67%) |
| C4 | Limit warming to 2°C (>50%) |
| C5 | Limit warming to 2.5°C (>50%) |
| C6 | Limit warming to 3°C (>50%) |
| C7 | Limit warming to 4°C (>50%) |
| C8 | Exceed 4°C (≥50%) |

In modelled pathways limiting warming to 1.5°C with no or limited overshoot, global net-zero CO₂ is reached in the early 2050s. For 2°C (>67%) it is reached around the early 2070s. Global GHG emissions in these 1.5°C pathways fall by roughly 43% by 2030 and 60% by 2035 relative to 2019 (median values).

### Carbon Budgets and TCRE

Because warming scales approximately linearly with cumulative CO₂ emissions, the relationship can be written as:

$$\Delta T \approx TCRE \times E_{cum}$$

where $E_{cum}$ is cumulative CO₂ emitted. A **remaining carbon budget** is the cumulative CO₂ that can still be emitted for a given probability of staying below a temperature limit. AR6 values from the start of 2020 are:

| Limit | 50% | 67% | 83% |
| --- | --- | --- | --- |
| 1.5°C | 500 GtCO₂ | 400 GtCO₂ | 300 GtCO₂ |
| 2°C | 1,350 GtCO₂ | 1,150 GtCO₂ | 900 GtCO₂ |

These figures are rounded, and updated budget estimates are published regularly. Use the most recent assessment for formal work.

**Example**

The script below estimates how long each budget would last at constant emissions. The inputs are illustrative round numbers: about 40 GtCO₂ per year, and about 240 GtCO₂ already emitted between 2020 and the start of 2026.

```python
RCB_FROM_2020 = {  # GtCO2 from 1 Jan 2020 (AR6, rounded)
    ("1.5C", 0.50): 500, ("1.5C", 0.67): 400, ("1.5C", 0.83): 300,
    ("2.0C", 0.50): 1350, ("2.0C", 0.67): 1150, ("2.0C", 0.83): 900,
}

ANNUAL_EMISSIONS = 40.0     # GtCO2/yr, illustrative constant
USED_2020_TO_2025 = 240.0   # GtCO2, illustrative (about 6 years x 40)
START_YEAR = 2026

for (temp, p), budget in RCB_FROM_2020.items():
    remaining = max(budget - USED_2020_TO_2025, 0.0)
    year = START_YEAR + remaining / ANNUAL_EMISSIONS
    print(f"{temp} p={p:.2f} remaining={remaining:5.0f} Gt  exhausted ~{year:.1f}")
```

**Output**

```text
1.5C p=0.50 remaining=  260 Gt  exhausted ~2032.5
1.5C p=0.67 remaining=  160 Gt  exhausted ~2030.0
1.5C p=0.83 remaining=   60 Gt  exhausted ~2027.5
2.0C p=0.50 remaining= 1110 Gt  exhausted ~2053.8
2.0C p=0.67 remaining=  910 Gt  exhausted ~2048.8
2.0C p=0.83 remaining=  660 Gt  exhausted ~2042.5
```

This is a teaching calculation, not a budget estimate. Real budget updates account for observed emissions, non-CO₂ forcing, Earth-system feedbacks and methodological choices, and results vary by method.

### CMIP7 Scenarios for the Seventh Assessment Cycle

The climate-modelling community coordinates scenario runs through the **Scenario Model Intercomparison Project (ScenarioMIP)** under the Coupled Model Intercomparison Project (CMIP). The design of the CMIP7 scenarios was published in April 2026 in *Geoscientific Model Development* by van Vuuren and colleagues. There are seven new scenarios intended to drive model simulations for AR7, and they are named by their emissions trajectories rather than by radiative-forcing levels. [uu](https://www.uu.nl/en/news/new-global-emission-scenarios-changes-in-the-highest-and-lowest-scenarios)[carbonbrief](https://www.carbonbrief.org/explainer-the-cmip7-emissions-scenarios-and-how-they-explore-future-climate-change)

| Scenario | Design criterion |
| --- | --- |
| High (H) | Emissions as high as plausible, consistent with climate policy rollback |
| High to Low (HL) | High emissions until the second half of the century, then a rapid decline to net-zero CO₂ in 2100 |
| Medium (M) | Emissions consistent with current policies frozen as of 2025 |
| Medium to Low (ML) | Medium emissions until 2040, followed by a gradual decline to net-zero CO₂ in 2100 |
| Low (L) | Emissions consistent with staying likely below 2°C and not returning to 1.5°C before the end of the century |
| Very Low (VL) | Limits warming to 1.5°C at the end of the century, with overshoot as low as plausible |
| Low to Negative (LN) | Limits warming to 1.5°C at the end of the century, with higher overshoot than VL [On this Page +6](https://wcrp-cmip.org/mips/scenariomip/) |

Each scenario also has a longer-term extension, denoted with an "-ext" suffix.

**What changed relative to the SSP-RCP set**

- The highest-emission scenario is now lower than in the previous generation, while the lowest scenario is less low than before. The high end reflects a judgment that a coal-dominated 21st century is no longer plausible. [pbl](https://www.pbl.nl/en/node/10272)
- No scenario stays below 1.5°C throughout. Even the most optimistic ones return to around 1.5°C only near the end of the century after an overshoot of at least 0.2–0.3°C. [pbl](https://www.pbl.nl/en/node/10272)
- A lower high-emissions path does not mean dangerous climate change is avoided; the scenario still implies substantial warming, and climate-response uncertainty means 2100 warming could exceed 4°C. [pbl](https://www.pbl.nl/en/node/10272)
- Secondary commentary reports that the final High scenario has substantially lower cumulative CO₂ than SSP5-8.5. [Unverified: units and accounting period not confirmed here] [Substack](https://rogerpielkejr.substack.com/p/the-retreat-continues)
- Overshoot and carbon dioxide removal (CDR) are modelled explicitly rather than implicitly.
- The scenarios are built on updated SSP storylines, so SSP labels still exist underneath, but the headline names differ.

[Inference] Climate-model (ESM) results driven by the final CMIP7 scenarios will arrive after the emissions pathways are released, so published warming figures for these scenarios may initially come from emulators rather than full model ensembles.

### AR7 Status

Programme status changes frequently, so confirm details on ipcc.ch.

- The seventh assessment cycle formally began in July 2023 with the election of the new Bureau at the Nairobi plenary, and the Synthesis Report is expected no later than late 2029. [lovguiden](https://www.lovguiden.dk/en/det-offentlige/fns-klimapanel/2026-03-27-ipcc-afslutter-64-plenarmoede-i-bangkok-om-klimarapport-ar7)
- Besides the main assessment, the cycle includes a Special Report on Climate Change and Cities and methodology reports on short-lived climate forcers and on CO₂ removal technologies and carbon capture, utilization and storage. [unfoundation](https://archive.unfoundation.org/what-we-do/issues/climate-and-energy/climate-science/whats-happening-at-the-ipcc/)
- The timeline for the three Working Group contributions was under consultation, with a decision targeted at the October 2026 plenary. [lovguiden](https://www.lovguiden.dk/en/det-offentlige/fns-klimapanel/2026-06-09-ipccs-syvende-klimavurdering-tre-rapporter-planlagt-til-2027)
- At the Bangkok session in March 2026, governments remained deadlocked on the AR7 timeline. Debate centers on whether report delivery should align with the second Global Stocktake in 2028. [carbonbrief](https://carbonbrief.org/ipcc-frustrating-and-disappointing-meeting-leaves-ar7-timeline-in-deadlock)[unfoundation](https://archive.unfoundation.org/what-we-do/issues/climate-and-energy/climate-science/whats-happening-at-the-ipcc/)
- An earlier co-chair proposal had put WGI at May 2028, WGIII at July–August 2028 and the Synthesis Report at May 2029. That schedule was not adopted as the agreed timeline. [ipcc](https://apps.ipcc.ch/eventmanager/documents/87/160720240616-Doc.%2010%20-%20Strategic%20Planning%20Schedule.pdf)
- The WGI First Order Draft expert review ran from 10 August to 2 October 2026. [greencalculus](https://greencalculus.com/guides/ipcc-ar7-what-changes-and-when/)
- The IPCC emphasizes that there are no "IPCC scenarios," only published scenarios that it assesses, and AR7 will have no single endorsed scenario database. [lovguiden](https://www.lovguiden.dk/en/det-offentlige/fns-klimapanel/2026-06-09-ipccs-syvende-klimavurdering-tre-rapporter-planlagt-til-2027)

[Unverified] The outcome of the October 2026 plenary was not confirmed at the time of writing.

### Other Scenario Families

| Family | Producer | Typical use |
| --- | --- | --- |
| **NGFS climate scenarios** | Network for Greening the Financial System | Central bank and financial-sector stress testing and climate risk analysis |
| **IEA scenarios** (for example Stated Policies, Announced Pledges, Net Zero Emissions) | International Energy Agency | Energy-system and investment analysis |
| **National and sector scenarios** | Governments, industry bodies | Planning, targets, sectoral roadmaps |

- NGFS released its fifth-generation scenarios (Phase V) in November 2024. The set grew to seven scenarios. [forvismazars](https://www.forvismazars.com/group/en/insights/latest-insights/ngfs-scenarios-and-financial-institutions)[fiegenbaum](https://www.fiegenbaum.solutions/blog/transitionsplanung-und-ngfs-szenarien-f%C3%BCr-deutschen-mittelstand?hsLang=de)
- NGFS has said its next long-term vintage, Phase VI, is planned for 2026, with revised methodology for climate and physical-risk inputs. It also issued a statement about the physical-risk estimates in Phase V. Review the current NGFS documentation before using Phase V damage estimates. [ngfs](https://www.ngfs.net/system/files/2025-11/2025%20Explanatory%20notes%20on%20NGFS%20long-term%20scenarios%20Cover%20Note.pdf)[ngfs](https://www.ngfs.net/en/press-release)

These families are built on IPCC-assessed science and published scenarios but are not themselves IPCC products. Their assumptions (policy, technology, damage functions) differ from the SSP-RCP set, so state which family and version you use.

### Using Scenarios Correctly

**Global warming levels (GWLs).** A GWL approach analyzes impacts at fixed warming levels (for example 1.5°C, 2°C, 3°C) regardless of when they are reached. This decouples impact analysis from scenario timing, which matters when scenario generations change.

**Uncertainty sources.** Projected change has three uncertainty components. *Internal variability* dominates in the near term and at regional scale. *Model (response) uncertainty* matters throughout. *Scenario uncertainty* dominates by late century. Match the scenario choice to the decision horizon.

**Constrained projections.** AR6 did not use raw CMIP6 model means for warming projections, because some models ran with very high climate sensitivity. It combined model output with observational and process constraints to produce assessed ranges. Practitioners who use raw ensemble output should be aware of this and may need to subset or weight models.

**Plausibility debate.** High-end scenarios have long been argued over as to whether they represent plausible baselines or exploratory stress tests. The CMIP7 High scenario is framed as an exploratory path rather than a reference projection.

### Application to Digital Maturity and Sustainability

Organizations use scenarios for climate risk assessment, target setting and disclosure. The IFRS S2 standard (ISSB) calls for climate-related scenario analysis commensurate with the entity's circumstances to assess climate resilience, and other regimes have similar expectations. Confirm current requirements, since regulatory timelines are changing.

| Scenario output | Digital sustainability decision |
| --- | --- |
| Grid decarbonization pathway | Forecasting future Scope 2 emissions and the value of location or time shifting of workloads |
| Carbon price pathway | Internal carbon pricing and business-case sensitivity |
| Extreme heat and humidity | Cooling capacity, efficiency and equipment derating at data centers |
| Water stress | Water-use planning for evaporative cooling |
| Flood, storm and sea-level hazard | Site selection and network and facility resilience |
| Policy and demand trajectories | Transition-risk exposure of hardware and cloud supply chains |

**Practical pattern:** use at least one low-warming (Paris-aligned) scenario, one central scenario and one high-warming scenario. Document the family, version, time horizon, baseline period and hazard variables.

**Example**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Scenario:
    name: str
    warming_2081_2100_c: float  # AR6 WGI best estimate vs 1850-1900

AR6_CORE = [
    Scenario("SSP1-1.9", 1.4),
    Scenario("SSP1-2.6", 1.8),
    Scenario("SSP2-4.5", 2.7),
    Scenario("SSP3-7.0", 3.6),
    Scenario("SSP5-8.5", 4.4),
]

def pick_portfolio(scenarios, targets):
    """Choose the scenario nearest to each target warming level."""
    portfolio = {}
    for role, target in targets.items():
        best = min(scenarios, key=lambda s: abs(s.warming_2081_2100_c - target))
        portfolio[role] = best
    return portfolio

targets = {"aligned": 1.8, "central": 2.7, "high": 3.6}
for role, s in pick_portfolio(AR6_CORE, targets).items():
    print(f"{role:8s} -> {s.name} ({s.warming_2081_2100_c} C)")
```

**Output**

```text
aligned  -> SSP1-2.6 (1.8 C)
central  -> SSP2-4.5 (2.7 C)
high     -> SSP3-7.0 (3.6 C)
```

The portfolio above uses AR6-era labels. When moving to CMIP7 scenarios, map by documented emissions and warming characteristics, not by name similarity, and record both generations in the audit trail.

### Limitations and Common Pitfalls

**Conceptual limitations**

- Scenarios are conditional and have no assigned probabilities. Calling SSP2-4.5 "the most likely" scenario is a judgment, not an IPCC finding.
- Scenario sets reflect the period in which they were designed, so assumptions on costs, policy and technology age quickly.
- Global-mean warming does not translate directly into regional impacts. Downscaling and bias correction add their own uncertainty.
- Tipping elements and compound events are only partly represented in standard model runs.
- CDR assumptions in overshoot scenarios carry feasibility, scale and permanence risks.

**Practical pitfalls**

- Mixing figures from different scenario generations (SRES, RCP, SSP, CMIP7) in one analysis.
- Using different baselines (1850–1900, 1981–2010, 1995–2014) without conversion.
- Using a single scenario and presenting the result as a forecast.
- Citing a temperature without its time window (near, mid or long term).
- Treating the retirement or relabeling of a scenario as a change in the physical risk of the world it described.
- Assuming a lower high-end scenario means impacts can be ignored.
- Reusing stale NGFS or IEA vintages without checking current releases.

Behavior and numeric results vary with the model, emulator, baseline and assessment version used.

**Conclusion**

IPCC assessments provide the scientific consensus on how the climate is changing and what drives it, while scenarios supply the conditional pathways needed to explore consequences and responses. AR6's SSP-RCP framework remains the most widely used reference. CMIP7 introduces seven emissions-trajectory scenarios with a lower high end, explicit overshoot and revised naming, and AR7 timelines were still under negotiation as of this writing. Good practice is to record which scenario generation, version, horizon and baseline each analysis uses, and to rerun analyses as the assessment landscape updates.

**Related Topics**

- Global Warming Potential and CO₂ equivalents
- Radiative forcing, climate sensitivity and feedbacks
- Remaining carbon budgets and net-zero definitions
- CMIP6 and CMIP7 model ensembles and downscaling
- Global Stocktake and Nationally Determined Contributions
- Physical and transition climate risk assessment
- IFRS S2, TCFD and scenario analysis in disclosure
- Data center climate resilience and grid decarbonization planning
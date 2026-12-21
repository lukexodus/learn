## Twin Transition Concept and Policy Origins


### Introduction and Scope

The **twin transition** is the idea that two large structural shifts, the **green transition** (decarbonisation, circularity, pollution reduction, biodiversity restoration) and the **digital transition** (adoption of data, connectivity, cloud, artificial intelligence, automation), should be planned, financed, and governed together rather than separately. The term implies two things at once. Digital technologies can accelerate sustainability goals, and the digital sector must itself become sustainable, since it consumes energy, water, and raw materials and generates electronic waste.

The concept is strongly associated with the European Union (EU), where it became an organising principle of policy from 2019 onward. It also has intellectual roots in sustainability-transitions research, ICT-for-sustainability research, and international development and climate agendas. This reference covers the concept's definition, its conceptual model, its scientific and policy origins, the main EU instruments (strategy, funding, regulation, monitoring), international parallels, critiques, and a practical example. The content is framed for digital maturity and sustainability work, where the twin transition is the policy backdrop for assessing how an organization's digital capability and sustainability performance develop together.

**Key Points**

- "Twin" means **coupled and mutually conditioning**, not merely simultaneous. Policy documents describe *twinning* as the capacity of the two transitions to reinforce each other.
- Four interaction pathways recur in the literature: digital as enabler of sustainability, digital as a burden, sustainability as a constraint and design driver for digital, and shared enablers (energy, materials, skills, data, finance, governance).
- Net benefit is **not automatic**. It depends on system boundaries, rebound effects, embodied footprint, and the carbon intensity of electricity.
- In the EU, the concept was operationalised through the European Green Deal, the Digital Decade framework, joint funding earmarks in the Recovery and Resilience Facility, foresight analysis, and sector regulation such as data centre reporting and ecodesign rules.
- The concept is contested. Supporters see strategic coherence. Critics point to weak evidence for net enablement, rebound effects, and the risk of the label being used rhetorically.

---

### Conceptual Foundations

#### Definition

A working definition, consistent with how EU institutions and the Joint Research Centre (JRC) use the term:

> The twin transition is the coordinated pursuit of climate-neutral, resource-efficient, and environmentally sustainable societies together with the digital transformation of economy and society, so that each transition supports the other and conflicts between them are anticipated and minimised.

Two directions of dependence are built into the definition:

| Direction | Meaning | Examples |
| --- | --- | --- |
| **Digital for green** | Digital technologies as tools for decarbonisation, resource efficiency, monitoring, and circularity | Smart grids, building energy management, precision agriculture, logistics optimisation, Earth-system digital twins, product traceability |
| **Green for digital** (greening of digital) | The digital sector reducing its own footprint and aligning with environmental limits | Energy-efficient data centres, renewable power purchasing, ecodesign of devices, repairability, e-waste recovery, efficient software and AI |

#### Four Interaction Pathways

| Pathway | Description | Typical mechanism |
| --- | --- | --- |
| Enablement | Digital solutions reduce impacts in other sectors | Efficiency, substitution (e.g., remote collaboration), optimisation, transparency |
| Burden | Digital infrastructure and devices add impacts | Operational electricity, embodied emissions in hardware, water for cooling, critical raw material demand, e-waste |
| Constraint and driver | Environmental policy shapes digital design and investment | Efficiency standards, reporting duties, ecodesign requirements, taxonomy criteria |
| Shared enablers | Common prerequisites for both transitions | Clean and reliable electricity, skills, data governance, research funding, standards, financing |

(svg_diagram) The following figure summarises the conceptual model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Twin Transition Interaction Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Twin Transition Interaction Model (svg_diagram)</text>
<rect x="40" y="80" width="230" height="210" rx="12" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="155" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">GREEN TRANSITION</text>
<text x="155" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Climate neutrality</text>
<text x="155" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Circular economy</text>
<text x="155" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Pollution reduction</text>
<text x="155" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Biodiversity restoration</text>
<text x="155" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Resource efficiency</text>
<rect x="490" y="80" width="230" height="210" rx="12" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="605" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">DIGITAL TRANSITION</text>
<text x="605" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Connectivity and cloud</text>
<text x="605" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Data and AI</text>
<text x="605" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Automation and IoT</text>
<text x="605" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Digital public services</text>
<text x="605" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Digital skills</text>
<rect x="300" y="120" width="160" height="130" rx="10" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="380" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Shared enablers</text>
<text x="380" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Clean electricity</text>
<text x="380" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Critical raw materials</text>
<text x="380" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Skills and research</text>
<text x="380" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Data, standards, finance</text>
<line x1="490" y1="100" x2="275" y2="100" stroke="#374151" stroke-width="3" marker-end="url(#tt-arrow)" />
<text x="380" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Digital for green (enablement)</text>
<line x1="275" y1="272" x2="490" y2="272" stroke="#374151" stroke-width="3" marker-end="url(#tt-arrow)" />
<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Green for digital (efficiency, ecodesign)</text>
<rect x="140" y="330" width="480" height="62" rx="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="356" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Tension points</text>
<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Rebound effects, embodied emissions, e-waste, energy demand growth, digital divides</text>
</svg>

#### Core Terminology

| Term | Meaning |
| --- | --- |
| Twinning | The capacity of the green and digital transitions to reinforce each other through aligned policy and investment |
| Open strategic autonomy | EU policy concept: pursuing openness to trade while reducing critical dependencies, used to frame technology and raw-material supply |
| Enabling effect (first-order) | Direct emissions or resource reduction achieved by applying a digital solution in another sector |
| Rebound effect | Savings partly or fully offset by increased consumption or activity (related to the Jevons paradox) |
| Embodied footprint | Emissions and resource use from manufacturing, transporting, and disposing of hardware |
| Do No Significant Harm (DNSH) | Principle that funded measures must not significantly harm environmental objectives defined in the EU Taxonomy Regulation |
| Digital sovereignty | Capacity to make independent choices about digital infrastructure, data, and technology |
| Just transition | Principle that the shift should be fair and avoid leaving people, regions, or groups behind |

---

### Net Effect Model

Whether a digital solution contributes to sustainability is a net accounting question. A simple model:

$$N = A(1 - r) - (F_{op} + F_{emb})$$

where:

- $N$ is the net emissions benefit (positive means net reduction).
- $A$ is the gross avoided emissions enabled by the solution.
- $r$ is the rebound rate, the fraction of gross savings offset by induced consumption, $0 \le r \le 1$ (rebound above 1, called backfire, is possible in principle but is excluded here for simplicity).
- $F_{op}$ is the operational footprint of the digital solution.
- $F_{emb}$ is the amortised embodied footprint of its hardware.

Operational and embodied terms can be estimated as:

$$F_{op} = E \times I, \qquad F_{emb} = \frac{M}{L} \times t$$

where $E$ is electricity use (kWh), $I$ is grid carbon intensity (kg $CO_2e$ per kWh), $M$ is the embodied emissions of the device or infrastructure share, $L$ is its useful lifetime, and $t$ is the period assessed.

The **enablement ratio** and the **break-even rebound rate** follow directly:

$$ER = \frac{A(1 - r)}{F_{op} + F_{emb}}, \qquad r^{*} = 1 - \frac{F_{op} + F_{emb}}{A}$$

A solution is net beneficial when $ER > 1$, equivalently $r < r^{*}$. The twin transition thesis rests on keeping $F$ low (the green-for-digital pathway) while maximising verified $A$ (the digital-for-green pathway). Estimates of $A$ are highly sensitive to assumptions about baselines and system boundaries, and published enablement estimates vary widely and are not always independently verified.

---

### Intellectual and Scientific Origins

| Strand | Contribution to the twin transition idea |
| --- | --- |
| **Sustainability transitions research** | Socio-technical transitions theory (for example the multi-level perspective associated with Frank Geels) treats large-scale shifts as co-evolution of technology, institutions, and practices. This frames green and digital change as interacting transitions rather than isolated technology trends. |
| **Green IT and ICT for sustainability (ICT4S)** | Early work distinguished the footprint of ICT itself ("Green IT" or "sustainability *in* IT") from ICT's potential to reduce impacts elsewhere ("Green by IT" or "sustainability *by* IT"). This maps directly onto the two directions of the twin transition. |
| **Industry enablement studies** | Industry-sponsored reports (for example the Global e-Sustainability Initiative's SMART 2020 and SMARTer2030) estimated large enablement potential. [Unverified] Their headline numbers have been criticised as assumption-dependent and not independently validated. |
| **Earth system and policy science** | The German Advisory Council on Global Change (WBGU) published *Towards Our Common Digital Future* in 2019, arguing that digitalisation must be aligned with sustainability goals. |
| **Climate and development agendas** | The 2015 Paris Agreement and the UN 2030 Agenda with its Sustainable Development Goals created the common targets against which digital contributions are judged. |
| **EU foresight and JRC analysis** | The JRC report *Towards a green and digital future: Key requirements for successful twin transitions in the European Union* (Muench et al., 2022) is a central reference for the EU's formal analysis. |

[Unverified] The earliest use of the exact phrase "twin transition" is hard to pin down. It appears in EU policy and academic writing from roughly 2019 to 2021, consolidating around the Commission's Green Deal and Digital Strategy period. Check primary sources before attributing coinage to a specific author or institution.

---

### Policy Origins and Timeline

#### Political Starting Point

The green and digital transitions were placed at the top of the Commission's political agenda in the 2019 political guidelines of President von der Leyen, which set out six headline ambitions, including a European Green Deal and a Europe fit for the digital age. Policy documents from then on increasingly treated the two as linked.

#### Key Milestones

| Date | Instrument | Relevance to the twin transition |
| --- | --- | --- |
| 2015 | Paris Agreement; UN 2030 Agenda (SDGs) | Global climate and development goals that frame later EU ambition |
| July 2019 | Political guidelines for the 2019-2024 Commission | Green and digital named among headline ambitions |
| 11 Dec 2019 | The European Green Deal, COM(2019) 640 | Roadmap toward a climate-neutral, resource-efficient economy by 2050; emphasises digital technologies as a critical enabler |
| 19 Feb 2020 | Shaping Europe's Digital Future, COM(2020) 67 | Digital strategy that explicitly links digital policy to climate neutrality and sustainability |
| Mar 2020 | Circular Economy Action Plan | Includes a focus on electronics and ICT, including right-to-repair and e-waste ideas |
| 2020 | NextGenerationEU recovery package | Established recovery financing tied to green and digital priorities |
| 12 Feb 2021 | Recovery and Resilience Facility Regulation (EU) 2021/241 | Binding minimum earmarks for climate and digital spending, plus DNSH |
| 9 Mar 2021 | 2030 Digital Compass, COM(2021) 118 | Sets the 2030 digital vision and targets, including sustainability-related infrastructure objectives |
| 2021 | European Climate Law, Regulation (EU) 2021/1119 | Legally binds the EU to climate neutrality by 2050 and an intermediate 2030 target |
| 29 Jun 2022 | Strategic Foresight Report, COM(2022) 289 | Formal EU analysis of how to "twin" the transitions |
| 14 Dec 2022 | Digital Decade Policy Programme 2030, Decision (EU) 2022/2481 | Monitoring and cooperation mechanism for digital targets, aligned with Green Deal objectives |
| 2023 | Recast Energy Efficiency Directive (EU) 2023/1791 | Introduces data centre reporting duties |
| 2024 | Delegated Regulation (EU) 2024/1364; Ecodesign for Sustainable Products Regulation (EU) 2024/1781; AI Act (EU) 2024/1689 | Reporting scheme for data centres; product sustainability and digital product passport framework; AI governance with some energy-related documentation duties |
| 2025 | Competitiveness-oriented initiatives, simplification ("omnibus") proposals, AI Continent Action Plan | Shift of emphasis toward competitiveness and regulatory simplification alongside climate goals |
| Sep 2026 | Commission proposal for a common data centre rating scheme | Extends green-for-digital requirements to rating and labelling of data centres |

The rows for 2025 and 2026 reflect fast-moving policy. Details and legislative status may have changed, so verify against official sources.

```mermaid
flowchart TD
    A["2019: Political guidelines and European Green Deal"] --> C["Twin transition as organising idea"]
    B["2020-2021: Digital Strategy and Digital Compass"] --> C
    C --> D["Funding: NextGenerationEU and RRF earmarks"]
    C --> E["Analysis: Strategic Foresight Report 2022"]
    C --> F["Governance: Digital Decade Policy Programme 2030"]
    C --> G["Regulation: EED, ESPR, Taxonomy, CSRD, AI Act"]
    D --> H["National recovery and resilience plans"]
    E --> I["Ten areas for action to 2050"]
    F --> J["Annual State of the Digital Decade reporting"]
    G --> K["Data centre reporting and rating, product passports, disclosure"]
    K --> L["Evidence for next policy cycle"]
    J --> L
    I --> L
    H --> L
    L --> C
```

---

### The Strategic Foresight Report 2022

The Commission adopted the 2022 Strategic Foresight Report, titled *Twinning the green and digital transitions in the new geopolitical context*, on 29 June 2022 as COM(2022) 289 final. It was the third edition of the annual report. The report aims to identify emerging challenges and opportunities to help the Commission design policy and legislation. [europa](https://www.eesc.europa.eu/en/news-media/press-summaries/strategic-foresight-report-2022)[i-com](https://www.i-com.it/en/2022/07/08/2022-strategic-foresight-report/)

Key features:

- **Scope.** It offers a forward-looking analysis of how the twin transitions interact toward 2050, and builds on the JRC science-for-policy report on requirements for successful twin transitions. [europa](https://commission.europa.eu/strategy-and-policy/strategic-foresight/2022-strategic-foresight-report_en)
- **Geopolitical framing.** The Commission stressed that the twin objectives had taken on a significant security dimension because of geopolitical shifts. The report links twinning to resilience and open strategic autonomy, for instance by reducing dependencies on critical raw materials, energy, and digital components. [developmentaid](https://www.developmentaid.org/news-stream/post/145898/2022-strategic-foresight-digital-transitions)
- **Synergies identified.** Digital technologies will become increasingly important for achieving climate neutrality, reducing pollution, and restoring biodiversity, while pursuing the green transition will transform the digital sector. [europa](https://data.europa.eu/en/news/european-commissions-2022-strategic-foresight-report-out)
- **Sector lenses.** The report's supporting material examines transport, industry, construction, and agriculture.
- **Action areas.** It identifies ten key areas where action is needed to maximise synergies and consistency between the EU's climate ambitions and its potentially clashing digital goals. The full list is in the Communication itself, and readers should consult it directly rather than rely on summaries. [europa](https://www.eesc.europa.eu/en/news-media/press-summaries/strategic-foresight-report-2022)

Stakeholder reactions illustrate the range of emphasis. The European Economic and Social Committee called for a foresight agenda built around a development model combining economic, environmental, and social sustainability with people at the centre. Services-of-general-interest representatives stressed their role as employers and providers of essential services in a fair twin transition.

---

### Financing: The Recovery and Resilience Facility

The Recovery and Resilience Facility (RRF) is the clearest example of the twin transition written into binding financial rules. Each national plan must earmark at least 37% of its resources for the green transition and at least 20% for digital transformation. The Facility sits within NextGenerationEU and is governed by Regulation (EU) 2021/241. [epthinktank](https://epthinktank.eu/2021/01/29/economic-and-budgetary-outlook-for-the-european-union-2021/recovery-and-resilience-facility/)

Further features:

- **Evidence of overshoot.** The first 22 plans approved by the Council by end-2021 devoted around 40% of allocations to green and about 26% to digital, exceeding the minimums. [epthinktank](https://epthinktank.eu/2022/02/02/economic-and-budgetary-outlook-for-the-european-union-2022/structure-of-the-recovery-and-resilience-facility-3/)
- **Flagship areas.** The Commission encouraged national plans to focus on seven flagships, including clean technologies and renewables, building energy efficiency, sustainable transport, rapid broadband, digitalisation of public administration, data cloud capacities and sustainable processors, and digital skills education. The "data cloud capacities and sustainable processors" flagship is an explicit combination of both transitions. [epthinktank](https://epthinktank.eu/2021/01/29/economic-and-budgetary-outlook-for-the-european-union-2021/recovery-and-resilience-facility/)
- **Tagging.** Expenditure is assigned to green and digital categories using intervention-field tagging with coefficients, so a single measure can count toward both earmarks.
- **DNSH.** Measures must not significantly harm environmental objectives, so a digital investment is tested against green criteria.
- **Time limits.** The RRF is temporary, so its twin transition earmarks are a one-time stimulus design rather than a permanent funding rule. Later EU budget cycles use other instruments, such as the Digital Europe Programme and Horizon Europe.

---

### Digital Decade Policy Programme 2030

The Digital Decade is the EU's governance framework for digital change and is deliberately linked to the Green Deal.

- **Origins.** The Commission laid out its 2030 digital vision in the Digital Compass Communication of 9 March 2021. Decision (EU) 2022/2481, adopted on 14 December 2022, formally established the Digital Decade Policy Programme 2030. [europa](https://transition-pathways.europa.eu/system/files/2024-09/CELEX_32022D2481_EN_TXT.pdf)[europa](https://transition-pathways.europa.eu/digital-transition/establishing-digital-decade-policy-programme-2030)
- **Mechanism.** It is a monitoring and cooperation mechanism covering measurable targets in connectivity, digital skills, digital business, and digital public services; the Commission publishes a yearly State of the Digital Decade report from 2023, and Member States review national roadmaps every two years. [europa](https://data.europa.eu/en/news-events/news/digital-decade-policy-programme-2030)
- **Illustrative targets** (verify exact wording in the current Decision): basic digital skills for at least 80% of adults; 20 million employed ICT specialists; gigabit connectivity for all households and 5G in all populated areas; a 20% EU share of global semiconductor production by value; 10,000 climate-neutral, highly secure edge nodes; 75% of enterprises using cloud, AI, or big data; basic digital intensity for 90% of SMEs; and full online availability of key public services.
- **Green linkage.** The programme aims to strengthen digital sovereignty while aligning with broader goals such as the European Green Deal. Recitals of the Decision reference the Green Deal and the aim of a circular, climate-neutral economy, and sustainability is built into several objectives (for example, climate-neutral edge nodes). [europa](https://transition-pathways.europa.eu/digital-transition/establishing-digital-decade-policy-programme-2030)

The programme is an instance of the twin transition thesis in governance form. Digital targets are tracked with a common KPI cycle, and sustainability is expected to be considered in how those targets are met.

---

### Regulatory Instruments Linking Green and Digital

| Instrument | Pathway | Mechanism |
| --- | --- | --- |
| Energy Efficiency Directive (EU) 2023/1791 and Delegated Regulation (EU) 2024/1364 | Green for digital | Requires data centre operators above a threshold to report energy and sustainability indicators to a European database |
| Data centre rating scheme (proposal, 2026) | Green for digital | The Commission proposed a common rating scheme for data centres above 500 kW, to increase transparency on energy and water use; first labels expected in 2027, subject to Parliament and Council scrutiny. |
| EU Taxonomy Regulation (EU) 2020/852 | Constraint and driver | Technical screening criteria classify data processing and hosting activities as sustainable only if they meet efficiency criteria |
| Ecodesign for Sustainable Products Regulation (EU) 2024/1781 | Green for digital | Product requirements and a **Digital Product Passport** that uses digital data carriers for traceability, which is itself a digital-for-green tool |
| Right to repair rules, WEEE, and ecodesign rules for smartphones and tablets | Green for digital | Durability, repairability, and e-waste reduction for devices |
| Batteries Regulation (EU) 2023/1542 | Both | Carbon footprint, due diligence, and a digital battery passport |
| Corporate Sustainability Reporting Directive (EU) 2022/2464 and ESRS | Both | Digital reporting of sustainability information; digital tagging of disclosures |
| Data Act (EU) 2023/2854 and Common European Data Spaces (including a Green Deal data space) | Digital for green | Data access and sharing for environmental applications |
| Destination Earth and Earth-system digital twin initiatives | Digital for green | Simulation and monitoring to support climate adaptation decisions |
| AI Act (EU) 2024/1689 | Both | Governance of AI, with documentation duties that touch energy consumption for some general-purpose models [aa](https://www.aa.com.tr/en/europe/eu-proposes-rating-scheme-for-data-centers-energy-and-water-use/4063392) |

[Unverified] The scope, thresholds, and timelines of several instruments in this table have been under revision or simplification discussions. Check current legal texts and amendments before relying on application dates.

---

### International Perspectives

The twin transition label is EU-centred, but analogous policy pairings exist elsewhere.

| Region or body | Parallel |
| --- | --- |
| United Nations | The 2030 Agenda and the Global Digital Compact (2024) link digital cooperation to sustainable development |
| WBGU (Germany) | 2019 report on aligning digitalisation with sustainability |
| South Korea | The 2020 Korean New Deal combined a Digital New Deal and a Green New Deal |
| Singapore | Green Plan 2030 together with green data centre initiatives |
| Japan | Green growth strategy running alongside digital transformation programmes |
| Industry and civil society | Green Software Foundation (Software Carbon Intensity specification), ITU and GeSI work on ICT sector footprint |

Cross-regional comparison is complicated by differing definitions, system boundaries, and policy instruments, so equivalences here are approximate.

---

### Drivers and Rationale

| Driver | Argument |
| --- | --- |
| Climate and environmental urgency | Legally binding climate targets require rapid efficiency gains and new tools for monitoring and optimisation |
| Competitiveness | Leadership in clean technology and digital technology is seen as economically linked |
| Security and autonomy | Energy shocks and supply-chain risks increased the weight of resilience and reduced dependencies |
| Recovery from COVID-19 | Recovery funding was an opportunity to tie spending to structural goals |
| Coherence | Without alignment, policy fragments risk contradictions, such as expanding digital capacity while missing energy goals |
| Data availability | Environmental management increasingly relies on digital measurement, reporting, and verification |

---

### Critiques, Tensions, and Open Questions

Supporters argue that coordinated planning avoids contradictory policies, directs investment efficiently, and uses digital capability to accelerate decarbonisation. Critics and researchers raise the following concerns.

| Concern | Detail |
| --- | --- |
| Weak evidence for enablement | Claimed enabling effects are often modelled, not measured, and depend on counterfactual baselines |
| Rebound effects | Efficiency can lower costs and increase use, offsetting savings |
| Energy demand growth | Growth in cloud and AI workloads can increase electricity demand and grid pressure. For context, the Commission cited about 68 TWh of EU data centre electricity use in 2024, and the EU aims to triple data centre capacity over the next five to seven years. A 2025 technical assessment found that only about 1.9% of heat generated by EU data centres is reused. |
| Embodied footprint and materials | Device manufacturing, mining, and e-waste may be overlooked when only operational energy is counted |
| Rhetorical use | "Twin transition" may be used as a label for projects that are only digital or only green |
| Tension with deregulation | Competitiveness and simplification goals may conflict with detailed sustainability reporting or product requirements. Industry bodies such as the Federation of German Industries have argued that twin transition goals should be pursued coherently, and that new rules should not hinder data centre expansion or add unnecessary bureaucracy, while others argue that transparency rules are essential for credibility. |
| Social dimension | Digital divides, workforce transitions, and regional disparities may not be addressed by technology-led approaches alone [Aysu Bicer +2](https://www.aa.com.tr/en/europe/eu-proposes-rating-scheme-for-data-centers-energy-and-water-use/4063392) |

Reasonable analysts weigh these differently, so conclusions about net benefit should be treated as context-specific.

---

### Indicators for Tracking Twinning

| Pathway | Example indicators |
| --- | --- |
| Green for digital | PUE, water usage effectiveness, energy reuse factor (ISO/IEC 30134 series), share of renewable electricity, device lifetime, e-waste collection and recycling rate, Software Carbon Intensity |
| Digital for green | Verified avoided emissions per deployment, smart meter coverage, share of buildings with energy management systems, data availability for environmental reporting |
| Policy | Share of funds tagged green and digital, progress against Digital Decade KPIs, number of entities reporting under data centre and sustainability rules |
| Organizational | Maturity of digital capability and sustainability management assessed together, with outcome metrics reported alongside |

Common formulas:

$$PUE = \frac{E_{facility}}{E_{IT}}, \qquad WUE = \frac{W_{site}}{E_{IT}}, \qquad ERF = \frac{E_{reuse}}{E_{facility}}$$

where $W_{site}$ is annual site water use in litres, $E_{reuse}$ is energy exported for reuse, and the remaining terms are as defined by the ISO/IEC 30134 series.

---

### Practical Example: Earmark Check and Net Effect Analysis

The script combines two analyses. The first checks a hypothetical funding plan against RRF-style minimum shares. The second computes the net climate effect of a digital solution under different rebound assumptions. All figures are illustrative. Real analyses require sourced data, defined boundaries, and verified baselines, and results may vary with methodology.

**Example**

```python
# Part 1: RRF-style earmark check (illustrative plan, EUR billions)
total_plan = 20.0
climate_tagged = 7.8
digital_tagged = 4.6
MIN_CLIMATE, MIN_DIGITAL = 0.37, 0.20

climate_share = climate_tagged / total_plan
digital_share = digital_tagged / total_plan

print("RRF-style earmark check")
for label, share, minimum in (
    ("Climate", climate_share, MIN_CLIMATE),
    ("Digital", digital_share, MIN_DIGITAL),
):
    status = "compliant" if share >= minimum else "below minimum"
    print(f"{label} share: {share:.1%} (minimum {minimum:.0%}) -> {status}")

# Part 2: net effect of a digital solution (illustrative, kt CO2e per year)
gross_avoided = 120.0   # A: gross avoided emissions
f_op = 30.0             # operational footprint
f_emb = 20.0            # amortised embodied footprint
footprint = f_op + f_emb

print("Net climate effect of a digital solution")
print(f"ICT footprint: {footprint:.1f} kt CO2e")

for r in (0.2, 0.4, 0.6):
    rebound = r * gross_avoided
    net_avoided = gross_avoided - rebound
    net = net_avoided - footprint
    ratio = net_avoided / footprint
    verdict = "net benefit" if net > 0 else "net burden"
    print(
        f"r={r:.0%}: rebound={rebound:.1f} kt, net avoided={net_avoided:.1f} kt, "
        f"net={net:.1f} kt, ratio={ratio:.2f} -> {verdict}"
    )

breakeven = 1 - footprint / gross_avoided
print(f"Break-even rebound rate: {breakeven:.1%}")
```

**Output**

```text
RRF-style earmark check
Climate share: 39.0% (minimum 37%) -> compliant
Digital share: 23.0% (minimum 20%) -> compliant
Net climate effect of a digital solution
ICT footprint: 50.0 kt CO2e
r=20%: rebound=24.0 kt, net avoided=96.0 kt, net=46.0 kt, ratio=1.92 -> net benefit
r=40%: rebound=48.0 kt, net avoided=72.0 kt, net=22.0 kt, ratio=1.44 -> net benefit
r=60%: rebound=72.0 kt, net avoided=48.0 kt, net=-2.0 kt, ratio=0.96 -> net burden
Break-even rebound rate: 58.3%
```

**Interpretation:** The funding plan meets both minimum shares because tags are assigned per intervention field and a measure can count toward both. The digital solution delivers a net benefit at 20% and 40% rebound but becomes a net burden at 60%, because the break-even rebound rate is about 58%. The same solution therefore flips from benefit to burden based on a single behavioural assumption, which illustrates why twin transition claims need explicit boundaries, measured rebound, and verified footprints.

---

### Implications for Organizations

| Policy signal | Organizational response |
| --- | --- |
| Joint funding and taxonomy criteria | Align digital investment cases with environmental criteria and DNSH-style screening |
| Data centre and energy reporting | Collect metered energy, water, and heat-reuse data; assign data owners |
| Product passports and ecodesign | Prepare product and supplier data in structured, machine-readable form |
| Sustainability disclosure | Treat reporting as a data engineering problem with lineage and assurance |
| Digital Decade skills targets | Build workforce capability in both digital and sustainability domains |
| Foresight and geopolitical framing | Assess dependency risks in cloud, hardware, and critical materials |

For maturity assessment, the twin transition suggests measuring digital capability and sustainability management jointly, so that an organization with advanced digital tooling but a large, unmanaged footprint is not scored as mature.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming digitalisation is automatically green | Increased footprint without net benefit | Use net accounting with explicit boundaries |
| Ignoring embodied emissions | Understated footprint | Include hardware lifecycle in assessments |
| Reporting gross avoided emissions only | Overstated benefit | Report footprint, rebound assumptions, and uncertainty |
| Treating the label as strategy | Fragmented projects | Define measurable joint objectives and governance |
| Relying on outdated policy details | Compliance gaps | Track legislative status and delegated acts |
| Over-attributing EU concepts globally | Misaligned comparisons | State jurisdiction and definition used |

---

### Conclusion

The twin transition concept emerged from the convergence of sustainability-transitions research, ICT-for-sustainability work, and, most visibly, EU policy from 2019 onward. It holds that digital and green change should be coupled so that digital technologies accelerate sustainability while the digital sector reduces its own footprint. In the EU it took concrete form through the Green Deal and Digital Strategy, joint funding earmarks in the Recovery and Resilience Facility, the 2022 Strategic Foresight Report, the Digital Decade Policy Programme, and sector rules such as data centre reporting and ratings, ecodesign, and disclosure. The concept's strength is coherence, but its benefits depend on net accounting that includes embodied footprint and rebound. Sound practice treats twinning as a measurable design goal tied to outcome indicators, not a presumption.

---

### Related Topics

- European Green Deal and European Climate Law fundamentals
- Digital Decade targets, KPIs, and national roadmaps
- Strategic foresight methods and the JRC twin transition analysis
- Recovery and Resilience Facility tagging methodology and DNSH
- EU Taxonomy and technical screening criteria for digital activities
- Data centre energy efficiency: PUE, WUE, ERF, and the EU rating scheme
- Digital Product Passport and ecodesign requirements
- Rebound effects and net-impact assessment of digital solutions
- ICT sector footprint estimation and embodied emissions
- Software Carbon Intensity and green software practices
- Critical raw materials, open strategic autonomy, and supply-chain risk
- Just transition and digital inclusion
- Sustainability and digital maturity models for organizations
- International digital-green policy comparisons
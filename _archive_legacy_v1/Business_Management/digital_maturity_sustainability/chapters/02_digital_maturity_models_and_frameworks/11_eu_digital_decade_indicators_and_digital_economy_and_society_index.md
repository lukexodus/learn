## EU Digital Decade Indicators and Digital Economy and Society Index

### Overview

The **Digital Economy and Society Index (DESI)** was the European Commission's composite index for tracking the digital performance of EU Member States. The **Digital Decade** is the EU's policy framework to 2030. It replaces DESI's descriptive benchmarking with legally anchored targets, key performance indicators (KPIs), and a cooperative monitoring cycle. Together they form one of the most widely used public-sector examples of a digital maturity measurement system: a composite index that ranks countries, then a target-and-trajectory model that steers them.

**Key Points**

- DESI (2014 to 2022) ranked Member States on a 0 to 100 composite score.
- The Digital Decade Policy Programme 2030 (Decision (EU) 2022/2481) sets measurable 2030 targets across four "cardinal points".
- Monitoring shifted from ranking to trajectory tracking, with annual reports, country reports, and national roadmaps.
- DESI's indicator logic was carried into Digital Decade monitoring rather than discarded. The composite ranking itself was retired after the 2022 edition.

### Policy Background

- **2030 Digital Compass (March 2021):** the Commission communication that proposed the four cardinal points (skills, infrastructure, business, public services) and the first quantified 2030 ambitions.
- **Digital Decade Policy Programme 2030 (Decision (EU) 2022/2481, in force January 2023):** converts the Compass ambitions into binding general objectives and targets, with an annual governance cycle.
- **European Declaration on Digital Rights and Principles (2023):** a political commitment to human-centric, rights-respecting digital transformation. It frames the "why" behind the measured targets.

### Digital Economy and Society Index

#### Evolution

| Period | Structure |
| --- | --- |
| 2014 to 2020 | Five dimensions: Connectivity, Human Capital, Use of Internet, Integration of Digital Technology, Digital Public Services |
| 2021 to 2022 | Restructured into four dimensions aligned with the Digital Compass (Use of Internet folded into other dimensions) |
| 2023 onward | No new DESI ranking; indicators continue under Digital Decade monitoring |

#### The Four Dimensions (2021/2022 Structure)

| Dimension | Example sub-dimensions and indicators |
| --- | --- |
| Human Capital | Internet user skills (at least basic digital skills); advanced skills (ICT specialists, female ICT specialists, ICT graduates) |
| Connectivity | Fixed broadband take-up; fixed very high capacity network (VHCN) and fibre-to-the-premises coverage; 5G coverage and spectrum; broadband price index |
| Integration of Digital Technology | SME digital intensity; enterprise use of cloud, big data, AI, e-invoicing; e-commerce and online sales |
| Digital Public Services | e-Government users; digital public services for citizens and for businesses; open data |

The exact indicator list and weights varied between editions. [Unverified: check the methodological note of the specific edition before reuse.]

#### Methodology

1. **Indicator collection.** Sources include Eurostat ICT usage surveys (households and enterprises), Commission studies, and commercial or regulatory connectivity datasets.
2. **Normalisation.** Indicators are rescaled to a common range using min-max scaling:

$$x' = \frac{x - x_{min}}{x_{max} - x_{min}}$$

3. **Aggregation.** Normalised indicators are combined with weights into sub-dimension scores, then dimension scores, then the overall index:

$$DESI = 100 \times \sum_{d=1}^{4} w_d \cdot S_d$$

In the four-dimension editions, dimensions were weighted equally ($w_d = 0.25$). [Inference: verify against the edition's methodology note.]

#### Strengths and Weaknesses

- **Strengths:** simple league table, comparable across time and countries, and transparent indicator lineage.
- **Weaknesses:** min-max scaling is relative to the observed range, so a country can rise in rank without improving in absolute terms. Composite scores can also hide critical gaps, because strong connectivity can offset weak skills.

### Digital Decade Indicators and Targets

| Cardinal point | 2030 target | Core KPI |
| --- | --- | --- |
| Digital skills | At least 80% of adults with basic digital skills | Share of individuals aged 16 to 74 with at least basic digital skills |
| Digital skills | 20 million employed ICT specialists, with gender convergence | Employed ICT specialists; female share |
| Infrastructure | Gigabit connectivity for all households | Fixed gigabit network coverage |
| Infrastructure | 5G in all populated areas | 5G coverage of populated areas |
| Infrastructure | 20% of world semiconductor production value in the EU | EU share of global production value |
| Infrastructure | 10,000 climate-neutral, highly secure edge nodes | Edge nodes deployed |
| Infrastructure | EU at the forefront of quantum capabilities | Quantum computing milestones |
| Business | 75% of enterprises use cloud, big data, or AI | Enterprise adoption rates |
| Business | More than 90% of SMEs at basic digital intensity | SME digital intensity |
| Business | Growth in scale-ups and unicorns (commonly cited as 500) | Number of unicorns |
| Public services | 100% of key public services online | Key public services for citizens and businesses |
| Public services | 100% of citizens with access to e-health records | Online access to electronic health records |
| Public services | 80% of citizens using digital ID | eID usage and availability |

The unicorn figure is cited differently across policy documents. [Unverified: confirm against the text of Decision (EU) 2022/2481.]

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="13">
<title>Digital Decade Four Cardinal Points (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Digital Decade Four Cardinal Points (svg_diagram)</text>
<rect x="20" y="50" width="160" height="170" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="100" y="75" text-anchor="middle" font-weight="bold">Skills</text>
<text x="100" y="105" text-anchor="middle">80% basic skills</text>
<text x="100" y="128" text-anchor="middle">20M ICT specialists</text>
<text x="100" y="151" text-anchor="middle">Gender convergence</text>
<rect x="195" y="50" width="160" height="170" rx="8" fill="#e6f6ee" stroke="#2f855a" />
<text x="275" y="75" text-anchor="middle" font-weight="bold">Infrastructure</text>
<text x="275" y="105" text-anchor="middle">Gigabit for all</text>
<text x="275" y="128" text-anchor="middle">5G populated areas</text>
<text x="275" y="151" text-anchor="middle">Chips, edge, quantum</text>
<rect x="370" y="50" width="160" height="170" rx="8" fill="#fdf3e1" stroke="#c05621" />
<text x="450" y="75" text-anchor="middle" font-weight="bold">Business</text>
<text x="450" y="105" text-anchor="middle">75% cloud/AI/big data</text>
<text x="450" y="128" text-anchor="middle">90% SMEs basic level</text>
<text x="450" y="151" text-anchor="middle">Scale-ups, unicorns</text>
<rect x="545" y="50" width="160" height="170" rx="8" fill="#f3e8fb" stroke="#6b46c1" />
<text x="625" y="75" text-anchor="middle" font-weight="bold">Public Services</text>
<text x="625" y="105" text-anchor="middle">100% key services online</text>
<text x="625" y="128" text-anchor="middle">100% e-health access</text>
<text x="625" y="151" text-anchor="middle">80% use digital ID</text>
</svg>

### Monitoring and Governance Cycle

The Digital Decade replaces a one-off ranking with an annual, iterative cycle.

```mermaid
flowchart TD
    A["Commission: State of the Digital Decade report"] --> B["Country reports and KPI trajectories"]
    B --> C["Member States: national Digital Decade strategic roadmaps"]
    C --> D["Commission assessment and recommendations"]
    D --> E["Member States respond and adjust measures"]
    E --> F["Multi-country projects and EDICs"]
    F --> A
```

**Main instruments**

- **State of the Digital Decade report:** annual Commission report (published around mid-year) on EU progress against the targets.
- **Country reports:** per-Member State KPI values, national trajectories, and gaps.
- **National strategic roadmaps:** Member State plans with national targets and measures, updated on a recurring basis.
- **Recommendations:** the Commission can issue recommendations where progress lags, and Member States must report how they followed them.
- **Digital Decade eBarometer:** Eurobarometer survey on citizen attitudes and digital rights.
- **Multi-country projects and EDICs:** European Digital Infrastructure Consortia for shared investments that no single Member State could fund.

### DESI vs Digital Decade

| Aspect | DESI | Digital Decade monitoring |
| --- | --- | --- |
| Purpose | Benchmark and rank | Steer toward legally anchored targets |
| Output | Composite score and league table | KPI values, trajectories, recommendations |
| Targets | None (relative ranking) | Explicit 2030 targets, EU and national |
| Sensitivity to peers | High (min-max depends on other countries) | Lower (progress measured against a fixed target) |
| Governance | Annual publication | Annual cycle with roadmaps and cooperation mechanism |

### Sustainability Dimension

For digital maturity and sustainability, the relevant aspects are:

- The Digital Decade's general objectives include a **sustainable** digital transformation, and the infrastructure targets (climate-neutral edge nodes, sustainable semiconductors) embed environmental criteria into digital KPIs.
- Complementary EU measures on data centre energy reporting and rating (under the Energy Efficiency Directive) feed the evidence base. [Inference: these are complementary instruments, not direct Digital Decade KPIs.]
- Sustainability is measured more thinly than skills or connectivity, so organisations modelling "sustainable digital maturity" typically add their own indicators, such as energy per workload, e-waste rates, and emissions intensity of digital services.

### Practical Example: Two Scoring Models

The following Python example contrasts a DESI-style relative index with a Digital Decade-style target-and-trajectory assessment. Data is illustrative.

```python
def min_max(values):
    lo, hi = min(values), max(values)
    return [(v - lo) / (hi - lo) for v in values]

# Illustrative indicators for three fictitious countries
countries = ["A", "B", "C"]
indicators = {
    "basic_skills":   [70, 50, 60],
    "vhcn_coverage":  [95, 70, 80],
    "cloud_adoption": [55, 30, 40],
    "egov_score":     [85, 60, 75],
}
weights = {k: 0.25 for k in indicators}  # equal weights

normalised = {k: min_max(v) for k, v in indicators.items()}
scores = {}
for i, c in enumerate(countries):
    scores[c] = 100 * sum(weights[k] * normalised[k][i] for k in indicators)

for c, s in scores.items():
    print(f"DESI-style score {c}: {s:.1f}")

# Digital Decade-style trajectory check for one KPI
def trajectory(v_old, y_old, v_new, y_new, target, target_year=2030):
    observed = (v_new - v_old) / (y_new - y_old)
    required = (target - v_new) / (target_year - y_new)
    return observed, required

obs, req = trajectory(56.0, 2023, 59.0, 2025, target=80.0)
print(f"Observed: {obs:.1f} pp/yr, required: {req:.1f} pp/yr, ratio: {obs/req:.2f}")
print("Status:", "on track" if obs >= req else "off track")
```

**Output**



```
DESI-style score A: 100.0
DESI-style score B: 0.0
DESI-style score C: 47.5
Observed: 1.5 pp/yr, required: 4.2 pp/yr, ratio: 0.36
Status: off track
```

The first model shows the relative-scaling effect: country B scores 0 despite non-trivial absolute values, because min-max scaling depends on the sample. The second model compares the observed pace against the pace required to hit the target, which is closer to how Digital Decade trajectories work.

### Applying the Frameworks as a Maturity Model

1. **Select indicators** that map to the four cardinal points, reusing Eurostat-compatible definitions for comparability.
2. **Set targets** using the Digital Decade values as reference points.
3. **Define maturity levels** by progress against target (for example, below 50%, 50 to 80%, above 80%, target met).
4. **Track trajectories** annually rather than relying on a single score.
5. **Report gaps per indicator**, not only a composite, to avoid masking weak areas.
6. **Add sustainability indicators** where the EU set lacks coverage.

### Limitations

- Survey-based indicators carry sampling error and publication lags, so the latest values can be one to two years old. Behaviour and definitions may vary by edition.
- Indicator definitions and targets can be revised between editions, which breaks time-series comparability. [Inference]
- National averages hide regional and urban-rural divides.
- Adoption indicators measure uptake, not outcomes or value created.

**Conclusion**

DESI established the practice of quantified, comparable digital benchmarking across the EU. The Digital Decade builds on its indicator base and adds binding targets, trajectories, and a cooperative governance cycle. For digital maturity work, the practical lesson is to pair a transparent indicator set with explicit targets and pace-based tracking, and to extend it with sustainability indicators where official frameworks are thin.

**Related Topics**

- Digital Compass and the European Declaration on Digital Rights and Principles
- Eurostat ICT usage surveys and indicator definitions
- Composite index design: normalisation, weighting, and sensitivity analysis
- European Digital Infrastructure Consortia (EDICs) and multi-country projects
- Data centre energy efficiency reporting and rating schemes
- Other maturity frameworks (for example, capability maturity models and OECD digital government indices)
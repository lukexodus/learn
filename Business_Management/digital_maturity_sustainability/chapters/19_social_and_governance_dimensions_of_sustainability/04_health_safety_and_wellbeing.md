## Health, Safety and Wellbeing


### Scope and Definitions

Health, Safety and Wellbeing (HSW) is the social-sustainability domain concerned with preventing work-related harm and actively promoting the physical, psychological and social flourishing of people affected by an organization's operations. That covers employees, contractors, value-chain workers, customers and communities. It sits under the "S" (Social) pillar of ESG and depends on the "G" (Governance) pillar: accountability, oversight, worker participation, assurance and transparent reporting.

| Term | Working definition |
| --- | --- |
| **Occupational health** | Prevention and management of work-related illness and exposure (noise, chemicals, ergonomic load, chronic stress). |
| **Safety** | Prevention of acute injury and harm from hazardous energy, machinery, vehicles, falls, fire and similar events. |
| **Wellbeing** | A broader state covering physical, mental, social and financial dimensions, including workload, autonomy, belonging, fairness and work-life balance. |
| **Psychosocial hazard** | A feature of work organization, social context or the work environment with potential to cause psychological or physical harm (excessive demands, low control, harassment, poor change management). |
| **Hazard vs. risk** | A hazard is a source of potential harm. Risk is the combination of the likelihood and severity of that harm. |

**Why it matters for Digital Maturity and Sustainability**

- Digital technology is both a **control** (sensors, predictive analytics, remote operation, digital permits) and a **hazard** (technostress, constant connectivity, algorithmic pressure, surveillance, sedentary work, hazardous e-waste and mineral supply chains).
- A digitally mature organization treats HSW data as governed, decision-grade information. It does not treat it as a compliance by-product.
- Contribution to the UN Sustainable Development Goals: SDG 3 (Good Health and Well-being) and SDG 8 (Decent Work and Economic Growth, notably target 8.8 on safe and secure working environments).
- In 2022 the International Labour Conference added "a safe and healthy working environment" to the ILO Fundamental Principles and Rights at Work. This elevates occupational safety and health (OSH) conventions such as C155 (Occupational Safety and Health, 1981) and C187 (Promotional Framework for OSH, 2006) to the same tier as freedom of association and the abolition of forced and child labour.
- ILO estimates published in 2023 (for the year 2019) put work-related deaths at roughly 2.9 million per year, the large majority from work-related disease. These figures are periodically revised.

**Key Points**

- Health, safety and wellbeing are related but distinct. Low injury rates do not imply good health or wellbeing.
- Psychosocial risk is treated in modern standards as a core OSH risk, not a "soft" extra.
- Digital tools change *how* HSW is managed and *which* hazards exist. Governance determines whether those changes help or harm workers.

### Conceptual Foundations

#### Hierarchy of Controls

Risk controls are ranked by reliability. Controls that remove the hazard rely less on human behavior and are preferred over those that depend on workers behaving correctly.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<title>Hierarchy of Controls with Digital Examples (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Hierarchy of Controls with Digital Examples (svg_diagram)</text>
<text x="30" y="46" font-family="sans-serif" font-size="11" fill="#555555">Most effective</text>
<rect x="30" y="52" width="320" height="52" rx="6" fill="#7bc67e" stroke="#2f6b33" />
<text x="190" y="84" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">1. Elimination</text>
<text x="370" y="82" font-family="sans-serif" font-size="12" fill="#333333">Remote operation or robots remove people from the hazard</text>
<rect x="50" y="114" width="280" height="52" rx="6" fill="#b5d96b" stroke="#5b7a1f" />
<text x="190" y="146" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">2. Substitution</text>
<text x="370" y="144" font-family="sans-serif" font-size="12" fill="#333333">Cobots replace manual handling; lower-hazard materials</text>
<rect x="70" y="176" width="240" height="52" rx="6" fill="#f2d45c" stroke="#8a7410" />
<text x="190" y="208" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">3. Engineering</text>
<text x="370" y="206" font-family="sans-serif" font-size="12" fill="#333333">Geofencing, interlocks, gas and thermal sensors</text>
<rect x="90" y="238" width="200" height="52" rx="6" fill="#f5a65b" stroke="#9a5a14" />
<text x="190" y="270" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">4. Administrative</text>
<text x="370" y="268" font-family="sans-serif" font-size="12" fill="#333333">Digital permit-to-work, e-learning, fatigue-aware rostering</text>
<rect x="110" y="300" width="160" height="52" rx="6" fill="#ee7b6b" stroke="#8f2d20" />
<text x="190" y="332" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">5. PPE</text>
<text x="370" y="330" font-family="sans-serif" font-size="12" fill="#333333">Smart PPE, computer-vision compliance checks</text>
<text x="30" y="372" font-family="sans-serif" font-size="11" fill="#555555">Least effective</text>
</svg>

#### Safety-I and Safety-II

- **Safety-I** defines safety as the absence of accidents and focuses on analyzing failures (lagging indicators, root-cause analysis).
- **Safety-II** defines safety as the presence of adaptive capacity. It studies how work normally succeeds, including everyday adjustments and workarounds, and builds resilience.
- Digital data supports both views: incident analytics for Safety-I, and near-miss narratives, "work-as-done" observation and positive-deviance analysis for Safety-II.

The "safety pyramid" (Heinrich ratios such as 1:29:300) is often cited, but its fixed ratios are widely criticized as not empirically robust. Treat it as an illustration of why near-misses carry signal, not as a predictive law.

#### Leading vs. Lagging Indicators

| Type | Examples | Strength | Limitation |
| --- | --- | --- | --- |
| **Lagging** | Lost-time injuries, fatalities, occupational disease cases, absence days | Objective, comparable, required by reporting frameworks | Reactive; low counts are statistically noisy |
| **Leading** | Near-miss reports, hazard observations closed on time, training completion, overdue corrective actions, fatigue-risk scores, engagement and psychosocial survey results | Proactive, allow early intervention | Can be gamed; validity depends on data quality and worker trust |

#### Risk Assessment Basics

A simple semi-quantitative model scores each hazard on likelihood $L$ and severity $S$ (commonly 1 to 5):

$$R = L \times S$$

Scores map to action bands (for example, 1 to 4 low, 5 to 9 medium, 10 to 16 high, 17 to 25 critical). Residual risk after controls is re-scored, and the assessment is reviewed after incidents, process changes and technology introduction.

### Standards, Regulation and Reporting Landscape

| Instrument | Type | Relevance |
| --- | --- | --- |
| **ISO 45001:2018** | Certifiable management system standard | OSH management system using Plan-Do-Check-Act; worker consultation and participation; leadership accountability. Replaced OHSAS 18001. |
| **ISO 45002:2023** | Guidance | General guidelines for implementing ISO 45001. |
| **ISO 45003:2021** | Guidance | Managing psychosocial risks within an OSH system (work organization, social factors, work environment). |
| **ILO C155 / C187** | International labour conventions | National OSH policy and promotional frameworks; basis for the 2022 fundamental-principle status. |
| **EU Framework Directive 89/391/EEC** | EU law | Employer duty to assess and prevent risks; worker information, consultation and participation. |
| **EU Directive 90/270/EEC** | EU law | Minimum requirements for work with display screen equipment (ergonomics, breaks, eyesight). |
| **US OSHA recordkeeping (29 CFR 1904)** | US regulation | Defines recordable cases and the TRIR/DART convention. |
| **GRI 403 (2018)** | Voluntary reporting standard | Ten disclosures (403-1 to 403-10) covering the management system, hazard identification, occupational health services, worker participation, training, health promotion, value-chain impacts, coverage, injuries and ill health. |
| **ESRS S1 / S2** | EU sustainability reporting standards | S1 covers own workforce, including health and safety metrics (S1-14) and work-life balance metrics (S1-15); S2 covers value-chain workers. |
| **EU Corporate Sustainability Due Diligence Directive (CSDDD)** | EU law | Due diligence on adverse human-rights and environmental impacts in operations and value chains, including health and safety. |

Jurisdictional requirements differ substantially. Applicability thresholds, phase-in dates and content for ESRS and CSDDD have been under active revision in the EU, so [Unverified] any specific scope or timing claim should be checked against the current official text before reliance.

**Key Points**

- ISO 45001 is the backbone for management systems. ISO 45003 extends it to psychosocial risk.
- GRI 403 and ESRS S1 define *what to disclose*. Management systems define *how to control*. Digital platforms connect the two through traceable data.
- Legal minimums are a floor. Maturity involves going beyond compliance toward prevention and wellbeing promotion.

### The Digital Maturity Dimension

#### Maturity Progression

| Level | Characteristic | Typical HSW practice |
| --- | --- | --- |
| 1. Ad hoc | Paper forms, spreadsheets, email | Incidents logged late; inconsistent definitions; annual reporting scramble |
| 2. Digitized | Central EHS (Environment, Health and Safety) software, mobile reporting | Standardized incident and inspection records; basic dashboards |
| 3. Integrated | EHS data linked with HR, operations, maintenance and contractor systems | Cross-functional analysis (for example overtime against injury rates); automated regulatory reporting |
| 4. Predictive | Sensors, analytics and machine learning on leading indicators | Risk scoring, early-warning alerts, targeted interventions |
| 5. Adaptive and governed | Continuous learning loops with ethical, privacy and worker-participation guardrails | Digital twins for scenario testing; transparent algorithms; worker co-design |

Higher technical maturity does not automatically mean higher HSW maturity. A level-4 analytics capability without trust and consultation can reduce reporting and worsen outcomes.

#### Enabling Technologies

- **Mobile and connected-worker apps:** incident and near-miss reporting, checklists, e-learning, lone-worker check-in.
- **IoT and wearables:** gas, heat, noise and vibration sensors; proximity detection; fatigue and heat-stress monitoring.
- **Computer vision:** detection of missing PPE, restricted-zone entry, forklift and pedestrian conflicts.
- **Digital permit-to-work and lockout/tagout:** enforced sequencing and sign-off for high-risk tasks.
- **Robotics, drones and remote operation:** removing people from confined spaces, heights and hazardous zones.
- **Digital twins and simulation:** testing layout, evacuation and process changes before deployment.
- **AR/VR training:** rehearsing rare, high-consequence scenarios safely.
- **Text analytics and NLP:** mining incident narratives and near-miss reports for recurring themes.
- **Predictive analytics:** combining leading indicators with operational context to prioritize inspections and interventions.

#### Closed-Loop Digital HSW Management

```mermaid
flowchart LR
    A["Sense: sensors, reports, HR and operations data"] --> B["Integrate: governed data platform"]
    B --> C["Analyse: leading indicators, risk models"]
    C --> D["Act: controls, coaching, resourcing"]
    D --> E["Verify: audits, worker feedback"]
    E --> F["Report: GRI 403, ESRS S1, board"]
    F --> A
    G["Guardrails: privacy, consultation, ethics"] -.-> B
    G -.-> C
    G -.-> D
```

### Digital-Era Health and Wellbeing Hazards

| Hazard | Mechanism | Example controls |
| --- | --- | --- |
| **Technostress and information overload** | Constant notifications, tool proliferation, pace of change | Notification norms, tool rationalization, change-management support |
| **Always-on culture** | Blurred work-life boundary, extended availability | Right-to-disconnect policies, manager role-modeling, workload review (some jurisdictions legislate this) |
| **Display-screen ergonomics and sedentary work** | Static posture, eye strain, repetitive strain | Workstation assessment (including home), movement breaks, adjustable equipment |
| **Algorithmic management** | Opaque targets, intensified pace, reduced autonomy, automated discipline | Human oversight, explainability, contestability, worker consultation on metrics |
| **Workplace surveillance** | Monitoring that erodes trust and increases stress | Proportionality, data minimization, transparency, no covert monitoring |
| **Platform and gig work** | Income instability, weak safety coverage, exposure to traffic and violence risk | Platform duty of care, insurance, incident reporting channels |
| **Isolation in remote and hybrid work** | Reduced social support, weaker boundary management | Team rituals, check-ins, access to support services |
| **Digital supply-chain hazards** | Mineral extraction, electronics manufacturing, e-waste dismantling (chemical, physical, child-labor exposure) | Supplier due diligence, audits, responsible-sourcing programs, extended producer responsibility |
| **Content moderation and data labeling** | Exposure to disturbing material, performance pressure | Exposure limits, counseling access, rotation, vendor standards |
| **Automation transition** | Job-security anxiety, reskilling pressure | Early consultation, reskilling programs, transparent transition plans |

**Example: Algorithmic scheduling in a warehouse**

A warehouse introduces a system that assigns pick rates dynamically. A good-practice response includes:

1. A risk assessment covering musculoskeletal load and pace-related stress before go-live.
2. A cap on algorithmically assigned rates, with a worker-accessible way to flag unsafe targets.
3. Review of injury, near-miss and attrition data by shift after deployment.
4. Documented human review of any automated disciplinary flag.

### Measurement and Metrics

#### Core Safety Rate Formulas

Lost Time Injury Frequency Rate (LTIFR), per million hours worked:

$$\text{LTIFR} = \frac{\text{LTIs} \times 1{,}000{,}000}{\text{hours worked}}$$

Total Recordable Incident Rate (TRIR), OSHA-style convention per 200,000 hours (100 full-time workers at 40 hours for 50 weeks):

$$\text{TRIR} = \frac{\text{recordable cases} \times 200{,}000}{\text{hours worked}}$$

Severity rate (one common convention):

$$\text{Severity rate} = \frac{\text{lost days} \times 1{,}000{,}000}{\text{hours worked}}$$

Absenteeism rate:

$$\text{Absenteeism} = \frac{\text{days lost to absence}}{\text{scheduled working days}} \times 100$$

Normalization bases (200,000 vs. 1,000,000 hours), the definition of "lost time" and the treatment of contractors vary across organizations, sectors and jurisdictions. Always state the convention used and avoid comparing rates produced under different definitions.

#### Wellbeing and Psychosocial Indicators

- Validated instruments: the WHO-5 Well-Being Index, COPSOQ (Copenhagen Psychosocial Questionnaire) and the UK HSE Management Standards Indicator Tool.
- Organizational signals: employee engagement or eNPS, voluntary turnover, return-to-work rates, utilization of support services, overtime and leave-taking patterns.
- Cautions: survey anonymity thresholds (minimum group sizes before reporting), response-rate bias, and avoiding the use of individual-level wellbeing data in performance decisions.

#### Reporting Alignment

| Metric family | GRI 403 | ESRS S1 |
| --- | --- | --- |
| Injuries and fatalities | 403-9 | S1-14 |
| Work-related ill health | 403-10 | S1-14 |
| Management system coverage | 403-8 | S1-14 (coverage of workers by H&S management system) |
| Work-life balance | Not a dedicated disclosure | S1-15 |

#### Worked Example

A manufacturer records, over one reporting year: 1,200,000 hours worked, 6 lost-time injuries, 15 recordable cases, 84 lost days and 240 near-miss reports.

```python
from dataclasses import dataclass


@dataclass
class SafetyPeriod:
    hours_worked: float
    lost_time_injuries: int
    recordable_cases: int
    lost_days: int
    near_misses: int

    def ltifr(self) -> float:
        return self.lost_time_injuries * 1_000_000 / self.hours_worked

    def trir(self) -> float:
        return self.recordable_cases * 200_000 / self.hours_worked

    def severity_rate(self) -> float:
        return self.lost_days * 1_000_000 / self.hours_worked

    def near_miss_ratio(self) -> float:
        # Near-miss reports per recordable case; a rising value often
        # indicates a healthier reporting culture, not more hazards.
        return self.near_misses / max(self.recordable_cases, 1)


period = SafetyPeriod(
    hours_worked=1_200_000,
    lost_time_injuries=6,
    recordable_cases=15,
    lost_days=84,
    near_misses=240,
)

print(f"LTIFR:            {period.ltifr():.2f}")
print(f"TRIR:             {period.trir():.2f}")
print(f"Severity rate:    {period.severity_rate():.2f}")
print(f"Near-miss ratio:  {period.near_miss_ratio():.1f}")
```

**Output**

```text
LTIFR:            5.00
TRIR:             2.50
Severity rate:    70.00
Near-miss ratio:  16.0
```

Interpretation: with only 6 lost-time injuries, a change of one or two cases moves LTIFR substantially. Trends should be read over multiple periods, alongside leading indicators, and not as single-period verdicts.

### Data Governance, Privacy and Ethics

HSW data often includes sensitive personal information. Digital maturity requires explicit guardrails.

- **Legal basis and special-category data:** in the EU, health data falls under the GDPR's special categories (Article 9), with stricter conditions for processing. Consent in an employment relationship is generally considered problematic because of the power imbalance, so organizations typically rely on other bases such as legal obligation, with regulator guidance varying by country.
- **Proportionality and data minimization:** collect only what is needed for a defined safety purpose. Prefer aggregated or de-identified analytics over individual-level monitoring.
- **Impact assessment:** conduct a Data Protection Impact Assessment (or equivalent) before deploying wearables, cameras or biometric systems.
- **Consultation:** involve workers and their representatives before introducing monitoring technology, in line with ISO 45001's participation requirements and many national labor laws.
- **AI-specific rules:** under the EU AI Act, AI systems used in employment and worker management are classified as high-risk, and inferring emotions of workers in the workplace is prohibited except for medical or safety reasons. Obligations and dates are phased, so confirm the current applicability.
- **Purpose limitation:** safety data should not be silently repurposed for productivity ranking or discipline. Declare permitted uses in policy and enforce them technically through access controls and audit logs.
- **Security:** health and incident data require encryption, role-based access and retention limits.

**Example: Fatigue-monitoring wearable policy (illustrative configuration)**

```yaml
program: fatigue-risk-monitoring
purpose: "Reduce fatigue-related incidents in night-shift vehicle operations"
participation: voluntary          # opt-out without adverse consequence
data_minimization:
  collect: [sleep_duration_estimate, shift_pattern]
  do_not_collect: [location_outside_shift, health_diagnoses, social_media]
processing:
  individual_data_visible_to: [employee]
  employer_visibility: aggregated_only   # min group size 10
  alert_route: "employee-first, then voluntary supervisor check-in"
governance:
  consultation_completed: true
  dpia_completed: true
  retention_days: 90
  prohibited_uses: [performance_ranking, disciplinary_action, hiring_decisions]
review_cycle_months: 6
```

**Key Points**

- Trust is a precondition for data quality. Workers under-report when they fear surveillance or blame.
- Voluntary, transparent, minimally invasive designs generally outperform covert or punitive ones. Outcomes depend on the organizational context and may vary.

### Governance Dimension

Governance determines whether HSW intent becomes outcomes.

- **Leadership and board oversight:** ISO 45001 assigns accountability to top management. Many boards review HSW performance (leading and lagging indicators, serious-incident learning) at a committee level.
- **Worker participation:** joint health and safety committees, elected safety representatives, anonymous reporting channels and protection against retaliation for raising concerns.
- **Accountability and incentives:** executive and management incentives should not reward low reported injury counts alone, since this can suppress reporting. Balanced scorecards combine leading indicators, learning quality and wellbeing measures.
- **Contractor and supply-chain management:** pre-qualification, onboarding, performance monitoring and audit of contractors and suppliers. Contractors often carry disproportionate risk and are frequently under-reported.
- **Assurance:** internal audit, third-party certification (ISO 45001) and limited or reasonable assurance of reported sustainability data. Digital audit trails improve traceability.
- **Learning systems:** just-culture principles (distinguishing honest error from reckless behavior), blameless investigation methods and systematic sharing of lessons across sites.
- **Remediation and grievance mechanisms:** accessible channels for workers and value-chain stakeholders, with documented follow-up.

### Implementation Roadmap

1. **Baseline:** map hazards, legal obligations and current data flows. Assess HSW digital maturity and psychosocial risk exposure.
2. **Define governance:** policy, accountability, worker-participation mechanisms and data-use principles before choosing technology.
3. **Standardize definitions and data:** common taxonomy for incidents, severity, hours worked and contractors. Fix data quality at the source.
4. **Digitize high-value workflows:** incident and near-miss reporting, inspections, permits, corrective-action tracking.
5. **Integrate and analyze:** connect EHS data with HR, operations and maintenance. Introduce leading-indicator dashboards.
6. **Pilot advanced technology:** start with a bounded use case, with a DPIA, consultation and success criteria that include worker experience.
7. **Report and assure:** align the data model to GRI 403 and ESRS S1 disclosures. Build audit trails.
8. **Review and improve:** periodic management review, with worker feedback and lessons learned feeding the next cycle.

### Common Pitfalls

- Optimizing for a low injury rate instead of for learning and prevention, which can suppress reporting.
- Relying on PPE and training (the lowest-ranked controls) when engineering or elimination options exist.
- Deploying monitoring technology before consultation, creating mistrust and legal exposure.
- Treating wellbeing as a perks program (apps, fruit baskets) while workload and work organization remain unaddressed.
- Ignoring contractors, temporary workers and value-chain workers in metrics and controls.
- Comparing frequency rates across organizations without checking definitions.
- Introducing algorithmic management without assessing pace, autonomy and contestability.
- Treating a certificate (ISO 45001) as proof of performance rather than of a functioning management system.

**Conclusion**

Health, Safety and Wellbeing is where social sustainability becomes concrete: whether the people who create value are protected, supported and heard. Digital maturity amplifies the potential to prevent harm through better data, sensing and automation, but it equally creates new hazards and privacy risks. Organizations that pair technical capability with strong governance, worker participation and transparent metrics are best placed to improve outcomes and report credibly.

**Related Topics**

- ISO 45001 implementation and internal audit
- ISO 45003 psychosocial risk management
- Psychosocial risk assessment methods (COPSOQ, HSE Management Standards)
- Just culture and incident investigation methods
- Leading-indicator design and safety analytics
- Worker monitoring, algorithmic management and labor rights
- GRI 403 and ESRS S1 data-model design
- Supply-chain due diligence for labor and safety (including e-waste and mineral sourcing)
- Fatigue risk management systems
- Remote and hybrid work ergonomics and right-to-disconnect policies
- Diversity, equity, inclusion and belonging as wellbeing determinants
- Digital twins and simulation for safety planning
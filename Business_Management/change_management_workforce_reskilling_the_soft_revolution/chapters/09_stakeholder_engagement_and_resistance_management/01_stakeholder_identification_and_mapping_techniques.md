## Stakeholder Identification and Mapping Techniques


### Overview

Stakeholder identification and mapping is the systematic process of determining who is affected by, or can affect, a change initiative, and then classifying those individuals or groups so that engagement effort is allocated efficiently. In workforce reskilling and "soft" transformation programs, stakeholders extend beyond formal sponsors and project teams to include line managers, unions or employee representative bodies, frontline workers whose roles are being redefined, HR business partners, and sometimes external regulators or training providers. Mapping converts an unstructured list of names into a prioritized engagement plan.

### Key Points

- Identification and mapping are two distinct steps: identification is enumerative (who exists), mapping is analytical (how to treat each one).
- No single technique is sufficient; mature change programs triangulate two or three complementary models.
- Stakeholder maps are living artifacts — they must be revisited at each major project phase gate, since power and interest shift as a reskilling program moves from planning to rollout.
- Poor identification (missing a key resistor, such as a mid-level supervisor who controls shift scheduling) is one of the most commonly cited root causes of stalled change initiatives. [Inference — this is a widely repeated practitioner claim in change management literature, not a single benchmarked statistic]

### Stakeholder Identification Techniques

#### 1. Organizational Chart Mining

Walk the formal hierarchy and the informal one. For reskilling programs, this means capturing:

- Executive sponsors and budget owners
- HR/L&D (Learning & Development) leadership
- Line managers and team leads whose staff will be retrained
- Union or works council representatives, where applicable
- Frontline employees, segmented by role/skill cohort
- IT/systems owners (for any tooling changes accompanying reskilling)
- External vendors (training providers, certification bodies, outplacement firms)

#### 2. Snowball (Referral) Sampling

Start with 3–5 known stakeholders and ask each: "Who else is affected by this, or who else should be consulted?" Iterate until no new names emerge. Effective for surfacing informal influencers not visible on an org chart.

#### 3. Document and Process Analysis

Review job descriptions, process maps, RACI charts, and prior project charters to identify roles touched by the change. Particularly useful for identifying stakeholders tied to specific workflows being automated or redesigned.

#### 4. Stakeholder Interviews and Surveys

Structured questions to elicit both formal role and informal influence, e.g., "Whose approval would you seek before adopting a new tool?" This captures social capital that org charts miss.

### Stakeholder Mapping Techniques

#### 1. Power/Interest Grid (Mendelow's Matrix)

The most widely used mapping technique. Stakeholders are plotted on two axes: power (ability to influence the initiative) and interest (level of concern about its outcome).

| Quadrant | Power | Interest | Engagement Strategy |
| --- | --- | --- | --- |
| Manage Closely | High | High | Full partnership, frequent two-way communication |
| Keep Satisfied | High | Low | Enough information to maintain support, avoid overload |
| Keep Informed | Low | High | Regular updates, solicit feedback |
| Monitor | Low | Low | Minimal effort, periodic check-ins |

```mermaid
quadrantChart
    title Power Interest Grid (svg_diagram)
    x-axis Low Interest --> High Interest
    y-axis Low Power --> High Power
    quadrant-1 Manage Closely
    quadrant-2 Keep Satisfied
    quadrant-3 Monitor
    quadrant-4 Keep Informed
    Frontline Supervisors: [0.7, 0.4]
    HR Sponsor: [0.6, 0.9]
    Union Rep: [0.8, 0.75]
    IT Systems Owner: [0.3, 0.6]
    Employee Cohort A: [0.85, 0.2]
```

#### 2. Salience Model (Mitchell, Agle & Wood)

Classifies stakeholders using three attributes: power, legitimacy, and urgency. Stakeholders possessing all three are "definitive" stakeholders requiring the highest attention; those with only one attribute are "latent."

$$S = f(power, legitimacy, urgency)$$

- **Definitive** (all three): e.g., an executive sponsor who is legitimate, powerful, and demanding immediate reporting.
- **Dominant** (power + legitimacy): senior managers with formal authority.
- **Dangerous** (power + urgency, no legitimacy): an informal group applying pressure without a formal mandate — relevant when resistance organizes outside official channels.
- **Dependent** (legitimacy + urgency, no power): affected employees with a valid claim but limited formal authority.

#### 3. Influence/Impact Grid

Similar to the power/interest grid but substitutes "impact of the change on the stakeholder" for interest. Useful in reskilling contexts because it foregrounds those whose day-to-day work is most disrupted, even if they hold little formal power — e.g., a data-entry team facing full role automation.

#### 4. Stakeholder Network/Relationship Mapping

A sociogram showing informal communication and trust links between stakeholders, used to identify opinion leaders through whom messages should be routed.

```mermaid
graph TD
    Sponsor((Executive Sponsor)) -->|briefs| PM((Program Manager))
    PM -->|reports to| Sponsor
    PM -->|coordinates| HRBP((HR Business Partner))
    HRBP -->|trusted by| Supervisor1((Team Lead A))
    HRBP -->|trusted by| Supervisor2((Team Lead B))
    Supervisor1 -->|influences| Cohort1((Reskilling Cohort A))
    Supervisor2 -->|influences| Cohort2((Reskilling Cohort B))
    Union((Union Representative)) -->|advocates for| Cohort1
    Union -->|advocates for| Cohort2
    PM -.->|consults| Union
```

### Worked Example

A logistics company is reskilling 200 warehouse staff to operate a new warehouse management system (WMS) with embedded automation. Applying the techniques:

1. **Org chart mining** identifies the COO (sponsor), warehouse operations director, six shift supervisors, an L&D lead, and the WMS vendor's implementation consultant.
2. **Snowball sampling** during supervisor interviews surfaces an informal "floor leader" — a senior picker with no formal title but high peer trust.
3. **Power/Interest grid** placement:
   - COO: high power, moderate interest → Keep Satisfied
   - Shift supervisors: high power (over daily scheduling), high interest → Manage Closely
   - Floor leader: low formal power, high interest → reclassified to Manage Closely once informal influence is factored in, illustrating why salience/network mapping supplements the basic grid
   - Warehouse staff (general): moderate interest, low individual power but high collective urgency → Keep Informed, escalating to Manage Closely if resistance signals emerge

### Common Pitfalls

- **Treating the map as static**: a stakeholder's power or interest can shift sharply once redundancies or role changes are announced.
- **Underweighting informal influencers**: reliance on org charts alone misses peer leaders critical to adoption.
- **Conflating job title with actual power**: in unionized or highly regulated environments, formal authority may not equal practical veto power.
- **Single-technique reliance**: using only a power/interest grid can miss legitimacy-based claims (e.g., legally mandated consultation with worker councils) that the salience model captures explicitly.

### Practical Toolkit

- Stakeholder register (spreadsheet: name, role, power rating, interest rating, current sentiment, engagement owner, last contact date)
- RACI matrix cross-referenced against the stakeholder register
- Quarterly (or phase-gate) re-mapping cadence
- Sentiment tracking column, often scored on a simple scale (e.g., -2 strongly resistant to +2 strongly supportive), to layer resistance data onto the map

**Related Topics**

- Resistance Diagnosis Frameworks (e.g., ADKAR, Kotter's 8-Step Model)
- RACI and Responsibility Matrices for Change Initiatives
- Communication Planning by Stakeholder Segment
- Change Impact Assessment Techniques
- Sponsor Coalition Building
- Measuring Stakeholder Sentiment Over Time (pulse surveys, sentiment analysis)
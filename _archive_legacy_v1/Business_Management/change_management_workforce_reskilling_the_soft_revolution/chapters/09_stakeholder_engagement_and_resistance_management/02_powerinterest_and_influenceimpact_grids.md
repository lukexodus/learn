## Power-Interest and Influence-Impact Grids

### Overview

Power-Interest and Influence-Impact grids are two-by-two stakeholder classification models used to determine the appropriate level and type of engagement for each stakeholder in a change initiative. Both are quadrant-based prioritization tools, but they differ in what the vertical and horizontal axes measure, making each suited to slightly different diagnostic questions during a workforce reskilling program.

### Key Points

- Both grids are prioritization instruments, not measurement instruments — placements are typically qualitative judgments made by the project team, not derived from hard data.
- The Power-Interest Grid answers "how much should we engage this stakeholder, and how?" The Influence-Impact Grid answers "who is most affected, and who can most affect the outcome?"
- Grids should be re-plotted at each project phase gate, since a stakeholder's position often shifts as a change moves from announcement to implementation.
- Grid placement should be triangulated with interviews or surveys rather than assigned solely by project team assumption, since assumptions about who holds power are a common source of engagement failure. [Inference — this is a widely cited practitioner caution rather than a single empirical study]

### Power-Interest Grid

#### Axes and Definitions

- **Power**: the stakeholder's capacity to influence the initiative's direction, resourcing, or approval — formal authority, budget control, veto rights, or informal organizational clout.
- **Interest**: the degree to which the stakeholder is concerned about, or attentive to, the initiative's outcome.

#### Quadrant Strategies (Mendelow's Matrix)

| Quadrant | Power | Interest | Strategy |
| --- | --- | --- | --- |
| Manage Closely | High | High | Deep, frequent, two-way engagement; involve in decision-making |
| Keep Satisfied | High | Low | Provide enough information to sustain support; avoid overwhelming with detail |
| Keep Informed | Low | High | Regular, transparent updates; actively solicit and address concerns |
| Monitor | Low | Low | Minimal, periodic communication |

```mermaid
quadrantChart
    title Power Interest Grid (svg_diagram)
    x-axis Low Interest --> High Interest
    y-axis Low Power --> High Power
    quadrant-1 Manage Closely
    quadrant-2 Keep Satisfied
    quadrant-3 Monitor
    quadrant-4 Keep Informed
    COO Sponsor: [0.55, 0.92]
    L and D Director: [0.75, 0.7]
    Shift Supervisors: [0.8, 0.65]
    Frontline Staff: [0.7, 0.25]
    External Vendor: [0.3, 0.55]
```

### Influence-Impact Grid

#### Axes and Definitions

- **Influence**: the stakeholder's ability to affect the success, pace, or design of the change (comparable to "power" but sometimes framed more narrowly around persuasive or network effects rather than formal authority).
- **Impact**: the degree to which the stakeholder's role, workflow, or livelihood is affected by the change — how disruptive the initiative is to them personally.

This grid is particularly relevant to reskilling programs because it explicitly foregrounds people whose jobs are being restructured or automated, even when they hold no formal organizational power.

#### Quadrant Strategies

| Quadrant | Influence | Impact | Strategy |
| --- | --- | --- | --- |
| Partner | High | High | Co-design engagement; treat as change agents/champions |
| Consult | High | Low | Seek their input and endorsement; leverage their credibility |
| Support | Low | High | Provide direct support (training, coaching, transition assistance); primary resistance-management target |
| Inform | Low | Low | General communications only |

```mermaid
quadrantChart
    title Influence Impact Grid (svg_diagram)
    x-axis Low Impact --> High Impact
    y-axis Low Influence --> High Influence
    quadrant-1 Consult
    quadrant-2 Partner
    quadrant-3 Inform
    quadrant-4 Support
    Floor Leader: [0.6, 0.75]
    Warehouse Pickers: [0.85, 0.3]
    IT Systems Owner: [0.4, 0.6]
    Finance Department: [0.2, 0.5]
```

### Comparing the Two Grids

| Dimension | Power-Interest Grid | Influence-Impact Grid |
| --- | --- | --- |
| Primary lens | Authority and attentiveness | Persuasive reach and personal disruption |
| Best used for | Governance, sponsorship, communication planning | Resistance management, frontline adoption planning |
| Risk if used alone | May underweight low-power groups undergoing high disruption | May underweight formal decision-makers with low visible influence |
| Typical output | Communication cadence and format | Support intensity and change-agent selection |

Using both grids together helps prevent a common blind spot: a stakeholder can score low on formal power yet score high on impact and informal influence — for example, a senior frontline employee whose peers look to them for cues on whether to adopt a new system.

### Worked Example

A manufacturing firm reskilling machine operators onto a new predictive-maintenance platform maps the same population two ways:

- **Power-Interest**: The plant manager scores high power/high interest ("Manage Closely"). The equipment vendor scores high power (contractual leverage) but low interest ("Keep Satisfied").
- **Influence-Impact**: A senior operator with 20 years' tenure scores low formal influence but high peer influence, and very high impact, since their role is being redefined from manual monitoring to exception handling. This places them in "Partner," prompting the project team to recruit them as a peer trainer and champion — a placement the Power-Interest grid alone would not have surfaced, since that operator has no formal authority.

### Construction Process

1. Compile the stakeholder list (see stakeholder identification techniques).
2. Define scoring criteria in advance (e.g., a 1–5 scale for each axis) to reduce subjective drift between team members.
3. Score independently, then reconcile as a group to surface disagreements — disagreement is often itself diagnostic of an under-informed stakeholder assessment.
4. Plot on the quadrant chart.
5. Assign an engagement owner and cadence per quadrant.
6. Re-score at defined intervals (phase gates, post-major-announcement, post-go-live).

### Common Pitfalls

- **Static snapshots**: power and impact shift substantially once layoffs, role redesigns, or go-live dates are announced.
- **Conflating the two grids**: treating "interest" and "impact" as interchangeable can misroute engagement — a stakeholder can be highly impacted yet show low visible interest (disengagement as a resistance signal), which "Keep Informed" strategies may fail to address.
- **Single-rater bias**: allowing one project sponsor to score all stakeholders introduces blind spots about informal influence networks.
- **Ignoring quadrant migration**: failing to plan for stakeholders moving quadrants (e.g., a "Monitor" stakeholder becoming "Manage Closely" after unionization activity) leaves engagement plans stale.

**Related Topics**

- Stakeholder Identification and Mapping Techniques
- Salience Model (Power, Legitimacy, Urgency)
- Change Champion Network Design
- Resistance Diagnosis Frameworks
- Communication Planning by Stakeholder Segment
- Sentiment Tracking and Pulse Surveys
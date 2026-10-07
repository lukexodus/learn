## Estimation Methods: Story Points and Planning Poker


### Overview

Story points and Planning Poker are among the most widely used estimation practices in Scrum and Agile software development, though neither is formally mandated by the Scrum Guide itself. Story points provide a relative, unit-less measure of the effort, complexity, and risk associated with a backlog item, while Planning Poker is a structured, consensus-based technique for arriving at those estimates collaboratively. Together they represent a deliberate departure from absolute time-based estimation (hours or days), aiming to produce estimates that are faster to generate, less prone to false precision, and more resistant to being misused as rigid deadline commitments.

### Story Points: Core Concept

#### Relative Sizing Rather Than Absolute Time

**Key Points**

- A story point is a relative unit representing the overall effort, complexity, and risk involved in implementing a backlog item, deliberately not tied to a specific number of hours or days.
- The relative nature means story points express "this item is roughly twice as complex/effortful as that item" rather than "this item will take exactly X hours" — the comparison between items matters more than any absolute numeric value assigned.
- **[Inference]** This relative framing is intended to reduce the false precision often associated with hour-based estimates, since teams are frequently poor at accurately predicting absolute time but comparatively better at judging relative complexity between two pieces of work they can directly compare.

#### Common Point Scales

- Many teams use a modified Fibonacci-like sequence (e.g., 1, 2, 3, 5, 8, 13, 20, 40, 100) rather than a linear scale, on the reasoning that estimation precision naturally decreases as item size grows, so the scale's increasing gaps at higher values reflect genuine uncertainty rather than false precision at large sizes.
- **[Unverified]** The specific rationale and origin of using a Fibonacci-like sequence for story points is commonly attributed to reflecting the increasing difficulty of precisely distinguishing between large estimates (e.g., accurately telling a 21 apart from a 25 is harder and less useful than telling a 2 apart from a 3), though this explanation is a commonly repeated practitioner rationale rather than something formally specified in a canonical source, so it should be treated as a widely accepted convention rather than an authoritative rule.

#### Velocity: Converting Story Points into Planning Data

$$\text{Velocity} = \frac{\text{Total story points completed}}{\text{Number of Sprints measured}}$$

**Key Points**

- Velocity — the average number of story points a team completes per Sprint, typically measured as a rolling average over several recent Sprints — allows a team to forecast roughly how much backlog scope can realistically be planned into future Sprints, without requiring absolute time estimates for each individual item.
- Velocity is team-specific and not comparable across different teams, since different teams may assign different point values to similarly-sized work depending on their own internal calibration — comparing Team A's velocity of 40 points/Sprint to Team B's velocity of 25 points/Sprint says nothing meaningful about relative team productivity, since their respective point scales are independently calibrated.
- **[Inference]** Because velocity is a derived planning metric rather than a performance measurement, using it to compare or rank teams (rather than solely for that team's own forward capacity planning) is a common and consequential misapplication of the concept, since it incentivizes point inflation rather than honest relative estimation.

### Planning Poker: Structured Consensus Estimation

#### Purpose and Mechanics

**Key Points**

- Planning Poker is a structured, gamified technique for a team to arrive at a shared story-point estimate for a backlog item, designed specifically to surface differing perspectives and hidden assumptions before converging on a number.
- Each participant holds a set of cards printed with values from the team's chosen point scale (commonly the Fibonacci-like sequence described above), plus sometimes special cards such as "?" (I don't have enough information to estimate) or a coffee-cup symbol (suggesting a break is needed).
- The technique's core mechanic is simultaneous, private card selection followed by simultaneous reveal — every participant selects their estimate privately and reveals it at the same moment, specifically to prevent anchoring bias, where hearing one influential team member's number first would otherwise bias everyone else's subsequent guess toward that number.

#### Step-by-Step Process

```mermaid
flowchart TD
    A[Product Owner presents backlog item] --> B[Team discusses and asks clarifying questions]
    B --> C[Each participant privately selects an estimate card]
    C --> D[All participants reveal simultaneously]
    D --> E{Estimates converge closely?}
    E -- Yes --> F[Accept converged estimate, or quick average/discussion]
    E -- No, wide spread --> G[Highest and lowest estimators explain their reasoning]
    G --> H[Discuss the differing assumptions surfaced]
    H --> C
```

**Example**

A team estimating a backlog item titled "Add IMU-based fall detection to the robot's safety monitoring module" might see initial estimates ranging widely — one Developer selects "3" (thinking only of adding a simple threshold check to existing IMU data already being read), while another selects "13" (assuming the item also requires developing new sensor fusion logic and safety-response behavior not yet built). This wide spread is not a failure of the technique but its intended value: the subsequent discussion reveals that the two participants held fundamentally different assumptions about scope, information that would likely not have surfaced from a single person's estimate or from simply averaging the two numbers without discussion.

#### Why Simultaneous Reveal Matters

- **Key Points**
  - Sequential, spoken estimation (asking each person their estimate one after another) is prone to anchoring bias, groupthink, and social pressure — a junior team member might defer to a senior team member's stated estimate even when their own independent judgment differed, suppressing genuinely useful diverging information.
  - Planning Poker's simultaneous-reveal structure is specifically designed to elicit each participant's independent judgment before any social influence can shape it, making significant estimate divergence a visible, actionable signal rather than something hidden by premature consensus.

### Estimation Scope: What Goes Into a Story Point

**Key Points**

- Story points are typically understood to encompass three interrelated factors: the raw effort or volume of work involved, the technical or design complexity involved, and the uncertainty or risk associated with the item (including unknowns that might expand scope once work begins).
- **[Inference]** Because story points blend these three factors into a single number, two items with identical estimated points are not necessarily expected to take identical actual time — one might be high-effort/low-risk while another is low-effort/high-risk, yet estimated similarly overall; this blending is intentional but means story points should not be treated as a precise time-conversion metric even indirectly, without accounting for the specific risk/effort/complexity mix each item represents.

### Alternatives and Variants

| Technique | Description | Distinguishing Characteristic |
| --- | --- | --- |
| Planning Poker | Simultaneous private card reveal, iterative discussion on divergence | Strong anchoring-bias mitigation |
| T-shirt sizing | Items categorized as XS/S/M/L/XL rather than numeric points | Coarser granularity; often used for early, high-level backlog items before detailed refinement |
| Affinity estimation | Items physically or visually grouped by relative size without discussion per item | Faster for estimating many items at once; less discussion-driven than Planning Poker |
| Bucket system | A variant of affinity estimation using predefined "buckets" (often Fibonacci-labeled) that items are sorted into | Combines affinity grouping speed with a structured point scale |

**[Inference]** T-shirt sizing and affinity-based techniques are often used earlier in a backlog's lifecycle (during initial refinement of many not-yet-detailed items) precisely because they are faster than full Planning Poker, with a transition to Planning Poker's more granular, discussion-driven approach as an item approaches actual Sprint selection and needs a more precise, discussion-validated estimate — though this sequencing is a common practitioner pattern rather than a formally specified rule.

### Common Pitfalls in Story Point Estimation

**Key Points**

- **Treating story points as a performance metric:** Using velocity or completed story points as an individual or team performance evaluation criterion strongly incentivizes point inflation over time, undermining the metric's usefulness for its intended purpose of forward capacity planning.
- **Comparing velocity across teams:** As noted above, since point scales are independently calibrated per team, cross-team velocity comparison produces a misleading picture of relative productivity rather than a valid comparison.
- **Converting story points to hours after the fact:** Retroactively deriving an "hours per point" conversion factor and then treating that conversion as reliable undermines the original purpose of using relative, uncertainty-tolerant units in the first place, and can reintroduce the false-precision problem story points were adopted to avoid.
- **Skipping discussion when estimates converge quickly:** Even when initial estimates land close together, brief confirmation of the underlying shared assumptions is still valuable, since apparent numeric agreement does not guarantee the participants are estimating the same understood scope.

### Illustration: Planning Poker Card Reveal Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Simultaneous Reveal Prevents Anchoring (svg_diagram)</text>
<text x="160" y="45" text-anchor="middle" font-size="11" font-weight="bold">Sequential (anchoring risk)</text>
<rect x="60" y="60" width="50" height="70" rx="5" fill="lightcoral" stroke="black" />
<text x="85" y="100" text-anchor="middle" font-size="16">5</text>
<text x="85" y="145" text-anchor="middle" font-size="7">Spoken first</text>
<rect x="130" y="60" width="50" height="70" rx="5" fill="lightsalmon" stroke="black" />
<text x="155" y="100" text-anchor="middle" font-size="16">5</text>
<text x="155" y="145" text-anchor="middle" font-size="7">"I'll agree"</text>
<rect x="200" y="60" width="50" height="70" rx="5" fill="lightsalmon" stroke="black" />
<text x="225" y="100" text-anchor="middle" font-size="16">5</text>
<text x="225" y="145" text-anchor="middle" font-size="7">Deferred</text>
<text x="480" y="45" text-anchor="middle" font-size="11" font-weight="bold">Simultaneous (Planning Poker)</text>
<rect x="400" y="60" width="50" height="70" rx="5" fill="lightgreen" stroke="black" />
<text x="425" y="100" text-anchor="middle" font-size="16">3</text>
<rect x="470" y="60" width="50" height="70" rx="5" fill="lightgreen" stroke="black" />
<text x="495" y="100" text-anchor="middle" font-size="16">13</text>
<rect x="540" y="60" width="50" height="70" rx="5" fill="lightgreen" stroke="black" />
<text x="565" y="100" text-anchor="middle" font-size="16">8</text>
<text x="485" y="145" text-anchor="middle" font-size="8" fill="darkgreen">Spread reveals hidden assumptions</text>
</svg>

### Considerations for Modular Hardware/Robotics Estimation

**[Inference]** Story point estimation was developed within, and is most naturally suited to, software development contexts where relative complexity comparisons between similarly-shaped units of work (features, functions, modules) are comparatively natural. In modular hardware/robotics development, applying story points to items spanning fundamentally different work types — e.g., comparing the complexity of "write firmware for the joint controller's PID loop" against "design and validate the joint module's thermal dissipation" — may produce estimates that are less mutually comparable than software-only story points typically are, since these represent quite different categories of engineering effort and risk. Some robotics/hardware teams address this by maintaining separate estimation scales or velocity tracking per discipline (mechanical, electrical, firmware) rather than a single unified story-point scale across an entire cross-disciplinary backlog, though **[Speculation]** the optimal approach for a specific modular robotics team's backlog structure depends heavily on how tightly coupled the disciplines' work items are within a given Sprint, and should be evaluated against that team's actual backlog composition rather than assumed as a universal best practice.

**Related Topics**

- Backlog refinement and prioritization techniques feeding into estimation-ready items
- Velocity-based Sprint capacity planning and forecasting techniques
- T-shirt sizing and affinity estimation for early-stage, high-level backlog items
- Cross-disciplinary estimation challenges in combined hardware/software Scrum teams
- Definition of Done as a quality gate distinct from, but related to, estimation accuracy
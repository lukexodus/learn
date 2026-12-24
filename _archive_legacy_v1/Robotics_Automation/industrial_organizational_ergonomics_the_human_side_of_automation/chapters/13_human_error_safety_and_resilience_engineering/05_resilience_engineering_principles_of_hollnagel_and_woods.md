## Resilience Engineering Principles of Hollnagel and Woods


### Overview

Resilience engineering is a paradigm within safety science, developed principally by Erik Hollnagel, David Woods, and Nancy Leveson (with Woods and Hollnagel as its most closely associated founding theorists), that reframes safety not as the absence of failure but as a system's capacity to adjust its functioning before, during, or after disturbances so that it can sustain required operations under both expected and unexpected conditions. Resilience engineering emerged partly as a critique of traditional safety approaches that focus narrowly on eliminating causes of failure, arguing instead that the same adaptive capacities that let systems succeed under varying conditions are also the source of occasional failure.

### Safety-I vs. Safety-II

The conceptual foundation of resilience engineering, most explicitly articulated by Hollnagel, is the distinction between two paradigms of safety thinking:

- **Safety-I**: The traditional paradigm, defining safety as a state where as few things as possible go wrong. Investigation focuses on identifying and eliminating causes of adverse events; success is defined by the absence of negative outcomes.
- **Safety-II**: The resilience engineering paradigm, defining safety as the ability to succeed under varying conditions, such that the number of intended and acceptable outcomes is as high as possible. Investigation focuses on understanding everyday performance variability, including how things usually go right, since the same variability that produces success also occasionally produces failure.

```mermaid
graph TD
    A[Safety Paradigms] --> B[Safety-I]
    A --> C[Safety-II]
    B --> D[Focus: things that go wrong]
    B --> E[Method: eliminate causes,<br/>add barriers/constraints]
    B --> F[View of human: hazard/liability]
    C --> G[Focus: things that go right<br/>AND wrong]
    C --> H[Method: understand and<br/>support performance variability]
    C --> I[View of human: resource/<br/>source of resilience]
```

**Key Points**:

- Safety-I and Safety-II are not mutually exclusive; Hollnagel presents them as complementary lenses, with mature safety management drawing on both
- Safety-II directly reframes the human error taxonomies (slips, lapses, mistakes) not purely as deficits to be eliminated, but as the flip side of the same adaptive variability that enables normal successful performance

### The Four Cornerstones of Resilience (Hollnagel)

Hollnagel operationalizes resilience through four essential systemic capabilities, often referred to as the four cornerstones or four abilities that a resilient system must possess:

1. **Responding (knowing what to do)**: The capacity to address regular and irregular disturbances and disruptions by activating prepared or adjustable responses
2. **Monitoring (knowing what to look for)**: The capacity to monitor what is or could become a threat in the near term, including tracking indicators and metrics that signal changing conditions
3. **Learning (knowing what has happened)**: The capacity to learn from past events, correctly identifying and drawing appropriate lessons, including learning from both failures and successes
4. **Anticipating (knowing what to expect)**: The capacity to anticipate developments further into the future, such as potential disruptions, novel demands, or changing operating conditions

```mermaid
graph LR
    subgraph Four Cornerstones of Resilience
    R[Responding<br/>knowing what to do] 
    M[Monitoring<br/>knowing what to look for]
    L[Learning<br/>knowing what has happened]
    A[Anticipating<br/>knowing what to expect]
    end
    A -->|informs| M
    M -->|triggers| R
    R -->|generates events for| L
    L -->|refines| A
```

**Key Points**:

- The four cornerstones operate on different time horizons: anticipating (long-term/proactive), monitoring (short-term/tracking), responding (real-time/reactive), and learning (retrospective, feeding back into the other three)
- A system deficient in any one cornerstone is less resilient overall; for example, strong responding capability without adequate monitoring means threats are addressed too late

### Woods' Contributions: Graceful Extensibility and the Adaptive Universe

David Woods contributed complementary concepts that extend and formalize resilience engineering, particularly around how systems behave near and beyond their operating boundaries.

**Graceful Extensibility**

Woods defines graceful extensibility as the opposite of "brittleness": the ability of a system to extend its performance, or the performance of another system, when it encounters a surprise that challenges the boundaries of its normal operating competence. A brittle system collapses sharply once pushed past a threshold; a gracefully extensible system degrades smoothly and can stretch to accommodate the unexpected.

- **Example**: An automated production line that, upon detecting an unanticipated sensor fault pattern, hands control to a human operator with a clear summary of anomalous readings (graceful extensibility) versus one that simply halts with an opaque generic fault code, forcing the operator to diagnose from scratch under time pressure (brittleness)

**Sustained Adaptability**

Woods emphasizes that resilience is not a fixed property a system possesses once and for all, but a continuous process of adaptation that must itself be sustained and renewed as the system, its environment, and the demands placed on it evolve over time. This concept resists treating resilience as a checklist to complete, framing it instead as an ongoing organizational capability requiring continuous investment.

**The Law of Stretched Systems**

Woods (building on earlier work by Lawrence Hirschhorn) articulates the Law of Stretched Systems: whenever a system, technology, or process is improved, the improvement tends to be exploited to demand more from the system, pushing it back toward, or beyond, its capacity limits, rather than banking the improvement as slack.

- **Example**: A new automation feature that reduces average task time is used by management to increase throughput targets or reduce staffing, rather than to give operators additional margin, which erodes the very capacity for resilience the automation was meant to create

### Adaptive Capacity and the ETTO Principle

Hollnagel's **Efficiency-Thoroughness Trade-Off (ETTO) principle** describes how individuals and organizations, facing finite time and resources, routinely trade thoroughness (careful, deliberate checking) for efficiency (getting the task done within available time and resources), and vice versa. Under normal conditions this trade-off is largely successful and invisible; the same trade-offs that usually produce efficient success occasionally produce the conditions for failure.

**Key Points**:

- ETTO reframes many "unsafe acts" as reasonable, locally rational adaptations to competing production and safety pressures, rather than as arbitrary carelessness
- This connects directly to Rasmussen's concept of "drift into failure," where cumulative small ETTO adjustments under production pressure gradually erode the margin to unsafe boundaries without any single decision appearing unreasonable at the time

### Functional Resonance Analysis Method (FRAM) as an Analytical Tool

Resilience engineering's primary analytical method, developed by Hollnagel, is the Functional Resonance Analysis Method (FRAM), which models a system as a network of everyday functions rather than a fixed structural diagram. Each function is described by six characteristic aspects:

| Aspect | Description |
| --- | --- |
| Input | What the function uses or transforms |
| Output | What the function produces |
| Preconditions | Conditions that must exist before the function can be executed |
| Resources | What the function needs or consumes during execution |
| Time | Temporal constraints affecting the function |
| Control | What supervises or adjusts the function |

FRAM proposes that variability in the output of one function can propagate and combine ("resonate") with variability in other functions, occasionally amplifying into an unexpected and undesired outcome, even though every individual function operated within its normal range of variability.

```mermaid
graph LR
    F1[Function 1: Sensor Reading<br/>Output variability: slight delay]
    F2[Function 2: Operator Assessment<br/>Precondition: timely sensor data]
    F3[Function 3: Automated Response<br/>Time: strict deadline]
    F1 -->|Output feeds| F2
    F2 -->|Output feeds| F3
    F1 -.resonance.-> F3
```

**Key Points**:

- FRAM does not seek a single root cause; it seeks to characterize how normal variability across multiple functions combined to produce an atypical outcome
- Particularly well suited to complex, tightly coupled, automation-heavy systems where linear cause-effect models (e.g., simple fault trees) struggle to capture emergent interaction effects

### Resilience Engineering vs. Traditional Safety Management

| Dimension | Traditional (Safety-I) Approach | Resilience Engineering (Safety-II) Approach |
| --- | --- | --- |
| Definition of safety | Absence of adverse events | Ability to succeed under varying conditions |
| Human role | Primary hazard/liability | Primary source of adaptive capacity |
| Investigation focus | Root cause of failure | Everyday performance variability (success and failure) |
| Analytical tools | Fault tree, Swiss Cheese Model, THERP | FRAM, four cornerstones assessment |
| View of procedures | Should be followed exactly | Provide a baseline; adaptive deviation is often necessary and valuable |
| Margin management | Add barriers, eliminate deviation | Preserve and monitor margin, support graceful degradation |

### Application to Automation and the Human Side of Automation

Resilience engineering is especially central to "the human side of automation" because it directly addresses what happens at the boundary between automated and human control:

- **Anticipating**: Automated systems must be designed to alert operators before approaching known automation limits (e.g., degraded sensor confidence, edge-of-envelope conditions), rather than failing silently or handing off control only at the point of crisis
- **Monitoring**: Effective human-automation teaming requires that operators be given sufficient real-time indicators of automation state and confidence, avoiding the "black box" problem in which the operator cannot monitor what the automation is actually doing or why
- **Responding**: Graceful extensibility in automation design means providing operators with meaningful degraded modes and diagnostic context during handoff, rather than an abrupt full-authority transfer with no situational briefing (a known contributor to automation surprises and loss-of-control events)
- **Learning**: Organizations that treat automation-related near-misses as normal data for learning (Safety-II), rather than isolated anomalies to be dismissed once resolved, build cumulative resilience against future novel automation failure modes
- The Law of Stretched Systems is a direct caution against a common failure pattern in automation rollouts: efficiency gains from automation are absorbed into higher throughput targets rather than preserved as slack/margin, gradually eroding the human operator's capacity to handle the rare event that falls outside the automation's competence

### Worked Example: Resilience Engineering Applied to an Automated Packaging Line

A packaging line automation upgrade reduces average cycle time by 15%. Applying resilience engineering concepts:

- **Law of Stretched Systems risk**: Management may respond by increasing throughput targets by 15% rather than retaining the time savings as operator slack for handling jams and anomalies — a predictable organizational adaptation that resilience engineering explicitly warns against
- **Anticipating**: The automation vendor's fault-mode documentation should be reviewed to identify known edge cases (e.g., specific material types that cause jams) so operators can be briefed on what conditions to watch for
- **Graceful extensibility test**: When the automation encounters an unfamiliar jam signature, does it hand control to the operator with a clear diagnostic summary (extensible) or simply halt with a generic fault code requiring the operator to diagnose from scratch (brittle)?
- **FRAM insight**: Even if the sensor system, the automated sorting logic, and the operator's response procedure each function within normal variability individually, their combination under a specific rare timing alignment could resonate into a jam that no single function "caused" in isolation

### Related Topics

- Safety culture and organizational accidents (organizational learning culture as a prerequisite for resilience)
- Accident causation models including the Swiss Cheese Model (Safety-I contrast to Safety-II resilience thinking)
- Human error taxonomies of slips, lapses, and mistakes (reframed as performance variability under Safety-II)
- Rasmussen's drift into failure and the migration toward unsafe boundaries
- Out-of-the-loop performance and automation surprises in human-automation teaming
- Functional Resonance Analysis Method (FRAM) as a standalone analytical technique
- Cognitive work analysis and joint cognitive systems theory
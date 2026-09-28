## Safety-I and Safety-II Perspectives


### Overview

Safety-I and Safety-II are two complementary paradigms for understanding and managing safety, formalized by Erik Hollnagel as the conceptual core of resilience engineering. Safety-I represents the traditional, deeply established approach to safety management, defining safety negatively as the absence of adverse outcomes. Safety-II represents a paradigm shift, defining safety positively as the presence of the capacity to succeed under varying conditions. Understanding this distinction is essential for interpreting how human error taxonomies, accident causation models, and human reliability analysis methods should be applied, and where their underlying assumptions break down in complex, automation-heavy systems.

### Defining Safety-I

Safety-I defines safety as a state in which as few things as possible go wrong. It is the dominant paradigm underlying most existing safety regulation, accident investigation practice, and reliability engineering.

**Core Assumptions**

- Adverse outcomes (accidents, incidents, near-misses) occur because something has failed or malfunctioned: a component, a procedure, or a person
- Systems are, in principle, decomposable and comprehensively describable; if enough analysis is performed, all failure modes can eventually be identified and designed out
- Human variability is predominantly a liability; the goal of design and management is to constrain, standardize, and reduce it
- Investigation should proceed backward from the adverse outcome to identify root cause(s) and contributory factors, generally following a linear or quasi-linear causal chain

**Key Points**:

- Reflects the sequential and epidemiological accident models discussed in this chapter (Domino Theory, Swiss Cheese Model) and underlies first-generation human reliability analysis methods such as THERP
- Success is implicitly defined only by exception: an operational period is "safe" simply because nothing went wrong, not because anything positive was actively measured
- Safety-I performance indicators are almost universally negative and lagging (e.g., lost-time injury rate, number of reportable incidents), meaning organizations often only learn about safety after a failure has already occurred

### Defining Safety-II

Safety-II defines safety as the ability of a system to succeed under varying conditions, such that the number of intended and acceptable outcomes is as high as possible. It does not replace Safety-I so much as add a complementary, positive lens.

**Core Assumptions**

- Everyday work rarely proceeds exactly as written in formal procedures; people, teams, and automated systems continuously adjust their performance to match actual conditions, resources, and time pressures
- This everyday performance variability is the primary reason things go right, not merely a source of risk; the same adjustments that produce successful outcomes on most occasions occasionally combine to produce failure
- Because normal work and failure share the same underlying mechanism (adaptive variability), understanding safety requires studying how work is actually done (work-as-done), not only how it is formally specified (work-as-imagined)
- Investigation and monitoring should examine both successful and unsuccessful outcomes to understand the full range of system performance, rather than focusing exclusively on failures

```mermaid
graph TD
    A[Everyday Performance Variability] --> B[Most Outcomes: Success]
    A --> C[Rare Outcomes: Failure]
    B -.same underlying mechanism.-> C
    D[Safety-I View] --> E[Study only C - the failures]
    F[Safety-II View] --> G[Study both B and C<br/>to understand the mechanism itself]
```

### Work-As-Imagined vs. Work-As-Done

A central concept underpinning Safety-II is the gap between **Work-As-Imagined (WAI)**, the way work is described in procedures, manuals, and organizational policy, and **Work-As-Done (WAD)**, the way work is actually performed in practice given real constraints, competing demands, and situational judgment.

- **Example**: A written maintenance procedure (WAI) specifies a strict sequential lockout-tagout process for every minor adjustment; in practice (WAD), experienced technicians routinely apply an abbreviated version for very short, low-risk adjustments because the full procedure would make normal production targets unachievable
- **Key Points**:
  - Safety-I tends to treat any WAI-WAD gap as a violation or non-compliance problem to be corrected through enforcement or retraining
  - Safety-II treats the WAI-WAD gap as a natural and often necessary adaptation, worth understanding rather than simply eliminating, since eliminating it without addressing underlying resource or design constraints may make the system more brittle, not safer

### Comparative Table

| Dimension | Safety-I | Safety-II |
| --- | --- | --- |
| Definition of safety | As few things as possible go wrong | As many things as possible go right |
| View of human performance | Liability, source of unwanted variability | Resource, source of adaptive capacity |
| Accident model fit | Sequential/epidemiological (Domino, Swiss Cheese) | Systemic (FRAM) |
| Investigation trigger | After failure occurs | Continuous, includes both success and failure |
| Investigation method | Root cause analysis, backward causal tracing | Functional Resonance Analysis, understanding variability |
| Performance indicators | Lagging, negative (incident rate, LTIFR) | Leading, includes positive indicators (adaptive capacity, near-miss learning) |
| Procedural stance | Deviation from procedure = problem | Deviation from procedure = often necessary adaptation |
| Underlying HRA generation | First-generation (THERP, HEART) | Second-generation (CREAM), FRAM |

### Why Safety-I Alone Is Insufficient in Complex Systems

Hollnagel and other resilience engineering theorists argue Safety-I's assumptions break down as systems become more complex, tightly coupled, and automation-dependent, for several interrelated reasons:

- **Intractability**: Highly automated and software-intensive systems are often too complex to be fully specified or exhaustively analyzed in advance; not all failure modes can be anticipated by decomposition alone, undermining the Safety-I assumption of comprehensive describability
- **Diminishing returns**: As systems become safer under Safety-I metrics (fewer incidents), there is statistically less failure data to learn from, yet the residual risk often shifts toward rarer, more complex, harder-to-anticipate failure modes that Safety-I's failure-focused method is poorly equipped to detect in advance
- **The "ETTO principle"**: Hollnagel's Efficiency-Thoroughness Trade-Off principle demonstrates that the adaptive behaviors punished under a Safety-I violation framework are frequently the same behaviors that make the system function efficiently under normal conditions; a purely Safety-I response to these adaptations can remove necessary flexibility

### Reconciling the Two Perspectives

Hollnagel explicitly frames Safety-I and Safety-II as complementary rather than competing, sometimes summarized as "Safety-I and Safety-II are two sides of the same coin." Mature safety management uses:

- Safety-I methods (root cause analysis, barrier analysis, HRA) for well-understood, tractable subsystems and for investigating events that have already occurred
- Safety-II methods (FRAM, work-as-done studies, resilience assessment via the four cornerstones) for understanding everyday adaptive performance, anticipating novel failure modes, and building organizational learning that captures both successes and failures

```mermaid
graph LR
    A[Mature Safety Management] --> B[Safety-I Tools]
    A --> C[Safety-II Tools]
    B --> D[Root cause analysis]
    B --> E[Barrier/defense-in-depth design]
    B --> F[HRA - THERP, HEART]
    C --> G[FRAM]
    C --> H[Work-as-done field studies]
    C --> I[Four cornerstones resilience assessment]
    D --> J[Applied to: tractable,<br/>well-understood failures]
    G --> K[Applied to: complex,<br/>intractable, novel failure modes]
```

### Application to Automation and the Human Side of Automation

The Safety-I/Safety-II distinction is especially consequential in automated environments, where the nature of human involvement shifts from direct manual control to supervisory monitoring:

- **Safety-I risk in automation**: Automated systems are frequently designed under a Safety-I mindset, with the explicit goal of eliminating human variability altogether by removing the human from the control loop. This can produce brittleness, since the same human adaptive capacity that Safety-I treats as a liability is often the resource that catches and compensates for edge cases the automation was never designed to handle
- **Safety-II insight into automation surprises**: Automation surprises (situations where the automated system does something the operator does not expect or understand) often occur precisely at the boundary between work-as-imagined (the automation's documented logic) and work-as-done (how operators actually interact with and interpret the automation in real operational contexts)
- **Positive performance indicators for automated systems**: A Safety-II approach to automation encourages tracking indicators such as how often operators successfully catch and correct automation errors, or how well the system supports graceful handoff during edge cases, rather than only counting automation-related incidents after they occur
- **Design implication**: Safety-II suggests that automation should be designed to preserve and support human adaptive capacity (e.g., transparent automation state displays, meaningful degraded modes) rather than purely to eliminate the human role, aligning directly with the graceful extensibility concept in resilience engineering

### Worked Example: Applying Both Perspectives to an Automated Inspection Station

An automated vision-inspection station on a production line has an excellent historical safety record (Safety-I metric: zero reportable incidents in two years).

- **Safety-I analysis**: Concludes the system is safe because no incidents have occurred; recommends no changes
- **Safety-II analysis**: Investigates work-as-done and finds that operators routinely make small, undocumented manual adjustments to lighting and part orientation when the automated system's confidence score is borderline, a form of everyday adaptive variability not captured in any procedure or incident log. This same adaptive behavior is the actual reason the false-reject rate has stayed low despite periodic minor camera calibration drift
- **Combined insight**: The "zero incidents" Safety-I metric masks a latent fragility: if those particular operators are reassigned or the informal adjustment knowledge is not documented and trained, the system's real-world reliability could degrade significantly even though no design or procedure has formally changed. A resilience-engineering-informed response would formalize and support this adaptive practice (e.g., documenting the calibration adjustment as a recognized procedure, or improving the automation to better detect the borderline conditions itself) rather than treating the informal practice as a violation to be suppressed

### Related Topics

- Resilience engineering principles of Hollnagel and Woods (Safety-II's parent framework and the four cornerstones)
- Human error taxonomies of slips, lapses, and mistakes (reframed as everyday performance variability under Safety-II)
- Accident causation models including the Swiss Cheese Model (primarily a Safety-I model)
- Safety culture and organizational accidents (learning culture as a prerequisite for Safety-II practice)
- Functional Resonance Analysis Method (FRAM) as the primary Safety-II analytical tool
- Work-as-imagined vs. work-as-done gap analysis methods
- Out-of-the-loop performance and automation surprises in human-automation teaming
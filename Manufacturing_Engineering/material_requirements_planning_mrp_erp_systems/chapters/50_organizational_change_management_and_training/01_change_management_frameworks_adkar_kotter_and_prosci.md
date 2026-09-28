## Change Management Frameworks: ADKAR, Kotter, and Prosci


### Overview

Organizational change management frameworks provide structured methodologies for guiding people through the transition an MRP/ERP implementation demands. While the testing and technical readiness activities covered in the prior chapter validate the system itself, change management frameworks address the equally critical human dimension: ensuring the organization's people adopt, use, and sustain the new system and its associated process changes. Three widely referenced frameworks — ADKAR, Kotter's 8-Step Process, and the broader Prosci methodology (of which ADKAR is a core component) — offer complementary lenses for structuring this work.

### Why Change Management Frameworks Matter in ERP Implementations

**Key Points**

- ERP implementations are frequently cited as having **high failure rates attributable to inadequate change management** rather than purely technical shortcomings — a technically sound system that users resist, misuse, or work around fails to deliver its intended business value regardless of how well it was built and tested [Unverified: specific failure rate statistics vary across studies and sources, and any cited figure should be verified against current research rather than assumed]
- MRP/ERP implementations typically require significant **process change**, not just tool adoption — users must often abandon long-standing informal workarounds, spreadsheet-based shadow systems, and legacy habits in favor of standardized, system-enforced processes, which inherently generates resistance that structured change management is designed to address
- Change management complements, rather than replaces, the training program design and cutover readiness activities discussed elsewhere — it addresses the underlying psychological and organizational dynamics of adoption that training alone does not fully resolve

### ADKAR Model

#### Overview and Structure

ADKAR, developed by Prosci, is an individual-level, outcome-oriented change model focused on the sequential stages a person must move through to successfully adopt a change.

```mermaid
flowchart LR
    A[Awareness<br/>of the need for change] --> D[Desire<br/>to support the change]
    D --> K[Knowledge<br/>of how to change]
    K --> Ab[Ability<br/>to implement new skills]
    Ab --> R[Reinforcement<br/>to sustain the change]
```

**Key Points**

- **Awareness**: individuals understand *why* the change is happening — for an ERP implementation, this typically means communicating the business drivers (e.g., replacing an unsupported legacy system, improving planning accuracy, reducing manual reconciliation effort)
- **Desire**: individuals develop personal motivation to support and participate in the change, which requires addressing "what's in it for me" concerns and any legitimate resistance rooted in job security, workload, or process familiarity concerns
- **Knowledge**: individuals understand *how* to change — this is where formal training programs (covered in the Training Program Design item) directly deliver against the ADKAR model's requirements
- **Ability**: individuals can actually demonstrate the new skills and behaviors in practice — a distinction from Knowledge, since understanding a concept in training does not guarantee proficient execution under real working conditions; this gap is often addressed through hands-on practice, UAT participation, and early post-go-live coaching
- **Reinforcement**: mechanisms to sustain the change over time and prevent reversion to old habits — recognition, corrective feedback, updated performance metrics, and continued management reinforcement after the initial go-live excitement fades

#### Diagnostic Use of ADKAR

**Key Points**

- A key practical strength of ADKAR is its use as a **diagnostic tool**: when adoption struggles are observed, ADKAR helps pinpoint *which specific stage* is the barrier — a user who understands why the change matters (Awareness) and wants to support it (Desire) but still struggles operationally has a Knowledge or Ability gap, requiring a different intervention (additional training or coaching) than a user who is simply unaware of why the change is happening
- This barrier-point diagnosis is particularly valuable during hypercare and early post-go-live periods, when adoption issues are actively surfacing and targeted intervention is more effective than a generic, undifferentiated response

### Kotter's 8-Step Process

#### Overview and Structure

John Kotter's model is an **organizational-level** framework focused on leading large-scale change initiatives from the top down, emphasizing sequenced leadership actions rather than individual psychological stages.

```mermaid
flowchart TD
    A[1. Create Urgency] --> B[2. Build a Guiding Coalition]
    B --> C[3. Form a Strategic Vision]
    C --> D[4. Enlist a Volunteer Army]
    D --> E[5. Enable Action by<br/>Removing Barriers]
    E --> F[6. Generate Short-Term Wins]
    F --> G[7. Sustain Acceleration]
    G --> H[8. Institute Change]
```

**Key Points**

- **Create urgency**: establishing a compelling, widely understood case for why the ERP change is necessary now — often tied to legacy system risk, competitive pressure, or specific operational pain points the current system creates
- **Build a guiding coalition**: assembling influential sponsors and champions across the organization (not just IT leadership) who can lend credibility and drive adoption within their respective functional areas
- **Form a strategic vision**: articulating a clear, coherent picture of the future state the ERP implementation enables, providing a unifying reference point for the many individual decisions and communications throughout the program
- **Enlist a volunteer army**: building broad-based buy-in beyond the core project team and executive sponsors, often through change champion networks embedded within business units
- **Enable action by removing barriers**: identifying and addressing organizational, process, or structural obstacles that would prevent people from adopting new ways of working — this may include revising outdated policies, job descriptions, or incentive structures that conflict with the new system's intended processes
- **Generate short-term wins**: for large or phased ERP rollouts, deliberately identifying and communicating early, visible successes to build and sustain momentum before the full benefit case is realized
- **Sustain acceleration**: maintaining pace and avoiding premature declaration of victory after early wins, continuing to drive adoption deeper into the organization
- **Institute change**: anchoring the new processes and system usage into organizational culture, formal policies, and ongoing operating rhythms so the change persists beyond the initial project team's active involvement

#### Kotter vs ADKAR: Complementary Levels of Focus

| Dimension | ADKAR | Kotter's 8-Step |
| --- | --- | --- |
| Primary focus | Individual psychological/behavioral stages | Organizational leadership and sequencing |
| Best used for | Diagnosing individual adoption barriers | Structuring overall program leadership approach |
| Typical application | Training design, coaching, hypercare intervention | Executive sponsorship strategy, communication planning |

**Key Points**

- These frameworks are often used **together rather than as alternatives**: Kotter's model helps structure the overall program-level change leadership approach (sponsorship, communication cadence, momentum management), while ADKAR provides the individual-level diagnostic lens applied within that broader structure, particularly for training design and adoption troubleshooting

### The Broader Prosci Methodology

**Key Points**

- Prosci's methodology extends beyond the ADKAR model itself to include a broader **change management process framework**, encompassing structured phases for preparing for change, managing change, and reinforcing change, alongside supporting tools such as sponsor assessment models, stakeholder analysis frameworks, and resistance management techniques
- A central element of the Prosci approach is emphasis on **sponsorship**: research within the Prosci methodology consistently identifies active and visible executive sponsorship as one of the most significant contributors to successful change adoption, more so than communication volume or training quality alone [Inference: this reflects Prosci's own published research and benchmarking; the specific magnitude of sponsorship's relative importance should be verified against current Prosci publications if precise figures are needed]
- **Change agent networks**: Prosci methodology commonly incorporates structured networks of change agents/champions embedded within business units, serving as a two-way communication conduit — surfacing ground-level concerns to the project team while reinforcing key messages and providing peer-level support to colleagues

### Applying These Frameworks Across the ERP Implementation Lifecycle

```mermaid
flowchart LR
    A[Project Initiation:<br/>Kotter - Urgency & Coalition] --> B[Design/Build Phase:<br/>ADKAR - Awareness & Desire Building]
    B --> C[Testing Phase:<br/>ADKAR - Knowledge via UAT Participation]
    C --> D[Training & Cutover:<br/>ADKAR - Knowledge & Ability]
    D --> E[Go-Live/Hypercare:<br/>ADKAR - Ability & Reinforcement]
    E --> F[Post-Go-Live:<br/>Kotter - Institute Change,<br/>Sustain Long-Term]
```

**Key Points**

- Early program phases benefit most from Kotter's organizational-level guidance (establishing urgency, sponsorship, and vision), while the individual-level ADKAR stages become increasingly relevant as the program approaches training, UAT, and go-live, where individual adoption behavior becomes the primary concern
- **UAT as an ADKAR touchpoint**: user acceptance testing (per the Testing and Quality Assurance chapter) serves a dual purpose beyond technical validation — meaningful UAT participation directly builds user Knowledge and early Ability, making it a valuable change management touchpoint, not solely a testing activity
- Reinforcement (the final ADKAR stage) is frequently under-resourced relative to earlier stages, despite evidence that adoption gains achieved at go-live can erode without sustained reinforcement — this connects directly to hypercare planning and post-go-live support structures

### Resistance Management

**Key Points**

- Resistance to ERP-driven change is a normal, expected dynamic rather than a signal of project failure — structured frameworks provide tools to understand resistance sources (loss of familiar control, skill obsolescence concerns, skepticism from prior failed change initiatives) and respond constructively rather than dismissively
- Distinguishing between resistance rooted in **legitimate process or design gaps** (which may indicate a genuine requirement or usability issue worth addressing) versus resistance rooted primarily in **habit or comfort with the status quo** (which requires a different, more coaching-oriented response) is an important diagnostic distinction supported by structured frameworks like ADKAR

### Comparative Summary

| Framework | Level of Analysis | Primary Strength | Typical Use in ERP Programs |
| --- | --- | --- | --- |
| ADKAR | Individual | Diagnostic precision on adoption barriers | Training design, coaching, hypercare troubleshooting |
| Kotter's 8-Step | Organizational | Leadership sequencing and momentum management | Program governance, sponsorship strategy, communications planning |
| Prosci (broader methodology) | Both, with structured tools | Comprehensive toolkit including sponsorship models and change agent networks | Overall change management program design |

### Common Pitfalls

- **Treating change management as a communications-only activity**: reducing these frameworks to simply "send more emails about the new system" misses their structured, diagnostic, and behavioral focus on actual adoption barriers
- **Underinvesting in the Reinforcement/Institute stages**: concentrating change management effort heavily on pre-go-live awareness and training while under-resourcing sustained reinforcement after go-live, allowing early adoption gains to erode
- **Applying frameworks generically without diagnosing actual barriers**: running a standard training and communication plan without first understanding where specific user groups are struggling (per the ADKAR diagnostic approach) can misallocate limited change management resources
- **Insufficient or inauthentic executive sponsorship**: nominal sponsorship (a name on a slide) without genuine, visible, and sustained sponsor engagement undermines the change effort regardless of how well other framework elements are executed
- **Ignoring legitimate resistance as if it were pure habit-based reluctance**: dismissing all resistance as simply requiring more persuasion, rather than distinguishing genuine process or design concerns embedded within that resistance, risks missing valid signals that could improve the implementation itself

**Related Topics**

- Training Program Design and Delivery Methods
- Cutover Readiness and Go/No-Go Criteria
- Stakeholder Analysis and Communication Planning
- User Acceptance Testing
- Hypercare and Post-Go-Live Support Planning
- Executive Sponsorship and Governance Structures
- Resistance Management Techniques
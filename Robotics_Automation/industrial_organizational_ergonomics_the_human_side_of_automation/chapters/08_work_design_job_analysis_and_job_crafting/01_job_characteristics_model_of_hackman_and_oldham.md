## Job Characteristics Model of Hackman and Oldham

### Definition and Scope

The Job Characteristics Model (JCM), developed by Hackman and Oldham, is a theoretical framework specifying how the objective structure of a job influences employee motivation, satisfaction, and performance through the mediating effect of experienced psychological states. The model identifies five core job dimensions that predict three critical psychological states, which in turn predict personal and work outcomes, with the strength of these relationships moderated by employee growth need strength. Within work design and job analysis, the JCM serves as the primary theoretical basis for job enrichment interventions.

### The Five Core Job Dimensions

- **Skill variety**: The degree to which a job requires a range of different activities involving the use of different skills and talents
- **Task identity**: The degree to which a job requires completion of a whole, identifiable piece of work with a visible outcome, rather than only a fragment of it
- **Task significance**: The degree to which a job has a substantial impact on the lives or work of other people, whether within the immediate organization or the external environment
- **Autonomy**: The degree to which a job provides substantial freedom, independence, and discretion in scheduling work and determining the procedures used to carry it out
- **Feedback from the job**: The degree to which carrying out the work activities required by the job provides the individual with direct and clear information about the effectiveness of their performance

### Critical Psychological States

Each core dimension maps to one or more of three psychological states, which are the direct mediators between job structure and outcomes:

| Psychological State | Driven Primarily By |
| --- | --- |
| Experienced meaningfulness of the work | Skill variety, task identity, task significance |
| Experienced responsibility for outcomes | Autonomy |
| Knowledge of the actual results of work activities | Feedback from the job |

### Motivating Potential Score

The model combines the five core dimensions into a single composite index, the **Motivating Potential Score (MPS)**, calculated as:

$$MPS=\left(\frac{SkillVariety+TaskIdentity+TaskSignificance}{3}\right)\times Autonomy\times Feedback$$

The multiplicative structure means that a job scoring near zero on either autonomy or feedback will have a low MPS regardless of how high skill variety, task identity, and task significance are rated, since a zero-valued factor drives the product toward zero. This reflects the model's claim that autonomy and feedback are each individually necessary, not merely additive contributors.

### Outcomes and Growth Need Strength Moderator

**Predicted Outcomes**

- High internal work motivation
- High-quality work performance
- High satisfaction with the work itself
- Low absenteeism and turnover

**Growth Need Strength (GNS)**

GNS represents an individual difference variable reflecting the degree to which a person values personal growth, learning, and accomplishment at work. The model predicts that the relationship between MPS and outcomes is stronger for individuals with high GNS than for those with low GNS. [Inference] The magnitude of this moderating effect has shown inconsistent support across empirical replications, and some subsequent research suggests other individual differences (e.g., self-efficacy, context satisfaction) may moderate the relationship as strongly as or more strongly than GNS alone.

### Full Model Structure

```mermaid
flowchart LR
    A[Skill Variety] --> M1[Experienced Meaningfulness]
    B[Task Identity] --> M1
    C[Task Significance] --> M1
    D[Autonomy] --> M2[Experienced Responsibility for Outcomes]
    E[Feedback from the Job] --> M3[Knowledge of Actual Results]
    M1 --> O[Internal Work Motivation]
    M2 --> O
    M3 --> O
    M1 --> P[Work Performance Quality]
    M2 --> P
    M3 --> P
    M1 --> S[Satisfaction with Work]
    M2 --> S
    M3 --> S
    G[Growth Need Strength] -.moderates.-> O
    G -.moderates.-> P
    G -.moderates.-> S
```

### Measurement: Job Diagnostic Survey

The **Job Diagnostic Survey (JDS)** is the standard instrument developed alongside the model to measure the five core dimensions, the three psychological states, GNS, and general/specific satisfaction outcomes, typically via self-report Likert-scale items. Scores on the core dimensions are combined using the MPS formula to produce a single job-level diagnostic score used for identifying enrichment priorities.

**Standard Diagnostic Use**

1. Administer the JDS to job incumbents
2. Compute dimension-level scores and the composite MPS
3. Identify which of the five dimensions score lowest relative to a normative or organizational benchmark
4. Target job redesign interventions ("implementing concepts") at the specific low-scoring dimensions rather than applying generic enrichment broadly

### Implementing Concepts for Job Redesign

Hackman and Oldham proposed five specific redesign actions, each mapped to one or more core dimensions:

| Implementing Concept | Primary Dimension(s) Affected |
| --- | --- |
| Combining tasks | Skill variety, task identity |
| Forming natural work units | Task identity, task significance |
| Establishing client relationships | Skill variety, autonomy, feedback |
| Vertical loading (adding planning/control responsibilities) | Autonomy |
| Opening feedback channels | Feedback |

### Example: Applying the Model

**Example**

A manufacturing assembler currently performs a single repetitive tightening operation on a fraction of each unit, receives no information about final product quality, and follows a fixed procedure with no scheduling discretion.

- **Diagnosis**: Low task identity (fragment of work only), low feedback (no result information), low autonomy (fixed procedure)
- **Combining tasks**: Assign the worker a complete sub-assembly rather than a single operation, raising task identity
- **Opening feedback channels**: Route final inspection results directly back to the assembler rather than only to a separate quality department, raising feedback
- **Vertical loading**: Allow the worker discretion over work pacing and method within safety constraints, raising autonomy

This combination targets the specific low-scoring dimensions identified in diagnosis rather than uniformly modifying all five, consistent with the model's implementing-concepts logic.

### Limitations and Critiques

- The multiplicative MPS formula has been criticized on measurement grounds; some replications find an additive combination of the five dimensions predicts outcomes comparably well or better than the multiplicative form [Unverified for any single organizational context without direct comparison]
- The model does not explicitly address social or relational job characteristics (e.g., interdependence, social support, feedback from others rather than the job itself), which later job design frameworks such as the Work Design Questionnaire incorporate
- Cross-cultural generalizability of GNS as a moderator has received mixed support, particularly in collectivist versus individualist organizational contexts

### Key Points

- The JCM specifies five core job dimensions (skill variety, task identity, task significance, autonomy, feedback) that predict three psychological states, which predict motivation, performance, and satisfaction outcomes
- The Motivating Potential Score combines the five dimensions multiplicatively, making autonomy and feedback individually necessary rather than merely additive
- Growth Need Strength moderates the MPS-to-outcome relationships, though empirical support for this specific moderator is mixed
- Five implementing concepts (combining tasks, forming natural work units, establishing client relationships, vertical loading, opening feedback channels) provide concrete redesign actions mapped to specific dimensions

### Related Topics

- Job enrichment and job enlargement techniques
- Work Design Questionnaire and expanded job design frameworks
- Job crafting (employee-initiated job redesign)
- Organizational structure and work system design
- Quality of work life and organizational climate
- Autonomous work groups and self-managed teams
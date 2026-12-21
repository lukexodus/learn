## Capability Maturity Model Concepts and Maturity Levels


### Overview

A **capability maturity model (CMM)** is a structured framework that describes how the practices of an organization evolve from unpredictable and person-dependent toward defined, measured, and continuously improving. It does so by decomposing an area of work into **capabilities** (or process areas), describing what good practice looks like at progressive **maturity levels**, and providing criteria so that an assessor can determine which level an organization has reached. The approach originated in software engineering: the Software Engineering Institute (SEI) at Carnegie Mellon University developed the Software CMM in the late 1980s and early 1990s, later consolidated into **CMMI** (Capability Maturity Model Integration), which is now maintained by the CMMI Institute (part of ISACA). The underlying idea has since been adopted in many domains, including information security, data management, IT service management, records management, and digital maturity assessment.

Two ideas underpin the model family. First, **process quality influences outcome quality**: predictable, repeatable processes tend to produce more predictable results than ad hoc effort. Second, **improvement is cumulative**: higher levels of capability build on the foundations laid at lower levels, so skipping foundations tends to produce fragile gains.

**Key Points**

- A maturity model has three core elements: **dimensions or capability areas** (what is assessed), **levels** (how well developed each is), and **criteria or indicators** (evidence that distinguishes levels).
- Levels are **ordinal**: they rank capability but do not imply equal intervals between levels.
- Two common representations exist: **staged** (one overall organizational level) and **continuous** (a level per capability area).
- Higher is not always better. Targets should reflect risk, complexity, cost, and organizational purpose.
- Maturity describes **process capability**, not guaranteed results. A mature process raises the likelihood of good outcomes but does not ensure them.
- Level names, numbering, and definitions differ across models. The five-level pattern described here follows the common CMM/CMMI convention, and other models use three, four, or six levels or different labels. Confirm details against the specific model's current documentation.
- [Inference] The broad claim that higher process maturity correlates with better project outcomes is supported by practitioner and research literature, but effect sizes vary and causation is difficult to establish.

### Core Concepts

| Concept | Definition | Example |
| --- | --- | --- |
| Process | A set of related activities that transform inputs into outputs | Handling a document retention request |
| Capability | The ability of an organization to perform a class of work reliably | Records and information management |
| Maturity | The degree to which a capability is defined, managed, measured, and improved | Level 3 (Defined) |
| Process area | A cluster of related practices that together achieve a goal (CMMI term) | Requirements management |
| Goal | A required outcome that a process area must achieve | Requirements are understood and agreed |
| Practice | An activity that helps achieve a goal | Establish a requirements baseline |
| Generic practices | Institutionalization practices applicable across all process areas | Policy, planning, training, monitoring |
| Institutionalization | Degree to which practices are embedded in routine operations | Practice continues when staff change |
| Appraisal | Structured assessment of practices against the model | Independent assessment with evidence review |
| Baseline and target | Current assessed profile and desired profile | Current 2, target 3 |

### Anatomy of a Maturity Model

```mermaid
flowchart TD
    M[Maturity Model] --> D[Dimensions / Process Areas]
    M --> L[Maturity Levels]
    M --> A[Assessment Method]
    D --> C1[Capability Area 1]
    D --> C2[Capability Area 2]
    C1 --> G1[Goals]
    G1 --> P1[Practices]
    P1 --> E1[Evidence / Indicators]
    L --> L1[Level 1 ... Level N]
    A --> S[Scoring Rules]
    A --> R[Reporting: profile, gaps, roadmap]
    E1 --> S
    L1 --> S
```

### The Five-Level Pattern

The CMM and CMMI family popularized a five-level pattern. The table below gives the commonly cited **staged representation** labels. CMMI for Development used these names; CMMI V2.0 restructured the model and uses capability and maturity levels numbered 0 to 5 in some contexts, so verify labels against the version in use.

| Level | Label | Core Characteristic | Nature of Process |
| --- | --- | --- | --- |
| 1 | Initial | Unpredictable, reactive, dependent on individual effort | Ad hoc, often chaotic |
| 2 | Managed (also called Repeatable in the original SEI model) | Practices planned and tracked at project or team level | Basic discipline per project |
| 3 | Defined | Organization-wide standard processes, tailored per project | Proactive, standardized |
| 4 | Quantitatively Managed (also Managed in some models) | Processes measured and controlled using quantitative data | Statistically understood |
| 5 | Optimizing | Continuous, data-driven improvement and innovation | Adaptive, improving |

The terminology differs: the original SEI Software CMM labeled level 2 "Repeatable" and level 4 "Managed," whereas CMMI labels level 2 "Managed" and level 4 "Quantitatively Managed." This is a frequent source of confusion and is worth stating explicitly in any assessment report.

```mermaid
flowchart LR
    L1[Level 1 Initial: ad hoc, reactive] --> L2[Level 2 Managed: planned and tracked]
    L2 --> L3[Level 3 Defined: standardized organization-wide]
    L3 --> L4[Level 4 Quantitatively Managed: measured and controlled]
    L4 --> L5[Level 5 Optimizing: continuously improved]
```

### Detailed Level Descriptions

#### Level 1: Initial

Work is performed, but without stable processes. Success depends on the competence and heroics of individuals. Results are hard to predict, and performance drops when key people leave. There may be commitments that are routinely exceeded and little documentation.

| Aspect | Typical Indicators |
| --- | --- |
| Planning | Informal or absent |
| Documentation | Sparse, inconsistent |
| Roles | Unclear; person-dependent |
| Measurement | Little or none |
| Typical risk | Key-person dependence, rework, unpredictable delivery |

#### Level 2: Managed (Repeatable)

Basic management discipline exists at the level of individual projects or teams. Requirements, plans, and commitments are tracked, and work products are controlled. Successes can be repeated in similar circumstances, but practices differ between teams.

| Aspect | Typical Indicators |
| --- | --- |
| Planning | Project-level plans with schedules and responsibilities |
| Documentation | Key work products controlled and versioned |
| Roles | Defined within each project |
| Measurement | Basic status tracking (progress, cost, issues) |
| Typical risk | Inconsistency across teams; practices not organization-wide |

#### Level 3: Defined

An organization-wide set of standard processes exists, with guidelines for tailoring to specific projects. Processes are described consistently, training supports them, and they are applied proactively rather than reactively. Process ownership and improvement groups typically appear at this level.

| Aspect | Typical Indicators |
| --- | --- |
| Planning | Standard process framework tailored for each project |
| Documentation | Organizational process assets (templates, guidelines, repositories) |
| Roles | Defined process owners; training programs |
| Measurement | Collected, but mostly for monitoring rather than statistical control |
| Typical risk | Bureaucracy if standards are applied rigidly |

#### Level 4: Quantitatively Managed

Quantitative objectives for quality and process performance are set, and processes are measured and controlled using statistical and quantitative techniques. Variation is understood, and performance is predictable within known limits.

| Aspect | Typical Indicators |
| --- | --- |
| Planning | Quantitative objectives derived from business goals |
| Documentation | Process performance baselines and models |
| Roles | Measurement and analysis competence |
| Measurement | Statistical process control, performance models |
| Typical risk | Measurement overhead; measuring the wrong things |

#### Level 5: Optimizing

The organization continually improves processes using quantitative feedback and innovation. It identifies root causes of variation and defects, pilots improvements, and deploys those that prove effective. Change is managed deliberately.

| Aspect | Typical Indicators |
| --- | --- |
| Planning | Improvement is planned and funded as normal work |
| Documentation | Improvement proposals, pilot results, lessons learned |
| Roles | Improvement teams; causal analysis |
| Measurement | Data used to evaluate and select process innovations |
| Typical risk | Over-engineering; improvement fatigue; chasing marginal gains |

### Level Progression Summary

| Level | Focus | Primary Question | Main Shift from Prior Level |
| --- | --- | --- | --- |
| 1 | Survival | Can we get it done? | (starting point) |
| 2 | Discipline | Can we repeat it on this project? | Introduce planning and control |
| 3 | Standardization | Can we do it consistently everywhere? | Organization-wide standards |
| 4 | Control | Can we predict and manage performance? | Quantitative management |
| 5 | Improvement | Can we systematically get better? | Continuous, data-driven change |

### Staged versus Continuous Representations

| Aspect | Staged | Continuous |
| --- | --- | --- |
| Result | A single organizational maturity level | A capability level for each process area |
| Improvement path | Predefined set of process areas per level | Organization chooses which areas to improve |
| Best for | Broad organizational comparison, benchmarking | Targeted improvement aligned to business priorities |
| Risk | May force effort on areas of low business value | Harder to compare organizations; uneven profiles |
| Reporting | One number | Profile (for example, a radar chart) |

Practitioners often report both: an overall level for communication and a capability profile for planning. [Inference] Where an organization's priorities are narrow (for example, only records management and security matter for compliance), a continuous profile usually gives more useful guidance than a single staged level.

### Institutionalization and Generic Practices

Maturity rises not only by having practices, but by **institutionalizing** them so that they persist. CMMI describes institutionalization through generic practices, commonly summarized as follows.

| Stage of Institutionalization | Meaning | Evidence |
| --- | --- | --- |
| Performed | Work gets done, perhaps informally | Outputs exist |
| Managed | Planned, resourced, monitored, and controlled | Plans, assigned responsibilities, status reviews |
| Defined | Based on a tailored organizational standard | Documented standard process; tailoring records |
| Quantitatively managed | Controlled with quantitative objectives | Measurements, performance baselines |
| Optimizing | Continuously improved | Causal analysis, improvement records |

The practical test of institutionalization is whether the practice **continues when specific people, projects, or budgets change**.

### Structure of Appraisal

A maturity appraisal is a structured, evidence-based assessment, not merely a survey.

```mermaid
flowchart TD
    A[Define scope and target model] --> B[Plan appraisal and select team]
    B --> C[Collect evidence: documents, interviews, artifacts, observation]
    C --> D[Rate each practice: fully, largely, partially, not implemented]
    D --> E[Aggregate to goal and capability level]
    E --> F[Moderate and calibrate ratings]
    F --> G[Report profile, strengths, weaknesses, gaps]
    G --> H[Prioritize and plan improvement]
    H --> I[Implement and reassess]
    I -.cycle.-> C
```

#### Rating Scale for Practices

Many assessment methods rate individual practices on a four-point adequacy scale. The exact scale and thresholds are model-specific; the following is a widely used pattern in ISO/IEC 33020-style process assessment.

| Rating | Abbreviation | Approximate Achievement |
| --- | --- | --- |
| Not achieved | N | 0 to 15% |
| Partially achieved | P | More than 15% to 50% |
| Largely achieved | L | More than 50% to 85% |
| Fully achieved | F | More than 85% to 100% |

[Unverified] Exact percentage bands should be confirmed against the current edition of the relevant standard before being cited or adopted.

### Scoring and Level Determination

#### Weakest-Link (Gating) Rule

A common rule is that an area attains level $k$ only if all practices required for levels up to $k$ are satisfied to an adequate degree. For capability area $c$ with level-specific achievement ratings, the **attained level** is the highest $k$ such that the achievement at level $k$ is at least "Largely" and all lower levels are "Fully" achieved:

$$\text{Level}_c = \max\left\{ k : a_{c,k} \ge \theta_L \ \wedge\ a_{c,j} \ge \theta_F \ \forall j < k \right\}$$

where $a_{c,k}$ is the achievement score of capability $c$ at level $k$, $\theta_L$ is the threshold for "largely achieved" (for example, $0.50$ under the scale above, with some methods using $0.85$ for "fully"), and $\theta_F$ is the threshold for "fully achieved."

#### Staged Organizational Level

In the staged representation, the organization's level is bounded by its weakest required process area:

$$\text{Level}_{\text{org}} = \min_{c \in R_k} \text{Level}_c$$

where $R_k$ is the set of process areas required to achieve maturity level $k$.

#### Profile Mean and Gap

For a continuous profile, the mean across $n$ capability areas and the gap to a target $t_c$ are:

$$\bar{L} = \frac{1}{n}\sum_{c=1}^{n} \text{Level}_c, \qquad g_c = t_c - \text{Level}_c$$

Because levels are ordinal, the mean is a communication aid and should not be interpreted as a precise quantity. Reporting the **minimum** and the **distribution** alongside it reveals bottlenecks.

**Example**

A records management function is appraised on four capability areas, each with level-by-level achievement scores (fraction of practices satisfied).

| Capability Area | L2 Achievement | L3 Achievement | L4 Achievement |
| --- | --- | --- | --- |
| Records classification | 0.95 | 0.80 | 0.20 |
| Retention and disposal | 0.90 | 0.40 | 0.05 |
| Access and security | 0.92 | 0.88 | 0.60 |
| Metadata management | 0.70 | 0.30 | 0.00 |

Using thresholds $\theta_F = 0.85$ (fully) and $\theta_L = 0.50$ (largely), with Level 1 treated as attained by default when the capability is performed at all:

- Records classification: L2 is 0.95 (fully). L3 is 0.80 (largely, not fully), so Level 3 is attained. L4 at 0.20 is not largely achieved. **Attained level = 3.**
- Retention and disposal: L2 is 0.90 (fully). L3 is 0.40 (below largely). **Attained level = 2.**
- Access and security: L2 is 0.92 and L3 is 0.88 (both fully). L4 is 0.60 (largely). **Attained level = 4.**
- Metadata management: L2 is 0.70 (largely, not fully). **Attained level = 2** under the rule that level $k$ requires largely achieved at $k$ and fully at lower levels, so level 2 requires only that L2 be largely achieved and L1 (default) be fully achieved.

```python
F_THRESHOLD = 0.85   # "fully achieved"
L_THRESHOLD = 0.50   # "largely achieved"

def attained_level(ach: dict[int, float]) -> int:
    """ach maps level (2..max) to achievement fraction. Level 1 is assumed attained."""
    level = 1
    for k in sorted(ach):
        lower_ok = all(ach[j] >= F_THRESHOLD for j in ach if j < k)
        if ach[k] >= L_THRESHOLD and lower_ok:
            level = k
        else:
            break
    return level

areas = {
    "Records classification":   {2: 0.95, 3: 0.80, 4: 0.20},
    "Retention and disposal":   {2: 0.90, 3: 0.40, 4: 0.05},
    "Access and security":      {2: 0.92, 3: 0.88, 4: 0.60},
    "Metadata management":      {2: 0.70, 3: 0.30, 4: 0.00},
}
targets = {
    "Records classification": 4,
    "Retention and disposal": 3,
    "Access and security": 4,
    "Metadata management": 3,
}

levels = {name: attained_level(a) for name, a in areas.items()}
for name, lvl in levels.items():
    print(f"{name}: level {lvl}, gap {targets[name] - lvl}")
print(f"Mean: {sum(levels.values()) / len(levels):.2f}")
print(f"Weakest (staged bound): {min(levels.values())}")
```

**Output**



```
Records classification: level 3, gap 1
Retention and disposal: level 2, gap 1
Access and security: level 4, gap 0
Metadata management: level 2, gap 1
Mean: 2.75
Weakest (staged bound): 2
```

The profile shows that access and security is ahead of the rest, while retention and metadata hold the staged level at 2. An organization-wide "level 2" would understate the strength in security, which is why profile reporting is valuable. The thresholds and scores are hypothetical.

### Visualizing a Capability Profile

The SVG below shows the hypothetical profile above against targets as horizontal bars. The data are illustrative.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 300" width="600" height="300" role="img">
<title>Capability Profile versus Target (svg_diagram)</title>
<text x="300" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Capability Profile versus Target (svg_diagram)</text>
<g stroke="#cccccc" stroke-width="1">
<line x1="200" y1="50" x2="200" y2="230" />
<line x1="260" y1="50" x2="260" y2="230" />
<line x1="320" y1="50" x2="320" y2="230" />
<line x1="380" y1="50" x2="380" y2="230" />
<line x1="440" y1="50" x2="440" y2="230" />
<line x1="500" y1="50" x2="500" y2="230" />
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444444">
<text x="200" y="246">0</text>
<text x="260" y="246">1</text>
<text x="320" y="246">2</text>
<text x="380" y="246">3</text>
<text x="440" y="246">4</text>
<text x="500" y="246">5</text>
</g>
<g font-family="sans-serif" font-size="12" text-anchor="end" fill="#222222">
<text x="190" y="80">Records classification</text>
<text x="190" y="125">Retention and disposal</text>
<text x="190" y="170">Access and security</text>
<text x="190" y="215">Metadata management</text>
</g>
<g fill="#1e78c8">
<rect x="200" y="65" width="180" height="20" />
<rect x="200" y="110" width="120" height="20" />
<rect x="200" y="155" width="240" height="20" />
<rect x="200" y="200" width="120" height="20" />
</g>
<g stroke="#d9534f" stroke-width="3">
<line x1="440" y1="60" x2="440" y2="90" />
<line x1="380" y1="105" x2="380" y2="135" />
<line x1="440" y1="150" x2="440" y2="180" />
<line x1="380" y1="195" x2="380" y2="225" />
</g>
<g font-family="sans-serif" font-size="11" fill="#222222">
<rect x="200" y="266" width="14" height="14" fill="#1e78c8" />
<text x="220" y="277">Attained level</text>
<line x1="330" y1="266" x2="330" y2="280" stroke="#d9534f" stroke-width="3" />
<text x="340" y="277">Target level</text>
</g>
</svg>

### Generic Maturity Models Beyond Software

The five-level pattern has been adapted to many domains. The table below lists representative examples; titles and level names are illustrative and should be checked against current documentation.

| Domain | Example Model Family | Typical Focus |
| --- | --- | --- |
| Software and systems engineering | CMMI | Development, services, acquisition practices |
| Process assessment | ISO/IEC 33000 series (successor to ISO/IEC 15504) | Standardized process capability assessment |
| Data management | DAMA-aligned and CMMI data management models | Governance, quality, architecture |
| Information security | Security capability maturity models | Control implementation and operation |
| IT service management | ITIL-aligned maturity assessments | Service processes and improvement |
| Records and information management | Records management maturity models | Retention, classification, disposal |
| Enterprise digital and public sector | Digital maturity and e-government models | Strategy, technology, data, people, service delivery |

### Designing or Adapting a Maturity Model

| Design Decision | Options | Consideration |
| --- | --- | --- |
| Number of levels | 3, 4, 5, or 6 | More levels give finer resolution but harder, more subjective distinctions |
| Representation | Staged, continuous, or hybrid | Match to comparison versus targeted improvement needs |
| Scale of descriptors | Generic versus capability-specific | Specific descriptors reduce assessor variation |
| Evidence standard | Self-report, evidence-based, independent appraisal | Higher rigor increases reliability and cost |
| Scoring rule | Mean, minimum, gated | Gated rules resist inflation; means smooth results |
| Weights | Equal or relevance-based | Document and freeze between cycles |
| Target setting | Universal or context-specific | Context-specific targets avoid over-engineering |

**Descriptor Writing Guidance**

- Describe **observable evidence**, not aspirations (for example, "backups are restored and verified at least annually").
- Keep each level **distinguishable** from its neighbors by a clear qualitative difference.
- Avoid embedding specific products or vendors in descriptors.
- Phrase descriptors so that two assessors reviewing the same evidence reach the same rating.

### Relationship to Other Model Types

| Model Type | Approach | Relationship to CMM |
| --- | --- | --- |
| Stage-based growth models | Organizations pass through predefined stages | CMM is a stage model with process-capability focus |
| Capability-profile models | Score multiple independent capabilities | Equivalent to continuous representation |
| Benchmarking indices | Compare scores across peers | Often build on CMM-style scores |
| Readiness assessments | Judge preparedness for a specific change | Narrower purpose; may use levels |
| Standards-based audits | Pass/fail against requirements | Binary, unlike graded maturity |

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Provides a shared vocabulary and common scale | Levels are ordinal; arithmetic on them is approximate |
| Makes improvement paths explicit | Can encourage "level chasing" as an end in itself |
| Supports gap analysis and roadmaps | May promote bureaucracy if applied rigidly |
| Enables benchmarking and trend tracking | Originally process-centric; may neglect culture, people, and outcomes |
| Gated rules discourage skipping foundations | Self-assessment tends to inflate scores |
| Adaptable across domains | One-size-fits-all descriptors may fit context poorly |
| Institutionalization concept targets durability | Formal appraisal can be costly for small organizations |

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| Level 5 is the goal everywhere | Targets should match risk, value, and cost; level 3 may be sufficient |
| A higher level guarantees better results | It raises process capability and predictability, not guaranteed outcomes |
| Levels can be skipped | Higher levels assume foundations; skipping tends to produce fragile practice |
| The maturity level equals certification | Levels are assessed ratings; formal "certification" depends on the specific scheme |
| Documentation equals maturity | Practices must be performed and institutionalized, not only written |
| Maturity is permanent | Capability decays without renewal, training, and reassessment |
| All organizations should use the same model | Fit depends on domain, size, and purpose |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Chasing the level rather than the outcome | Paper compliance without value | Tie improvements to business objectives and measured results |
| Self-assessment without evidence | Inflated and unreliable scores | Require artifacts and independent moderation |
| Averaging ordinal scores uncritically | Masks bottlenecks | Report minimum and distribution |
| Applying enterprise rigor to small teams | Overhead exceeding benefit | Use proportionate, tailored practices |
| One-time assessment | No trend or accountability | Reassess on a fixed cadence |
| Changing weights or rules between cycles | Non-comparable results | Version and freeze the method within a cycle |
| Ignoring sustainability of practices | Gains erode after funding or staff change | Test institutionalization; plan recurring support |

### Sustainability Considerations

| Concern | Question to Ask |
| --- | --- |
| Institutionalization | Do practices persist when individuals, projects, or budgets change? |
| Recurring cost | Are the resources needed to maintain the level funded on an ongoing basis? |
| Knowledge continuity | Is process knowledge documented, taught, and transferable? |
| Renewal | Are standards reviewed so that they do not become obsolete? |
| Proportionality | Is the target level sustainable for the organization's size and capacity? |
| Environmental footprint | Do measurement and documentation practices avoid unnecessary resource consumption? |

### Conclusion

Capability maturity models describe how practices progress from ad hoc and person-dependent (Level 1) through managed (2), defined (3), quantitatively managed (4), and optimizing (5), with each level building on the discipline established by the one below. Their value lies in a common scale, evidence-based appraisal, explicit gap analysis, and the concept of institutionalization, which asks whether practice endures beyond individuals and projects. They are best used with context-specific targets, gated scoring, profile reporting rather than a single number, and periodic reassessment. Terminology differs between the original SEI model, CMMI versions, and domain adaptations, so assessors should state which model, version, and scoring rules they use.

### Related Topics

- CMMI structure, process areas, and appraisal methods (SCAMPI)
- ISO/IEC 33000 series process assessment and capability levels
- Staged versus continuous representation selection
- Designing maturity model descriptors and evidence criteria
- Gap analysis and improvement roadmap development
- Domain-specific maturity models for data, security, and records management
- Measurement and statistical process control at higher maturity levels
- Benchmarking and maturity score comparability
- Institutionalization and sustaining process improvement
- Proportionate maturity assessment for small and medium organizations
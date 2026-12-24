## CMMI and Process Maturity Heritage


### Overview

The **Capability Maturity Model Integration (CMMI)** is the best-known descendant of a lineage of **process maturity** thinking that began with quality management in manufacturing, moved into software engineering in the 1980s, and later spread to many other domains. The central proposition of this lineage is that the **quality of the process** used to create a product or deliver a service strongly influences the **quality and predictability of the result**, and that organizations can improve by moving through defined stages of process capability. Modern digital maturity models inherit much of their vocabulary, such as levels, capability areas, appraisal, gap analysis, and institutionalization, from this heritage.

Understanding the heritage matters for three reasons. First, it explains why many digital maturity models use five levels with similar labels. Second, it shows which assumptions were inherited along with the structure (for example, that improvement is cumulative and that measurement enables control), so assessors can judge where those assumptions fit digital transformation and where they do not. Third, it clarifies the distinction between CMMI as a specific, administered product with formal appraisals and "CMM-style" models, which borrow its pattern without its governance.

**Key Points**

- The lineage runs from **statistical quality control and total quality management**, through **Crosby's Quality Management Maturity Grid**, to the **SEI Software CMM** and then **CMMI**.
- CMMI was developed at Carnegie Mellon University's Software Engineering Institute (SEI) and is now administered by the **CMMI Institute, a subsidiary of ISACA**. CMMI is administered by the CMMI Institute, a subsidiary of ISACA, and was developed at Carnegie Mellon University. [Wikipedia](https://en.wikipedia.org/wiki/Capability_Maturity_Model_Integration)
- CMMI defines five maturity levels: Initial, Managed, Defined, Quantitatively Managed, and Optimizing. [Wikipedia](https://en.wikipedia.org/wiki/Capability_Maturity_Model_Integration)
- Model scope has widened over time from software development to services, suppliers, and, in the current version, domains such as security, safety, data, people, and virtual work.
- In March 2016 ISACA acquired the CMMI Institute, V2.0 was released in March 2018, and V3.0 in April 2023. [Wikipedia](https://en.wikipedia.org/wiki/Capability_Maturity_Model_Integration)
- The heritage has known limitations: a process-centric orientation, the risk of "level chasing," and the cost of formal appraisal. These shape how CMMI-derived ideas should be applied in digital maturity work.
- [Inference] The influence of the lineage on later digital maturity models is broad and visible in structure and terminology, but individual models rarely cite CMMI directly, so the exact degree of inheritance differs from model to model.

### Lineage of Process Maturity Thinking

```mermaid
flowchart TD
    A[Statistical quality control: Shewhart, Deming, Juran] --> B[Total quality management and quality maturity ideas]
    B --> C[Crosby Quality Management Maturity Grid, 1979]
    C --> D[Humphrey process maturity framework at SEI, 1980s]
    D --> E[Software CMM v1.1, early 1990s]
    E --> F[Discipline-specific CMMs: systems engineering, acquisition, people, others]
    F --> G[CMMI integration project, early 2000s]
    G --> H[CMMI v1.1, v1.2, v1.3: Development, Services, Acquisition]
    H --> I[CMMI V2.0, 2018: performance-oriented restructuring]
    I --> J[CMMI V3.0, 2023: broader domains]
    C -.influence.-> K[ISO/IEC 15504 and 33000 process assessment]
    E -.influence.-> K
    E -.adapted by.-> L[Domain maturity models: data, security, records, digital]
    J -.adapted by.-> L
```

### Historical Timeline

The dates below are widely cited in the literature. Exact dates and attributions differ slightly between sources, so confirm against primary documents before formal citation.

| Period | Development | Significance |
| --- | --- | --- |
| 1920s to 1950s | Statistical process control (Shewhart), quality thinking (Deming, Juran) | Established that process variation can be measured and controlled |
| 1979 | Philip Crosby's Quality Management Maturity Grid | Introduced staged maturity of quality management (from "uncertainty" toward "certainty") |
| 1986 onward | SEI, with support from the US Department of Defense, begins work on a software process maturity framework led by Watts Humphrey | Motivated by the need to evaluate software contractors' capability |
| 1987 to 1991 | Maturity questionnaire and process maturity framework published, leading to the Software CMM | Formalized five maturity levels for software organizations |
| 1993 | Software CMM version 1.1 released | Widely adopted reference model |
| 1990s | Additional CMMs for systems engineering, people management (People CMM), software acquisition, and integrated product development | Proliferation created overlap and inconsistency |
| Late 1990s to 2000 | CMMI integration effort to consolidate multiple models | Shared architecture across disciplines |
| 2000 to 2002 | CMMI v1.0 and v1.1 released | Staged and continuous representations in one model family |
| 2006 to 2010 | CMMI v1.2 and v1.3; constellations for Development, Services, Acquisition | Consolidated constellation structure |
| 2016 | ISACA acquired the CMMI Institute. | Stewardship moved from SEI/CMU lineage to a professional association |
| 2018 | CMMI V2.0 released. | Restructured around practice areas and business performance |
| 2023 | CMMI V3.0 released in April. | Extended to additional domains [Capability Maturity Model Integration +2](https://en.wikipedia.org/wiki/Capability_Maturity_Model_Integration) |

### Precursors: Crosby and Humphrey

#### Crosby's Quality Management Maturity Grid

Crosby's grid described how an organization's attitude toward quality evolves across five stages. The stage names below are as commonly cited. The grid's analysis applied to management attitude, problem handling, and cost of quality rather than to engineering practices.

| Stage | Commonly Cited Label | Characteristic Attitude |
| --- | --- | --- |
| 1 | Uncertainty | Quality is not understood as a management tool |
| 2 | Awakening | Management recognizes quality could help but invests little |
| 3 | Enlightenment | Formal quality improvement program begins |
| 4 | Wisdom | Quality is a routine part of operations |
| 5 | Certainty | Quality management is an essential part of the organization |

#### Humphrey's Process Maturity Framework

Watts Humphrey adapted the staged idea to software development. The insight was that improving the **process** of software development, through management discipline and measurement, could improve predictability and quality. The framework described progressive levels, each establishing a foundation for the next, and supplied an assessment approach for evaluating contractors and guiding internal improvement.

### From Software CMM to CMMI

The original Software CMM defined **five maturity levels** and **key process areas (KPAs)** at each level above the first.

| Level (Software CMM) | Label | Example Key Process Areas |
| --- | --- | --- |
| 1 | Initial | None (ad hoc) |
| 2 | Repeatable | Requirements management, project planning, project tracking, configuration management, quality assurance, subcontract management |
| 3 | Defined | Organization process focus and definition, training program, integrated software management, peer reviews, intergroup coordination |
| 4 | Managed | Quantitative process management, software quality management |
| 5 | Optimizing | Defect prevention, technology change management, process change management |

The KPA lists above are representative and should be checked against the model documentation for exact names.

The success of the Software CMM led to parallel models in adjacent disciplines. Organizations that used several models faced duplicated effort, inconsistent terminology, and conflicting structures. The **CMMI integration project** addressed this by creating a common architecture that could support multiple disciplines and both staged and continuous representations.

#### Terminology Differences Across Generations

| Element | Software CMM | CMMI v1.x | CMMI V2.x and V3.0 |
| --- | --- | --- | --- |
| Unit of practice grouping | Key process area | Process area | Practice area |
| Level 2 label | Repeatable | Managed | Managed |
| Level 4 label | Managed | Quantitatively Managed | Quantitatively Managed is the label commonly cited for the maturity scale in CMMI summaries; confirm against the current model |
| Representations | Single staged model | Staged and continuous | Capability and maturity levels derived from practice area ratings |
| Orientation | Software process | Constellations (Development, Services, Acquisition) | Performance-oriented, domain-based views |

[Unverified] Specific level labels and the structure of capability versus maturity levels in V2.x and V3.0 should be confirmed against the official model documentation, since the architecture was substantially reorganized relative to v1.3.

### CMMI Architecture Across Versions

#### CMMI v1.x Structure

CMMI v1.x organized content into **process areas**, each with **specific goals** and **specific practices**, plus **generic goals** and **generic practices** that addressed institutionalization. Models were grouped in **constellations**: CMMI for Development (CMMI-DEV), CMMI for Services (CMMI-SVC), and CMMI for Acquisition (CMMI-ACQ). Two representations were offered.

| Representation | Result | Improvement Path |
| --- | --- | --- |
| Staged | A maturity level (1 to 5) for the organization | Fixed groups of process areas per level |
| Continuous | A capability level (0 to 5) per process area | Organization selects which process areas to improve |

#### CMMI V2.0 and V3.0 Structure

CMMI V2.0 introduced a reorganized model built around **practice areas**, grouped into **capability areas** and **category areas**, with **views** tailored to particular needs. V3.0 retained this architecture and extended it.

| Element | Description |
| --- | --- |
| Category areas | Broad groupings of related capability areas |
| Capability areas | Groups of practice areas that support a shared capability |
| Practice areas | Collections of related practices at defined levels |
| Practice levels | Practices are organized by level, each building on the lower levels |
| Domains and views | Domain-specific selections of practice areas, for example for development, services, suppliers, security, safety, data, people, and virtual work |
| Context-specific information | Additional guidance for particular contexts such as agile development and DevSecOps |

CMMI V3.0 was released on April 6th, 2023, and broadens organizational performance improvement beyond product development, service operations, and supplier management to include security, safety, data management, people management, and managing virtual workforce practices. New practice areas reported for V3.0 include Data Management, Data Quality, Enabling Safety, Enabling Security, Enabling Virtual Work, Managing Security Threats and Vulnerabilities, and Workforce Empowerment. [thecoresolution](https://thecoresolution.com/?p=7753)[thecoresolution](https://thecoresolution.com/?p=7753)

In V3.0, Maturity Level 2 is described as all practice areas being at Capability Level 2, which represents a change in philosophy from earlier versions. This reflects a wider shift in the lineage: from a fixed, prescribed set of process areas per level toward a model where maturity is derived from the **capability levels of selected practice areas**, so organizations can scope the model to their business needs. [thecoresolution](https://thecoresolution.com/?p=7753)

Transition milestones reported by the CMMI Institute and consultancies include that beginning January 1, 2024, only V3.0 appraisals are accepted, and V2.2 is retired in June 2024. Appraisal rules and transition dates may have changed since, so check the CMMI Institute for current requirements. [thecoresolution](https://www.thecoresolution.com/?p=29830)

```mermaid
flowchart TD
    CAT[Category Areas] --> CAP[Capability Areas]
    CAP --> PA[Practice Areas]
    PA --> PL[Practice levels 1 to 5]
    DOM[Domains and views: Development, Services, Suppliers, Security, Safety, Data, People, Virtual] --> PA
    CTX[Context-specific information: Agile, DevSecOps, Data, People] -.guidance.-> PA
    PL --> CL[Capability level per practice area]
    CL --> ML[Maturity level derived across selected practice areas]
```

### The Five Levels in the CMMI Tradition

| Level | Label | Essence | Question Answered |
| --- | --- | --- | --- |
| 1 | Initial | Work is done but unpredictably | Can we get it done? |
| 2 | Managed | Work is planned, performed, and tracked | Can we repeat it on this project? |
| 3 | Defined | Standard processes are tailored and used organization-wide | Can we do it consistently everywhere? |
| 4 | Quantitatively Managed | Performance is measured and controlled statistically | Can we predict performance? |
| 5 | Optimizing | Improvement is continuous and data-driven | Can we systematically improve? |

### Institutionalization

A distinctive contribution of the CMMI tradition is the concept of **institutionalization**: the extent to which a practice is embedded so that it persists when people, projects, or budgets change. In v1.x it was addressed by **generic goals and practices** that were applied to every process area.

| Generic Goal Level | Institutionalization Stage | Illustrative Evidence |
| --- | --- | --- |
| Capability level 1 | Performed | Work products exist |
| Capability level 2 | Managed | Policy, plans, resources, monitoring, reviews |
| Capability level 3 | Defined | Tailored organizational standard process, collected measures |
| Capability level 4 | Quantitatively managed | Quantitative objectives and statistical control |
| Capability level 5 | Optimizing | Causal analysis and continuous improvement |

For digital maturity work, institutionalization is the most transferable idea of the heritage, because it asks whether gains are **durable**, which is a core sustainability question.

### Appraisal Heritage

CMMI is paired with a formal appraisal method, **SCAMPI (Standard CMMI Appraisal Method for Process Improvement)**. SCAMPI defines how evidence is gathered, rated, and reported so that results are consistent and comparable. Appraisal classes vary in rigor (from lighter internal assessments to formal benchmark appraisals) and in cost and effort.

| Appraisal Element | Purpose |
| --- | --- |
| Planning and scoping | Define organizational unit, model scope, and target |
| Evidence collection | Documents, interviews, and artifacts demonstrating practice implementation |
| Practice characterization | Judge the degree to which each practice is implemented |
| Rating | Determine practice area capability levels and, where applicable, maturity level |
| Reporting | Findings, strengths, weaknesses, and improvement opportunities |
| Quality assurance | Appraisal lead qualifications and method conformance |

Formal appraisals typically involve authorized lead appraisers and the CMMI Institute's rules. Smaller organizations often use informal, self-directed, or "CMM-style" assessments for improvement, without pursuing a formal rating.

### Adapting the Heritage to Digital Maturity

#### What Transfers Well

| Inherited Idea | Application to Digital Maturity |
| --- | --- |
| Ordinal levels with descriptors | Common scoring scale across capability areas |
| Capability areas and practices | Decomposition into assessable components |
| Evidence-based appraisal | Scoring based on artifacts and observation rather than opinion |
| Gated progression | Discourages skipping foundations such as governance and data quality |
| Institutionalization | Tests whether digital capability survives staff and funding changes |
| Gap analysis and roadmaps | Converts scores into prioritized improvement |
| Profile reporting | Shows uneven strengths and weaknesses instead of a single number |

#### What Needs Adjustment

| Limitation of the Heritage | Why It Matters for Digital Maturity | Adjustment |
| --- | --- | --- |
| Process-centric focus | Digital maturity also depends on culture, leadership, skills, data, and user experience | Add dimensions for people, data, strategy, and service experience |
| Emphasis on predictability | Digital contexts often reward experimentation and rapid change | Balance control with adaptability; allow exploratory work at lower formality |
| Plan-driven origins | Agile and product-based delivery differ from project-based assumptions | Use context-specific guidance for agile and DevSecOps practice |
| Heavy appraisal cost | Small and medium organizations cannot always afford formal appraisal | Use proportionate, lighter assessment |
| Risk of documentation without practice | Paper compliance can mask poor outcomes | Require evidence of performance and outcomes |
| Outcome link is indirect | Mature process does not guarantee value | Track outcome measures alongside maturity levels |
| Developed for organizations delivering products and services | Sector and national scales need different indicators | Use composite indices and sector-specific frameworks there |

### Illustration: Generational Broadening of Scope

The SVG below conceptually depicts how the scope of the lineage has widened over time. The layout is illustrative and does not represent a formal model structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Broadening Scope of the Process Maturity Lineage (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Broadening Scope of the Process Maturity Lineage (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<rect x="30" y="110" width="110" height="70" fill="#dce9f7" stroke="#1e78c8" stroke-width="2" />
<text x="85" y="140">Software CMM</text>
<text x="85" y="158" font-size="11">software process</text>
<rect x="170" y="90" width="120" height="110" fill="#dce9f7" stroke="#1e78c8" stroke-width="2" />
<text x="230" y="125">CMMI v1.x</text>
<text x="230" y="143" font-size="11">development,</text>
<text x="230" y="158" font-size="11">services,</text>
<text x="230" y="173" font-size="11">acquisition</text>
<rect x="320" y="70" width="130" height="150" fill="#dce9f7" stroke="#1e78c8" stroke-width="2" />
<text x="385" y="110">CMMI V2.x</text>
<text x="385" y="128" font-size="11">practice areas,</text>
<text x="385" y="143" font-size="11">performance focus,</text>
<text x="385" y="158" font-size="11">views for</text>
<text x="385" y="173" font-size="11">different needs</text>
<rect x="480" y="50" width="140" height="190" fill="#dce9f7" stroke="#1e78c8" stroke-width="2" />
<text x="550" y="90">CMMI V3.0</text>
<text x="550" y="108" font-size="11">adds security,</text>
<text x="550" y="123" font-size="11">safety, data,</text>
<text x="550" y="138" font-size="11">people, virtual</text>
<text x="550" y="153" font-size="11">work; context</text>
<text x="550" y="168" font-size="11">guidance for</text>
<text x="550" y="183" font-size="11">agile and DevSecOps</text>
</g>
<g stroke="#555555" stroke-width="2" fill="none">
<line x1="140" y1="145" x2="168" y2="145" />
<line x1="290" y1="145" x2="318" y2="145" />
<line x1="450" y1="145" x2="478" y2="145" />
</g>
<text x="320" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Conceptual illustration only; box sizes suggest relative breadth of scope, not measured data</text>
</svg>

### Worked Example: Deriving Maturity from Practice Area Capability Levels

In the V2.x and V3.0 approach, an organization selects practice areas relevant to its goals, rates the capability level of each, and then determines a maturity level as the level that all selected practice areas achieve. A simplified illustration of that rule follows. The example is a teaching simplification and does not reproduce official appraisal rules.

A records and digital service unit selects five practice areas.

| Practice Area (illustrative) | Capability Level Achieved |
| --- | --- |
| Planning and managing work | 3 |
| Managing configuration | 2 |
| Data management | 2 |
| Enabling security | 3 |
| Service delivery management | 2 |

The simplified maturity level is the minimum across selected practice areas:

$$\text{ML} = \min_{p \in P} \text{CL}_p$$

where $P$ is the set of selected practice areas and $\text{CL}_p$ is the capability level of practice area $p$. Here $\text{ML} = \min(3, 2, 2, 3, 2) = 2$.

The average capability level is:

$$\overline{\text{CL}} = \frac{1}{|P|}\sum_{p \in P}\text{CL}_p = \frac{3+2+2+3+2}{5} = 2.4$$

The **gap to a target maturity level** $T$ for each practice area is:

$$g_p = \max(0,\; T - \text{CL}_p)$$

With $T = 3$, the gaps are 0, 1, 1, 0, and 1, so the improvement focus is configuration management, data management, and service delivery management.

```python
capability_levels = {
    "Planning and managing work": 3,
    "Managing configuration": 2,
    "Data management": 2,
    "Enabling security": 3,
    "Service delivery management": 2,
}
TARGET = 3

maturity_level = min(capability_levels.values())
mean_cl = sum(capability_levels.values()) / len(capability_levels)
gaps = {pa: max(0, TARGET - cl) for pa, cl in capability_levels.items()}

print(f"Maturity level (min rule): {maturity_level}")
print(f"Mean capability level: {mean_cl:.1f}")
for pa, g in gaps.items():
    print(f"{pa}: gap {g}")
```

**Output**



```
Maturity level (min rule): 2
Mean capability level: 2.4
Planning and managing work: gap 0
Managing configuration: gap 1
Data management: gap 1
Enabling security: gap 0
Service delivery management: gap 1
```

The mean of 2.4 suggests progress beyond level 2 that the minimum rule does not show, which is why the profile and the minimum should be reported together. Because levels are ordinal, the mean should be read as a communication aid, not a precise quantity. The practice area names and ratings are hypothetical.

### Standards and Related Heritage

| Standard or Family | Relationship to CMMI Heritage |
| --- | --- |
| ISO/IEC 15504 (SPICE) and its successor, the ISO/IEC 33000 series | International process assessment standards that share the capability-level concept with CMMI |
| ISO 9001 | Quality management system standard focused on conformity, not graded maturity |
| ISO/IEC 12207 and ISO/IEC/IEEE 15288 | Lifecycle process standards that CMMI practices can be mapped to |
| ITIL and COBIT | Service management and IT governance frameworks; COBIT has used capability-level assessment inspired by process maturity |
| Six Sigma and Lean | Statistical and waste-reduction methods that align with higher-level CMMI practices |
| Agile and DevOps | Iterative delivery approaches; CMMI V2.x and V3.0 include guidance for agile contexts |

[Unverified] Specific mappings and the current assessment-scale details of COBIT and ISO standards differ between editions, so verify them against the current publications before relying on them.

### Criticism and Debate

| Criticism | Explanation | Response or Mitigation |
| --- | --- | --- |
| Bureaucracy | Heavy documentation and rigid processes | Tailor practices; focus on outcomes rather than artifacts |
| Level chasing | Organizations pursue a rating for contract eligibility rather than improvement | Tie improvement to business objectives and measured results |
| Cost and effort | Formal appraisal and improvement programs are expensive, particularly for small organizations | Use proportionate models and informal assessments |
| Tension with agility | Plan-driven origins appear at odds with iterative delivery | Use context-specific guidance and lightweight implementation |
| Limited evidence of causation | Research on benefits shows association but confounding is hard to exclude | Treat claimed benefits as indicative; measure local outcomes |
| Ordinal scale misuse | Averaging or treating levels as intervals | Report minimum and distribution |
| Model proliferation | Many domain-specific derivatives with inconsistent rigor | State model, version, and scoring rules explicitly |

[Inference] Some of the criticism reflects misuse (applying rigid compliance where tailored practice was intended) rather than inherent flaws in the model, and newer versions attempt to address agility and performance orientation.

### Guidance for Practitioners Using CMMI-Derived Models

| Practice | Rationale |
| --- | --- |
| State the model and version | Labels and structures differ across generations |
| Distinguish formal appraisal from informal assessment | The two carry different rigor and claims |
| Use profile reporting with a minimum | Prevents averages from hiding bottlenecks |
| Set context-specific targets | Level 5 is not a universal goal |
| Test institutionalization | Look for persistence across staff, projects, and budgets |
| Pair process scores with outcome measures | A mature process does not guarantee results |
| Plan recurring costs of maintaining capability | Appraisals and practices require ongoing resources |
| Avoid copying descriptors from licensed materials without permission | Official model content is published under ISACA and CMMI Institute terms |

### Sustainability Considerations

| Concern | Question to Ask |
| --- | --- |
| Durability of improvement | Do practices continue after the appraisal, the sponsor, or the project ends? |
| Recurring cost | Are appraisal, training, and process maintenance costs funded each year? |
| Knowledge continuity | Are process assets documented, versioned, and taught to successors? |
| Proportionality | Is the chosen rigor sustainable for the organization's size and capacity? |
| Renewal | Are standard processes reviewed and retired when obsolete? |
| Resource footprint | Does measurement and documentation avoid unnecessary duplication and waste? |

### Conclusion

CMMI is the mature expression of a long tradition that treats process capability as a driver of predictable quality. The tradition runs from statistical quality control and Crosby's maturity grid through Humphrey's work at the SEI and the Software CMM to the integrated CMMI family, which has evolved through V1.x, V2.0 (2018), and V3.0 (2023) from a software-centered staged model toward a performance-oriented, domain-based architecture covering development, services, suppliers, security, safety, data, people, and virtual work. Its most durable contributions to digital maturity assessment are ordinal levels, capability areas and practices, evidence-based appraisal, gap analysis, and above all the concept of institutionalization. Applying the heritage well means retaining those strengths while adding dimensions the process lens neglects, matching rigor to organizational size, pairing maturity scores with outcome measures, and stating clearly which model, version, and scoring rules are in use.

### Related Topics

- Software CMM key process areas and the SEI appraisal tradition
- CMMI V3.0 practice areas, domains, and views
- SCAMPI appraisal method and appraisal classes
- ISO/IEC 33000 series process assessment
- Crosby's Quality Management Maturity Grid and quality maturity thinking
- COBIT capability assessment and IT governance maturity
- Agile, DevOps, and DevSecOps alignment with CMMI
- Institutionalization and sustaining process improvement
- Domain maturity models derived from CMM: data, security, records, digital
- Proportionate and lightweight maturity assessment for small organizations
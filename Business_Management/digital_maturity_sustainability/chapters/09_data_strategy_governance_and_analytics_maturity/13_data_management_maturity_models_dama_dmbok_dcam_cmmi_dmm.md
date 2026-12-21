## Data Management Maturity Models (DAMA DMBOK, DCAM, CMMI DMM)


### Overview

A **data management maturity model** is a structured framework that describes how an organization's data management practices evolve from informal and reactive to managed, measured, and continuously improving. It supplies a common vocabulary, a set of capability areas, defined levels, and an assessment method so that an organization can establish a baseline, set a target state, and prioritize improvements.

Three frameworks are most often referenced in this space:

- **DAMA-DMBOK** (Data Management Body of Knowledge, published by DAMA International): a comprehensive body of knowledge that defines data management knowledge areas, activities, roles, and deliverables. It is primarily a **reference framework** rather than a certified assessment model, although it includes a maturity assessment approach and is widely used as the basis for assessments.
- **DCAM** (Data Management Capability Assessment Model, published by the EDM Council): an assessment model with defined capabilities, sub-capabilities, measurement criteria, and a scoring scale, originally developed with the financial services industry and now applied across sectors.
- **CMMI DMM** (Data Management Maturity model, originally developed by the CMMI Institute and now maintained under ISACA following its acquisition of the CMMI Institute): a process-improvement-based model that applies the CMMI staged maturity concept to data management process areas.

In the context of Digital Maturity and Sustainability, these models provide the structured foundation for data strategy execution: they identify where governance, quality, architecture, and operations are weak, and they provide evidence for investment decisions. They also support sustainability by making data lifecycle, ownership, and resource stewardship assessable capabilities rather than informal intentions.

**Key Points**

- The three frameworks differ in purpose: DMBOK is a body of knowledge, DCAM and CMMI DMM are assessment models with scoring structures.
- Maturity is assessed per capability area, so an organization usually has an uneven profile rather than a single level.
- Higher maturity is not automatically better; target levels should be set by business need, risk, and cost.
- Details such as number of levels, category names, and licensing terms change between versions. Verify against the current official publications before using them in an assessment.

### Foundational Concepts of Maturity Modeling

| Concept | Description |
| --- | --- |
| Capability | An organizational ability to perform a data management function (for example, data quality management) |
| Maturity level | A defined stage describing how consistently and effectively a capability is performed |
| Process area / component | A cluster of related practices that an assessment evaluates |
| Staged vs. continuous representation | Staged models give one overall level; continuous models rate each capability independently |
| Assessment | Evidence-based evaluation of current practice against the model |
| Target state | The desired level per capability, derived from strategy and risk |
| Gap analysis | Difference between current and target state, used to prioritize roadmap items |
| Evidence | Documents, artifacts, interviews, and system observations supporting a rating |

Generic characteristics that tend to rise with maturity:

- Practices move from individual heroics to documented, repeatable processes.
- Ownership and accountability become explicit.
- Measurement shifts from none to defined metrics and then to statistical or trend-based management.
- Governance moves from reactive to embedded in delivery lifecycles.
- Improvement becomes systematic instead of episodic.

```mermaid
flowchart LR
    A[Define Scope and Objectives] --> B[Select Model]
    B --> C[Baseline Assessment]
    C --> D[Gap Analysis vs Target]
    D --> E[Prioritized Roadmap]
    E --> F[Implement Improvements]
    F --> G[Reassess and Report]
    G --> D
```

### DAMA-DMBOK

#### Purpose and Positioning

DAMA-DMBOK is a vendor-neutral body of knowledge. It defines what data management consists of, the principles and practices within each area, typical roles, deliverables, and tools, and how areas relate. It is the basis of the **CDMP** (Certified Data Management Professional) certification program run by DAMA International.

#### Knowledge Areas

The second edition (DMBOK2, 2017) defines eleven knowledge areas arranged around the central area of Data Governance. A DMBOK2 revision has been announced by DAMA International; verify the current edition and structure.

| Knowledge Area | Focus |
| --- | --- |
| Data Governance | Authority, decision rights, policies, and accountability over data (central coordinating area) |
| Data Architecture | Blueprints and standards for data assets and flows |
| Data Modeling and Design | Conceptual, logical, and physical models |
| Data Storage and Operations | Database administration, operations, and lifecycle of stored data |
| Data Security | Confidentiality, integrity, availability, and privacy controls |
| Data Integration and Interoperability | Movement, consolidation, and exchange of data |
| Document and Content Management | Unstructured data and records |
| Reference and Master Data | Shared core entities and code sets |
| Data Warehousing and Business Intelligence | Analytical data stores and reporting |
| Metadata Management | Data about data: business, technical, and operational metadata |
| Data Quality | Fitness for use, measurement, and improvement |

#### The DAMA Wheel and Environmental Elements

The DAMA Wheel places Data Governance at the hub with the other ten knowledge areas around it. DMBOK2 also describes an **environmental elements** model (goals and principles, activities, deliverables, roles and responsibilities, tools, techniques, and organization and culture) that can be applied to any knowledge area to structure its practice.

```mermaid
flowchart TB
    DG((Data Governance))
    DG --- DA[Data Architecture]
    DG --- DM[Modeling and Design]
    DG --- DS[Storage and Operations]
    DG --- SEC[Data Security]
    DG --- DI[Integration and Interoperability]
    DG --- DC[Document and Content]
    DG --- RM[Reference and Master Data]
    DG --- DW[Warehousing and BI]
    DG --- MD[Metadata]
    DG --- DQ[Data Quality]
```

#### Using DMBOK for Maturity Assessment

DMBOK2 includes guidance on assessing data management maturity and uses a generic five-level scale, commonly presented as:

| Level | Name | Typical Description |
| --- | --- | --- |
| 0 | No capability | No recognizable practice |
| 1 | Initial / ad hoc | Success depends on individuals |
| 2 | Repeatable | Basic processes exist and are partly documented |
| 3 | Defined | Standardized processes across the organization |
| 4 | Managed | Processes are measured and controlled |
| 5 | Optimized | Continuous improvement driven by metrics |

Many practitioners adapt this scale to knowledge areas and add area-specific criteria. Because DMBOK does not prescribe a certified scoring instrument, results across organizations are not directly comparable unless the same criteria are used.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Broad, vendor-neutral, and widely recognized vocabulary | Not a prescriptive scoring instrument |
| Useful for role definition, curriculum, and gap discovery | Assessment results depend on how the user defines criteria |
| Pairs well with certification and training | Large scope can encourage unfocused programs |

### DCAM

#### Purpose and Positioning

DCAM, from the EDM Council, is an assessment framework organized around capabilities and sub-capabilities with explicit assessment criteria and scoring. It is oriented toward demonstrating that data management is engaged, funded, and operating, and it is commonly used in regulated industries where evidence of data governance and data quality supports compliance with risk data aggregation principles such as BCBS 239. Verify current version details; the EDM Council has also published additional frameworks for areas such as analytics and cloud data management.

#### Structure

DCAM is described in terms of capability domains. The names and grouping below reflect widely documented DCAM 2.x structure; confirm against the current official version.

| Component | Description |
| --- | --- |
| Data Management Strategy and Business Case | Strategy, objectives, funding, and value articulation |
| Data Management Program and Funding | Operating model, accountability, resourcing |
| Business and Data Architecture | Architecture aligned to business needs |
| Data and Technology Architecture | Technology platforms supporting data management |
| Data Quality Management | Quality definitions, measurement, and remediation |
| Data Governance | Policies, standards, roles, and decision rights |
| Data Control Environment | Controls and assurance over data |

Each capability is decomposed into sub-capabilities with questions that assessors score.

#### Scoring Scale

DCAM uses a six-level scale. Commonly cited level names are:

| Score | Level | Meaning |
| --- | --- | --- |
| 1 | Not Initiated | No formal activity |
| 2 | Conceptual | Awareness and planning only |
| 3 | Developmental | Practices being defined and piloted |
| 4 | Defined | Practices approved, documented, and adopted |
| 5 | Achieved | Practices operating and embedded across scope |
| 6 | Enhanced | Practices measured and continuously improved |

Some versions also show a "Not Applicable" option for sub-capabilities that are out of scope.

#### Assessment Approach

1. Define scope (enterprise, business line, or domain).
2. Collect evidence through documents and interviews.
3. Score each sub-capability against criteria.
4. Aggregate to capability and component views.
5. Compare to target scores and peer benchmarks where available.
6. Produce a roadmap.

The EDM Council has historically offered benchmarking data across participating organizations; availability and terms vary.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Explicit criteria and scoring support repeatable assessments | Licensing and access can require membership or paid training |
| Strong alignment with regulatory evidence needs | Perceived as financial-services-oriented in origin |
| Emphasis on funding, engagement, and operating evidence | May need adaptation for non-regulated or small organizations |

### CMMI DMM (Data Management Maturity Model)

#### Purpose and Positioning

CMMI DMM applies the CMMI maturity concept to data management. It was released by the CMMI Institute in 2014 and describes process areas organized into categories, with a five-level staged-style scale. Current stewardship and publication status are under ISACA, so verify the current version and availability. It is used for formal appraisals and for roadmap development, and it frames data management as processes that can be institutionalized, with generic practices that deepen at each level.

#### Maturity Levels

| Level | Name | Description |
| --- | --- | --- |
| 1 | Performed | Processes are performed, often informally and inconsistently |
| 2 | Managed | Processes are planned, resourced, and managed at the project or unit level |
| 3 | Defined | Organization-wide standard processes and governance |
| 4 | Measured | Quantitative objectives and statistical or metric-driven management |
| 5 | Optimized | Continuous, data-driven process improvement and innovation |

#### Process Area Categories

The model organizes process areas into categories (names per the published DMM; confirm against the current release):

| Category | Example Process Areas |
| --- | --- |
| Data Management Strategy | Data management strategy, communications, data management function, business case, program funding |
| Data Governance | Governance management, business glossary, metadata management |
| Data Quality | Data quality strategy, data profiling, data quality assessment, data cleansing |
| Platform and Architecture | Architectural approach, architectural standards, data management platform, data integration, historical data, archiving and retention |
| Data Operations | Data requirements definition, data lifecycle management, provider management |
| Supporting Processes | Measurement and analysis, process management, process quality assurance, risk management, configuration management |

#### Characteristics of the CMMI Approach

- **Institutionalization**: maturity depends on how well practices are embedded, not only on whether an activity exists.
- **Process-centric language**: familiar to organizations that already use CMMI for software or services.
- **Appraisal-based**: formal appraisals follow defined methods carried out by authorized or qualified appraisers; informal self-assessments are also common but carry less assurance.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Rigorous, process-improvement lineage | Process vocabulary can feel heavy for agile or product-oriented teams |
| Clear progression and institutionalization concepts | Formal appraisal can be costly and time-consuming |
| Good fit for organizations already using CMMI | Model currency and tooling depend on ISACA's current offering |

### Comparative View

| Dimension | DAMA-DMBOK | DCAM | CMMI DMM |
| --- | --- | --- | --- |
| Primary nature | Body of knowledge and reference framework | Capability assessment model | Process maturity model |
| Steward | DAMA International | EDM Council | CMMI Institute / ISACA |
| Structure | Eleven knowledge areas around governance | Capabilities and sub-capabilities | Process areas in categories |
| Levels | Generic scale (commonly 0 to 5) | Six levels (1 to 6) | Five levels (1 to 5) |
| Scoring instrument | Adaptable, not prescribed | Defined criteria and scoring | Defined practices and appraisal method |
| Typical strength | Vocabulary, roles, training, breadth | Evidence for regulated environments, benchmarking | Institutionalization and process rigor |
| Typical use | Foundation, education, tailored assessment | Regulatory-driven and enterprise assessments | Formal appraisals, process-improvement programs |
| Certification path | CDMP for individuals | Training and assessor programs | Appraiser and practitioner programs |
| Access | Purchase of the book and DAMA resources | Membership and licensed materials (varies) | Licensed materials (varies) |

Level correspondence between models is approximate. A "3" on one scale is not equivalent to a "3" on another.

| Approximate Interpretation | DMBOK-style | DCAM | CMMI DMM |
| --- | --- | --- | --- |
| Informal and individual-dependent | 1 | 1 to 2 | 1 |
| Documented but local | 2 | 3 | 2 |
| Standardized enterprise-wide | 3 | 4 | 3 |
| Measured and controlled | 4 | 5 | 4 |
| Optimized and innovating | 5 | 6 | 5 |

[Inference] This mapping is an informal heuristic for orientation only; it has no official standing and should not be used for formal cross-model comparison.

### Selecting a Model

| Situation | Often-Suitable Choice | Reasoning |
| --- | --- | --- |
| Building a shared language and role structure for a new program | DAMA-DMBOK | Broad reference with training and certification ecosystem |
| Regulated firm needing evidence of control and quality | DCAM | Criteria and scoring aligned to demonstrating operation and funding |
| Organization already using CMMI for process improvement | CMMI DMM | Reuses appraisal and institutionalization concepts |
| Limited budget and time for a first baseline | DMBOK-based lightweight assessment | Adaptable scope and criteria |
| Need external benchmark or formal rating | DCAM or CMMI DMM | Defined scoring and appraisal methods |
| Hybrid needs | Combine models | Use DMBOK for scope and vocabulary, a scored model for measurement |

Selection criteria to weigh: regulatory drivers, organizational culture, budget, licensing, availability of qualified assessors, need for benchmarking, and alignment with existing process frameworks.

### Conducting a Maturity Assessment

#### Process

1. **Sponsorship and scope**: secure an executive sponsor; define scope by business unit, domain, or enterprise.
2. **Model selection and tailoring**: choose the model; define the capability areas in scope and target levels per area.
3. **Evidence plan**: list required artifacts (policies, standards, glossaries, quality reports, architecture documents, RACI charts) and interviewees.
4. **Data collection**: workshops, interviews, document review, tool and system walkthroughs, and sampling of real data assets.
5. **Scoring and calibration**: score each criterion independently, then calibrate scores across assessors to reduce subjectivity.
6. **Analysis**: aggregate, compare to targets, and identify root causes and dependencies.
7. **Reporting**: present findings, heat maps, and a prioritized roadmap with owners and costs.
8. **Reassessment**: repeat on a defined cadence using the same criteria to show trend.

```mermaid
flowchart TB
    S[Sponsor and Scope] --> M[Model and Target Setting]
    M --> E[Evidence Plan]
    E --> C[Collect: Interviews, Documents, Systems]
    C --> SC[Score and Calibrate]
    SC --> AN[Analyze Gaps and Root Causes]
    AN --> RP[Report and Roadmap]
    RP --> IM[Implement]
    IM --> RA[Reassess]
    RA --> SC
```

#### Scoring and Gap Analysis

For each capability $c$, with current score $S_c$ and target score $T_c$, the gap is:

$$G_c = T_c - S_c$$

A weighted overall maturity index across $n$ capabilities can be computed as:

$$M = \frac{\sum_{c=1}^{n} w_c \, S_c}{\sum_{c=1}^{n} w_c}$$

where $w_c$ is the weight reflecting the capability's business importance. Weights are a governance decision, and a single index can hide critical weaknesses, so present capability-level results alongside any composite.

A priority score can combine gap size with business impact:

$$P_c = G_c \times I_c$$

where $I_c$ is an impact rating (for example 1 to 5) agreed by stakeholders. Priority scores support sequencing but should be reviewed for dependencies, since some foundational capabilities (such as governance and metadata) enable others.

**Example**

An illustrative gap analysis calculation (weights, scores, and targets are invented for demonstration):

```python
import pandas as pd

data = pd.DataFrame({
    "capability": ["Governance", "Data Quality", "Metadata", "Architecture", "Security", "Master Data"],
    "current":    [2.0, 2.5, 1.5, 3.0, 3.5, 2.0],
    "target":     [4.0, 4.0, 3.5, 3.5, 4.0, 3.5],
    "weight":     [0.25, 0.20, 0.15, 0.15, 0.15, 0.10],
    "impact":     [5, 5, 4, 3, 4, 4],
})

data["gap"] = data["target"] - data["current"]
data["priority"] = data["gap"] * data["impact"]

overall_current = (data["current"] * data["weight"]).sum() / data["weight"].sum()
overall_target = (data["target"] * data["weight"]).sum() / data["weight"].sum()

print(data.sort_values("priority", ascending=False)[["capability", "gap", "priority"]].round(2))
print(f"Weighted current: {overall_current:.2f} | Weighted target: {overall_target:.2f}")
```

**Output**

The script ranks capabilities by priority score (largest gap weighted by impact first) and prints weighted current and target indices. In this invented data, Governance and Metadata rank near the top because they combine large gaps with high impact, which would lead the roadmap to address them before downstream improvements.

#### Evidence Quality Guidance

| Evidence Type | Strength | Notes |
| --- | --- | --- |
| Approved policy or standard | Medium | Shows intent; does not prove adoption |
| Operating records (tickets, issue logs, quality reports) | High | Shows the practice is performed |
| Metrics with trend over time | High | Required for upper levels in most models |
| Interview statements alone | Low | Corroborate with artifacts |
| Tool configuration or system evidence | High | Demonstrates enforcement |

### Capability Area Reference Profiles

The following synthesized profiles illustrate how maturity typically progresses for several common capabilities. They are generic illustrations, not excerpts from any specific model.

| Capability | Low Maturity | Mid Maturity | High Maturity |
| --- | --- | --- | --- |
| Data Governance | No owners; decisions ad hoc | Council and policies defined; owners named | Policies enforced via workflow and tooling; metrics reviewed by leadership |
| Data Quality | Issues found by consumers | Rules and profiling for critical data | Quality SLAs, automated monitoring, root-cause and prevention |
| Metadata and Glossary | Spreadsheets, tribal knowledge | Catalog and glossary for critical domains | Automated lineage, active metadata, embedded in workflows |
| Data Architecture | Project-specific designs | Enterprise reference architecture | Architecture governed and measured against target state |
| Data Security and Privacy | Perimeter controls only | Classification and role-based access | Policy-as-code, continuous monitoring, privacy by design |
| Master and Reference Data | Duplicated, inconsistent | Mastered for key entities | Governed lifecycle with stewardship workflow and measured quality |
| Data Lifecycle and Retention | Data kept indefinitely | Retention schedules defined | Automated retention, archival, and disposal with audit |

### Relationship to Governance, Analytics, and AI Maturity

Data management maturity is a foundation for higher-order capabilities:

- **Analytics and BI maturity** depends on trusted definitions, quality, and curated data.
- **Machine learning and AI readiness** depends on quality, lineage, labeling, and access governance. [Inference] Organizations with low data management maturity frequently stall AI initiatives at the data preparation stage.
- **Regulatory compliance** (privacy, risk data aggregation, financial and ESG reporting) depends on traceability and control evidence.
- **Data sharing and ecosystems** depend on metadata, policy, and security maturity.

Complementary frameworks include the **DAMA Data Governance** guidance, the **DCAM** companions for analytics and cloud, **ISO/IEC 38505** (governance of data), **ISO 8000** (data quality), **ISO/IEC 25012 and 25024** (data quality models and measurement), and the **NIST Privacy Framework**. Verify the current versions and applicability.

### Sustainability Considerations

Maturity models do not always address environmental sustainability explicitly. Organizations can extend an assessment to cover it:

**Lifecycle and footprint capabilities to add to an assessment**

- **Data minimization and purpose limitation**: criteria that assess whether collection is tied to a defined purpose.
- **Retention and disposal**: evidence of enforced retention schedules and deletion of unused data.
- **Redundancy and duplication**: measurement of duplicate datasets, unused tables, and orphaned pipelines.
- **Cost and resource attribution**: tagging of storage and compute to owners and data products.
- **Efficiency practices**: columnar formats, tiered storage, incremental processing, and right-sizing.
- **Environmental data quality**: for ESG reporting, quality, lineage, and assurance of emissions, energy, and resource data.

A simplified estimate of storage-related emissions for a retention review:

$$E_{\text{CO}_2} \approx S \cdot e \cdot t \cdot I$$

where $S$ is stored volume (TB), $e$ is an assumed energy intensity (kWh per TB per unit time), $t$ is duration, and $I$ is grid carbon intensity (kg CO₂e per kWh). Published energy intensity values vary widely by storage tier, redundancy, and provider, so use the formula only for rough comparison and prefer measured provider data.

**Sustainability extension example**

| Added Criterion | Level 1 | Level 3 | Level 5 |
| --- | --- | --- | --- |
| Retention enforcement | None | Schedules defined and partially enforced | Automated enforcement, deletion audited, savings tracked |
| Dataset ownership | Unknown owners | Owners recorded in catalog | Owner reviews drive retirement of unused assets |
| Resource attribution | None | Tagging for major platforms | Per-product cost and estimated emissions reporting |

Treat emissions figures as estimates with differing methodologies, and avoid claiming precision the underlying data does not support.

### Roadmapping from Assessment Results

1. **Cluster gaps** by theme (governance, quality, metadata, architecture, security, lifecycle).
2. **Identify dependencies**: governance, ownership, and metadata usually precede quality automation and self-service.
3. **Sequence in waves**: quick wins (for example glossary for critical terms), foundation (operating model, catalog), then scale (automation, measurement).
4. **Link to business outcomes**: regulatory deadlines, risk reduction, cost savings, and analytics use cases.
5. **Assign owners and funding** for each initiative.
6. **Define success measures**: target scores, plus operational indicators such as quality rule pass rates, percentage of critical data elements with owners, and incident rates.
7. **Plan reassessment** at regular intervals, keeping criteria stable for comparability.

```mermaid
gantt
    title Illustrative Maturity Improvement Roadmap
    dateFormat  YYYY-MM-DD
    section Foundation
    Governance operating model       :a1, 2026-11-01, 90d
    Business glossary and ownership  :a2, after a1, 90d
    section Capability Build
    Metadata catalog and lineage     :b1, after a1, 150d
    Data quality rules and monitoring:b2, after a2, 150d
    section Scale
    Policy automation and SLAs       :c1, after b1, 120d
    Lifecycle and retention controls :c2, after b2, 120d
    section Review
    Reassessment                     :milestone, d1, after c2, 1d
```

### Metrics for Tracking Improvement

| Metric | Description |
| --- | --- |
| Capability score trend | Change in assessed score per capability over time |
| Gap closure rate | Share of identified gaps closed per period |
| Critical data elements with named owners | Coverage of accountability |
| Critical data elements with quality rules | Coverage of measurement |
| Quality rule pass rate | Trend in conformance |
| Metadata coverage | Share of critical assets documented with lineage |
| Policy exception rate and resolution time | Governance effectiveness |
| Incident rate and time to resolve | Operational reliability |
| Cost per managed data asset | Efficiency and attribution |
| Share of data assets retired by schedule | Lifecycle discipline |

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Impact | Mitigation |
| --- | --- | --- |
| Treating the score as the goal | Gaming and checkbox compliance | Tie targets to business outcomes and verify evidence |
| Assessing everything at once | Fatigue and unfocused roadmap | Scope by critical domains first |
| Uniform target level across all areas | Overinvestment in low-value areas | Set targets by risk and value |
| Self-assessment without calibration | Inflated scores | Use independent assessors or calibration sessions |
| Relying on documents only | Overstated maturity | Require operating evidence and metrics |
| One-time assessment | No trend, stale roadmap | Reassess on a regular cadence |
| Ignoring culture and incentives | Practices not adopted | Include change management and literacy programs |
| Comparing scores across different models | Misleading benchmarking | Compare only like with like |
| No funding or ownership for the roadmap | Findings shelved | Link roadmap to budget and accountable executives |
| Model selection driven by fashion | Poor fit | Select on regulatory, cultural, and practical criteria |
| Ignoring sustainability and lifecycle | Data sprawl and wasted resources | Add lifecycle and footprint criteria |

### Practical Checklist

1. Executive sponsor and assessment objectives defined.
2. Scope (enterprise, unit, or domain) agreed.
3. Model selected based on explicit criteria; licensing and assessor capacity confirmed.
4. Target maturity levels set per capability with rationale.
5. Evidence plan and interview list prepared.
6. Assessors calibrated; scoring rubric documented.
7. Findings validated with stakeholders to confirm factual accuracy.
8. Gap analysis includes dependencies and business impact.
9. Roadmap has owners, budget, timeline, and success measures.
10. Sustainability and lifecycle criteria considered for inclusion.
11. Reassessment schedule and stable criteria defined.
12. Results communicated to leadership with capability-level detail.

**Conclusion**

DAMA-DMBOK, DCAM, and CMMI DMM offer complementary routes to understanding and improving data management. DMBOK provides the broad body of knowledge and vocabulary; DCAM provides a scored, evidence-oriented capability assessment well suited to regulated environments; CMMI DMM provides a process-institutionalization model with a formal appraisal lineage. The value of any model comes from disciplined scoping, evidence-based scoring, targets linked to business outcomes, and a funded roadmap that is reassessed over time rather than from the number itself. Extending assessments with lifecycle and resource criteria connects maturity to sustainability. Model structures, level definitions, licensing, and stewardship change across versions, so confirm details against the current official publications and validate approaches with pilot assessments.

**Related Topics**

- Data Governance Operating Models and Stewardship
- Metadata Management, Catalogs, and Lineage
- Data Quality Frameworks and Metrics (ISO 8000, ISO/IEC 25012)
- Analytics and AI Maturity Assessment Models
- Regulatory Data Requirements (BCBS 239 and Sector Reporting)
- Data Strategy and Roadmap Development
- Data Literacy and Data Culture
- Data Lifecycle Management and Retention
- Master and Reference Data Management
- FinOps and Carbon Accounting for Data Platforms
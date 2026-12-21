## Deloitte and TM Forum Digital Maturity Model


### Overview

The **Digital Maturity Model (DMM)** developed by TM Forum in collaboration with Deloitte is an industry-specific assessment framework. It lets an organization assess how far it has progressed in digital transformation, set a target state, and plan investment to close the gap. It was created for **communications service providers (CSPs)**, the telecommunications sector. It is also studied as a reference design for digital maturity models in other sectors.

TM Forum is an industry association for communications and digital services. TM Forum launched the DMM on May 16, 2017, at its TM Forum Live! event in Nice, France. TM Forum credited Deloitte with leading the collaboration and project management, and Huawei with initiating the concept and resourcing the project. The project began after TM Forum members identified a need for a non-siloed, vendor-neutral maturity model with which operators could assess their position and eventually benchmark against peers. Workshops were held in 2016 and the project launched in December 2016.

The model follows the maturity-model pattern of dimensions, sub-dimensions, criteria, and five levels. It differs from process-maturity models in scope. Process-maturity models, such as the Capability Maturity Model Integration (CMMI), grade how well an organization's work processes are defined and controlled. The DMM instead covers the whole enterprise across customer, strategy, technology, operations, culture, and data.

**Key Points**

- The DMM is **industry-specific** (telecommunications) and was developed by TM Forum members and partners, with Deloitte leading collaboration and project management.
- The initial 2017 model had **five dimensions**: Customer, Strategy, Technology, Operations, and Culture, People and Organization. Later versions add **Data** as a sixth dimension.
- Each dimension is divided into **sub-dimensions**, each supported by **criteria** with characteristics at **five levels**, from initiating (Level 1) to leading (Level 5).
- Version 4.1 of the model poster (TMF433) summarizes **6 dimensions, 25 sub-dimensions, and 139 criteria**. Counts differ between versions, so confirm them against the current release.
- Assessment is **questionnaire-based and multi-respondent**. It rates both the **current** and **desired target** state, and the main output is a heat map of gaps.
- The authoritative content is published by TM Forum, for example in GB997 and its addendum, GB997A, as a spreadsheet. The official content should be used directly rather than reconstructed from summaries.
- TM Forum advises using the DMM within a progressive rollout led by certified DMM practitioners. [Inference] Self-directed use is possible, but the quality of results depends on practitioner experience.
- [Unverified] The model is often described as the first industry-standard digital maturity assessment for the sector. Treat this as a positioning claim from the publishing organizations.

### Origins and Evolution

| Period | Milestone | Significance |
| --- | --- | --- |
| 2016 | TM Forum members identify the need for a neutral, non-siloed digital maturity model | Fragmented vendor and consultancy models limited comparability |
| December 2016 | Project launched following feasibility workshops | Collaborative, member-driven development |
| May 16, 2017 | Model launched at TM Forum Live!, Nice | Five dimensions, endorsed by several large operators and consultancies |
| After 2017 | Model maintained as a "living" model, with guidebooks and addenda | Versions revised as the industry and practice evolved |
| 2022 | Data governance maturity guidebook (GB1025 v3.0.0) approved | Deepens the Data dimension with process, people, and technology descriptions per level |
| 2024 | Model poster v4.1.0 (TMF433) published | Six dimensions, 25 sub-dimensions, 139 criteria |

Detecon, a consultancy, describes the DMM as developed jointly with industry partners from TM Forum. The partner landscape in the published materials includes operators, vendors, and consultancies, so the model is best described as a **community-developed industry standard** rather than a single firm's proprietary instrument.

### Relationship to Process Maturity Heritage

CMMI is a process-maturity framework administered by the CMMI Institute. It defines five levels of process capability (Initial, Managed, Defined, Quantitatively Managed, Optimizing) and is appraised with a formal method. The DMM inherits the **five-level ordinal scale** and the **dimension, sub-dimension, criterion** decomposition. It differs in several ways.

| Aspect | CMMI Tradition | TM Forum DMM |
| --- | --- | --- |
| Primary subject | Process capability (how work is managed) | Whole-enterprise digital transformation readiness |
| Scope | Cross-industry | Communications service providers (with wider adaptation) |
| Dimensions | Process and practice areas | Customer, strategy, technology, operations, culture, data |
| Assessment method | Formal appraisal (SCAMPI) by authorized appraisers | Questionnaire across departments, with an assessment app and practitioner support |
| Main output | Capability and maturity levels per area | Current versus target heat map and roadmap |
| Gap to target | Implicit in improvement planning | Central: current and desired states are both rated |
| Customer and market orientation | Indirect | Explicit dimension |

[Inference] Because the DMM scores business and customer-facing outcomes as well as internal practices, it aligns better with transformation planning than with process certification.

### Structure of the Model

```mermaid
flowchart TD
    M[Digital Maturity Model] --> D1[Customer]
    M --> D2[Strategy]
    M --> D3[Technology]
    M --> D4[Operations]
    M --> D5[Culture, People and Organization]
    M --> D6[Data]
    D1 --> S1[Sub-dimensions]
    D2 --> S1
    D3 --> S1
    D4 --> S1
    D5 --> S1
    D6 --> S1
    S1 --> C[Criteria]
    C --> L[Characteristics at 5 maturity levels]
    L --> R[Ratings: current state and target state]
    R --> H[Heat map of gaps and roadmap priorities]
```

#### Hierarchy

| Element | Description | Example Pattern |
| --- | --- | --- |
| Dimension | Broad theme of the business | Customer |
| Sub-dimension | Core area critical to digital transformation within a dimension | A topic within the customer dimension |
| Criterion | Specific capability or characteristic rated by respondents | A statement describing observable practice |
| Level descriptor | Characteristic assigned to each of five levels for each criterion | A description of what Level 1, 2, 3, 4, and 5 practice looks like |
| Rating | A value from 1 to 5 chosen by a respondent for current and target state | Current 2, target 4 |

The ratings from 1 to 5 can be analyzed statistically, both within an organization and between organizations, which is what enables benchmarking.

### The Dimensions

The table paraphrases the published dimension themes. The exact official definitions, sub-dimensions, and criteria are in the TM Forum documents (for example GB997, GB997A, and TMF433) and should be consulted for formal use.

| Dimension | Focus | Illustrative Topics (not the official sub-dimension list) |
| --- | --- | --- |
| Customer | Providing an experience in which customers see the organization as their digital partner, using preferred channels and controlling their connected future online and offline | Customer experience, engagement across channels, customer insight |
| Strategy | Clarity and commitment of the digital direction, and how it is funded and governed | Digital vision, investment approach, innovation and partnerships |
| Technology | Platforms and architecture that enable agile, scalable digital services | Architecture, platform modernization, integration and automation |
| Operations | How the organization runs and delivers services digitally | Process automation, service operations, performance management |
| Culture, People and Organization | Leadership, skills, ways of working, and structures that support change | Leadership, talent and skills, collaboration and agility |
| Data | Governance, management, and use of data as a business asset (added in later versions) | Data governance, data management, analytics use |

The publisher also provides a dedicated guidebook, the Data Governance Maturity Model (GB1025), which describes the process, people, and technology aspects of each criterion at each level for the data governance sub-dimension.

### Maturity Levels

The DMM uses five levels. TM Forum and partner materials describe the scale as running from **initiating (Level 1)** to **leading (Level 5)**. Characteristics are assigned to each level for each criterion so that respondents can place themselves objectively.

| Level | Position on the Scale | Generic Characteristics (illustrative) |
| --- | --- | --- |
| 1 | Initiating | Little or no deliberate capability; isolated, reactive efforts |
| 2 | Early development | Capability emerging in pockets; limited consistency |
| 3 | Intermediate | Capability established and reasonably consistent across parts of the organization |
| 4 | Advanced | Capability integrated, measured, and managed across the organization |
| 5 | Leading | Capability is a recognized strength, continuously improved, and sets the pace |

[Unverified] The intermediate level names and the exact descriptors for Levels 2 to 4 are version-specific. Use the official criteria text for each sub-dimension rather than the generic characteristics above.

**Key Points**

- Levels are **ordinal**. The steps between levels are not guaranteed to be equal in effort or value.
- Level descriptors are written **per criterion**, so a rating is always anchored to a specific description of practice.
- Higher is not automatically better. The **target state** is set per criterion according to the organization's strategy.

### Assessment Approach

```mermaid
flowchart TD
    A[Define scope: whole organization or selected departments] --> B[Select dimensions and sub-dimensions to assess]
    B --> C[Identify respondents across departments and levels]
    C --> D[Respondents rate each criterion: current and target level]
    D --> E[Aggregate to sub-dimension and dimension scores]
    E --> F[Analyze dispersion, gaps, and heat map]
    F --> G[Workshop: validate findings and discuss disagreements]
    G --> H[Prioritize gaps and build roadmap]
    H --> I[Execute, track, and reassess]
    I -.cycle.-> D
```

| Step | Activity | Notes |
| --- | --- | --- |
| 1. Scope | Decide which units and dimensions are included | Whole enterprise or selected departments can be assessed |
| 2. Respondent selection | Engage individuals across the organization and its departments | Diverse respondents reveal perception differences |
| 3. Rating | Each respondent rates current and desired maturity for criteria | Questionnaire is typically administered through an online assessment tool |
| 4. Aggregation | Compute sub-dimension and dimension scores | Mean of criterion scores, optionally weighted |
| 5. Gap analysis | Compare target with current | Heat map highlights large gaps |
| 6. Validation | Facilitated workshops to interpret results | Reduces bias and surfaces disagreement |
| 7. Roadmap | Translate priority gaps into initiatives | Sequenced, owned, and resourced |
| 8. Reassess | Repeat on a regular cycle | Tracks trend and benchmarks progress |

An important feature is that the same questionnaire rates **where the organization is** and **where it wants to be**, which turns the result into a planning tool rather than a simple score.

### Scoring and Aggregation

Let $r_{c}$ be a respondent's rating (1 to 5) of criterion $c$, and let each sub-dimension $s$ contain $m_s$ criteria, and each dimension $d$ contain $n_d$ sub-dimensions.

The **sub-dimension score** is the mean of its criterion ratings:

$$S_s = \frac{1}{m_s}\sum_{c \in s} r_c$$

The **dimension score** is the mean of its sub-dimension scores:

$$D_d = \frac{1}{n_d}\sum_{s \in d} S_s$$

When respondents rate the same criterion, average across $k$ respondents first:

$$\bar{r}_c = \frac{1}{k}\sum_{j=1}^{k} r_{c,j}$$

The **gap** for a dimension with current score $D_d^{\text{cur}}$ and target score $D_d^{\text{tgt}}$ is:

$$g_d = D_d^{\text{tgt}} - D_d^{\text{cur}}$$

A **priority score** can combine the gap with a strategic importance weight $w_d$:

$$P_d = w_d \cdot g_d$$

The **respondent dispersion** for a criterion is the sample standard deviation across respondents:

$$\sigma_c = \sqrt{\frac{1}{k-1}\sum_{j=1}^{k}\left(r_{c,j} - \bar{r}_c\right)^2}$$

**Key Points**

- Whether the official tool weights criteria or sub-dimensions is version-specific. Confirm against the assessment documentation before assuming equal weights.
- Averaging ordinal ratings is a communication aid, not a precise measure. Report minimums and distributions alongside means.
- A high $\sigma_c$ signals that different parts of the organization perceive the capability differently, which is itself a finding.

**Example**

Five respondents rate one criterion as 2, 2, 3, 4, and 4.

$$\bar{r}_c = \frac{2+2+3+4+4}{5} = 3.0, \qquad \sigma_c = \sqrt{\frac{1+1+0+1+1}{4}} = 1.0$$

The mean of 3.0 alone hides a split between respondents who rate the capability as early-stage (2) and those who rate it as advanced (4). A facilitated workshop should test which group has better evidence.

### Worked Example: Dimension Heat Map

A service provider's assessment yields the following dimension scores. The values are hypothetical and illustrate the computation only.

| Dimension | Current $D^{\text{cur}}$ | Target $D^{\text{tgt}}$ | Gap $g$ |
| --- | --- | --- | --- |
| Customer | 2.4 | 4.0 | 1.6 |
| Strategy | 3.0 | 4.0 | 1.0 |
| Technology | 2.2 | 3.5 | 1.3 |
| Operations | 2.0 | 3.5 | 1.5 |
| Culture, People and Organization | 2.6 | 4.0 | 1.4 |
| Data | 1.8 | 3.5 | 1.7 |

The mean current score is $(2.4+3.0+2.2+2.0+2.6+1.8)/6 = 2.33$ and the mean target is $(4.0+4.0+3.5+3.5+4.0+3.5)/6 = 3.75$.

```python
dimensions = {
    "Customer":   (2.4, 4.0),
    "Strategy":   (3.0, 4.0),
    "Technology": (2.2, 3.5),
    "Operations": (2.0, 3.5),
    "Culture":    (2.6, 4.0),
    "Data":       (1.8, 3.5),
}

gaps = {name: tgt - cur for name, (cur, tgt) in dimensions.items()}
for name in sorted(gaps, key=gaps.get, reverse=True):
    cur, tgt = dimensions[name]
    print(f"{name}: current {cur:.1f}, target {tgt:.1f}, gap {gaps[name]:.1f}")

mean_cur = sum(c for c, _ in dimensions.values()) / len(dimensions)
mean_tgt = sum(t for _, t in dimensions.values()) / len(dimensions)
weakest = min(dimensions, key=lambda n: dimensions[n][0])
print(f"Mean current: {mean_cur:.2f}")
print(f"Mean target: {mean_tgt:.2f}")
print(f"Weakest current: {weakest} ({dimensions[weakest][0]:.1f})")
```

**Output**



```
Data: current 1.8, target 3.5, gap 1.7
Customer: current 2.4, target 4.0, gap 1.6
Operations: current 2.0, target 3.5, gap 1.5
Culture: current 2.6, target 4.0, gap 1.4
Technology: current 2.2, target 3.5, gap 1.3
Strategy: current 3.0, target 4.0, gap 1.0
Mean current: 2.33
Mean target: 3.75
Weakest current: Data (1.8)
```

**Interpretation**

- **Data** has both the lowest current score and the largest gap. Dependencies (customer insight and operations automation rely on usable data) suggest it is a candidate for early action. [Inference] The dependency reasoning is general, and local constraints may change the sequence.
- **Strategy** is the strongest dimension and has the smallest gap, so the organization has direction but not yet the enabling capability to execute it.
- Dimension-level gaps are a starting point. The roadmap should drill into sub-dimensions and criteria with the largest gaps and highest dispersion.

### Illustration: Current versus Target by Dimension

The SVG below shows the hypothetical scores from the worked example. Bars show the current score and the red marker shows the target.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" role="img">
<title>Current versus Target Digital Maturity by Dimension (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Current versus Target Digital Maturity by Dimension (svg_diagram)</text>
<g stroke="#cccccc" stroke-width="1">
<line x1="200" y1="50" x2="200" y2="290" />
<line x1="260" y1="50" x2="260" y2="290" />
<line x1="320" y1="50" x2="320" y2="290" />
<line x1="380" y1="50" x2="380" y2="290" />
<line x1="440" y1="50" x2="440" y2="290" />
<line x1="500" y1="50" x2="500" y2="290" />
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444444">
<text x="200" y="306">0</text>
<text x="260" y="306">1</text>
<text x="320" y="306">2</text>
<text x="380" y="306">3</text>
<text x="440" y="306">4</text>
<text x="500" y="306">5</text>
</g>
<g font-family="sans-serif" font-size="12" text-anchor="end" fill="#222222">
<text x="190" y="85">Customer</text>
<text x="190" y="125">Strategy</text>
<text x="190" y="165">Technology</text>
<text x="190" y="205">Operations</text>
<text x="190" y="245">Culture and people</text>
<text x="190" y="285">Data</text>
</g>
<g fill="#1e78c8">
<rect x="200" y="70" width="144" height="20" />
<rect x="200" y="110" width="180" height="20" />
<rect x="200" y="150" width="132" height="20" />
<rect x="200" y="190" width="120" height="20" />
<rect x="200" y="230" width="156" height="20" />
<rect x="200" y="270" width="108" height="20" />
</g>
<g stroke="#d9534f" stroke-width="3">
<line x1="440" y1="66" x2="440" y2="94" />
<line x1="440" y1="106" x2="440" y2="134" />
<line x1="410" y1="146" x2="410" y2="174" />
<line x1="410" y1="186" x2="410" y2="214" />
<line x1="440" y1="226" x2="440" y2="254" />
<line x1="410" y1="266" x2="410" y2="294" />
</g>
<g font-family="sans-serif" font-size="11" fill="#222222">
<rect x="200" y="322" width="14" height="14" fill="#1e78c8" />
<text x="220" y="333">Current score</text>
<line x1="340" y1="320" x2="340" y2="338" stroke="#d9534f" stroke-width="3" />
<text x="350" y="333">Target score</text>
</g>
</svg>

### Strengths of the Model

| Strength | Explanation |
| --- | --- |
| Industry relevance | Content is written for communications providers, so criteria reflect sector realities |
| Enterprise-wide scope | Covers customer, strategy, technology, operations, culture, and data, not only IT |
| Current and target rating | Builds gap analysis into the assessment instrument |
| Multi-respondent design | Captures perception differences across departments |
| Benchmarking potential | Common criteria and 1 to 5 ratings allow comparison between organizations and over time |
| Community development | Shared governance by TM Forum members reduces vendor bias |
| Practitioner ecosystem | Certified practitioners and guidebooks support consistent application |
| Deep-dive extensions | Guidebooks such as the data governance maturity model provide finer granularity |

### Limitations and Criticisms

| Limitation | Explanation | Mitigation |
| --- | --- | --- |
| Sector specificity | Criteria assume telecommunications operating models (networks, services, partners) | Adapt criteria or use a general model when applying outside the sector |
| Self-assessment bias | Respondents tend to overrate capability or disagree based on vantage point | Use evidence, cross-department calibration, and facilitated validation |
| Ordinal averaging | Means of ratings hide bottlenecks | Report minimums, distributions, and dispersion |
| Access and licensing | Full model content and tools may be restricted to members or authorized practitioners | Confirm usage terms with TM Forum; do not reproduce restricted material |
| Version changes | Dimensions, sub-dimensions, and criteria counts change across versions | State the version used and keep it fixed within an assessment cycle |
| Outcome link is indirect | A higher maturity score does not by itself guarantee better financial or service results | Pair maturity scores with outcome metrics |
| Survey fatigue and cost | Enterprise-wide questionnaires are resource-intensive | Scope the assessment and sample respondents deliberately |
| Risk of rating for its own sake | Organizations may pursue scores instead of outcomes | Tie target levels to strategic objectives |

### Adapting the Model Outside Telecommunications

Although the DMM is built for CSPs, its structure transfers to other organizations such as public agencies, utilities, and enterprises. Adaptation should be deliberate.

| Adaptation Step | Guidance |
| --- | --- |
| Keep the architecture | Dimensions, sub-dimensions, criteria, five levels, and current and target rating |
| Translate the customer dimension | For public bodies, the "customer" is often a citizen, business, or internal user |
| Replace sector-specific criteria | Remove network and product-specific criteria that do not apply; write equivalents for the local domain |
| Add missing dimensions | Consider explicit dimensions for security and risk, compliance, and sustainability and resilience if absent |
| Right-size the assessment | Small organizations need fewer criteria and respondents |
| Validate descriptors | Test that two assessors given the same evidence reach the same rating |
| Respect licensing | Use official materials as permitted; write original criteria rather than copying restricted content |

[Inference] Adapted models are no longer the official DMM and should not be presented as such. The adaptation should be documented so results are not compared against the industry benchmark as if they were like for like.

### Comparison with Other Maturity Approaches

| Approach | Nature | Contrast with the DMM |
| --- | --- | --- |
| CMMI | Process capability and formal appraisal | Process-focused; cross-industry; appraisal by authorized appraisers |
| Generic consultancy digital maturity models | Vendor or firm-specific; typically cross-industry | Vary in scope and metrics; less community governance |
| National and sector indices | Composite statistical indicators | Measure ecosystems rather than an individual organization's capabilities |
| Readiness assessments | Judge preparedness for a particular initiative | Narrower and time-bound |
| Standards audits | Pass or fail against requirements | Binary rather than graded |

### Sustainability Considerations

| Concern | Question to Ask |
| --- | --- |
| Durability of gains | Do improvements persist after program funding, sponsors, or key staff change? |
| Recurring costs | Are assessment cycles, tools, and practitioner support funded on an ongoing basis? |
| Reassessment cadence | Is the assessment repeated on a fixed schedule so trends can be tracked? |
| Knowledge continuity | Are assessment evidence, scoring decisions, and roadmaps documented and transferable? |
| Data dimension and footprint | Does growth in data and platforms carry an energy and hardware cost that is measured and managed? |
| Proportionality | Is the scope of the assessment sustainable for the organization's size and capacity? |
| Inclusion | Are respondents and targets inclusive of frontline and customer-facing perspectives? |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the model as a scoring contest | Score-chasing without business impact | Set targets from strategy; track outcome measures |
| Rating only from headquarters or IT | Skewed, optimistic results | Include diverse departments and levels |
| Ignoring dispersion | Missed disagreement and perception gaps | Report $\sigma$ and discuss in workshops |
| Setting all targets to Level 5 | Wasted effort and unachievable plans | Choose targets by strategic value and capacity |
| Mixing versions between cycles | Non-comparable results | Fix and document the model version |
| Copying the model structure without permission | Licensing and credibility issues | Use official materials as permitted, or author original criteria |
| Stopping at the heat map | No action follows assessment | Convert priority gaps into an owned, funded roadmap |
| Overlooking dependencies between dimensions | Initiatives fail because prerequisites are missing | Sequence work, for example data and technology foundations before advanced customer features |

### Conclusion

The Deloitte and TM Forum Digital Maturity Model is a community-developed, sector-specific framework that extends the maturity-model tradition from process capability to whole-enterprise digital transformation. It organizes assessment into dimensions, sub-dimensions, and criteria, asks respondents to rate both current and target states on a five-level scale, and produces a gap-oriented heat map that feeds a transformation roadmap. Its main strengths are industry relevance, enterprise breadth, built-in gap analysis, and benchmarking potential. Its limitations include sector specificity, self-assessment bias, ordinal-scale averaging, version changes, and restricted access to the full content. Using it well means fixing the model version, engaging diverse respondents, examining dispersion as well as means, setting strategy-driven targets, and pairing maturity scores with outcome measures. Adapting it beyond telecommunications is feasible if the architecture is retained, the criteria are rewritten for the local context, and the adaptation is documented.

### Related Topics

- TM Forum frameworks and the Digital Maturity Model guidebooks (GB997, GB997A, TMF433)
- Data governance maturity model (GB1025) and the Data dimension
- Digital maturity assessment design: respondents, sampling, and calibration
- Heat map and gap analysis techniques for transformation roadmaps
- Benchmarking digital maturity across peer organizations
- CMMI and process maturity heritage compared with enterprise digital maturity models
- Customer experience maturity and digital engagement measurement
- Adapting sector-specific maturity models to public-sector organizations
- Outcome metrics that complement maturity scores
- Sustainability and resilience dimensions in digital maturity models
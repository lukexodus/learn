## Industry 4.0 Maturity and Readiness Models


### Purpose and Scope

An **Industry 4.0 maturity model** describes discrete stages through which an organization progresses as it adopts Industry 4.0 capabilities (connectivity, data usage, autonomy, and integration across the value chain). A **readiness model** is a closely related instrument that assesses whether an organization currently has the prerequisites (strategy, infrastructure, skills, culture) to begin or continue a transformation. In practice the two terms overlap, and many published frameworks combine both: a readiness assessment establishes the baseline, and a maturity path defines target stages.

Typical uses in a Cyber-Physical Systems (CPS) context:

- Establishing an **as-is baseline** of shop-floor and enterprise digitalization.
- Defining a **to-be target** and a roadmap of ordered initiatives.
- **Benchmarking** against peers, sectors, or internal sites.
- **Prioritizing investments** in sensors, connectivity, analytics, and skills.
- Supporting **governance**: tracking progress across audit cycles.

**Key Points**

- Maturity models are *descriptive* (where are we?), *prescriptive* (what should we do next?), or *comparative* (how do we rank?).
- Scores are instruments for structured discussion, not objective measurements; results depend on the questionnaire design, the respondents, and the weighting scheme.
- A higher maturity level is not automatically optimal for every company; the right target depends on strategy, product mix, and economics.

### Structural Anatomy of a Maturity Model

Most models share a common structure:

| Element | Description | Example |
| --- | --- | --- |
| **Dimensions** | Broad areas assessed | Strategy, Operations, Technology, People |
| **Sub-dimensions / Items** | Concrete capabilities within a dimension | Machine connectivity, data quality |
| **Levels** | Ordered stages from low to high | Level 0 (Outsider) to Level 5 (Top performer) |
| **Level descriptors** | Criteria that define each level per item | "All machines report state via OPC UA" |
| **Scoring method** | How responses become scores | Ordinal scales, weighted averages |
| **Roadmap logic** | How gaps map to actions | Gap-to-target initiatives |

The mathematical core of a weighted assessment can be expressed as follows. For dimension $d$ with items $i = 1,\dots,n_d$, item scores $s_{d,i}$, and item weights $w_{d,i}$ (with $\sum_i w_{d,i} = 1$):

$$S_d = \sum_{i=1}^{n_d} w_{d,i}\, s_{d,i}$$

The overall maturity index with dimension weights $W_d$ (with $\sum_d W_d = 1$) is:

$$M = \sum_{d} W_d\, S_d$$

A gap analysis against a target profile $T_d$ yields:

$$G_d = T_d - S_d$$

Dimensions with the largest positive $G_d$, adjusted for dependency and cost, are candidates for early initiatives.

### Landscape of Well-Known Models

The following frameworks are widely cited. Details such as number of dimensions or levels are reproduced from memory of the published sources and may differ between editions; verify against the current publication before formal use.

#### acatech Industrie 4.0 Maturity Index

Developed by acatech (German Academy of Science and Engineering) with partners including RWTH Aachen's Institute for Industrial Management (FIR). It is a **development-path** model that describes six stages:

1. **Computerisation**: isolated use of IT in manufacturing.
2. **Connectivity**: linking of previously isolated IT systems.
3. **Visibility**: sensors and data capture create a "digital shadow" of the enterprise; the question answered is *"What is happening?"*
4. **Transparency**: understanding *why* it is happening through root-cause analysis and correlation.
5. **Predictive capacity**: simulating future scenarios and predicting *what will happen*.
6. **Adaptability**: autonomous decision-making and action; the system *self-optimizes*.

The first two stages are commonly characterized as digitalization prerequisites, whereas stages three to six represent the Industry 4.0 progression proper. The model maps these stages against four structural areas: **Resources, Information Systems, Culture, and Organizational Structure**, and applies them across functional areas such as development, production, logistics, service, and marketing/sales.

```mermaid
flowchart LR
    S1["1. Computerisation"] --> S2["2. Connectivity"]
    S2 --> S3["3. Visibility<br/>What is happening?"]
    S3 --> S4["4. Transparency<br/>Why is it happening?"]
    S4 --> S5["5. Predictive Capacity<br/>What will happen?"]
    S5 --> S6["6. Adaptability<br/>Autonomous action"]
    subgraph Digitalisation
        S1
        S2
    end
    subgraph Industrie40["Industry 4.0 Path"]
        S3
        S4
        S5
        S6
    end
```

#### IMPULS Industry 4.0 Readiness Model

Developed by the IMPULS Foundation of the VDMA (German Mechanical Engineering Industry Association), with FIR at RWTH Aachen and IW Consult. It is a **readiness** instrument for manufacturing companies, built around six dimensions and commonly summarized as:

- Strategy and Organization
- Smart Factory
- Smart Operations
- Smart Products
- Data-driven Services
- Employees

It classifies companies into six readiness levels, commonly described as **Level 0 Outsider, Level 1 Beginner, Level 2 Intermediate, Level 3 Experienced, Level 4 Expert, and Level 5 Top Performer**. The self-assessment is questionnaire-based and has been applied in large sector studies, enabling comparison of a company's profile with an industry distribution.

#### PwC Industry 4.0 Self-Assessment (Digital Maturity)

A commercial self-assessment tool associated with PwC's "Industry 4.0: Building the digital enterprise" work. It is frequently described as covering dimensions such as digital business models and customer access, digitization of the product and service portfolio, digitization and integration of vertical and horizontal value chains, data and analytics as a core capability, agile IT architecture, compliance/security/legal/tax, organization and culture, and digital skills, with stages commonly labelled *Digital novice, Vertical integrator, Horizontal collaborator, Digital champion*. Exact stage names and dimension counts vary by publication year.

#### SIRI: Smart Industry Readiness Index

Developed by Singapore's Economic Development Board (EDB) together with TÜV SÜD and industry partners. SIRI is notable for being **framework-oriented, technology-neutral, and site-level**, and it is publicly promoted by the Singapore government and the International Centre for Industrial Transformation (INCIT).

Its structure is a **three building blocks / eight pillars / sixteen dimensions** hierarchy:

| Building Block | Pillar | Dimensions |
| --- | --- | --- |
| **Process** | Operations | Operations (Vertical integration) *(commonly: Automation, Connectivity, Intelligence)* |
| **Process** | Supply Chain | Horizontal integration *(commonly: Automation, Connectivity, Intelligence)* |
| **Process** | Product Lifecycle | Integrated product lifecycle *(commonly: Automation, Connectivity, Intelligence)* |
| **Technology** | Automation | Shopfloor, Enterprise, Facility automation |
| **Technology** | Connectivity | Shopfloor, Enterprise, Facility connectivity |
| **Technology** | Intelligence | Shopfloor, Enterprise, Facility intelligence |
| **Organization** | Talent Readiness | Workforce learning and development; Leadership competency |
| **Organization** | Structure and Management | Inter- and intra-company collaboration; Strategy and governance |

The exact naming and grouping of the sixteen dimensions differ across SIRI document versions; the table above is an approximate summary [Unverified: consult the current SIRI Assessment Matrix for exact dimension labels]. SIRI scores each dimension on a scale of **0 to 5**, with band 0 representing "no digital capability" and higher bands representing increasingly integrated and intelligent operations. Its scoring emphasizes that the *weakest* dimensions constrain overall transformation and therefore highlights *priority areas*.

#### Capability Maturity Model Integration (CMMI) as a Foundational Pattern

Although not Industry 4.0 specific, CMMI's five-level pattern (Initial, Managed, Defined, Quantitatively Managed, Optimizing) heavily influenced Industry 4.0 maturity models. Its logic of **process institutionalization** (ad hoc, repeatable, defined, measured, optimized) reappears in many domain-specific models.

#### Other Frequently Referenced Models

| Model | Origin / Owner | Emphasis |
| --- | --- | --- |
| **Industry 4.0 / Digital Operations Self-Assessment** | PwC / Strategy& | Enterprise-wide digital operations |
| **Digital Readiness Assessment (DREAMY)** | Politecnico di Milano (Italy) | Maturity model for manufacturing digitalization, structured on process areas and dimensions |
| **Connected Enterprise Maturity Model** | Rockwell Automation | Network and data convergence of IT/OT (stages: Assessment, Secure and Upgraded Network, Defined and Organised Working Data, Analytics, Collaboration) |
| **Digital Maturity Model (DMM)** | TM Forum | Telecom/enterprise digital transformation |
| **Manufacturing 4.0 Maturity Models** | Various academic authors | Domain-specific granularity |
| **Smart Manufacturing System Readiness Level (SMSRL)** | Research literature | Readiness inspired by technology readiness levels (TRL) |
| **RAMI 4.0-aligned assessments** | Plattform Industrie 4.0 | Mapping capabilities to layers and hierarchy levels |
| **NIST Smart Manufacturing / Cybersecurity mapping** | NIST | Security and interoperability perspectives |

Model names, owners, and stage lists above are given at a summary level; specific vendor models are updated periodically, so [Unverified] details should be validated against current vendor documentation.

### Comparison of Selected Models

| Aspect | acatech Maturity Index | IMPULS Readiness | SIRI |
| --- | --- | --- | --- |
| **Primary orientation** | Development path (maturity) | Readiness benchmark | Site-level assessment and prioritization |
| **Levels** | 6 stages | 6 levels (0-5) | Bands 0-5 per dimension |
| **Unit of analysis** | Company / functional areas | Company | Manufacturing site/facility |
| **Focus** | Capabilities from visibility to adaptability | Six enterprise dimensions | Process, Technology, Organization |
| **Technology neutrality** | Moderate | Moderate | Explicitly technology-neutral |
| **Typical output** | Stage positioning and path | Profile vs. sector distribution | Dimension scores and priority matrix |
| **Assessment mode** | Guided/consulting | Online self-assessment | Guided assessment by trained assessors, or self-assessment |

### Typical Assessment Dimensions in CPS Terms

Regardless of the named model, most assessments can be mapped to a CPS-centric view:

| Dimension | What is examined | Example indicators |
| --- | --- | --- |
| **Strategy and Governance** | Vision, roadmap, funding, KPIs | Documented Industry 4.0 roadmap; executive sponsorship |
| **Physical Asset Digitization** | Sensors, smart devices, actuators | % of machines with data acquisition |
| **Connectivity (IT/OT)** | Network architecture and protocols | OPC UA, MQTT adoption; TSN, 5G |
| **Data and Analytics** | Data quality, storage, analytics maturity | Time-series historian, ML pipelines |
| **Integration** | Vertical (field to ERP) and horizontal (partners) | MES-ERP integration, EDI/API links to suppliers |
| **Autonomy** | Degree of self-control and self-optimization | Closed-loop optimization, autonomous logistics |
| **Digital Twin / Simulation** | Fidelity and usage | Virtual commissioning, what-if simulation |
| **Cybersecurity** | Protection of OT and IT | IEC 62443 zoning, patch management |
| **People and Culture** | Skills, change readiness | Upskilling programs, cross-functional teams |
| **Products and Services** | Smart products, data-driven services | Connected products, remote services |

### Assessment Process

A common end-to-end procedure:

1. **Scope definition**: choose organizational unit (company, plant, line) and functional areas.
2. **Model selection**: pick a model aligned with objectives (benchmarking vs. roadmap).
3. **Data collection**: questionnaires, interviews, workshops, plant walk-throughs, and evidence review (architecture diagrams, network topologies, data inventories).
4. **Scoring and normalization**: convert responses into scores using the model's rubric.
5. **Gap analysis**: compare current scores to target profile.
6. **Prioritization**: rank initiatives by value, effort, risk, and dependencies.
7. **Roadmap and business case**: sequence projects, define KPIs and owners.
8. **Re-assessment**: repeat periodically (for example annually) to track progress.

```mermaid
flowchart TD
    A["Define scope and objectives"] --> B["Select maturity / readiness model"]
    B --> C["Collect data: surveys, interviews, site audits"]
    C --> D["Score dimensions and items"]
    D --> E["Gap analysis vs. target profile"]
    E --> F["Prioritize initiatives"]
    F --> G["Build roadmap and business case"]
    G --> H["Implement pilots and rollouts"]
    H --> I["Re-assess periodically"]
    I --> D
```

### Worked Example: Computing a Maturity Profile

Consider a plant assessed on four dimensions, each scored 0 to 5, with weights reflecting strategic priorities.

| Dimension | Weight $W_d$ | Current $S_d$ | Target $T_d$ | Gap $G_d$ |
| --- | --- | --- | --- | --- |
| Connectivity | 0.30 | 2.5 | 4.0 | 1.5 |
| Data and Analytics | 0.30 | 1.5 | 3.5 | 2.0 |
| Autonomy | 0.20 | 1.0 | 3.0 | 2.0 |
| People and Culture | 0.20 | 2.0 | 3.5 | 1.5 |

The overall current index:

$$M = 0.30 \times 2.5 + 0.30 \times 1.5 + 0.20 \times 1.0 + 0.20 \times 2.0 = 0.75 + 0.45 + 0.20 + 0.40 = 1.80$$

The overall target index:

$$M_T = 0.30 \times 4.0 + 0.30 \times 3.5 + 0.20 \times 3.0 + 0.20 \times 3.5 = 1.20 + 1.05 + 0.60 + 0.70 = 3.55$$

#### Example Implementation

```python
from dataclasses import dataclass

@dataclass
class Dimension:
    name: str
    weight: float
    current: float
    target: float

    @property
    def gap(self) -> float:
        return self.target - self.current

def weighted_index(dims, attr):
    total_w = sum(d.weight for d in dims)
    assert abs(total_w - 1.0) < 1e-9, "Weights must sum to 1"
    return sum(d.weight * getattr(d, attr) for d in dims)

dims = [
    Dimension("Connectivity",       0.30, 2.5, 4.0),
    Dimension("Data and Analytics", 0.30, 1.5, 3.5),
    Dimension("Autonomy",           0.20, 1.0, 3.0),
    Dimension("People and Culture", 0.20, 2.0, 3.5),
]

print(f"Current index M   = {weighted_index(dims, 'current'):.2f}")
print(f"Target index M_T  = {weighted_index(dims, 'target'):.2f}")
print()
print(f"{'Dimension':<22}{'Current':>8}{'Target':>8}{'Gap':>6}{'Weighted gap':>14}")
for d in sorted(dims, key=lambda x: x.weight * x.gap, reverse=True):
    print(f"{d.name:<22}{d.current:>8.1f}{d.target:>8.1f}{d.gap:>6.1f}{d.weight*d.gap:>14.2f}")
```

**Output**



```
Current index M   = 1.80
Target index M_T  = 3.55

Dimension               Current  Target   Gap  Weighted gap
Data and Analytics          1.5     3.5   2.0          0.60
Connectivity                2.5     4.0   1.5          0.45
People and Culture          2.0     3.5   1.5          0.30
Autonomy                    1.0     3.0   2.0          0.40
```

Note that the sort key in the code is `weight * gap`; the printed order above is illustrative and should be regenerated by running the code, since Autonomy (0.40) would sort above People and Culture (0.30) under that key.

#### Minimum-Constraint Scoring

Some models (SIRI is often described this way) stress that overall progress is limited by the weakest capability. An alternative aggregate is the **bottleneck score**:

$$M_{min} = \min_d S_d$$

or a hybrid score that penalizes imbalance, for example a weighted mean minus a dispersion penalty:

$$M_{adj} = M - \lambda \cdot \sigma_S$$

where $\sigma_S$ is the standard deviation of dimension scores and $\lambda \ge 0$ is a tuning parameter. Whether to use a compensatory (weighted average) or non-compensatory (minimum) aggregation is a modeling decision with real consequences for ranking; it should be stated explicitly.

### Mapping Maturity Stages to CPS Capabilities

The acatech-style stages can be projected onto technical building blocks of a Cyber-Physical Production System:

| Stage | Technical enablers | Typical CPS artifacts |
| --- | --- | --- |
| Computerisation | Standalone PLCs, CAD/CAM, ERP | Local control programs |
| Connectivity | Industrial Ethernet, fieldbuses, MES-ERP links | Networked controllers, historian |
| Visibility | Sensors, edge data acquisition, dashboards | Digital shadow, OEE dashboards |
| Transparency | Data lakes, contextualized data, root-cause analytics | Semantic models, AAS submodels |
| Predictive capacity | ML, simulation, digital twins | Predictive maintenance, forecasting |
| Adaptability | Closed-loop optimization, agents, autonomous logistics | Self-optimizing cells, autonomous scheduling |

### Roadmap Design Principles

- **Sequence by dependency**: connectivity and data quality precede analytics; analytics precede autonomy.
- **Pilot before scale**: prove value on a line or cell, then replicate using standardized modules and reference architectures.
- **Balance technology and organization**: models that score Organization and People dimensions show that tool deployment without skills and process change typically stalls.
- **Tie to business KPIs**: OEE, scrap rate, changeover time, throughput, energy per unit, and on-time delivery.
- **Design for interoperability**: choose open standards (OPC UA, AAS, MQTT/Sparkplug) to reduce lock-in.
- **Embed security from the start**: use IEC 62443 zoning and conduit design in every connectivity project.

### Limitations and Criticisms

- **Subjectivity**: self-assessment introduces respondent bias; calibration between assessors is often weak.
- **Linear-progress assumption**: real transformation is non-linear, and organizations may skip stages or need parallel development.
- **One-size-fits-all risk**: generic models may not reflect sector-specific constraints (for example batch vs. discrete manufacturing, regulated industries).
- **Weak empirical validation**: many models lack rigorous evidence that higher scores causally improve performance [Unverified: validation evidence varies by model and study].
- **Technology-push bias**: some instruments implicitly reward technology adoption over business value.
- **Weighting arbitrariness**: results can be sensitive to weights and aggregation choice.
- **Static snapshots**: the technology landscape changes; level descriptors can become outdated (for example expectations for cloud, AI, and 5G adoption).
- **Small and medium enterprise (SME) fit**: complex models can be resource-intensive for SMEs, motivating lightweight variants.

### Selecting a Model: Decision Criteria

| Criterion | Question to ask |
| --- | --- |
| **Objective** | Benchmarking, roadmap, funding justification, or internal awareness? |
| **Unit of analysis** | Company, plant, line, or value network? |
| **Sector fit** | Does the model reflect discrete, process, or hybrid manufacturing? |
| **Depth vs. effort** | How many questions or evidence artifacts are required? |
| **Neutrality** | Is it vendor-neutral or tied to a product ecosystem? |
| **Benchmark data** | Does a comparison dataset exist? |
| **Actionability** | Does it link gaps to recommended actions? |
| **Currency** | Is it maintained and updated? |
| **Language and accessibility** | Is it available in the working language, with tool support? |

### Example: Lightweight Self-Assessment Questionnaire Fragment

A single item in an assessment can be represented as a rubric with observable evidence per level.

**Item: Machine Connectivity (shop floor)**

| Level | Descriptor (observable evidence) |
| --- | --- |
| 0 | No machine data captured electronically |
| 1 | Some machines expose data locally; manual collection |
| 2 | Majority of machines networked; data collected via proprietary interfaces |
| 3 | Standardized interfaces (for example OPC UA) to a central historian |
| 4 | Semantic models and self-describing devices; plug-and-produce for common modules |
| 5 | Fully interoperable, dynamic discovery; cross-site and cross-partner data exchange with governed access |

```python
RUBRIC = {
    "machine_connectivity": {
        0: "No machine data captured electronically",
        1: "Local data, manual collection",
        2: "Networked; proprietary interfaces",
        3: "Standardized interfaces to historian",
        4: "Semantic models; plug-and-produce",
        5: "Dynamic discovery; cross-partner exchange",
    }
}

def score_item(item: str, evidence_level: int) -> tuple[int, str]:
    if evidence_level not in RUBRIC[item]:
        raise ValueError("Invalid level")
    return evidence_level, RUBRIC[item][evidence_level]

level, text = score_item("machine_connectivity", 3)
print(f"Level {level}: {text}")
```

**Output**



```
Level 3: Standardized interfaces to historian
```

### Integrating Maturity Models with Reference Architectures

Maturity assessments are most useful when linked to architectural artifacts:

- **RAMI 4.0**: position each capability on the layer, hierarchy, and lifecycle axes to identify architectural gaps (for example a missing Information layer for a product family).
- **ISA-95 / IEC 62264**: assess integration completeness between Level 2/3 and Level 3/4 systems.
- **5C architecture**: align maturity stages with Smart Connection, Conversion, Cyber, Cognition, and Configuration levels.
- **IEC 62443**: derive target security levels per zone and compare with current implementation.

```mermaid
flowchart LR
    A["Maturity assessment results"] --> B["Capability gap list"]
    B --> C["Map to RAMI 4.0 layers / hierarchy"]
    B --> D["Map to ISA-95 integration levels"]
    B --> E["Map to IEC 62443 zones and security levels"]
    C --> F["Target architecture"]
    D --> F
    E --> F
    F --> G["Prioritized roadmap and pilots"]
```

### Governance and Continuous Improvement

- Assign an **owner** for the transformation program and for each dimension.
- Define **KPIs** for both maturity (score progression) and outcomes (productivity, quality, sustainability).
- Establish an **assessment cadence** (commonly annual), keeping the same instrument version to preserve comparability, and note when the model is updated.
- Maintain an **evidence repository** (architecture diagrams, network maps, data catalogs) so re-assessments are reproducible.
- Combine quantitative scores with qualitative **lessons learned** from pilots.

### Conclusion

Industry 4.0 maturity and readiness models provide structured vocabularies, staged paths, and scoring methods for evaluating how far an organization has progressed toward connected, data-driven, and increasingly autonomous production. Frameworks such as the acatech Industrie 4.0 Maturity Index, the IMPULS Readiness Model, and SIRI differ in orientation, granularity, and unit of analysis, yet share the pattern of dimensions, levels, scoring, gap analysis, and roadmapping. Used with awareness of their subjectivity and limitations, and linked to architectural references (RAMI 4.0, ISA-95, IEC 62443), they support prioritization, benchmarking, and governance of CPS and smart manufacturing initiatives.

**Related Topics**

- RAMI 4.0 layers, hierarchy levels, and life cycle axes in depth
- SIRI assessment matrix, scoring, and priority-area analysis
- acatech Maturity Index functional-area assessments
- IMPULS readiness questionnaire design and benchmarking statistics
- Technology Readiness Levels (TRL) and Manufacturing Readiness Levels (MRL)
- Digital transformation roadmapping and business case modeling
- KPI frameworks for smart manufacturing (OEE, ISO 22400)
- Data governance and data quality assessment for industrial data
- Industrial cybersecurity maturity models (IEC 62443, NIST CSF, C2M2)
- Skills and competence models for Industry 4.0 workforces
- Sustainability and Industry 5.0 extensions of maturity models
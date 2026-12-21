## Digital Sustainability as a Discipline


### Introduction and Scope

**Digital sustainability** is the study and practice of designing, building, operating, governing, and retiring digital technologies so that they minimise environmental and social harm and contribute to sustainability goals within ecological limits. It covers both directions of the twin transition. The first is the footprint of digital technology itself (sustainability *of* digital). The second is the use of digital technology to improve sustainability in other systems (sustainability *through* digital).

Whether it is a mature, independent discipline is debated. [Inference] It is better described as an emerging interdisciplinary field, or a "transdiscipline", that draws on computer science, information systems, engineering, industrial ecology, economics, law, and the social sciences. It already has recurring research venues, shared metrics and standards, practitioner communities, and professional roles, but its boundaries, terminology, and curricula are still settling.

This reference describes its history, the knowledge bases it draws on, its core concepts and scope, methods, principles, professional practice, institutions and standards, and a way to assess both a field's and an organization's maturity.

**Key Points**

- Digital sustainability is defined by its **object** (the sociotechnical digital system and its life cycle), its **normative goal** (sustainability within ecological limits), and its **methods** (measurement, life cycle thinking, systems analysis, design).
- It integrates two research traditions: *sustainability in ICT* (Green IT) and *sustainability by ICT* (ICT for sustainability).
- Its central intellectual challenge is **net effect accounting**: footprint, enablement, and rebound must be assessed together.
- Efficiency, consistency (shifting to benign sources and flows), and sufficiency (reducing demand) are three distinct strategies. Efficiency alone does not guarantee lower absolute impact.
- Practice rests on measurement, standards, and verified claims. Mature practice reports absolute totals and intensity metrics side by side.
- The term "digital sustainability" is used in a second sense in some literature (the long-term viability of digital artefacts and ecosystems), so always define it explicitly.

---

### What Makes a Field a Discipline

A useful way to evaluate the claim is to test against common criteria for an academic or professional discipline.

| Criterion | Status in digital sustainability | Evidence or comment |
| --- | --- | --- |
| Distinct object of study | Substantially present | Digital systems across life cycle and their sustainability effects |
| Shared concepts and vocabulary | Partially present | Footprint, handprint, rebound, embodied emissions, carbon intensity; some terms contested |
| Established methods | Present, with gaps | Life cycle assessment, GHG inventories, energy measurement, software carbon intensity; enablement methods less mature |
| Research community and venues | Present | Dedicated conference series and workshops, special issues, dedicated journals |
| Standards and professional guidance | Developing | ISO/IEC, ITU-T, GHG Protocol-based guidance, industry foundations |
| Education and credentials | Early | Courses and modules exist; no universally accepted curriculum [Inference] |
| Professional roles | Emerging | Sustainability architects, green software engineers, ESG data engineers |
| Empirical evidence base | Growing but uneven | Footprint data improving; enablement evidence mostly scenario-based |

---

### Historical Development

| Period | Development |
| --- | --- |
| Early 1990s | Energy-labelling programmes for computing equipment and the first uses of the phrase "green computing" |
| 2000 | Research programme *Sustainability in the Information Society* initiated at Empa (Swiss Federal Laboratories for Materials Science and Technology) by Lorenz Hilty, an early institutional step toward the field |
| Late 2000s | Industry studies on ICT's emissions and enabling potential (for example the SMART 2020 report); Green IT focuses on data centre and device efficiency |
| 2013 | First ICT4S (ICT for Sustainability) conference, held at ETH Zurich, initiated by Hilty and Bernard Aebischer. |
| 2014 | Second ICT4S conference in Stockholm, with the theme of ICT and transformational change that examined both positive and negative impacts of ICT on sustainability. The edited book *ICT Innovations for Sustainability* gave an overview of both sustainability in ICT and sustainability by ICT. |
| 2015 | Paris Agreement and UN Sustainable Development Goals provide shared global targets; the LES (life cycle, enabling, structural effects) model is articulated in ICT4S literature |
| 2019 | WBGU report on a sustainable digital future; EU Green Deal frames digital as a critical enabler |
| 2021 | Green Software Foundation launched as a cross-industry body [Unverified: confirm founding date and members] |
| 2022-2024 | EU twin transition policy, data centre reporting, ecodesign and disclosure rules; Software Carbon Intensity published as ISO/IEC 21031 |
| 2025 onward | AI-driven data centre growth makes energy, water, and grid impacts central to the field [ICT4S 2022 (series) / Lorenz Hilty +2](https://conf.researchr.org/profile/ict4s-2022/lorenzhilty) |

#### Evolution of Focus

| Phase | Emphasis | Typical question |
| --- | --- | --- |
| Green IT 1.0 | Efficiency of IT operations | How do we use less electricity per server or desktop? |
| Green by IT | Applications that reduce impacts elsewhere | Can analytics, sensors, and platforms cut emissions in other sectors? |
| Sustainable digitalisation | Both directions with systemic effects | What is the net effect once rebound and growth are included? |
| Planetary-limits perspective | Absolute reductions and sufficiency | How large can the digital system be within ecological limits? |

---

### Knowledge Foundations

| Contributing field | What it contributes |
| --- | --- |
| Computer science and software engineering | Energy-efficient algorithms, architectures, systems, and measurement tools |
| Information systems (Green IS) | Organizational adoption, IT governance, and decision support for sustainability |
| Industrial ecology | Life cycle assessment, material flow analysis, circular economy |
| Sustainability science | Planetary boundaries, strong versus weak sustainability, transitions research |
| Energy systems engineering | Grid carbon intensity, demand flexibility, renewable integration |
| Economics (ecological and environmental) | Rebound effects, decoupling, externalities, pricing and incentives |
| Law and policy | Reporting duties, ecodesign rules, product regulation |
| Science and technology studies, ethics | Justice, power, values embedded in design, social effects of digital systems |
| Design and human-computer interaction | Behaviour, sufficiency-oriented design, user experience and demand |

---

### Core Concepts

#### The Basic Impact Equation

A foundational identity, adapted from the classic IPAT formulation in environmental science, expresses the footprint of a digital system as:

$$F = U \times a \times e$$

where $F$ is total environmental impact (for example emissions), $U$ is the number of users or units served, $a$ is activity per user (requests, hours of streaming, compute), and $e$ is impact per unit of activity. In growth-rate form for small changes:

$$\frac{\Delta F}{F} \approx \frac{\Delta U}{U} + \frac{\Delta a}{a} + \frac{\Delta e}{e}$$

#### Three Strategies

| Strategy | Targets | Digital examples | Limitation |
| --- | --- | --- | --- |
| **Efficiency** | Reduce $e$ (less impact per unit) | More efficient chips, algorithm optimisation, higher utilisation | Rebound: lower cost per unit can increase $a$ and $U$ |
| **Consistency** | Change the type of flows (benign sources) | Low-carbon electricity, recycled and recoverable materials, heat reuse | Depends on supply availability and accounting integrity |
| **Sufficiency** | Reduce $a$ and sometimes $U$ (less demand) | Right-sizing services, data minimisation, longer device life, limiting wasteful defaults | Needs behavioural, design, and policy support |

Sufficiency is sometimes called "digital sobriety" in policy discussions. It is the most contested strategy because it constrains growth, but it is the only one that directly addresses the activity term.

#### Footprint, Handprint, and Net Effect

The footprint of a digital estate is decomposed as:

$$F = F_{op} + F_{emb} + F_{eol}$$

with operational, embodied, and end-of-life terms. The net effect of an enablement application combines its gross avoided impact $A$, rebound rate $r$ (with $0 \le r \le 1$ in this simplified form), and its own footprint $F$:

$$N = A(1 - r) - F$$

The net effect is positive only when avoided impact after rebound exceeds the solution's own footprint.

#### The LES Model

| Level | Effects | Examples |
| --- | --- | --- |
| Life cycle (first order) | Production, use, and disposal of ICT | Manufacturing emissions, server electricity, e-waste |
| Enabling (second order) | Applications that change other processes | Substitution, optimisation, induction, obsolescence |
| Structural (third order) | Long-term systemic and behavioural change | Rebound, lifestyle shifts, economic structure |

#### Other Key Ideas

| Concept | Meaning in this field |
| --- | --- |
| Strong versus weak sustainability | Whether natural capital can be substituted by other capital; shapes whether compensatory claims (such as offsets or enablement credits) are accepted |
| Absolute versus relative decoupling | Whether impact falls in absolute terms, or only per unit of output |
| Planetary boundaries | Science-based limits against which absolute impact is judged |
| Burden shifting | Reducing impact in one place, phase, or category while raising it elsewhere |
| Embodied versus operational impact | Hardware manufacturing and disposal versus electricity in use |
| Carbon awareness | Adjusting when and where computation runs based on electricity cleanliness |
| Just transition and digital inclusion | Fair distribution of benefits and burdens |

---

### Scope Map

(svg_diagram) The figure below shows the technology stack with cross-cutting enablers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>Digital Sustainability Scope Map (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Digital Sustainability Scope Map (svg_diagram)</text>
<rect x="40" y="60" width="460" height="40" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="270" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Users, behaviour, and governance</text>
<rect x="40" y="104" width="460" height="40" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="270" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Applications and enablement (energy, transport, buildings, industry)</text>
<rect x="40" y="148" width="460" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="270" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Data and AI (storage, training, inference)</text>
<rect x="40" y="192" width="460" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="270" y="217" text-anchor="middle" font-size="13" font-family="Arial, sans-serif" fill="#111827">Software and platforms</text>
<rect x="40" y="236" width="460" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="270" y="261" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Data centres and cloud infrastructure</text>
<rect x="40" y="280" width="460" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="270" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Networks and telecommunications</text>
<rect x="40" y="324" width="460" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="270" y="349" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Devices, hardware, materials, and energy supply</text>
<rect x="530" y="60" width="200" height="304" rx="10" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="630" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Cross-cutting</text>
<text x="630" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Measurement and data</text>
<text x="630" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Standards and assurance</text>
<text x="630" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Policy and law</text>
<text x="630" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Procurement and finance</text>
<text x="630" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Skills and education</text>
<text x="630" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Ethics, justice, inclusion</text>
<text x="630" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Life cycle thinking</text>
<text x="380" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Red layers: footprint-heavy (sustainability of digital). Green layers: enablement-heavy (through digital).</text>
<text x="380" y="413" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Blue layers carry both: software and data determine demand on the layers below.</text>
</svg>

#### Subfields

| Subfield | Focus | Example topics |
| --- | --- | --- |
| Sustainable hardware and circular electronics | Materials, design for longevity, repair, reuse, recycling | Modular devices, refurbishment, e-waste recovery |
| Sustainable data centres and cloud | Energy, water, cooling, heat reuse, siting, grid interaction | PUE, WUE, ERF, renewable matching, demand flexibility |
| Sustainable networks | Energy use of access and core networks, equipment lifecycles | Network sleep modes, shared infrastructure |
| Green software engineering | Energy and carbon efficiency of code and architectures | Carbon-aware scheduling, efficient languages and patterns |
| Sustainable AI | Energy, water, and hardware demand of training and inference | Model right-sizing, efficient inference, reporting |
| Sustainable data management | Data minimisation, retention, storage tiers | Lifecycle policies, deduplication, archiving |
| Digital sufficiency and behaviour | Reducing wasteful demand | Default settings, usage nudges, product scope |
| ICT for sustainability applications | Enablement in other sectors | Smart grids, precision agriculture, circular platforms |
| Governance, reporting, and assurance | Disclosure, audits, claims verification | Footprint reporting, avoided emissions rules |
| Ethics and justice | Distribution of burdens and benefits | Mining and recycling conditions, digital divides |

---

### Methods and Tools

| Method | Purpose | Strengths | Limitations |
| --- | --- | --- | --- |
| Life cycle assessment (ISO 14040/14044) | Cradle-to-grave impacts across categories | Multi-impact, avoids burden shifting | Data intensive; allocation choices matter |
| GHG inventory (GHG Protocol, ISO 14064-1) | Organizational emissions across Scopes 1-3 | Standardised, widely reported | Scope 3 data quality; avoided emissions excluded |
| Energy and power measurement | Direct measurement of devices and servers | Empirical accuracy | Needs instrumentation; attribution to software is hard |
| Software Carbon Intensity (ISO/IEC 21031) | Rate of carbon emissions per functional unit | Comparable over time for the same system | Boundary and functional unit choices affect results |
| Material flow analysis | Track materials through systems | Reveals resource dependencies | Data gaps for electronics |
| System dynamics and scenario modelling | Explore rebound, adoption, long-term effects | Captures feedback and growth | Assumption sensitive |
| Multi-criteria decision analysis | Compare options with trade-offs | Transparent weighting | Subjective weights |
| Design science and case studies | Build and evaluate artefacts and practices | Practical relevance | Limited generalisation |
| Audit and assurance | Verify data and claims | Credibility | Cost and evolving standards |

Software carbon intensity is defined as:

$$SCI = \frac{(E \times I) + M}{R}$$

where $E$ is energy consumed by the software, $I$ is carbon intensity of the electricity, $M$ is the embodied emissions apportioned to the software, and $R$ is the functional unit. The specification defines a methodology for calculating a rate of carbon emissions for a software system. [VentureBeat](https://venturebeat.com/technology/how-efficient-code-increases-sustainability-in-the-enterprise)

#### Hotspot Analysis

Prioritisation typically uses a Pareto approach. Let $f_i$ be the footprint of category $i$, sorted in descending order. The cumulative share through category $k$ is:

$$C_k = \frac{\sum_{i=1}^{k} f_i}{\sum_{i} f_i}$$

The hotspot set is the smallest $k$ for which $C_k \ge 0.8$ (the threshold is a convention, not a rule).

---

### Principles of Practice

Practitioner communities have articulated principles that are now widely used as a shared vocabulary. The Green Software Foundation describes green software as an emerging discipline at the intersection of climate science, software design, electricity markets, hardware, and data centre design, and states that only three activities reduce the carbon emissions of software: energy efficiency, carbon awareness, and hardware efficiency (paraphrasing its published materials, summarised here). A widely used training formulation lists six principles: carbon efficiency, electricity efficiency, carbon awareness, hardware efficiency, measurement, and climate commitments. [vinc](https://vinc.cc/ecology/green-computing)[microsoft](https://learn.microsoft.com/en-us/learn/modules/sustainable-software-engineering-overview/2-overview)

A consolidated set for the broader discipline:

| Principle | Meaning |
| --- | --- |
| Measure before optimising | Establish baselines with documented boundaries and methods |
| Whole life cycle | Include manufacturing, use, and end of life |
| Absolute and relative | Report totals and intensity metrics together |
| Avoid burden shifting | Check other impact categories, phases, and regions |
| Reduction before compensation | Prioritise actual reduction over offsets or enablement credits |
| Net effect honesty | Pair enablement claims with footprint and rebound assumptions |
| Context sensitivity | Account for grid mix, sector, and local conditions |
| Sufficiency by design | Ask whether the demand is needed, not just how to serve it efficiently |
| Transparency and verifiability | Publish methods, data sources, and uncertainty |
| Justice and inclusion | Consider supply-chain labour, digital divides, and affected communities |

```mermaid
flowchart TD
    A["Contributing fields: CS, IS, industrial ecology, economics, law, STS"] --> B["Core concepts: footprint, handprint, rebound, LES, sufficiency"]
    B --> C["Methods: LCA, GHG inventory, SCI, scenario modelling, audit"]
    C --> D["Standards and guidance: ISO/IEC, ITU-T, GHG Protocol, industry bodies"]
    D --> E["Professional practice: architecture, engineering, operations, procurement, reporting"]
    E --> F["Evidence: measured outcomes and verified claims"]
    F --> B
    F --> G["Education and research agenda"]
    G --> A
```

---

### Professional Practice and Roles

| Role | Typical responsibilities | Key competencies |
| --- | --- | --- |
| Sustainability architect | Designs systems with footprint and enablement in mind | Architecture, LCA basics, carbon-aware design |
| Sustainable software engineer | Implements efficient and carbon-aware code | Profiling, energy measurement, optimisation |
| Infrastructure and operations lead | Runs data centres and cloud with efficiency targets | PUE and WUE management, capacity planning |
| Data and ESG engineer | Builds measurement and reporting pipelines | Data lineage, emission factor management, assurance |
| Sustainable procurement specialist | Sets hardware and cloud requirements | Supplier assessment, lifecycle thinking |
| Digital sustainability product owner | Prioritises enablement features with net benefit | Impact estimation, rebound awareness |
| Auditor or assurance provider | Verifies footprint and enablement claims | Standards, sampling, data integrity |

Competency areas can be grouped as knowledge (concepts, standards, policy), skills (measurement, analysis, design), and attitudes (systems thinking, integrity, humility about uncertainty). A role sometimes called "GreenOps" combines operations and sustainability tasks. [Inference] The title and scope vary across organizations.

---

### Institutions, Standards, and Governance

| Element | Examples |
| --- | --- |
| Research venues | ICT4S conference series, workshops on computing within limits, Green IS communities, dedicated journals and special issues |
| Industry and non-profit bodies | Green Software Foundation, sector alliances, benchmarking initiatives |
| Standards | ISO/IEC 30134 series (data centre KPIs), ISO/IEC 21031 (SCI), ISO 14040/14044, ISO 14064-1, ITU-T L-series methodologies (confirm current editions) |
| Regulation | Energy efficiency, ecodesign, product passports, e-waste rules, sustainability disclosure |
| Intergovernmental | UN Agenda 2030, International Telecommunication Union work on ICT environmental impact |
| Corporate governance | Board oversight, internal carbon pricing, procurement policy |

The need for a mature field is reinforced by empirical trends. Data centres used around 415 TWh of electricity in 2024, about 1.5% of the world total, with consumption growing roughly 12% annually since 2017. In 2022 about 62 billion kg of e-waste was generated, of which 22.3% was documented as formally collected and recycled. Emissions of the digital companies tracked in a 2025 ITU and World Benchmarking Alliance report equalled about 0.8% of global energy-related emissions in 2023. These figures use different boundaries and are not additive. [energy and ai key findings from the iea +2](https://www.nsenergybusiness.com/analysis/energy-and-ai-key-findings-from-the-iea/)

---

### Open Debates

| Debate | Positions |
| --- | --- |
| Efficiency versus sufficiency | Efficiency advocates emphasise technological improvement and growth decoupling. Sufficiency advocates argue that without limits on demand, rebound and growth may offset gains. |
| Value of enablement claims | Supporters argue that digital tools unlock large reductions in heavier-emitting sectors. Critics stress conditional and unverified estimates and the risk of offsetting rhetoric. |
| Accounting methods for clean electricity | Annual market-based matching versus hourly, location-based matching |
| AI's place in the field | Treat AI as one more workload with measurable footprint, or as a distinct driver requiring specific policy |
| Scope of "sustainability" | Environmental only, or environmental, social, and economic dimensions together |
| Disciplinary identity | A distinct field, or a perspective applied within existing disciplines |

Reasonable experts differ on these questions, so assessments should state assumptions explicitly.

---

### Assessing Capability

Because the field is still developing, organizational capability is typically assessed on several dimensions. Ordinal level scores should be reported as a profile, with median and minimum rather than a weighted mean, because intervals between levels are not equal.

| Dimension | Level 1 (initial) | Level 3 (defined) | Level 5 (optimising) |
| --- | --- | --- | --- |
| Strategy and governance | No policy or owner | Policy, targets, and accountable roles | Strategy tied to absolute science-aligned trajectory |
| Measurement and data | Ad hoc estimates | Inventory with documented methods | Near-real-time, assured data with lineage |
| Infrastructure and operations | Efficiency not managed | Efficiency KPIs and renewable sourcing | Carbon-aware, grid-interactive operations |
| Software and AI engineering | No guidance | Standard patterns and energy profiling | Footprint budgets in delivery pipelines |
| Procurement and circularity | Price-only purchasing | Sustainability criteria and take-back | Circular sourcing and verified supply chains |
| Enablement portfolio | Unquantified claims | Standard method with baselines | Net-positive portfolio with independent review |
| People and culture | Little awareness | Role-based training | Embedded competence and incentives |

---

### Practical Example: Capability Profile and Hotspot Analysis

The script computes an ordinal capability profile (median, minimum, gaps) and a Pareto hotspot analysis for a hypothetical organization. All numbers are illustrative. A real assessment needs evidence for each score, calibrated assessors, and inventory data with documented boundaries, and results may vary with methodology.

**Example**

```python
import statistics

# Part A: capability profile on an ordinal 1-5 scale (illustrative)
profile = [
    ("Strategy and governance", 3, 4),
    ("Measurement and data", 2, 4),
    ("Infrastructure and operations", 4, 4),
    ("Software and AI engineering", 2, 4),
    ("Procurement and circularity", 3, 4),
    ("Enablement portfolio", 2, 3),
    ("People and culture", 3, 4),
]

print("Capability profile (ordinal 1-5)")
for name, score, target in profile:
    print(f"{name}: score={score}, target={target}, gap={target - score}")

scores = [s for _, s, _ in profile]
lowest = min(scores)
print(f"Median score: {statistics.median(scores)}")
weakest = [n for n, s, _ in profile if s == lowest]
print(f"Minimum score: {lowest} ({', '.join(weakest)})")
priority = [n for n, s, t in profile if t - s >= 2]
print(f"Largest gaps (>= 2): {', '.join(priority)}")

# Part B: footprint hotspot (Pareto) analysis (illustrative, t CO2e)
inventory = {
    "Purchased hardware (embodied)": 420,
    "Cloud and data centre electricity": 310,
    "End-user device electricity": 150,
    "Network and telecom services": 70,
    "E-waste handling": 50,
}
total = sum(inventory.values())
ordered = sorted(inventory.items(), key=lambda kv: kv[1], reverse=True)

print("Footprint hotspots (illustrative inventory, t CO2e)")
cum = 0
needed = None
for i, (name, val) in enumerate(ordered, start=1):
    cum += val
    print(f"{name}: {val} t ({val / total:.1%}), cumulative {cum / total:.1%}")
    if needed is None and cum * 100 >= 80 * total:
        needed = i
print(f"Categories needed to cover at least 80%: {needed}")
```

**Output**

```text
Capability profile (ordinal 1-5)
Strategy and governance: score=3, target=4, gap=1
Measurement and data: score=2, target=4, gap=2
Infrastructure and operations: score=4, target=4, gap=0
Software and AI engineering: score=2, target=4, gap=2
Procurement and circularity: score=3, target=4, gap=1
Enablement portfolio: score=2, target=3, gap=1
People and culture: score=3, target=4, gap=1
Median score: 3
Minimum score: 2 (Measurement and data, Software and AI engineering, Enablement portfolio)
Largest gaps (>= 2): Measurement and data, Software and AI engineering
Footprint hotspots (illustrative inventory, t CO2e)
Purchased hardware (embodied): 420 t (42.0%), cumulative 42.0%
Cloud and data centre electricity: 310 t (31.0%), cumulative 73.0%
End-user device electricity: 150 t (15.0%), cumulative 88.0%
Network and telecom services: 70 t (7.0%), cumulative 95.0%
E-waste handling: 50 t (5.0%), cumulative 100.0%
Categories needed to cover at least 80%: 3
```

**Interpretation:** Infrastructure is strong while measurement and software engineering lag, so the organization runs efficient facilities but lacks the data and engineering practice to manage demand. The hotspot analysis shows that embodied hardware emissions are the largest category (42%), and that three categories cover 88% of the footprint. A profile with a median of 3 but a minimum of 2 signals that the weakest dimensions, not the average, should drive investment. Measurement is a prerequisite for credible targets in the other dimensions, so it is a sensible first priority.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Equating digital sustainability with energy efficiency alone | Misses embodied emissions, water, materials, and demand growth | Use a multi-impact, life cycle scope |
| Treating enablement as an offset for own footprint | Footprint grows unmanaged | Report footprint and avoided emissions separately |
| Reporting only intensity metrics | Absolute growth is hidden | Report totals and intensity together |
| Using the term inconsistently | Confusion between footprint, preservation, and enablement meanings | Define the term and boundary at the start |
| Optimising without measurement | Effort goes to non-hotspots | Start with inventory and hotspot analysis |
| Averaging ordinal maturity levels | Spurious precision | Report profile, median, and minimum |
| Tooling-first approach | Digitised inefficiency | Define processes and data owners first |
| Ignoring social dimensions | Burden shifting to supply chains and communities | Include labour, sourcing, and inclusion criteria |

---

**Conclusion**

Digital sustainability is best understood as an emerging interdisciplinary field with a recognisable object (the digital system and its life cycle), a normative goal (sustainability within ecological limits), and a growing body of methods, standards, venues, and professional roles. Its intellectual core is net effect accounting across footprint, enablement, and rebound, and its practical core is measurement, life cycle thinking, and a combination of efficiency, consistency, and sufficiency strategies. It is not yet a settled discipline: terminology, curricula, and evidence on enablement are still developing, and several debates remain open. Organizations and learners should treat it as a field that integrates established disciplines, apply it with explicit boundaries and verified data, and assess capability as a profile rather than a single score.

---

**Related Topics**

- Hilty and Aebischer's LES model and ICT4S research agenda
- Green IT, Green IS, and ICT for sustainability traditions
- Strong versus weak sustainability and planetary boundaries
- Efficiency, consistency, and sufficiency strategies
- Rebound effects and net impact assessment
- Life cycle assessment of ICT products and services
- Software Carbon Intensity and green software engineering patterns
- Sustainable AI: training, inference, and reporting practices
- Data centre sustainability metrics and grid interaction
- Circular electronics, repair, and e-waste management
- Digital sufficiency, sobriety, and demand management
- Sustainability reporting and assurance for digital estates
- Competency frameworks and education for digital sustainability
- Ethics, justice, and inclusion in digital supply chains
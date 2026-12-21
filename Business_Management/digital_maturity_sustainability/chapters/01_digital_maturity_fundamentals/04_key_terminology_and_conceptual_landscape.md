## Key Terminology and Conceptual Landscape


### Purpose and Scope

Digital maturity and sustainability draw on several fields: information systems, organizational change, environmental accounting, and software engineering. Each field uses its own vocabulary, and the same word often means different things in different contexts (for example, "digital sustainability" or "maturity"). This reference builds a shared vocabulary and maps how the main concepts relate.

**Key Points**

- Precise terminology prevents the most common failure in digital programs: treating a tool purchase as an organizational transformation.
- Digital maturity (how well an organization uses digital capabilities) and sustainability (whether that use is environmentally, socially, and economically viable) are separate axes that must be measured separately.
- Many terms are defined differently across frameworks, so always state which definition or standard you are using.

### The Digital Change Vocabulary

| Term | Working Definition | Typical Example |
| --- | --- | --- |
| Digitization | Converting analog information into digital form | Scanning paper records into PDF or image files |
| Digitalization | Using digital technology to change how a process or service operates | Replacing a paper approval routing slip with a workflow system |
| Digital transformation | Organization-wide change in strategy, operating model, culture, and value proposition enabled by digital technology | Redesigning service delivery around online-first channels and shared data |
| Digital readiness | The preconditions for adopting digital capabilities (infrastructure, skills, funding, leadership intent) | Reliable connectivity, trained staff, and an approved budget |
| Digital maturity | The realized degree to which digital capabilities, culture, governance, and data practices are integrated and produce value | A measured position on a staged scale, such as Level 3 of 5 |
| Digital capability | A repeatable organizational ability enabled by technology, such as analytics or automated service delivery | Automated case tracking with audit logs |
| Digital literacy / skills | Individual competence to use, evaluate, and create with digital tools | Staff able to use collaborative and data tools safely |
| Digital divide | Unequal access to or ability to use digital technology among groups or regions | Rural citizens lacking broadband access to online services |
| Digital sovereignty | The capacity of a state or organization to control its data, infrastructure, and technology dependencies | Choosing where data is hosted and who can access it |
| Digital public infrastructure (DPI) | Shared, reusable digital building blocks (identity, payments, data exchange) that many services rely on | National digital identity and interoperable data exchange layers |
| Interoperability | The ability of independent systems to exchange and use information | Two agencies exchanging records through open, documented APIs |
| Technical debt | Accumulated cost of expedient design or implementation choices that make future change harder | Undocumented legacy systems that block integration |
| Vendor lock-in | Dependence on a supplier such that switching is prohibitively costly | Proprietary file formats with no export path |

**Key Points**

- Digitization, digitalization, and transformation form an escalating sequence of scope: data format, then process, then organization.
- Readiness describes potential, while maturity describes achieved and evidenced capability.

### Maturity Model Terminology

A **maturity model** describes an evolutionary path through staged levels of capability so an organization can locate itself and plan improvement.

| Term | Meaning |
| --- | --- |
| Maturity level | A discrete stage on the scale, usually 1 to 5 |
| Dimension | A category assessed independently (strategy, culture, technology, data, governance, sustainability) |
| Capability | A specific measurable ability within a dimension |
| Assessment | The evidence-based process of assigning levels (survey, interview, artifact review, audit) |
| Benchmark | A reference value from peers, standards, or historical baselines |
| Target state | The desired level, justified by strategy rather than by the highest possible score |
| Roadmap | The sequenced plan of initiatives that closes the gap between current and target state |
| Gap analysis | Structured comparison of current and target levels per dimension |

A generic five-level scale, modeled on process-maturity conventions such as CMMI-style staging (level names vary by framework):

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Initial | Ad hoc, person-dependent, undocumented |
| 2 | Managed | Repeatable within teams, basic planning |
| 3 | Defined | Standardized organization-wide, documented processes |
| 4 | Measured | Quantitatively controlled, metrics drive decisions |
| 5 | Optimizing | Continuous, data-driven improvement and innovation |

**Notable framework families** (details, dimensions, and naming vary by publication and version; verify against the current source before citing):

- **CMMI-style process maturity:** staged capability levels for process discipline.
- **MIT Sloan / Capgemini "Digital Masters" model:** a two-axis view of digital capability versus leadership capability, producing four archetypes (commonly described as Beginners, Conservatives, Fashionistas, and Digital Masters).
- **Industry models (for example, TM Forum's Digital Maturity Model):** dimension-based models tailored to a sector.
- **Public-sector indices:** the UN E-Government Development Index (EGDI) combines an online service component, a telecommunications infrastructure component, and a human capital component; the European Commission's Digital Economy and Society Index (DESI) and its successor monitoring under the Digital Decade policy programme track member-state digital progress.

### Sustainability Vocabulary

| Term | Definition |
| --- | --- |
| Sustainable development | Development that meets present needs without compromising the ability of future generations to meet theirs (the Brundtland Commission formulation, 1987) |
| Triple bottom line | Evaluating performance across people, planet, and profit (attributed to Elkington) |
| ESG | Environmental, Social, and Governance criteria used to assess organizational risk and impact |
| SDGs | The 17 UN Sustainable Development Goals, adopted in 2015 with a 2030 horizon |
| Planetary boundaries | A framework of Earth-system limits within which humanity can operate safely |
| Circular economy | An economic model that designs out waste, keeps materials in use, and regenerates natural systems |
| Double materiality | Reporting both how sustainability issues affect the organization and how the organization affects people and the environment |
| Greenwashing | Misleading claims that overstate environmental benefit |
| Net zero | Reducing emissions as far as possible and neutralizing only the unavoidable remainder |
| Carbon neutral | Balancing emissions with removals or offsets; a weaker claim than net zero because offsets can dominate |

**Greenhouse gas accounting (GHG Protocol scopes):**

- **Scope 1:** direct emissions from owned or controlled sources (for example, on-site generators).
- **Scope 2:** indirect emissions from purchased electricity, steam, heat, or cooling. Reported as *location-based* (grid average) or *market-based* (contractual instruments).
- **Scope 3:** all other value-chain emissions (purchased goods such as hardware, cloud services, business travel, product use, end-of-life).

For digital organizations, cloud services and purchased devices commonly fall under Scope 3, and this is often the largest and least-measured portion.

### Where Digital and Sustainability Meet

**Green IT / Sustainable IT** covers reducing the environmental footprint of digital technology itself. **IT for sustainability** (or "digital for green") covers using digital technology to reduce impacts elsewhere. The European policy phrase **twin transition** describes pursuing digital and green transitions together.

**Hilty-style effect levels** classify impacts of ICT:

1. **First-order (life-cycle) effects:** impacts from producing, using, and disposing of hardware and infrastructure.
2. **Second-order (enabling) effects:** impacts from changes in other processes enabled by ICT (for example, remote work reducing commuting).
3. **Third-order (systemic) effects:** long-term structural changes, including **rebound effects**, where efficiency gains lower cost and increase total consumption (a Jevons-paradox-type pattern).

**Environmental metrics for digital systems:**

| Metric | Definition | Notes |
| --- | --- | --- |
| PUE (Power Usage Effectiveness) | Total facility energy divided by IT equipment energy | Ideal value approaches 1.0; standardized in ISO/IEC 30134-2 |
| WUE (Water Usage Effectiveness) | Site water use per unit of IT energy (L/kWh) | Ignores water used in upstream electricity generation unless stated |
| CUE (Carbon Usage Effectiveness) | CO₂e emitted per unit of IT energy | Depends heavily on grid mix |
| Carbon intensity | Emissions per kWh of electricity (gCO₂e/kWh) | Varies by region and time of day |
| Embodied carbon | Emissions from manufacturing, transport, and disposal of hardware | Frequently dominates for devices with short lifetimes |
| Operational carbon | Emissions from energy consumed during use | Addressed by efficiency and clean energy |
| SCI (Software Carbon Intensity) | Emissions rate of software per functional unit | Specification from the Green Software Foundation; published as ISO/IEC 21031 (verify the current edition) |

The SCI formula is:

$$SCI = ((E \times I) + M) \text{ per } R$$

where $E$ is energy consumed by the software (kWh), $I$ is the location-based carbon intensity of that energy (gCO₂e/kWh), $M$ is embodied emissions amortized to the software, and $R$ is the functional unit (for example, per API request or per user).

The PUE formula is:

$$PUE = \frac{E_{facility}}{E_{IT}}$$

**A warning on the word "sustainability" in digital contexts.** It carries at least three meanings, and they are often conflated:

- **Environmental sustainability** of digital systems (energy, carbon, e-waste).
- **Long-term viability** of digital assets and services (digital preservation, maintainability, open standards, funding continuity).
- **Multidimensional sustainability design** (the Karlskrona Manifesto treats individual, social, economic, technical, and environmental dimensions of software systems).

### Conceptual Landscape

(svg_diagram) The Venn diagram below shows the two concept families and their intersection.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="100%" role="img">
<title>Conceptual Landscape of Digital Maturity and Sustainability (svg_diagram)</title>
<text x="400" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Conceptual Landscape (svg_diagram)</text>
<circle cx="300" cy="240" r="170" fill="#3b82f6" fill-opacity="0.25" stroke="#3b82f6" stroke-width="2" />
<circle cx="500" cy="240" r="170" fill="#22c55e" fill-opacity="0.25" stroke="#22c55e" stroke-width="2" />
<text x="235" y="130" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Digital Maturity</text>
<text x="235" y="185" text-anchor="middle" font-size="12" fill="currentColor">Digitization</text>
<text x="235" y="210" text-anchor="middle" font-size="12" fill="currentColor">Digitalization</text>
<text x="235" y="235" text-anchor="middle" font-size="12" fill="currentColor">Digital transformation</text>
<text x="235" y="260" text-anchor="middle" font-size="12" fill="currentColor">Capabilities and culture</text>
<text x="235" y="285" text-anchor="middle" font-size="12" fill="currentColor">Maturity models</text>
<text x="565" y="130" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Sustainability</text>
<text x="565" y="185" text-anchor="middle" font-size="12" fill="currentColor">ESG and SDGs</text>
<text x="565" y="210" text-anchor="middle" font-size="12" fill="currentColor">GHG Scopes 1 to 3</text>
<text x="565" y="235" text-anchor="middle" font-size="12" fill="currentColor">Circular economy</text>
<text x="565" y="260" text-anchor="middle" font-size="12" fill="currentColor">Planetary boundaries</text>
<text x="565" y="285" text-anchor="middle" font-size="12" fill="currentColor">Double materiality</text>
<text x="400" y="165" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Twin transition</text>
<text x="400" y="195" text-anchor="middle" font-size="12" fill="currentColor">Sustainable IT</text>
<text x="400" y="220" text-anchor="middle" font-size="12" fill="currentColor">IT for sustainability</text>
<text x="400" y="245" text-anchor="middle" font-size="12" fill="currentColor">Green software</text>
<text x="400" y="270" text-anchor="middle" font-size="12" fill="currentColor">Rebound effects</text>
<text x="400" y="295" text-anchor="middle" font-size="12" fill="currentColor">PUE, SCI</text>
</svg>

The following flow shows how the change vocabulary feeds an assessment cycle, with sustainability criteria applied at each decision point:

```mermaid
flowchart LR
    A[Digitization] --> B[Digitalization]
    B --> C[Digital Transformation]
    C --> D[Maturity Assessment]
    D --> E[Gap Analysis and Roadmap]
    E --> F[Implementation]
    F --> G[Measurement and Benchmarking]
    G --> D
    S[Sustainability Criteria] --> D
    S --> E
    S --> F
    F --> H[Sustainability Outcomes]
```

### Example: Scoring Maturity and Computing Two Sustainability Metrics

The maturity score is a weighted average of dimension scores $s_i$ with weights $w_i$ that sum to 1:

$$D = \sum_{i} w_i s_i, \quad \sum_{i} w_i = 1$$

**Example**

```python
LEVELS = {1: "Initial", 2: "Managed", 3: "Defined", 4: "Measured", 5: "Optimizing"}

# dimension: (score 1-5, weight)
dimensions = {
    "Strategy":       (3, 0.25),
    "Culture":        (2, 0.20),
    "Technology":     (4, 0.20),
    "Data":           (3, 0.20),
    "Sustainability": (2, 0.15),
}
assert abs(sum(w for _, w in dimensions.values()) - 1.0) < 1e-9

maturity = sum(score * weight for score, weight in dimensions.values())
level = int(maturity + 0.5)  # nearest level
weakest = min(dimensions, key=lambda k: dimensions[k][0])

def pue(total_facility_kwh, it_equipment_kwh):
    return total_facility_kwh / it_equipment_kwh

def sci(energy_kwh, intensity_g_per_kwh, embodied_g):
    # Per functional unit R (here: one request)
    return energy_kwh * intensity_g_per_kwh + embodied_g

print(f"Weighted maturity score: {maturity:.2f}")
print(f"Nearest level: {level} ({LEVELS[level]})")
print(f"Weakest dimension: {weakest}")
print(f"PUE: {pue(1500, 1000):.2f}")
print(f"SCI: {sci(0.002, 400, 0.05):.3f} gCO2e per request")
```

**Output**



```
Weighted maturity score: 2.85
Nearest level: 3 (Defined)
Weakest dimension: Culture
PUE: 1.50
SCI: 0.850 gCO2e per request
```

The input numbers are illustrative. Real energy, grid intensity, and embodied-carbon values depend on hardware, region, time, and measurement method, and results will vary. A weighted average can hide a weak dimension; a common practice is to add a floor rule (for example, no overall level above the lowest dimension plus one).

### Common Pitfalls

- **Conflating terms:** calling a scanning project "digital transformation" sets expectations the project cannot meet.
- **Tool-centric maturity:** scoring only technology while ignoring governance, skills, and culture.
- **Assuming digital equals green:** digitalization can increase energy use and e-waste; second-order savings are not automatic.
- **Ignoring embodied carbon:** optimizing energy while shortening hardware lifetimes can raise total footprint.
- **Ignoring rebound effects:** efficiency gains that reduce cost may increase total consumption.
- **Chasing the top level:** the target state should be justified by strategy, not by maximal scores.
- **Unverifiable claims:** publishing carbon or maturity claims without a stated boundary, method, and data source invites greenwashing accusations.
- **Regulatory assumptions:** sustainability reporting requirements (for example, the EU CSRD and its standards) have been subject to revision. Verify current scope and timelines before relying on them.

### Quick Reference Glossary

| Term | One-Line Meaning |
| --- | --- |
| Baseline | The measured starting point against which change is judged |
| Data governance | Policies, roles, and controls for managing data quality, access, and lifecycle |
| Digital preservation | Practices ensuring long-term accessibility of digital information |
| Digital twin | A synchronized virtual representation of a physical asset or system |
| E-waste | Discarded electrical and electronic equipment |
| FAIR data | Findable, Accessible, Interoperable, Reusable data principles |
| Open standard | A publicly documented specification enabling independent implementation |
| Right to repair | Policy and design principle enabling repair and extended device life |
| Location-based vs market-based | Two methods for Scope 2 accounting using grid average versus contractual energy sourcing |
| Materiality | The significance of an issue to stakeholders or financial outcomes |

### Conclusion

A clear vocabulary is the foundation of credible digital maturity and sustainability work. Digitization, digitalization, and transformation describe increasing scope of change. Maturity models describe how well capabilities are integrated. Sustainability terms describe whether the resulting system is environmentally and socially viable. The two families intersect in the twin transition, where the central discipline is measuring both the footprint of digital systems and the benefit they enable, while guarding against rebound effects and unsupported claims.

**Related Topics**

- Digital maturity model architecture and dimension design
- Assessment methods: surveys, evidence-based audits, and benchmarking
- GHG Protocol Scope 3 accounting for cloud and hardware
- Software Carbon Intensity measurement in practice
- Carbon-aware computing and workload scheduling
- Circular IT: hardware lifecycle, refurbishment, and e-waste management
- Digital public infrastructure and interoperability standards
- Sustainability reporting frameworks (CSRD/ESRS, ISSB, GRI)
- Rebound effects and systemic impact assessment
- Roadmap planning and target-state definition
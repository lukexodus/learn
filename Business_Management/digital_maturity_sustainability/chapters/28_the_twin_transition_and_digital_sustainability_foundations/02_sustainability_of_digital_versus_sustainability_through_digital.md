## Sustainability of Digital versus Sustainability through Digital


### Introduction and Scope

Two phrases are often used interchangeably, but they describe different relationships between technology and sustainability:

- **Sustainability *of* digital** (also called Green IT, green ICT, or sustainable digital) is about the environmental and social footprint of digital technology itself: its energy, water, materials, emissions, and waste across the life cycle.
- **Sustainability *through* digital** (also called Green by IT, digital for sustainability, or ICT-enabled sustainability) is about using digital technology to reduce impacts in other systems, such as energy, buildings, transport, industry, agriculture, and finance.

These are the two directions of the **twin transition**, the coordinated pursuit of the green and digital transitions so that each supports the other. An organization can do well on one and badly on the other. A firm with an efficient, renewable-powered data centre that sells no sustainability-enabling products has strong sustainability *of* digital and little sustainability *through* digital. A firm with advanced analytics for supply-chain decarbonisation running on carbon-intensive, short-lived hardware has the reverse. Digital sustainability maturity requires assessing both lenses and the net result between them.

This reference covers terminology, the conceptual models that separate the two, the footprint side, the enablement side, how the two interact (including rebound and growth effects), measurement standards, a maturity view, and a worked numerical example.

**Key Points**

- *Of* digital is a **footprint** problem and is largely within an organization's direct control. *Through* digital is a **handprint** (enablement) claim and depends on adoption, behaviour, and system boundaries.
- Both can be true at once: digital technology is growing in resource use while also offering emissions-reduction potential elsewhere. Neither cancels the other automatically.
- Enablement claims are scenario-based and conditional, whereas footprint data are increasingly measured and reported.
- Efficiency gains per unit of digital work do not guarantee lower absolute footprint, because growth in activity can outpace them.
- Mature organizations reduce their own footprint first (a precondition for credibility), then pursue verified enablement with explicit boundaries and rebound assumptions.

---

### Terminology and Conceptual Framing

| Concept | Meaning | Alternative terms |
| --- | --- | --- |
| Sustainability of digital | Reducing the environmental and social impacts of digital products, infrastructure, and services | Green IT, Green ICT, sustainable ICT, sustainability *in* IT, digital footprint reduction |
| Sustainability through digital | Applying digital technology to improve sustainability performance of non-digital or other systems | Green by IT, ICT for sustainability, digital for green, enablement effect, digital handprint |
| Footprint | Adverse impact caused by an entity's activities and products | Carbon footprint, material footprint, water footprint |
| Handprint | Beneficial impact an entity helps create in other systems, net of its own footprint | Positive impact, avoided emissions (when expressed in emissions terms) |
| Avoided emissions | Estimated emissions that would have occurred without a product or service, relative to a stated baseline | Enabled emissions, Scope 4 (informal term, not part of the GHG Protocol standard) |
| Rebound effect | Savings partly or fully offset by induced additional consumption or activity | Jevons paradox (strong case) |
| Dematerialisation | Replacing physical products or travel with digital services | Substitution effect |

**Terminology caution.** The phrase "digital sustainability" is also used in some literature to mean the long-term viability and preservation of digital artefacts and ecosystems, which is a different meaning. Define the term explicitly in any assessment.

#### Three Orders of Effect

A widely used framework from ICT-for-sustainability research, commonly attributed to Hilty and Aebischer as the Life cycle, Enabling, and Structural effects (LES) model and related to earlier first-, second-, and third-order effect models, separates impacts into three levels:

| Order | Name | What it covers | Lens |
| --- | --- | --- | --- |
| 1 | Life-cycle (direct) effects | Production, use, and disposal of ICT hardware, networks, and data centres | Sustainability *of* digital |
| 2 | Enabling (application) effects | Optimisation, substitution, monitoring, and coordination of other processes | Sustainability *through* digital |
| 3 | Structural (systemic) effects | Long-term changes to consumption patterns, economic structure, and behaviour, including rebound | Both, often the least understood |

(svg_diagram) The following figure shows the two lenses and how they combine into a net outcome.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>Two Lenses on Digital Sustainability (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Two Lenses on Digital Sustainability (svg_diagram)</text>
<rect x="30" y="60" width="320" height="180" rx="12" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="190" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Sustainability OF digital</text>
<text x="190" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">(footprint)</text>
<text x="190" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Energy, water, raw materials</text>
<text x="190" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Embodied emissions, e-waste</text>
<text x="190" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Levers: efficiency, clean power,</text>
<text x="190" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">utilisation, longevity, circularity</text>
<text x="190" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Control: high | Evidence: measurable</text>
<rect x="410" y="60" width="320" height="180" rx="12" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="570" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Sustainability THROUGH digital</text>
<text x="570" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">(handprint)</text>
<text x="570" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Substitution and optimisation</text>
<text x="570" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Transparency, forecasting, coordination</text>
<text x="570" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Levers: adoption, scale, governance,</text>
<text x="570" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">incentives, data quality</text>
<text x="570" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Control: partial | Evidence: scenario-based</text>
<text x="380" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#374151">vs</text>
<rect x="130" y="300" width="500" height="70" rx="12" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="380" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Net outcome</text>
<text x="380" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Handprint minus footprint, adjusted for rebound, boundaries, growth</text>
<line x1="190" y1="242" x2="300" y2="296" stroke="#374151" stroke-width="3" marker-end="url(#lens-arrow)" />
<line x1="570" y1="242" x2="460" y2="296" stroke="#374151" stroke-width="3" marker-end="url(#lens-arrow)" />
</svg>

---

### Sustainability of Digital

#### Footprint Dimensions

| Dimension | Main sources | Notes |
| --- | --- | --- |
| Electricity use | Servers, storage, networking, cooling, end-user devices | Use-phase emissions depend on grid carbon intensity |
| Embodied emissions | Manufacturing of chips, servers, devices, network equipment, buildings | Often dominant for end-user devices; share varies by device and study [Unverified: confirm per product category] |
| Water | Evaporative cooling, electricity generation, semiconductor fabrication | Highly location-dependent |
| Raw materials | Critical raw materials, metals, rare earth elements | Supply-chain, mining, and geopolitical risks |
| Electronic waste | Short device lifetimes, low collection and recycling rates | Hazardous substances and lost resource value |
| Local grid and land impacts | Concentrated data centre load, land use | Local effects can be larger than global shares suggest |
| Social supply-chain impacts | Labour conditions, conflict minerals, informal recycling | Part of the "social" side of sustainability |

#### Scale: Selected Evidence

- **Data centre electricity.** Data centres used about 415 TWh in 2024, around 1.5% of world electricity, and their consumption has grown about 12% per year since 2017, more than four times faster than total electricity use. The IEA projects consumption to more than double to roughly 945 TWh by 2030, with an uncertainty range for 2035 spanning 700 to 1,700 TWh across its cases. AI is expected to be the most significant driver of this increase. Local impacts can be far larger than the global share suggests because data centres cluster geographically. [energy and ai key findings from the iea +2](https://www.nsenergybusiness.com/analysis/energy-and-ai-key-findings-from-the-iea/)
- **Digital companies' emissions.** The ITU and World Benchmarking Alliance reported that emissions of 166 digital companies contributed 0.8% of global energy-related emissions in 2023, and that four leading AI-focused companies saw operational emissions rise by 150% on average since 2020. Scope 3 made up the largest share, about 84% of reported emissions among companies that provided data. The same coverage reported that these companies consumed an estimated 581 TWh of electricity in 2023, about 2.1% of global electricity use. [Tech sector emissions, energy use grow with rise of AI: Report +2](https://www.wam.ae/en/article/bk18uns-tech-sector-emissions-energy-use-grow-with-rise-ai)
- **E-waste.** A record 62 billion kg of e-waste was generated in 2022, and 22.3% was documented as formally collected and recycled in an environmentally sound manner. The UN Global E-waste Monitor 2024 projects 82 million tonnes by 2030, with generation rising about five times faster than documented recycling. [itu](https://www.itu.int/en/ITU-D/Environment/Pages/Publications/The-Global-E-Waste-Monitor-2024.aspx)[indiaenvironmentportal](https://indiaenvironmentportal.org.in/reports-and-documents/the-global-e-waste-monitor-2024)

Different sources use different boundaries (data centres only, digital companies, or the full ICT sector including devices and networks), so figures are not directly comparable. Treat them as indicators of scale and direction.

#### Footprint Decomposition

The annual footprint of a digital service or estate can be decomposed as:

$$F = F_{op} + F_{emb} + F_{eol}$$

where $F_{op}$ is the operational (use-phase) footprint, $F_{emb}$ is the amortised embodied footprint from manufacturing and transport, and $F_{eol}$ is the end-of-life footprint. Operational emissions are:

$$F_{op} = \sum_{j} E_j \times I_j$$

where $E_j$ is electricity use (kWh) at site or time slot $j$ and $I_j$ is the corresponding grid carbon intensity (kg $CO_2e$ per kWh). Embodied emissions amortised over a device's life are:

$$F_{emb} = \frac{M}{L} \times t \times \frac{1}{U}$$

where $M$ is total embodied emissions of the hardware, $L$ is its useful lifetime, $t$ is the assessment period, and $U \in (0, 1]$ is the average utilisation, which assigns embodied emissions to useful work rather than idle capacity. Low utilisation and short lifetimes both raise embodied emissions per unit of useful output.

#### Standard Metrics

| Metric | Definition | Reference |
| --- | --- | --- |
| Power Usage Effectiveness | $PUE = E_{facility} / E_{IT}$ | ISO/IEC 30134 series |
| Water Usage Effectiveness | $WUE = W_{site} / E_{IT}$ (litres per kWh) | ISO/IEC 30134 series |
| Energy Reuse Factor | $ERF = E_{reuse} / E_{facility}$ | ISO/IEC 30134 series |
| Software Carbon Intensity | $SCI = ((E \times I) + M) \text{ per } R$ | Green Software Foundation; ISO/IEC 21031 |
| GHG inventory | Scope 1, 2, and 3 accounting | GHG Protocol; ISO 14064-1 |
| ICT sector assessment methods | Method for ICT sector emissions assessment and trajectories | ITU-T L.1450 and L.1470 (confirm current editions) |
| Life cycle assessment | Cradle-to-grave impact assessment | ISO 14040 and 14044 |

In the SCI formula, $E$ is the energy used by the software, $I$ is the carbon intensity of that electricity, $M$ is the embodied emissions apportioned to the software, and $R$ is the functional unit (for example, per request or per user).

#### Reduction Levers

| Lever | Mechanism | Caveat |
| --- | --- | --- |
| Efficient hardware and architecture | Lower energy per unit of work | Efficiency can increase total demand (rebound) |
| High utilisation and consolidation | Fewer idle servers; lower embodied emissions per unit of output | Requires workload management and capacity planning |
| Renewable and low-carbon electricity | Lower $I$ | Accounting method matters: location-based versus market-based, annual versus hourly matching |
| Carbon-aware scheduling | Shift flexible workloads in time or location to lower $I$ | Needs time-varying intensity data and workload flexibility |
| Cooling and heat reuse | Lower PUE, WUE; use waste heat | Depends on local heat demand and infrastructure |
| Software and model efficiency | Efficient algorithms, right-sized AI models, caching, data minimisation | Benefits depend on measuring actual use |
| Device longevity and repair | Longer $L$ reduces annualised embodied emissions | Requires design, software support, and repair access |
| Circular procurement | Refurbished equipment, take-back, certified recycling | Data security and quality assurance needs |
| Procurement criteria | Specify energy, repairability, and disclosure requirements | Effective only when verified |

---

### Sustainability through Digital

#### Mechanisms of Enablement

| Mechanism | Description | Example |
| --- | --- | --- |
| Substitution (dematerialisation) | Digital services replace physical goods or travel | Remote collaboration instead of travel; digital documents |
| Optimisation | Sensing and control reduce waste in operations | Building energy management, route optimisation, predictive maintenance |
| Transparency and measurement | Data makes impacts visible and verifiable | Smart metering, emissions monitoring, traceability, digital product passports |
| Coordination | Digital platforms align supply and demand | Smart grids, demand response, shared mobility |
| Forecasting and adaptation | Models predict risks and improve decisions | Weather and flood forecasting, yield prediction, methane leak detection |
| Enabling circular models | Tracking and platforms support reuse and product-as-a-service | Asset tracking, resale platforms, remanufacturing logistics |
| Accelerated innovation | Simulation and data analysis speed up R&D | Materials discovery, digital twins for design |

#### Sector Illustrations

| Sector | Digital application | Typical sustainability outcome |
| --- | --- | --- |
| Energy | Smart grids, forecasting of renewables, demand flexibility | Higher renewable integration, reduced curtailment |
| Buildings | Sensors, building management systems, analytics | Lower heating, cooling, and electricity use |
| Transport and logistics | Fleet routing, load matching, intermodal planning | Fuel savings, fewer empty trips |
| Manufacturing | Process control, predictive maintenance, energy monitoring | Less scrap and lower energy per unit |
| Agriculture | Precision application of water, fertiliser, and pesticide | Input reduction and lower runoff |
| Environmental monitoring | Remote sensing, IoT, Earth-system digital twins | Better evidence for policy and adaptation |
| Finance and disclosure | Digital reporting, data lineage, automated assurance | Comparable, auditable sustainability information |

#### What the Evidence Says

Enablement estimates are mostly modelled rather than measured. The IEA's 2025 analysis of AI and energy illustrates this:

- The IEA estimates that adopting existing AI applications in end-use sectors could reduce emissions by 1,400 Mt of CO2 in 2035 under its Widespread Adoption Case. [iea](https://iea.org/reports/energy-and-ai/ai-and-climate-change)
- It frames this as roughly 5% of energy-related emissions in 2035, far larger than data-centre emissions but far smaller than what climate goals require. [Axios](https://www.axios.com/2025/04/10/ai-climate-change-report)
- The IEA stresses that there is currently no momentum ensuring such widespread adoption, and that rebound effects (for example, modal shifts away from public transport toward autonomous cars) could negate savings. [iea](https://iea.org/reports/energy-and-ai/ai-and-climate-change)

The lesson for practitioners is that enablement potential is conditional. It becomes real only with adoption, supportive incentives, regulation, and a clean enough electricity supply. Critics note that future savings do not cancel emissions released in the meantime. Supporters argue that ignoring enablement undervalues the sector's potential to help decarbonise heavier-emitting industries. Both points have merit and depend on the specific application and context.

#### Conditions for Credible Enablement

| Condition | Why it matters |
| --- | --- |
| Explicit baseline and counterfactual | Avoided emissions are defined relative to what would have happened otherwise |
| Defined system boundary | Include the footprint of the digital solution itself |
| Rebound assessment | Savings may induce additional activity |
| Verification | Measured data and independent review increase credibility |
| Separate reporting of avoided emissions | Avoided emissions are not subtracted from inventories under the GHG Protocol (see WBCSD avoided-emissions guidance; [Unverified: check current edition]) |
| Attribution rules | Several actors often contribute to one saving, so claims can be double counted |
| Adoption and behaviour | A deployed tool with no behavioural change produces no saving |

---

### Interplay: When the Two Lenses Meet

#### Net Effect Model

A digital solution's net benefit combines both lenses:

$$N = A(1 - r) - F$$

where $A$ is gross avoided emissions in the target system, $r$ is the rebound rate ($0 \le r \le 1$ for this simplified form), and $F$ is the digital solution's own footprint from the decomposition above. The enablement ratio and break-even rebound rate are:

$$ER = \frac{A(1 - r)}{F}, \qquad r^{*} = 1 - \frac{F}{A}$$

Lowering $F$ (sustainability *of* digital) directly widens the safety margin $r^{*}$ for enablement claims (sustainability *through* digital). The two lenses are therefore complementary: greening the digital estate makes enablement claims more robust.

#### Growth versus Efficiency

Footprint is the product of activity and intensity:

$$F = Q \times e$$

where $Q$ is the volume of digital activity (requests, compute hours, data stored) and $e$ is the footprint per unit. In growth-rate terms, the annual change in footprint is:

$$g_F = (1 + g_Q)(1 + g_e) - 1$$

where $g_Q$ is activity growth and $g_e$ is the change in intensity (negative when efficiency improves). Efficiency alone lowers the footprint only when intensity falls faster than activity grows. For example, with 25% annual activity growth and a 10% annual intensity improvement, $g_F = 1.25 \times 0.90 - 1 = 12.5\%$ per year, so absolute footprint still rises. The observed data-centre trend (about 12% annual electricity growth since 2017, cited above) shows how this dynamic can play out at sector scale, although that figure is an observed outcome, not a result of this specific calculation.

#### Comparison Table

| Aspect | Sustainability of digital | Sustainability through digital |
| --- | --- | --- |
| Question | How large is the footprint of our digital estate? | What impact reduction does our digital solution create elsewhere? |
| Boundary | Organization and supply chain (Scope 1, 2, 3) | Customer or system boundary, outside the organization |
| Evidence type | Metered, inventoried, increasingly audited | Modelled, counterfactual, often unverified |
| Control | High | Partial, depends on users and context |
| Main risk | Growth outpaces efficiency | Overstated claims, double counting, rebound |
| Key metrics | PUE, WUE, ERF, SCI, e-waste rate, Scope 3 | Avoided emissions, enablement ratio, adoption rate |
| Typical owner | IT, procurement, facilities, sustainability | Product, operations, business units, customers |
| Failure mode | "Greenwashing by renewable claims" | "Enablement washing" |

#### Four Organizational Profiles

| Profile | Footprint management | Enablement | Assessment |
| --- | --- | --- | --- |
| Laggard | Weak | Weak | No coherent strategy |
| Efficient but passive | Strong | Weak | Credible footprint, missed leverage |
| Enabler with unmanaged footprint | Weak | Strong | Claims vulnerable to scrutiny |
| Integrated | Strong | Strong | Net-positive claims defensible |

```mermaid
flowchart TD
    A["Digital initiative proposed"] --> B["Measure own footprint: energy, embodied, water, e-waste"]
    B --> C{"Footprint managed and reported?"}
    C -->|"No"| D["Reduce footprint first: utilisation, clean power, longevity"]
    D --> B
    C -->|"Yes"| E["Define enablement claim, baseline, and boundary"]
    E --> F["Estimate gross avoided emissions A"]
    F --> G["Assess rebound r and attribution"]
    G --> H["Compute net N = A(1-r) - F"]
    H --> I{"Net positive under plausible r?"}
    I -->|"No"| J["Redesign, rescope, or decline"]
    I -->|"Yes"| K["Deploy, monitor, verify, report separately"]
    K --> L["Review growth effects and update estimates"]
    L --> B
```

---

### Policy and Standards Context

| Instrument or standard | Lens | Relevance |
| --- | --- | --- |
| EU Energy Efficiency Directive (EU) 2023/1791 and Delegated Regulation (EU) 2024/1364 | Of digital | Data centre energy and sustainability reporting |
| EU data centre rating scheme (proposed) | Of digital | Transparency on energy and water use; verify legislative status |
| Ecodesign for Sustainable Products Regulation (EU) 2024/1781 | Of digital and through digital | Product requirements and a digital product passport that itself uses digital data carriers |
| Right-to-repair and WEEE rules | Of digital | Device longevity and e-waste |
| Corporate Sustainability Reporting Directive (EU) 2022/2464 | Both | Disclosure of footprint and, potentially, enabling products and services |
| ITU-T L-series and ISO/IEC 30134, 21031 | Of digital | Measurement methods and metrics |
| GHG Protocol and ISO 14064 | Both | Inventories; avoided emissions reported separately |
| Global Digital Compact (UN, 2024) | Both | International framing of digital cooperation and sustainable development |

[Unverified] The status, scope, and dates of several instruments (especially proposed or recently amended acts) change frequently, so check official sources before relying on them for compliance.

---

### Maturity View of the Two Lenses

[Inference] The levels below are an illustrative synthesis for assessment design, not a standardized scale.

| Level | Sustainability of digital | Sustainability through digital |
| --- | --- | --- |
| 1 Initial | No footprint data; ad hoc purchasing | Informal claims, no baseline |
| 2 Managed | Basic energy and e-waste tracking; some policies | Isolated pilots with local savings estimates |
| 3 Defined | Scope 1-3 inventory of digital estate; PUE and utilisation targets; procurement criteria | Standard method for enablement estimates; boundaries and baselines documented |
| 4 Quantitatively managed | Near-real-time metering; carbon-aware operations; SCI per service | Measured savings with rebound assessment; net ratio tracked |
| 5 Optimizing | Absolute science-aligned reduction trajectory; circular hardware lifecycle | Verified, independently reviewed net-positive portfolio; feedback into product design |

A balanced assessment reports both scores separately rather than averaging them, since a high score on one lens should not offset a low score on the other (ordinal levels should not be averaged without justification).

---

### Practical Example: Footprint, Enablement, and Growth

The script computes three things for a hypothetical service: its footprint before and after efficiency and carbon-aware measures, the net effect of an enablement claim under two rebound assumptions, and the interaction of growth and efficiency. All values are illustrative. Real analyses require measured data, sourced emission factors, and documented boundaries, and results will vary with methodology.

**Example**

```python
# Part A: sustainability OF digital (SCI-style footprint)
REQ_K = 40_000  # functional unit: thousands of requests per year

base = {"energy_kwh": 180_000, "intensity": 0.45, "embodied_kg": 25_000}
opt = {"energy_kwh": 144_000, "intensity": 0.36, "embodied_kg": 25_000}


def footprint_kg(p):
    return p["energy_kwh"] * p["intensity"] + p["embodied_kg"]


def sci(p, requests_k):
    return footprint_kg(p) / requests_k


fb, fo = footprint_kg(base), footprint_kg(opt)
print("Part A: sustainability of digital")
print(f"Baseline: footprint={fb/1000:.2f} t CO2e, SCI={sci(base, REQ_K):.2f} kg CO2e per 1,000 requests")
print(f"Optimised: footprint={fo/1000:.2f} t CO2e, SCI={sci(opt, REQ_K):.2f} kg CO2e per 1,000 requests")
print(f"Footprint reduction: {(fb - fo) / fb:.1%}")

# Part B: sustainability THROUGH digital (net effect with rebound)
GROSS_AVOIDED_T = 220.0


def net_effect(a, r, f):
    return a * (1 - r) - f


f_base_t, f_opt_t = fb / 1000, fo / 1000
print(f"Part B: sustainability through digital (gross avoided = {GROSS_AVOIDED_T:.1f} t CO2e)")
for r in (0.25, 0.60):
    nb = net_effect(GROSS_AVOIDED_T, r, f_base_t)
    no = net_effect(GROSS_AVOIDED_T, r, f_opt_t)
    print(f"r={r:.0%}: net (baseline)={nb:.1f} t, net (optimised)={no:.1f} t")

print(f"Break-even rebound (baseline): {1 - f_base_t / GROSS_AVOIDED_T:.1%}")
print(f"Break-even rebound (optimised): {1 - f_opt_t / GROSS_AVOIDED_T:.1%}")

# Part C: growth versus efficiency
g_q, eff_gain, years = 0.25, 0.10, 5
workload = (1 + g_q) ** years
efficiency = (1 - eff_gain) ** years
energy = workload * efficiency
print("Part C: growth versus efficiency")
print(f"Annual energy growth: {(1 + g_q) * (1 - eff_gain) - 1:.1%}")
print(f"Workload after {years} years: {workload:.2f}x")
print(f"Efficiency factor after {years} years: {efficiency:.2f}x")
print(f"Energy after {years} years: {energy:.2f}x")
```

**Output**

```text
Part A: sustainability of digital
Baseline: footprint=106.00 t CO2e, SCI=2.65 kg CO2e per 1,000 requests
Optimised: footprint=76.84 t CO2e, SCI=1.92 kg CO2e per 1,000 requests
Footprint reduction: 27.5%
Part B: sustainability through digital (gross avoided = 220.0 t CO2e)
r=25%: net (baseline)=59.0 t, net (optimised)=88.2 t
r=60%: net (baseline)=-18.0 t, net (optimised)=11.2 t
Break-even rebound (baseline): 51.8%
Break-even rebound (optimised): 65.1%
Part C: growth versus efficiency
Annual energy growth: 12.5%
Workload after 5 years: 3.05x
Efficiency factor after 5 years: 0.59x
Energy after 5 years: 1.80x
```

**Interpretation:**

- **Part A:** Combining a 20% energy reduction with a 20% lower effective grid intensity (through renewable sourcing and carbon-aware scheduling) cuts the footprint by 27.5%. The reductions compound because energy and intensity multiply.
- **Part B:** At 60% rebound, the enablement claim is a net burden with the baseline footprint (-18.0 t) but a small net benefit once the footprint is reduced (+11.2 t). Greening the digital estate widens the break-even rebound from 51.8% to 65.1%, which shows how the two lenses reinforce each other.
- **Part C:** Even with 10% annual efficiency gains, 25% annual growth leaves energy use 1.80 times higher after five years. Per-unit efficiency does not guarantee absolute reductions.

---

### Common Pitfalls and Anti-Patterns

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating enablement as an offset for own footprint | Footprint grows unaddressed | Report footprint and avoided emissions separately; reduce footprint on its own merits |
| Claiming gross avoided emissions without rebound | Overstated benefit | Include rebound and uncertainty ranges |
| Ignoring embodied emissions and e-waste | Understated footprint | Include hardware life cycle and utilisation |
| Relying on market-based renewable claims alone | Weak link to actual grid impact | Report location-based figures too; improve temporal and geographic matching |
| Intensity-only reporting | Absolute growth hidden | Report absolute totals alongside intensity metrics |
| Double counting avoided emissions across partners | Inflated sector claims | Define attribution rules |
| Comparing figures with different boundaries | Misleading conclusions | State boundaries, years, and methods |
| Using digital for its own sake | Added footprint without sustainability benefit | Require a measurable sustainability case before deployment |
| Treating the two lenses as opposites | Missed synergies | Assess both and manage the net |

---

**Conclusion**

Sustainability *of* digital and sustainability *through* digital are distinct but interdependent. The first is a footprint problem that organizations can measure and manage directly, with the main levers being efficiency, clean electricity, utilisation, longevity, and circularity. The second is an enablement opportunity whose size is conditional on adoption, baselines, rebound, and governance, and the best available estimates are scenario-based. Growth in digital activity, driven in particular by data-intensive and AI workloads, can outpace per-unit efficiency, so absolute footprint needs monitoring. Credible practice reports both lenses separately, quantifies the net effect with explicit boundaries and rebound assumptions, and recognises that greening the digital estate strengthens the case for enablement claims.

---

**Related Topics**

- Hilty and Aebischer's LES (life cycle, enabling, structural effects) model
- Software Carbon Intensity (ISO/IEC 21031) and carbon-aware computing
- Data centre metrics: PUE, WUE, CUE, ERF (ISO/IEC 30134 series)
- GHG Protocol Scope 3 for ICT products and services
- Avoided emissions accounting and attribution methods
- Rebound effects and the Jevons paradox in digital services
- AI energy use, model efficiency, and sustainable AI practices
- Electronic waste, extended producer responsibility, and right to repair
- Digital product passports and traceability data
- ITU-T L-series methodologies for ICT sector emissions
- Critical raw materials and semiconductor supply-chain sustainability
- Digital for the SDGs and the Global Digital Compact
- Sustainability and digital maturity assessment design
- Twin transition indicators and policy monitoring
## ICT for Sustainability Research (Life Cycle, Enabling and Systemic Effects)


### Introduction and Scope

**ICT for Sustainability (ICT4S)** is an interdisciplinary research field that studies how information and communication technology (ICT) affects sustainable development, both positively and negatively, and how ICT can be designed and used to support sustainability. Its defining contribution is a **layered view of impacts**. Instead of asking only "how much energy does IT use?" or only "what can digital tools save?", it separates three kinds of effect that differ in mechanism, scale, time horizon, and measurability:

| Level | Name | Core question |
| --- | --- | --- |
| L | **Life cycle effects** | What are the direct impacts of producing, using, and disposing of ICT itself? |
| E | **Enabling effects** | What changes occur in other processes because ICT is applied to them? |
| S | **Structural (systemic) effects** | What long-term changes to economy, consumption patterns, and society follow from widespread ICT use? |

This framework is called the **LES model** (Life-cycle, Enabling, Structural effects) and is associated with Lorenz Hilty and Bernard Aebischer. It builds on earlier "three-levels" or first-, second-, and third-order effect models. It is widely used to organise assessment, avoid double counting, and expose the gap between technical potential and realised net benefit.

**Key Points**

- The LES model separates **sustainability *in* ICT** (Level L) from **sustainability *by* ICT** (Levels E and S). Research that reports only one level can give a misleading picture.
- Life cycle effects are the most measurable. Enabling effects are usually modelled against counterfactual baselines. Structural effects are the hardest to quantify and often dominate the sign of the net result.
- Rebound (induced demand) is the central mechanism linking enabling effects to structural outcomes. It can partially offset, fully offset, or exceed enabling savings.
- Estimates of ICT footprints and enabling potential vary widely across studies because of different boundaries, data, and assumptions, so uncertainty must be reported explicitly.
- The most robust assessments report the three levels separately, state boundaries and baselines, and test net results under optimistic, central, and pessimistic assumptions.

---

### Origins and Research Landscape

ICT4S emerged from several earlier research traditions. The introductory chapter of the field's foundational volume, *ICT Innovations for Sustainability* (Hilty and Aebischer, eds.), surveys related fields including cybernetics as a precursor, environmental informatics, computational sustainability, sustainable human-computer interaction (HCI), Green IT and Green ICT, and ICT for sustainability, and then presents the three-levels model and the LES model. [bl](https://eld.bl.uk/catalog/019144368)

| Tradition | Contribution |
| --- | --- |
| Cybernetics and systems theory | Feedback, control, and system dynamics thinking |
| Environmental informatics | Information systems for environmental monitoring and management |
| Computational sustainability | Algorithms and models for sustainability problems |
| Sustainable HCI | Design for behaviour change, device longevity, and obsolescence |
| Green IT and Green ICT | Energy and resource efficiency of ICT itself |
| Life cycle assessment | Methods for quantifying product and system impacts |
| Economics (rebound research) | Induced demand, substitution, and income effects |

Institutional milestones:

- Hilty and Aebischer initiated the ICT4S conference series with the first conference at ETH Zurich in 2013. [researchr](https://conf.researchr.org/profile/ict4s-2022/lorenzhilty)
- The 2014 conference in Stockholm was themed around ICT and transformational change and examined both positive and negative impacts of ICT on sustainability. [atlantis-press](https://atlantis-press.com/proceedings/ict4s-14/preface)
- The 2015 edited volume combines computer science, information systems, HCI, economics, and environmental science, and analyses ICT-based approaches at levels from end-user devices and Internet infrastructure to user behaviour, social practices, and macroeconomic indicators. [springerprofessional](https://www.springerprofessional.de/ict-innovations-for-sustainability/2212362)

The volume's chapters give a sense of the scope: they include sustainable software engineering and life cycle thinking, the material basis of ICT, obsolescence of end-user devices from a sustainable HCI perspective, a literature review on rebound effects and ICT, and a revisited system dynamics model developed for the European Commission. [altmetric](https://link.altmetric.com/details/2766402)

---

### The Conceptual Framework

#### From Three Levels to LES

Earlier models grouped ICT effects as first-order (direct, from the physical existence of ICT), second-order (indirect, from ICT application), and third-order (systemic, from long-term adaptation). The LES model refines this and makes explicit that the lowest level concerns the technology itself while the upper two concern what the technology does to other systems.

| Level | Typical effects | Typical direction |
| --- | --- | --- |
| **L: Life cycle** | Manufacturing, transport, electricity in use, cooling, end-of-life, material extraction, e-waste | Adverse (adds impact) |
| **E: Enabling** | Optimisation, substitution (dematerialisation), induction of new demand, obsolescence of other products | Mixed: reduces impact (optimisation, substitution), adds impact (induction) |
| **S: Structural** | Rebound at economy scale, changes in lifestyles, production and distribution structures, lock-in, acceleration | Uncertain and context-dependent |

Category labels for enabling effects vary by author, so check the source when citing a specific taxonomy.

(svg_diagram) The figure below shows the LES layers and how they map to the two directions of ICT4S.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>The LES Model of ICT Effects (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">The LES Model of ICT Effects (svg_diagram)</text>
<rect x="60" y="60" width="420" height="90" rx="10" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="270" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">S: Structural (systemic) effects</text>
<text x="270" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Rebound, lifestyle change, economic structure</text>
<text x="270" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Lock-in, acceleration, path dependence</text>
<rect x="60" y="165" width="420" height="90" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="270" y="191" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">E: Enabling (application) effects</text>
<text x="270" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Optimisation, substitution, induction</text>
<text x="270" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Using ICT to change other processes</text>
<rect x="60" y="270" width="420" height="90" rx="10" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="270" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">L: Life cycle effects</text>
<text x="270" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Production, use, and disposal of ICT</text>
<text x="270" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Energy, materials, water, waste</text>
<line x1="200" y1="269" x2="200" y2="257" stroke="#374151" stroke-width="2.5" marker-end="url(#les-arrow)" />
<line x1="200" y1="164" x2="200" y2="152" stroke="#374151" stroke-width="2.5" marker-end="url(#les-arrow)" />
<text x="215" y="160" font-family="Arial, sans-serif" font-size="10" fill="#111827">micro-macro link (open problem)</text>
<rect x="510" y="60" width="210" height="90" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="615" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Scale: macro</text>
<text x="615" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Horizon: decades</text>
<text x="615" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Evidence: weakest</text>
<rect x="510" y="165" width="210" height="90" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="615" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Scale: micro and meso</text>
<text x="615" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Horizon: years</text>
<text x="615" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Evidence: scenario-based</text>
<rect x="510" y="270" width="210" height="90" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="615" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Scale: product and system</text>
<text x="615" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Horizon: device lifespan</text>
<text x="615" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Evidence: most measurable</text>
<text x="380" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Sustainability in ICT = level L. Sustainability by ICT = levels E and S.</text>
<text x="380" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">ICT4S research spans all three levels.</text>
</svg>

#### Known Limitations of the LES Model

The model is influential but not complete. A critical review of the model in the circular economy context argues that it lacks a clear account of the link between micro-scale enabling impacts and macro-scale structural impacts, and does not clearly describe the mechanism of technological substitution. Research continues on extending it to cover circularity, sharing, and acceleration of production and consumption. [mdpi](https://www2.mdpi.com/2071-1050/10/8/2816)

---

### Level L: Life Cycle Effects

#### Scope

Life cycle effects cover everything caused by the physical existence of ICT: raw material extraction, component and device manufacturing, transport, use-phase electricity, cooling, maintenance, and end-of-life treatment. Research extends beyond climate change to materials (including critical raw materials), toxicity, water, and waste.

#### Decomposition

$$I_L = I_{prod} + I_{use} + I_{eol}$$

where $I_{prod}$ is impact from production and transport, $I_{use}$ is impact from the use phase, and $I_{eol}$ is impact from end-of-life. For climate impact, the use phase is:

$$I_{use} = \sum_{j} E_j \times CI_j$$

where $E_j$ is electricity consumed in period or location $j$ and $CI_j$ is the corresponding carbon intensity of electricity. Amortised production impact for a device used for $L_d$ years, assessed over period $t$, is:

$$I_{prod,\,t} = \frac{M}{L_d} \times t$$

where $M$ is total embodied impact. Extending the useful life $L_d$ lowers the annualised production term, which is why device longevity is a core research topic.

#### Key Research Themes

| Theme | Question | Examples |
| --- | --- | --- |
| Energy demand of ICT | How large is it, how is it trending, and how should it be measured? | Data centres, networks, end-user devices |
| Material basis of ICT | Which materials are used, with what supply and end-of-life consequences? | Metals, rare earth elements, e-waste |
| Obsolescence and device lifetimes | Why are devices replaced and how can lifetimes be extended? | Sustainable HCI studies, repairability, software-induced obsolescence |
| Software influence on hardware | How does software design drive hardware demand? | Resource-hungry software accelerating device replacement |
| Allocation | How are shared infrastructure impacts assigned to services? | Network energy per unit of data (debated; usually not proportional to traffic) [Unverified: confirm per study] |
| Beyond climate | Water, toxicity, land, biodiversity | Semiconductor fabrication, mining impacts |

#### Estimate Variation

Footprint estimates differ substantially. A critical review of ICT climate impact studies found that estimates of ICT emissions in 2020 range between roughly 0.8 and 2.3 GtCO2e, with one widely cited estimate at 1.9% of global emissions, and that the authors give three reasons to expect ICT emissions to rise without intervention. The spread arises from different boundaries (devices, networks, data centres, supply chains), data sources, and modelling choices. Research reports should therefore state the boundary and method alongside any figure. [nih](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8441580/)

---

### Level E: Enabling Effects

#### Mechanisms

| Mechanism | Description | Effect on impact | Example |
| --- | --- | --- | --- |
| Optimisation | ICT improves efficiency of an existing process | Reduces | Smart motor control, route planning, building energy management |
| Substitution (dematerialisation) | Digital services replace physical products or travel | Reduces if the digital substitute has lower impact | Video conferencing, electronic media |
| Induction | ICT makes an activity cheaper, easier, or faster so more of it occurs | Increases | Cheaper transport inducing more shipments |
| Obsolescence of other products | ICT application renders existing equipment obsolete or accelerates replacement | Mixed | Smart appliances replacing functioning ones |
| Coordination | Platforms match supply and demand | Mixed | Sharing and circular platforms, demand response |

#### From Potential to Realised Effect

Published enabling estimates are often technical potentials. A realisation chain makes the gap explicit:

$$A_{real} = A_{tech} \times \alpha_{adopt} \times \alpha_{use} \times (1 - r)$$

where $A_{tech}$ is the technical avoided impact if the solution is fully applied, $\alpha_{adopt} \in [0,1]$ is the share of the addressable market that adopts it, $\alpha_{use} \in [0,1]$ is the share of use that is effective and sustained, and $r$ is the rebound rate. Each factor below one cuts the realised effect, so realised savings are typically much smaller than potential.

#### Assessment Approaches

| Approach | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Comparative LCA | Compare ICT-based service with conventional alternative over the same functional unit | Transparent and reproducible | Sensitive to usage assumptions and boundaries |
| Ex-ante modelling | Estimate potential from engineering or sector models | Useful for planning | Optimistic; depends on assumptions |
| Ex-post measurement | Measure actual before-and-after results | Empirical | Hard to isolate cause; baselines drift |
| Sector or economy-wide studies | Aggregate enabling potential across sectors | Policy relevance | Large uncertainty; double counting |

A well-known example of the sector-level approach is the 2008 study by the Global e-Sustainability Initiative (GeSI). A review of that line of work notes that GeSI studies estimated two types of impact, the direct life cycle impact of ICT and the enabling impact, and reported an enabling reduction potential of about five times ICT's own footprint, while the review stresses that all studies in this field face essentially the same methodological challenges. Industry-sponsored studies of this kind are valuable for scale and scenario building, but their headline numbers should be read as potentials, not forecasts [Unverified: confirm the specific figures in the original reports]. [uzh](https://files.ifi.uzh.ch/hilty/t/Literature_by_RQs/RQ%20004/2014_Hilty_Aebischer_Rizzoli_Modeling_and_Evaluating_Sustainability_Smart_Solutions.pdf)

#### Methodological Challenges at Level E

| Challenge | Explanation |
| --- | --- |
| Counterfactual baseline | Avoided impact is measured against what would have happened otherwise, which is unobservable |
| System boundary | The footprint of the ICT solution itself should be included |
| Attribution | Several actors (hardware, software, users, policy) contribute to one saving |
| Double counting | The same saving can be claimed by several technologies or companies |
| Behavioural dependence | Savings depend on how people actually use the tool |
| Time dynamics | Effects change as adoption grows and the grid decarbonises |

---

### Level S: Structural (Systemic) Effects

#### What Counts as a Structural Effect

Structural effects are long-term, system-wide changes that follow from sustained, widespread use of ICT. They include:

- **Rebound effects** beyond the immediate application (economy-wide demand increases from savings).
- **Lifestyle and consumption changes** (for example, always-on connectivity, on-demand services, shortened product cycles).
- **Changes to production and distribution structures** (platform economies, e-commerce reshaping retail and logistics, global value chains).
- **Lock-in and path dependence** (infrastructure and standards that shape later choices).
- **Acceleration** of production and consumption.

#### Rebound

Rebound is a core concept at the boundary between Levels E and S. The rebound rate is defined relative to expected savings:

$$r = 1 - \frac{S_{actual}}{S_{expected}}$$

where $S_{expected}$ is the savings predicted from engineering or technical estimates and $S_{actual}$ is the savings actually realised. Interpretation:

| Rebound rate | Meaning |
| --- | --- |
| $r = 0$ | No rebound; savings fully realised |
| $0 < r < 1$ | Partial rebound; some savings offset |
| $r = 1$ | Full rebound; no net saving |
| $r > 1$ | Backfire; impact increases despite the efficiency gain |

Rebound is usually split into **direct rebound** (more use of the same good or service) and **indirect rebound** (savings spent on other goods and services). The literature has no generally agreed taxonomy, though most work distinguishes direct from indirect effects. Economy-wide effects add a further layer through changes in prices and production. [nerc](https://nora.nerc.ac.uk/id/eprint/535430/1/N535430JA.pdf)

A 2023 perspective by an interdisciplinary expert group argues that addressing ICT-related rebound effects requires moving from an efficiency-centred view to a systems-thinking model, in which efficiency is one solution among others and emissions constraints are needed for environmental savings to be realised. [chalmers](https://research.chalmers.se/en/publication/534664)

```mermaid
flowchart LR
    A["ICT application lowers cost, time, or effort"] --> B["Direct effect: process efficiency gain"]
    B --> C["Direct rebound: more use of the same service"]
    B --> D["Savings freed up"]
    D --> E["Indirect rebound: spending on other goods and services"]
    C --> F["Economy-wide effects: prices, production, investment"]
    E --> F
    F --> G["Structural change: lifestyles, markets, infrastructure lock-in"]
    G --> H["Net impact of ICT application"]
    B --> H
    H -->|"Feedback"| A
```

#### Modelling Approaches

| Method | Use |
| --- | --- |
| System dynamics | Feedback structures, long-run scenarios; for example, a model developed in 2002 for the European Commission's institute for prospective technological studies was later revisited in the ICT4S literature (the chapter revisits that model.) |
| Input-output analysis | Economy-wide spending and supply chain effects |
| Computable general equilibrium | Price-mediated rebound and sectoral shifts |
| Agent-based models | Heterogeneous behaviour, adoption, and diffusion |
| Scenario and Delphi methods | Structured expert judgement for deep uncertainty |
| Social practice theory and qualitative studies | How routines change with ICT [uzh](https://files.ifi.uzh.ch/hilty/t/Literature_by_RQs/RQ%20300/2015_Ahmadi%20Achachlouei_Hilty_Modeling_the_Effects_of_ICT_on_Environmental_Sustainability_Revisiting_a_System_Dynamics_Model%20Developed%20for%20the%20European%20Commission.pdf) |

Structural effects cannot normally be measured directly. They are explored with models, scenarios, and historical analysis, and results should be presented as ranges with explicit assumptions.

---

### Integrating the Three Levels

#### Net Change Model

The total change in environmental impact attributable to an ICT application is the sum of the three levels. With the convention that positive values add impact:

$$\Delta I = I_L - A + D + S$$

where $I_L$ is the life cycle impact of the ICT solution, $A$ is gross avoided impact from enabling effects, $D$ is induced impact (direct and indirect rebound), and $S$ is additional structural effects not captured in $D$. A negative $\Delta I$ is a net reduction. The structural effect that would erase the net benefit is:

$$S^{*} = A - D - I_L$$

If plausible structural effects are larger than $S^{*}$, the application's net benefit is not robust.

#### Reporting Guidance

| Principle | Practice |
| --- | --- |
| Separate the levels | Report $I_L$, $A$, $D$, and $S$ individually, not only the net |
| Show uncertainty | Present optimistic, central, and pessimistic scenarios or ranges |
| State the counterfactual | Describe what the baseline is and why |
| Include the ICT solution's own footprint | Avoid reporting gross savings alone |
| Report break-even conditions | Provide $S^{*}$ or the break-even rebound rate |
| Distinguish potential from realised | Use a realisation chain with explicit adoption and use factors |

---

### Research Design: Assessing an ICT Application

```mermaid
flowchart TD
    A["Define goal, functional unit, and system boundary"] --> B["Describe the conventional baseline (counterfactual)"]
    B --> C["Level L: inventory and quantify life cycle impacts of the ICT solution"]
    C --> D["Level E: model optimisation, substitution, and induction effects"]
    D --> E["Apply realisation chain: adoption, effective use, rebound"]
    E --> F["Level S: screen structural effects with scenarios and models"]
    F --> G["Combine levels: net change and break-even structural effect"]
    G --> H["Sensitivity and uncertainty analysis"]
    H --> I["Verify with ex-post data where available"]
    I --> J["Report levels separately with assumptions and limitations"]
```

| Level | Typical data | Typical error source |
| --- | --- | --- |
| L | Device specifications, metered energy, supplier data, emission factors | Missing supply-chain data; grid factor choice; allocation of shared infrastructure |
| E | Process data before and after, adoption rates, usage logs | Biased baselines; overestimated adoption; double counting |
| S | Economic data, scenarios, expert elicitation, historical analogies | Model structure; omitted feedbacks; deep uncertainty |

---

### Open Research Problems

| Problem | Description |
| --- | --- |
| Micro-macro link | How enabling effects at application level aggregate into structural outcomes is not well theorised |
| Valid counterfactuals | Better methods for constructing and testing baselines |
| Attribution and double counting | Shared rules for apportioning avoided impact across actors |
| Empirical rebound evidence | More ex-post studies across sectors and countries |
| Beyond climate | Assessment of materials, water, toxicity, and biodiversity effects of ICT |
| AI and data-intensive systems | Applying LES to fast-growing workloads and their enabling claims |
| Normative and justice issues | Who bears burdens (extraction, e-waste) and who captures benefits |
| Policy integration | Embedding constraints, such as caps or absolute targets, so efficiency translates into real reductions |
| Method harmonisation | Comparable methods and reporting across studies |

---

### Practical Example: Three-Level Ledger and Rebound Rates

The script computes a three-level net change for a hypothetical ICT application (a smart logistics platform) under three scenarios, and calculates rebound rates for two cases. All values are illustrative. Real assessments need sourced data, documented boundaries, and verified baselines, and results will vary with methodology and context.

**Example**

```python
# Part 1: three-level ledger (kt CO2e per year; positive = added emissions)
L_OP, L_EMB, L_EOL = 12.0, 8.0, 1.0
L = L_OP + L_EMB + L_EOL          # Level L: life cycle of the ICT solution
A = 140.0                         # Level E: gross avoided emissions

scenarios = {
    "Optimistic": {"induced_share": 0.15, "structural": 0.0},
    "Central": {"induced_share": 0.30, "structural": 20.0},
    "Pessimistic": {"induced_share": 0.50, "structural": 60.0},
}

print("Three-level ledger (kt CO2e per year, positive = added emissions)")
print(f"Level 1 life cycle (L): {L:.1f}")
print(f"Gross avoided by enabling effect (A): {A:.1f}")
for name, p in scenarios.items():
    D = p["induced_share"] * A    # induced demand (rebound)
    S = p["structural"]           # additional structural effect
    net = L - A + D + S
    s_break = A - D - L           # structural effect that erases the benefit
    verdict = "net reduction" if net < 0 else "net increase"
    print(
        f"{name}: L={L:.1f}, A=-{A:.1f}, D=+{D:.1f}, S=+{S:.1f}, "
        f"net={net:+.1f} -> {verdict}; break-even S={s_break:.1f}"
    )


# Part 2: rebound rates
def rebound_rate(expected, actual):
    return 1 - actual / expected


cases = {
    "Smart heating controls": (2000, 1200),
    "Cheaper cloud compute": (50000, -10000),
}
print("Rebound rates")
for name, (expected, actual) in cases.items():
    r = rebound_rate(expected, actual)
    kind = "backfire" if r > 1 else "partial rebound"
    print(f"{name}: expected={expected} kWh, actual={actual} kWh, rebound={r:.0%} -> {kind}")
```

**Output**

```text
Three-level ledger (kt CO2e per year, positive = added emissions)
Level 1 life cycle (L): 21.0
Gross avoided by enabling effect (A): 140.0
Optimistic: L=21.0, A=-140.0, D=+21.0, S=+0.0, net=-98.0 -> net reduction; break-even S=98.0
Central: L=21.0, A=-140.0, D=+42.0, S=+20.0, net=-57.0 -> net reduction; break-even S=77.0
Pessimistic: L=21.0, A=-140.0, D=+70.0, S=+60.0, net=+11.0 -> net increase; break-even S=49.0
Rebound rates
Smart heating controls: expected=2000 kWh, actual=1200 kWh, rebound=40% -> partial rebound
Cheaper cloud compute: expected=50000 kWh, actual=-10000 kWh, rebound=120% -> backfire
```

**Interpretation:** The same application delivers a net reduction of 98 kt in the optimistic case, 57 kt in the central case, and becomes a net increase of 11 kt in the pessimistic case. The sign of the result depends mainly on the induced and structural terms, not on the application's own life cycle footprint (21 kt). The break-even structural effect falls from 98 kt to 49 kt as rebound rises, so the benefit is robust only if structural effects can be kept below those levels. The rebound calculations show the range from partial offset (40%) to backfire (120%), where an expected efficiency saving became an increase in energy use.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Reporting only gross enabling potential | Overstated benefit | Net the ICT footprint and rebound |
| Ignoring Level S | Net sign may be wrong | Include scenario analysis of structural effects |
| Mixing boundaries across studies | Non-comparable footprints | State boundary and method alongside every figure |
| Treating potential as forecast | Unrealistic expectations | Apply a realisation chain with adoption and use factors |
| Double counting avoided impact | Inflated sector claims | Define attribution rules |
| Equating efficiency with absolute reduction | Growth offsets gains | Track absolute totals alongside intensity |
| Using static baselines for long horizons | Misleading savings as grids change | Update baselines and test sensitivity |
| Omitting non-climate impacts | Burden shifting to materials, water, waste | Include multi-impact assessment |

---

**Conclusion**

ICT for sustainability research provides the field's central analytical framework: the separation of life cycle, enabling, and structural effects. This separation clarifies that sustainability *in* ICT and sustainability *by* ICT are different questions with different evidence quality. Life cycle effects are measurable but heavily boundary-dependent. Enabling effects depend on counterfactual baselines, adoption, and use. Structural effects, including rebound, are the least certain yet frequently decide whether an application delivers a net benefit. Credible assessment therefore reports the three levels separately, states baselines and assumptions, shows scenarios and break-even conditions, and treats efficiency as one tool among others that needs absolute constraints to turn savings into real reductions.

---

**Related Topics**

- Hilty and Aebischer's LES model and the earlier three-levels model
- Life cycle assessment of ICT hardware, networks, and data centres
- Rebound effects: direct, indirect, and economy-wide
- System dynamics and scenario modelling of ICT impacts
- Sustainable HCI and device obsolescence
- Environmental informatics and computational sustainability
- Green IT, Green IS, and sustainable software engineering
- Avoided emissions accounting and attribution
- ICT footprint estimation methods and uncertainty
- Dematerialisation and substitution studies
- Circular economy and ICT-enabled sharing platforms
- Efficiency, consistency, and sufficiency strategies
- AI energy use and enabling claims
- Sustainability and digital maturity assessment of ICT initiatives
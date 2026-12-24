## Doughnut Economics

### Overview

**Doughnut Economics** is an economic framework developed by Kate Raworth, first published in a 2012 Oxfam discussion paper (*A Safe and Just Space for Humanity*) and expanded in her 2017 book *Doughnut Economics: Seven Ways to Think Like a 21st-Century Economist*. It proposes that the goal of economic activity should be to meet the needs of all people within the means of the living planet, rather than to maximize GDP growth.

The framework is visualized as a doughnut with two boundaries:

- An inner ring, the **social foundation**: the minimum standards of well-being that no one should fall below.
- An outer ring, the **ecological ceiling**: the pressures on Earth-system processes that humanity should not exceed. This ceiling is derived from the **planetary boundaries** framework, which defines quantitative limits for nine Earth-system processes (for example climate, biosphere integrity, and freshwater) that keep conditions stable enough for human development.

The space between the two rings is the **safe and just space for humanity**: environmentally safe and socially just.

**Key Points**

- The social foundation contains 12 dimensions: food, health, education, income and work, water and sanitation, energy, networks, housing, gender equality, social equity, political voice, and peace and justice.
- The ecological ceiling uses nine boundaries: climate change, ocean acidification, chemical pollution, nitrogen and phosphorus loading, freshwater withdrawals, land conversion, biodiversity loss, air pollution, and ozone layer depletion.
- Falling below the foundation is a **shortfall**; exceeding the ceiling is an **overshoot**. The goal is to meet everyone's needs while staying within the ceiling.
- Raworth organizes the economic theory around seven shifts in thinking, including treating the economy as embedded in society and nature, designing for distribution and regeneration, and being "agnostic" about growth.
- The framework is used to analyze countries, cities (for example through "city portraits"), and organizations, and it is used in education and policy design.
- It complements, rather than replaces, quantitative tools: it is a compass and organizing frame, not a predictive economic model.

---

### Origins and Context

| Year | Development |
| --- | --- |
| 2009 | Rockström et al. publish the planetary boundaries framework defining a safe operating space for humanity |
| 2012 | Raworth's Oxfam paper adds a social foundation (drawn from governments' priorities submitted in preparation for the Rio+20 conference) to the planetary boundaries, creating the "doughnut" |
| 2015 | UN 2030 Agenda and the Sustainable Development Goals adopted, which map closely onto the social foundation |
| 2017 | *Doughnut Economics* published, adding the seven-ways economic reframing |
| 2018 | O'Neill et al. publish a national-scale assessment of whether countries meet basic needs within biophysical limits |
| 2019 | The Doughnut Economics Action Lab (DEAL) is established to support practitioners and communities applying the ideas |
| 2020 | Amsterdam adopts the Doughnut as a holistic framework for city policy (with a "city portrait" developed with partners such as DEAL, Circle Economy, Biomimicry 3.8, and C40) |

The framework answers a gap in earlier models: planetary boundaries define an environmental ceiling but say little about human needs, while social development agendas often lack explicit environmental limits. The doughnut combines both into one picture.

---

### The Doughnut Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 440" width="600" height="440" role="img">
<title>The Doughnut Model (svg_diagram)</title>
<rect width="600" height="440" fill="#ffffff" />
<text x="300" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">The Doughnut Model (svg_diagram)</text>
<text x="300" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ecological ceiling (outer ring)</text>
<circle cx="300" cy="230" r="170" fill="#a5d6a7" stroke="#2e7d32" stroke-width="3" />
<circle cx="300" cy="230" r="90" fill="#ffffff" stroke="#c62828" stroke-width="3" />
<text x="300" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Safe and just space</text>
<text x="300" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">for humanity</text>
<text x="300" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Social foundation</text>
<text x="300" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(12 dimensions)</text>
<text x="300" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Inside: shortfall</text>
<text x="300" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Outside the outer ring: overshoot of the ecological ceiling</text>
</svg>

#### The Social Foundation

The 12 dimensions are drawn from minimum social standards articulated by governments and later aligned with the SDGs.

| Dimension | Illustrative Indicators | Related SDGs |
| --- | --- | --- |
| Food | Prevalence of undernourishment | 2 |
| Health | Life expectancy, child mortality | 3 |
| Education | Literacy, secondary school completion | 4 |
| Income and work | Share of population in poverty, unemployment | 1, 8 |
| Water and sanitation | Access to safe water and sanitation | 6 |
| Energy | Access to electricity and clean cooking | 7 |
| Networks | Access to information and communication, transport | 9, 17 |
| Housing | Adequate housing, slum population | 11 |
| Gender equality | Gender gaps in pay, representation | 5 |
| Social equity | Income inequality, discrimination | 10 |
| Political voice | Participation, civil liberties | 16 |
| Peace and justice | Safety, access to justice, corruption | 16 |

#### The Ecological Ceiling

| Boundary | Related Pressure | Related SDGs |
| --- | --- | --- |
| Climate change | Greenhouse gas emissions | 13 |
| Ocean acidification | Absorption of atmospheric CO₂ | 14 |
| Chemical pollution | Release of toxic and persistent substances | 12 |
| Nitrogen and phosphorus loading | Fertilizer runoff, eutrophication | 2, 6, 14, 15 |
| Freshwater withdrawals | Water extraction beyond sustainable levels | 6 |
| Land conversion | Conversion of natural habitat to farmland and built land | 15 |
| Biodiversity loss | Species extinction, ecosystem degradation | 14, 15 |
| Air pollution | Particulate and other pollutants | 3, 11 |
| Ozone layer depletion | Ozone-depleting substances | 13 |

The boundary values and the status of each process are taken from the planetary boundaries literature, which is revised periodically; consult the latest assessment for current numbers.

#### Formalization

Let $S_j$ be the level of social indicator $j$ (higher is better) with threshold $F_j$, and let $E_k$ be the level of ecological pressure $k$ (lower is better) with boundary $C_k$ (often a per-capita or per-unit share of a global limit). The safe and just space requires:

$$S_j \ge F_j \quad \forall j, \qquad E_k \le C_k \quad \forall k$$

Normalized shortfall and overshoot measures (analytic constructs for this reference, not official metrics) are:

$$SF_j = \max\left(0, \frac{F_j - S_j}{F_j}\right), \qquad OS_k = \max\left(0, \frac{E_k - C_k}{C_k}\right)$$

A unit (a country, city, or organization) is **inside the doughnut** only if all $SF_j = 0$ and all $OS_k = 0$.

---

### The Seven Ways to Think Like a 21st-Century Economist

| # | Shift | From | To |
| --- | --- | --- | --- |
| 1 | Change the goal | GDP growth as the measure of progress | The Doughnut: thriving people in a thriving planet |
| 2 | See the big picture | The self-contained market | The embedded economy, within society and the living world |
| 3 | Nurture human nature | Rational economic man | Social, adaptable humans with context-dependent values |
| 4 | Get savvy with systems | Mechanical equilibrium | Dynamic complexity: feedback, stocks and flows, tipping points |
| 5 | Design to distribute | "Growth will even things out" | Distributive by design |
| 6 | Create to regenerate | "Growth will clean it up" | Regenerative by design |
| 7 | Be agnostic about growth | Growth addiction | An economy that thrives whether or not GDP grows |

#### 1. Change the Goal

GDP measures the market value of output, not well-being, distribution, or environmental depletion. Raworth argues that economics should adopt a goal of meeting everyone's needs within planetary limits, tracked by multi-dimensional indicators.

#### 2. See the Big Picture: The Embedded Economy

The economy is represented as embedded in society, which is embedded in the living world, and powered by the energy of the sun. It contains four main provisioning domains, together with finance and power relations that cut across them:

```mermaid
flowchart TD
    Sun["Energy from the Sun"] --> Nature
    subgraph Nature["Living world (ecological ceiling)"]
        subgraph Society["Society (social foundation)"]
            subgraph Economy["Embedded economy"]
                H["Household"]
                M["Market"]
                C["Commons"]
                S["State"]
            end
        end
    end
    Power["Power relations"] -.-> Economy
```

- **Household:** unpaid care and domestic work, which is typically unmeasured in GDP.
- **Market:** firms, trade, and prices.
- **Commons:** shared resources and peer-to-peer production (for example open-source software, community-managed resources).
- **State:** public provision, regulation, taxation, and infrastructure.

#### 3. Nurture Human Nature

Mainstream models often assume isolated, rational, self-interested individuals with fixed preferences. The alternative portrait emphasizes humans as social, interdependent, approximate in calculation, and motivated by values beyond price. This affects policy design (for example, relying on cooperation, fairness, and reciprocity as well as incentives).

#### 4. Get Savvy with Systems

The economy is treated as a complex adaptive system with stocks, flows, feedback loops (reinforcing and balancing), delays, and nonlinearity. Concepts from systems thinking help explain financial instability, inequality dynamics, and environmental tipping points, and favor policy that anticipates feedback rather than assuming equilibrium.

#### 5. Design to Distribute

Raworth challenges the idea that inequality will self-correct with growth (a reading of the Kuznets curve). She argues that distribution should be built into the design of the economy by addressing how value is created and who owns the sources of wealth: land, enterprises, money creation, technology, and knowledge, as well as taxation and transfers.

#### 6. Create to Regenerate

Environmental damage is not automatically cleaned up by growth. The economy should be designed on a regenerative, circular basis: closed material loops, renewable energy, and practices that restore ecosystems rather than merely reducing harm. Industrial systems are modeled on natural cycles.

#### 7. Be Agnostic about Growth

Instead of pursuing GDP growth as an end, or opposing it as an end (as in some degrowth positions), the framework argues that economies should be designed to *thrive* regardless of whether GDP rises. High-income economies may need to reduce resource use while improving well-being, while lower-income economies may need growth in some sectors to meet needs. This position is distinct from both green growth and degrowth:

| Approach | Position on Growth | Core Claim |
| --- | --- | --- |
| Green growth | Pursue growth, decouple from environmental impact | Technology and efficiency can decouple GDP from pressures |
| Degrowth | Planned reduction of throughput in high-income economies | Growth is incompatible with ecological limits |
| Growth-agnostic (Doughnut) | Growth is not the goal | Design for thriving; the economy should not depend on growth to function |

---

### Doughnut Analysis in Practice

#### National Analysis

O'Neill et al. (2018) assessed more than 150 countries against biophysical indicators (for example CO₂ emissions, material footprint, nitrogen and phosphorus use, land use, water use) and social indicators (for example life satisfaction, life expectancy, nutrition, sanitation, income, education, social support, democratic quality, equality, and employment). Their headline finding was that no country in their dataset met basic needs for its population at a globally sustainable level of resource use; countries that achieve high social performance tend to overshoot biophysical boundaries, while countries within boundaries tend to fall short on needs. Findings depend on the indicator set, thresholds, and data year, and later work has refined and updated the assessment.

#### City Portraits and the Four Lenses

For cities and regions, DEAL and partners developed "Doughnut Unrolled", which adapts the model to a place by asking four questions that combine local and global scales:

| Lens | Question |
| --- | --- |
| Local-social | What would it mean for the people of this place to thrive? |
| Local-ecological | What would it mean for this place to thrive within its natural habitat? |
| Global-social | What would it mean for this place to respect the well-being of people worldwide (through supply chains, trade, and flows)? |
| Global-ecological | What would it mean for this place to respect the health of the whole planet (for example through consumption-based emissions)? |

The resulting "portrait" is a diagnostic and communication tool that supports vision-setting and prioritization, and places such as Amsterdam have used it in policy. Other municipalities and regions have explored or adopted the approach.

#### Organizational Application

DEAL's business-oriented materials ask organizations to consider how their purpose, networks, governance, ownership, and finance align with a safe and just space. In practice, organizations:

1. Define their purpose in terms of contribution to the social foundation within the ecological ceiling.
2. Map impacts on each doughnut dimension across the value chain.
3. Set context-based targets (for example share of a planetary boundary budget, living-wage thresholds) rather than only relative improvement targets.
4. Adjust governance, ownership, and finance structures so they support the purpose.

---

### Worked Example: Shortfall and Overshoot Analysis

The script below applies the shortfall and overshoot measures to a hypothetical country. All indicator values and thresholds are invented for illustration; real analyses use published thresholds, per-capita boundary shares, and statistical data.

```python
social = [  # name, value, threshold (higher is better)
    ("Life expectancy (years)", 68, 70),
    ("Secondary completion (%)", 72, 95),
    ("Clean water access (%)", 96, 100),
    ("Above poverty line (%)", 88, 100),
    ("Electricity access (%)", 100, 100),
]
ecological = [  # name, value, boundary share (lower is better)
    ("CO2 (t/person/yr)", 7.5, 2.0),
    ("Material footprint (t/person/yr)", 18.0, 8.0),
    ("Freshwater use (m3/person/yr)", 300, 400),
    ("Nitrogen use (kg/person/yr)", 35, 25),
]

print("Social shortfall (0 = foundation met)")
shortfalls = []
for name, v, t in social:
    s = max(0.0, (t - v) / t)
    shortfalls.append(s)
    print(f"  {name}: {s:.3f}")

print("Ecological overshoot (0 = within ceiling)")
overshoots = []
for name, v, b in ecological:
    o = max(0.0, (v - b) / b)
    overshoots.append(o)
    print(f"  {name}: {o:.3f}")

met = sum(1 for s in shortfalls if s == 0)
within = sum(1 for o in overshoots if o == 0)
print(f"Social thresholds met: {met}/{len(social)}")
print(f"Ecological limits respected: {within}/{len(ecological)}")
inside = met == len(social) and within == len(ecological)
print(f"Inside the doughnut: {inside}")
```

**Output**

```text
Social shortfall (0 = foundation met)
  Life expectancy (years): 0.029
  Secondary completion (%): 0.242
  Clean water access (%): 0.040
  Above poverty line (%): 0.120
  Electricity access (%): 0.000
Ecological overshoot (0 = within ceiling)
  CO2 (t/person/yr): 2.750
  Material footprint (t/person/yr): 1.250
  Freshwater use (m3/person/yr): 0.000
  Nitrogen use (kg/person/yr): 0.400
Social thresholds met: 1/5
Ecological limits respected: 1/4
Inside the doughnut: False
```

**Conclusion of the example:** The hypothetical country shows the typical doughnut pattern of simultaneous shortfall (education, poverty, water, health) and overshoot (carbon, materials, nitrogen). Because the two conditions are checked separately, strong ecological performance cannot offset social shortfall, and vice versa. This is a non-substitutable (strong-sustainability) logic, in contrast to composite indices that average dimensions.

---

### Relationship to Other Frameworks

| Framework | Relationship to the Doughnut |
| --- | --- |
| Planetary boundaries | Supplies the ecological ceiling |
| Sustainable Development Goals | Social foundation dimensions correspond closely to SDG themes |
| Triple Bottom Line | TBL reports People, Planet, and Profit relative to past performance; the Doughnut sets absolute thresholds and treats the economy as a means, not a bottom line |
| Strong sustainability | The doughnut applies separate, non-substitutable conditions to social and ecological dimensions |
| Brundtland's needs and limits | The social foundation operationalizes "needs", the ecological ceiling operationalizes "limits" |
| Safe and just Earth system boundaries | A parallel scientific effort that integrates justice criteria into boundary setting |
| ESG | ESG focuses on corporate risk and disclosure; the Doughnut offers context-based, outcome-oriented targets |

---

### Application to Digital Maturity

#### Digital Technology and the Doughnut

| Doughnut Element | Digital Role or Impact |
| --- | --- |
| Networks (social foundation) | Connectivity and access to information are enabling conditions; digital divides (income, gender, geography, disability) create shortfalls |
| Education, health, income and work | Digital learning, telehealth, digital skills, and platform-based work can expand or reduce access, depending on design and regulation |
| Political voice, peace and justice | Digital public services, open data, and civic technology can strengthen participation; surveillance, disinformation, and cyber risk can weaken it |
| Gender and social equity | Algorithmic bias, accessibility, and inclusive design affect equity |
| Climate and energy ceiling | Electricity use and embodied emissions of data centers, networks, and devices |
| Freshwater and land | Cooling water, mining, and facility siting |
| Chemical pollution | Hazardous materials in electronics and e-waste |
| Biodiversity | Extraction of minerals and habitat impacts; monitoring tools for ecosystems |

#### Seven Ways Applied to Digital Strategy

| Shift | Digital Interpretation |
| --- | --- |
| Change the goal | Evaluate digital initiatives on contribution to thriving within limits, not only revenue or engagement |
| See the big picture | Recognize digital systems as embedded in energy, material, labor, and social systems |
| Nurture human nature | Design for human behavior and well-being rather than attention capture |
| Get savvy with systems | Anticipate rebound effects, platform lock-in, and feedback in digital ecosystems |
| Design to distribute | Open standards, interoperable data, data cooperatives, and fair distribution of digital value and ownership |
| Create to regenerate | Hardware life extension, repairability, circular device programs, energy-efficient software, renewable-powered infrastructure |
| Be agnostic about growth | Favor sufficiency (right-sizing data, compute, and features) over unbounded scaling |

#### Digital Commons

The framework's commons domain includes open-source software, open data, and shared knowledge platforms. Governance of such resources (for example through foundations, licensing, or cooperatives) can produce value that is not captured by markets, and digital maturity assessments can include participation in and contribution to the commons as a capability.

#### Example Doughnut-Aligned Digital Scorecard

| Dimension | Example Indicators |
| --- | --- |
| Ecological ceiling | Software carbon intensity per functional unit, data-center power usage effectiveness (PUE) and water usage effectiveness (WUE), share of renewable electricity, e-waste diverted from landfill, hardware lifetime |
| Social foundation | Accessibility conformance (for example WCAG), digital skills programs, living-wage coverage across the supply chain, data protection and user rights compliance, inclusion metrics |
| Governance | Transparency of algorithmic decision-making, participation of affected stakeholders, open-standard commitments |

---

### Criticisms and Limitations

- **Not a predictive model:** The framework is a conceptual and normative compass; it does not provide formal equations for how an economy moves toward the safe and just space, and critics from mainstream economics argue that it lacks quantitative modeling.
- **Normative thresholds:** Choosing social thresholds (what counts as "enough") and ecological shares (how to allocate a global budget) involves ethical judgments, and different choices yield different results.
- **Data and scale:** Indicators are uneven in availability, and global ceilings do not map directly to local ecosystems; downscaling requires allocation principles that are contested.
- **Growth stance:** Being agnostic about growth is criticized from both sides: growth advocates say it underestimates the need for growth to reduce poverty, while degrowth advocates say it understates the incompatibility of growth with limits.
- **Implementation gap:** The model identifies where a society stands but offers limited guidance on political strategies, institutions, and transition pathways.
- **Simplification:** A single visual may understate interactions among dimensions, trade-offs between social goals, and differences within populations.
- **Risk of superficial use:** Organizations can adopt the visual without changing practices, a form of "doughnut washing".

### Conclusion

Doughnut Economics reframes the purpose of economic activity as providing for everyone within planetary limits, combining a social foundation with an ecological ceiling and pairing this with a set of seven shifts in economic thinking. Its strengths are communicative clarity, the use of absolute (non-substitutable) conditions, and its adaptability from national to city and organizational scales. Its limitations are its qualitative nature and the normative choices embedded in thresholds and allocations. For digital maturity, it provides a structure to test whether digital strategies expand human capabilities and equity while remaining within energy, materials, water, and biodiversity limits.

**Related Topics**

- Planetary Boundaries and the Safe Operating Space
- Safe and Just Earth System Boundaries
- Strong versus Weak Sustainability
- Degrowth, Green Growth, and Decoupling Debates
- City Doughnuts and the Thriving Cities Initiative
- Circular Economy and Regenerative Design
- Context-Based Targets and Science Based Targets
- Distributive Design: Ownership, Money Creation, and Knowledge Commons
- Digital Commons, Data Cooperatives, and Open Standards
- Sufficiency and Rebound Effects in Digital Systems
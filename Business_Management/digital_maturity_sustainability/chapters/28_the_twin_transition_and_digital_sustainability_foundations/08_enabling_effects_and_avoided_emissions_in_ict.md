## Enabling Effects and Avoided Emissions in ICT


### Overview and Context

**Information and communication technology (ICT)** has two environmental faces. Its own **life-cycle footprint** is the greenhouse gas (GHG) emissions from manufacturing, operating, and disposing of devices, networks, and data centers. Its **enabling effects** are the changes in emissions in other sectors that result from using ICT, for example optimizing a power grid or replacing a business trip with a video call. The **twin transition** is the policy idea that digital and green transformation should advance together. Its central claim is that enabling effects will outweigh the ICT footprint.

**Avoided emissions** are the quantified form of that claim. They are the difference between emissions with a solution in use and emissions in a hypothetical **reference (baseline) scenario** without it. WBCSD (World Business Council for Sustainable Development) describes avoided emissions as the favorable difference between a solution's GHG impact and that of a scenario without the solution, and it recommends calculating and reporting them separately from GHG inventories. [weforum](https://www.weforum.org/stories/climate-action/avoided-emissions-unlock-low-carbon-investment/)

Four background concepts are used throughout:

- A **GHG inventory** (Scopes 1, 2, and 3 under the GHG Protocol) counts emissions that actually occur in an organization's operations and value chain. Scope 3 includes the use phase of sold products.
- **Life cycle assessment (LCA)** quantifies environmental impact across all life-cycle stages of a product or service, relative to a defined **functional unit**.
- A **rebound effect** is the portion of expected savings lost when savings trigger additional consumption.
- **Embodied emissions** are the manufacturing, transport, and end-of-life emissions of equipment, as opposed to emissions from its electricity use.

Avoided emissions differ in kind from inventory emissions. Inventory emissions are measured or modeled from real activity. Avoided emissions are compared against a counterfactual that cannot be observed, so they are inherently more assumption-dependent and more open to misuse.

**Key Points**

- Enabling effects can be positive (emissions reductions), negative (induced demand, lock-in, support for carbon-intensive industries), or neutral. Net impact requires summing all of them with the ICT footprint.
- Avoided emissions are a comparison against a hypothetical baseline. They are not a reduction of the reporting entity's own inventory and must not be subtracted from it.
- Credible estimates require a defensible reference scenario, a functional unit, a full ICT life-cycle boundary, rebound treatment, attribution among actors, and uncertainty ranges.
- A large ratio of "enabled savings to ICT footprint" is not evidence of net benefit. Potential, realized, and attributable savings are different quantities.
- Aggregate sector-level enabling claims are often top-down, industry-commissioned, and weakly validated ex post. Treat them as scenarios, not forecasts.
- Avoided emissions are best used as a decision-support and portfolio-prioritization metric, alongside absolute reduction of the organization's own emissions.
- Standards and guidance in this area are evolving quickly. Check the current status of each instrument.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| Enabling effect (second-order effect) | Change in emissions of another system caused by the application of ICT |
| Avoided emissions | Emissions difference between a reference scenario without the solution and the scenario with it, over a defined functional unit, boundary, and period |
| Handprint | Common name for the positive impact a product or organization has on others' footprints, used in contrast to footprint |
| "Scope 4" | Informal label for avoided emissions. It is not an official GHG Protocol scope, and the term is discouraged because it implies inventory-style accounting |
| Reference (baseline) scenario | Hypothetical alternative describing what would most plausibly have happened without the solution |
| Functional unit | Quantified service delivered (for example, one meeting held, one square meter heated for a year) that makes scenarios comparable |
| Displacement (substitution) rate | Share of solution use that actually replaces the reference activity rather than adding to it |
| Additionality | Whether the reduction occurs because of the solution rather than happening anyway |
| Attribution | Allocation of the avoided emissions among the actors that contributed (vendor, network operator, customer, policymaker) |
| Induction effect | ICT-driven increase in emissions elsewhere, such as new demand, expanded production, or lock-in |
| Direct rebound | Additional use of the same service when it becomes cheaper or more convenient |
| Indirect rebound | Respending of savings (money or time) on other emitting activities |
| Ex-ante estimate | Forward-looking estimate of potential savings before or during deployment |
| Ex-post estimate | Estimate based on observed outcomes after deployment |
| Net impact | Enabling effects (positive and negative), plus ICT life-cycle footprint, plus systemic effects |
| Enabling ratio | Quotient of claimed avoided emissions to the ICT footprint. It is a communication metric and not a measure of net benefit |

---

### Conceptual Frameworks

#### Three Orders of ICT Effects

A widely used framework (associated with Hilty and Aebischer) classifies ICT impacts into three orders:

1. **First-order (life-cycle) effects:** the footprint of ICT hardware and infrastructure.
2. **Second-order (enabling) effects:** effects on other processes through substitution, optimization, or induction.
3. **Third-order (systemic) effects:** long-term structural and behavioral change, including rebound, changes in consumption patterns, and technology lock-in.

A net view therefore adds all three:

$$\Delta E_{net}=\Delta E_{1}+\Delta E_{2}+\Delta E_{3}$$

Avoided-emissions studies typically quantify only the negative part of $\Delta E_{2}$, and they often omit $\Delta E_{3}$.

A related typology for AI (Kaack and colleagues, *Nature Climate Change*, 2022) separates **computing-related impacts**, **immediate impacts of applications**, and **system-level impacts**. It maps closely onto the first, second, and third orders.

#### Mechanisms of Enabling

| Mechanism | Description | Example | Typical risk |
| --- | --- | --- | --- |
| Substitution (dematerialization) | Digital service replaces a physical good, trip, or process | Video conferencing replacing flights; e-invoicing replacing paper | Substitution may not be one-to-one; rebound travel; embodied device impacts |
| Optimization | Software and sensing reduce waste in an existing physical system | Building energy management, route optimization, predictive maintenance | Comfort take-back; cheaper operation can raise volume |
| Decision support and information | Data, forecasts, and feedback change human decisions | Household energy feedback, emissions monitoring, climate and weather forecasting | Effects depend on behavior; savings often decay over time |
| System integration | ICT makes new low-carbon system designs feasible | Smart grids integrating variable renewables; demand response; virtual power plants | Benefits depend on the grid, regulation, and storage |
| Measurement, reporting, and verification (MRV) | Data infrastructure enables monitoring and enforcement | Satellite-based methane detection; supply-chain traceability | Value depends on whether action follows |
| Induction (negative enabling) | ICT increases emissions in other sectors | Optimization of fossil fuel extraction; targeted advertising driving consumption; ride-hailing increasing vehicle-kilometers | Often excluded from enabling studies |

#### Sector Applications and Their Risks

| Sector | Representative ICT solutions | Principal channel | Risks to net benefit |
| --- | --- | --- | --- |
| Energy | Smart grids, demand response, renewable forecasting, smart meters | Integration and optimization | Added always-on devices; gains depend on grid decarbonization; lower prices can raise demand |
| Buildings | Building management systems, smart thermostats, occupancy sensing | Optimization | Comfort take-back; device embodied emissions; savings below engineering estimates |
| Transport and logistics | Routing, fleet telematics, shared mobility, telework | Optimization and substitution | Cheaper freight raises volume; ride-hailing can raise vehicle-kilometers; telework can lengthen commutes or add leisure travel |
| Manufacturing | Digital twins, predictive maintenance, process control | Optimization | Efficiency can expand output; also applies to carbon-intensive industry |
| Agriculture and land use | Precision agriculture, remote sensing, traceability | Optimization and MRV | Productivity gains may encourage expansion |
| Consumption and work | E-commerce, streaming, e-government, remote work | Substitution | Packaging and returns; more devices; more consumption |
| Climate science and adaptation | Weather forecasting, climate modeling, early warning | Information and MRV | Emissions benefits are indirect and hard to attribute |
| AI-specific | Grid forecasting, materials discovery, energy-efficient control | Optimization and information | Compute footprint; counterfactual may be conventional software, not manual processes; induction in extractive industries |

---

### Mathematical Foundations

#### Gross Avoided Emissions

Let $E^{ref}_t$ be reference-scenario emissions in period $t$, and let $E^{sol}_t$ be emissions in the solution scenario, with the same functional unit and boundary. Over $T$ periods:

$$AE_{gross}=\sum_{t=1}^{T}\left(E^{ref}_t-E^{sol}_t\right)$$

The solution scenario must include the ICT's own life cycle. Separating displaced activity from the ICT footprint:

$$AE=D-E_{ICT}$$

where $D$ is the displaced emissions (reference minus the non-ICT part of the solution scenario) and $E_{ICT}$ is the full life-cycle footprint of the ICT solution (devices, networks, data centers, and end-of-life).

#### Displacement Rate

If a service delivers $N$ functional units and only a fraction $s$ displace a reference activity with unit emissions $e_{ref}$:

$$D=N\cdot s\cdot e_{ref}$$

For video conferencing, $N$ is meetings held, $s$ is the share that would otherwise have required travel, and $e_{ref}$ is the travel emissions avoided per such meeting. Many calls replace other calls or no meeting at all, so $s$ is often much smaller than naive estimates assume.

#### Rebound-Adjusted Net Avoided Emissions

With a rebound fraction $\rho$ applied to displaced emissions, covering both direct and indirect rebound:

$$AE_{net}=D\,(1-\rho)-E_{ICT}$$

Backfire, where the solution increases total emissions, occurs when $D(1-\rho)<E_{ICT}$. If $\rho\ge 1$, the solution cannot produce net avoided emissions at all.

#### Break-Even Displacement Rate

Let $D_{max}=N\,e_{ref}$ be displaced emissions if every unit displaced a reference activity. Setting $AE_{net}=0$:

$$s^{*}=\frac{E_{ICT}}{D_{max}\,(1-\rho)}$$

Because the ICT footprint is usually small relative to potential displaced emissions, $s^{*}$ is often small. That shows net benefit is plausible. It does not show that the realized displacement rate exceeds $s^{*}$ or that rebound is limited.

#### Attribution

When several actors contribute to the same avoided emissions (device maker, network operator, software vendor, customer), the claimable share for actor $i$ is:

$$AE_i=\alpha_i\,AE_{net},\qquad \sum_i \alpha_i\le 1$$

If each actor claims 100% of the same savings, the reported total overstates real savings by the number of claimants. For example, four actors each claiming the full amount report 4 times the real value. Allocation conventions differ across guidance and remain contested.

#### Reference-Scenario Drift

A static reference scenario assumes the baseline stays frozen. A dynamic one lets baseline intensity change, for example as grids decarbonize:

$$E^{ref}_t=E^{ref}_0\,(1+g)^{t},\qquad g<0$$

For a constant physical saving $q$ per year and emission factor $c_t=c_0(1+g)^t$, lifetime avoided emissions are:

$$AE=q\,c_0\sum_{t=0}^{T-1}(1+g)^t=q\,c_0\,\frac{1-(1+g)^{T}}{1-(1+g)}$$

Avoided emissions from efficiency measures tend to shrink as the energy system decarbonizes, so using a static baseline over a long product life overstates the claim.

#### Potential-to-Realized Funnel

For ex-ante estimates, a useful decomposition is:

$$AE_{realized}=AE_{potential}\cdot P_{adopt}\cdot P_{disp}\cdot(1-\rho)\cdot P_{persist}$$

where $P_{adopt}$ is the probability of deployment at scale, $P_{disp}$ is the displacement probability, and $P_{persist}$ is the share of savings that persists over time (savings from behavioral feedback often decay). Top-down sector estimates typically report $AE_{potential}$ while presenting it as an outcome.

#### Why the Enabling Ratio Misleads

Define $\Omega=AE_{gross}/E_{ICT}$. A high $\Omega$ can result from a tiny footprint, an optimistic baseline, or a high displacement assumption. It says nothing about:

- the sign of the net impact after rebound and induction,
- the effect on absolute global emissions, since savings in one area can be offset elsewhere, and
- the credibility of the baseline.

Net impact is $AE_{net}$, not $\Omega$.

---

### Methodology for Assessing Avoided Emissions

#### Step-by-Step Process

1. **Define the solution and the question.** Specify what is sold or deployed, to whom, and what service it delivers.
2. **Check eligibility.** Test whether the solution plausibly qualifies for an avoided-emissions claim, for example by checking that it delivers a clear emissions advantage in a credible comparison and does not lock in high-emitting systems. WBCSD guidance includes such eligibility checks.
3. **Define the functional unit** so that the solution and the reference deliver equivalent service quality.
4. **Set the boundary.** Include the full ICT life cycle (manufacturing of devices, network and data center operation, end-of-life) as well as use-phase effects in the customer's system.
5. **Choose the reference scenario.** Document the rationale and alternatives.
6. **Quantify both scenarios**, using measured data where possible and clearly sourced assumptions otherwise.
7. **Adjust for rebound, displacement, and additionality.**
8. **Handle time.** Choose a time horizon, state whether the baseline is static or dynamic, and treat the persistence of savings.
9. **Attribute** among contributing actors, and state the allocation rule.
10. **Quantify uncertainty** through sensitivity or Monte Carlo analysis, reporting ranges.
11. **Review independently.** WBCSD recommends that a party who did not build the calculation review it critically, following ISO 14071. [projetcelsius](https://projetcelsius.com/blog/emissions-evitees-calcul-investisseurs.md)
12. **Report separately** from the inventory, with all assumptions disclosed.

#### Choosing a Reference Scenario

| Option | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Status quo / previous practice | What the customer did before adopting the solution | Intuitive; observable | May ignore improvements that would have happened anyway |
| Market average | Average of current alternatives | Representative of typical substitution | May mask large differences between adopters |
| Best available technology | Most efficient non-ICT alternative | Conservative; reduces overclaiming | May understate benefit for customers who would not have adopted it |
| Most plausible alternative (projected) | Modeled expected counterfactual | Reflects credible future | Highly assumption-dependent; requires explicit justification |
| Dynamic scenario | Baseline changes over time (grid decarbonization, efficiency gains) | Avoids overstating long-lived savings | More data and modeling effort |

The reference scenario is by construction unobservable. Treat it as an argued assumption, and test whether conclusions hold under more conservative alternatives.

#### Claim Validity Checklist

- Is the baseline credible and documented, and does the claim survive a more conservative baseline?
- Does the solution actually displace the reference activity, and at what measured or estimated rate?
- Is the ICT life-cycle footprint fully included, including embodied emissions of devices?
- Are rebound and induction effects assessed, or at least identified?
- Are potential, adopted, and realized savings distinguished?
- Is attribution stated, and are shares from other actors accounted for?
- Is uncertainty quantified and disclosed?
- Are avoided emissions reported separately, with the organization's gross inventory unchanged?
- Has the calculation been independently reviewed?

---

### Visual Models

#### Net Impact of an ICT Solution

```mermaid
flowchart TD
    A["ICT solution deployed"] --> B["First-order effects<br/>(footprint of devices, networks, data centers)"]
    A --> C["Second-order effects<br/>(enabling)"]
    C --> C1["Substitution<br/>(dematerialization)"]
    C --> C2["Optimization<br/>(efficiency)"]
    C --> C3["Induction<br/>(new demand, lock-in, support of high-emitting sectors)"]
    A --> D["Third-order effects<br/>(rebound, behavior change, structural change)"]
    B --> E["Net impact on absolute emissions"]
    C1 --> E
    C2 --> E
    C3 --> E
    D --> E
```

#### Avoided-Emissions Claim Workflow

```mermaid
flowchart TD
    A["Candidate solution"] --> B{"Credible emissions advantage<br/>versus a defensible reference?"}
    B -- "No" --> C["No avoided-emissions claim"]
    B -- "Yes" --> D["Define functional unit and boundary<br/>(include full ICT life cycle)"]
    D --> E["Quantify reference and solution scenarios"]
    E --> F["Adjust: displacement, rebound, additionality"]
    F --> G["Attribute among actors"]
    G --> H["Quantify uncertainty and test conservative baselines"]
    H --> I{"Net benefit robust?"}
    I -- "No" --> J["Report as inconclusive or do not claim"]
    I -- "Yes" --> K["Independent critical review"]
    K --> L["Report separately from GHG inventory<br/>with assumptions and ranges"]
```

#### Waterfall for a Hypothetical Video Conferencing Case

The chart below uses the hypothetical values from the worked example: displaced emissions of 1,500 t CO2e per year, 25% rebound, and a 20 t CO2e ICT footprint.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 400" width="680" height="400" role="img" aria-labelledby="av_title av_desc">
<title id="av_title">Net Avoided Emissions Waterfall for a Video Conferencing Case (svg_diagram)</title>
<desc id="av_desc">Waterfall chart in tonnes CO2e per year. Displaced emissions 1500, minus rebound 375, minus ICT own footprint 20, equals net avoided emissions 1105.</desc>
<text x="340" y="28" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Net Avoided Emissions Waterfall for a Video Conferencing Case (svg_diagram)</text>
<line x1="40" y1="330" x2="640" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="170" y1="130" x2="200" y2="130" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="300" y1="180" x2="330" y2="180" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="430" y1="182.67" x2="460" y2="182.67" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<rect x="70" y="130" width="100" height="200" fill="#2e9e6b" />
<rect x="200" y="130" width="100" height="50" fill="#e07b39" />
<rect x="330" y="180" width="100" height="2.67" fill="#c93c3c" />
<rect x="460" y="182.67" width="100" height="147.33" fill="#2e9e6b" />
<text x="120" y="122" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">1500</text>
<text x="250" y="122" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">-375</text>
<text x="380" y="172" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">-20</text>
<text x="510" y="175" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">1105</text>
<text x="120" y="350" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Displaced emissions</text>
<text x="120" y="366" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(before rebound)</text>
<text x="250" y="350" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Rebound</text>
<text x="250" y="366" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(25% of displaced)</text>
<text x="380" y="350" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">ICT own footprint</text>
<text x="380" y="366" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(life cycle)</text>
<text x="510" y="350" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Net avoided</text>
<text x="510" y="366" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(before attribution)</text>
<text x="340" y="390" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Hypothetical values in t CO2e per year; claimable share at attribution 0.5 is 552.5</text>
</svg>

---

### Worked Example: Net Avoided Emissions, Sensitivity, and Baseline Drift

The script uses hypothetical inputs. The first part models a video conferencing service replacing some business trips. The second part compares a static and a dynamic baseline for a long-lived energy-saving device.

**Example**

```python
def displaced_case(meetings, displacement, travellers, kg_per_trip,
                   kg_digital_per_meeting, rebound, attribution):
    """All results in tonnes CO2e per year."""
    displaced = meetings * displacement * travellers * kg_per_trip
    own = meetings * kg_digital_per_meeting
    rebound_kg = rebound * displaced
    net = displaced - rebound_kg - own
    claimable = attribution * net
    return displaced / 1000, rebound_kg / 1000, own / 1000, net / 1000, claimable / 1000


def break_even_displacement(meetings, travellers, kg_per_trip, kg_digital_per_meeting, rebound):
    own = meetings * kg_digital_per_meeting
    d_max = meetings * travellers * kg_per_trip
    return own / (d_max * (1 - rebound))


def lifetime_avoided(kwh_saved, ci0, decline, years, own_kwh, embodied_kg, dynamic):
    gross = own = 0.0
    for t in range(years):
        ci = ci0 * ((1 - decline) ** t if dynamic else 1.0)
        gross += kwh_saved * ci
        own += own_kwh * ci
    return gross, own, embodied_kg, gross - own - embodied_kg


if __name__ == "__main__":
    meetings, travellers, kg_trip = 10_000, 2, 250.0
    kg_digital, rebound, alpha = 2.0, 0.25, 0.5

    d, r, o, n, c = displaced_case(meetings, 0.30, travellers, kg_trip, kg_digital, rebound, alpha)
    print("Base case (tCO2e per year)")
    print(f"  {'displaced emissions':<28}{d:>8.1f}")
    print(f"  {'rebound (' + format(rebound, '.0%') + ')':<28}{r:>8.1f}")
    print(f"  {'ICT own footprint':<28}{o:>8.1f}")
    print(f"  {'net avoided emissions':<28}{n:>8.1f}")
    print(f"  {'claimable (alpha = ' + str(alpha) + ')':<28}{c:>8.1f}")
    print(f"  {'displaced / own footprint':<28}{d / o:>7.0f}x")
    print(f"  {'net / own footprint':<28}{n / o:>7.0f}x")

    print()
    print(f"{'displ.':>11}{'displaced':>12}{'rebound':>10}{'net':>10}")
    for s in (0.0, 0.01, 0.05, 0.30, 0.60):
        d, r, o, n, _ = displaced_case(meetings, s, travellers, kg_trip, kg_digital, rebound, alpha)
        print(f"{s:>11.1%}{d:>12.1f}{r:>10.1f}{n:>10.1f}")
    be = break_even_displacement(meetings, travellers, kg_trip, kg_digital, rebound)
    print(f"Break-even displacement rate: {be:.2%}")

    print()
    print("Reference-scenario drift, 10-year life (kg CO2e per unit)")
    print(f"{'baseline':<10}{'gross avoided':>15}{'own operation':>16}{'embodied':>11}{'net':>8}")
    rows = {}
    for name, dyn in (("static", False), ("dynamic", True)):
        g, own, emb, net = lifetime_avoided(100.0, 0.40, 0.05, 10, 5.0, 8.0, dyn)
        rows[name] = g
        print(f"{name:<10}{g:>15.1f}{own:>16.1f}{emb:>11.1f}{net:>8.1f}")
    change = rows["dynamic"] / rows["static"] - 1
    print(f"Change in gross avoided emissions with a falling-intensity baseline: {change:.1%}")
```

**Output**

Values are approximate and formatting may differ slightly.



```
Base case (tCO2e per year)
  displaced emissions           1500.0
  rebound (25%)                  375.0
  ICT own footprint               20.0
  net avoided emissions         1105.0
  claimable (alpha = 0.5)        552.5
  displaced / own footprint        75x
  net / own footprint              55x

     displ.   displaced   rebound       net
       0.0%         0.0       0.0     -20.0
       1.0%        50.0      12.5      17.5
       5.0%       250.0      62.5     167.5
      30.0%      1500.0     375.0    1105.0
      60.0%      3000.0     750.0    2230.0
Break-even displacement rate: 0.53%

Reference-scenario drift, 10-year life (kg CO2e per unit)
baseline    gross avoided   own operation   embodied     net
static              400.0            20.0        8.0   372.0
dynamic             321.0            16.1        8.0   297.0
Change in gross avoided emissions with a falling-intensity baseline: -19.7%
```

**Interpretation.** In the base case, the ICT footprint is small relative to displaced emissions, so net benefit is robust to the footprint assumption. Break-even displacement is only about 0.5%. The result is dominated instead by the displacement rate and the rebound fraction, which are the least certain inputs. Net benefit ranges from roughly zero to over 2,000 t CO2e as the displacement rate moves from 1% to 60%. Attribution then halves the claimable amount in this illustration. In the second case, a baseline whose intensity falls 5% per year reduces lifetime gross avoided emissions by about 20% compared with a static baseline. All inputs are hypothetical and chosen to illustrate the mechanics, not to represent measured values.

---

### Standards, Guidance, and Regulatory Context

Status, scope, and application dates in this area change often, so consult the current texts.

| Instrument | Relevance | Notes |
| --- | --- | --- |
| GHG Protocol Corporate and Scope 3 Standards | Define inventory accounting; avoided emissions are outside the inventory | Guidance calls for project-based calculation and separate reporting of avoided emissions; they must not be netted against Scope 1, 2, or 3 |
| GHG Protocol and WRI comparative emissions working paper (2019) | Early guidance on communicating comparative product impacts | A working document; it states that companies publishing comparative impacts should also publish their complete inventory |
| GHG Protocol actions and market instruments work | Ongoing standard-development consultation | A public consultation on a white paper on actions and market instruments includes a section on avoided emissions from the use of sold products. Outcome status should be verified |
| WBCSD Guidance on Avoided Emissions | Voluntary methodology: eligibility, assessment, communication, monitoring | Version 2.0, produced with PRé, drew on member testing, expert review, and a 60-day open consultation launched during COP29. It covers seven areas, from understanding avoided emissions through validating eligibility, assessment, reporting, tracing, leveraging, and implementation. Secondary sources date the revision to July 2025 |
| IEC 63372 | International standard on avoided emissions | Secondary reporting says it has applied since January 2026 and covers only electrical and electronic products. Verify scope and edition |
| ITU-T L.1480 (2022) | Assessing how ICT solutions impact GHG emissions of other sectors | ICT-specific methodology for enabling effects |
| ITU-T L.1410 and ETSI ES 203 199 | LCA methodology for ICT goods, networks, and services | Basis for the ICT footprint term |
| ISO 14040 and ISO 14044 | LCA principles and requirements | Foundation for scenario comparison |
| ISO 14067 | Carbon footprint of products | Quantifies the footprint side |
| ISO 14064-2 | Quantification of GHG reductions at project level | Project-based baseline logic |
| ISO 14071 | Critical review processes for LCA | Used for independent review of calculations |
| EU Corporate Sustainability Reporting Directive and ESRS E1 | Climate disclosure for covered companies | Secondary reporting says the climate standard requires gross reduction targets, without avoided emissions, and that the rule continues in the simplified standards of July 2026. |
| Science Based Targets initiative (SBTi) | Corporate target validation | Avoided emissions are not counted toward near-term or net-zero targets [Unverified for the latest edition] |
| Directive (EU) 2024/825 (empowering consumers for the green transition) | Restricts generic environmental claims and claims based on offsetting | Applies from late 2026 in Member States, subject to transposition. Verify national implementation [Climate Action and Waste Reduction +4](https://www.weforum.org/stories/climate-action/avoided-emissions-unlock-low-carbon-investment/) |

[Inference] Across these instruments, a stable consensus is emerging on three points: avoided emissions are a separate metric, they require transparent baselines and independent review, and they must not substitute for absolute reduction of the organization's own inventory.

---

### Evidence: Estimates and Critiques

#### Notable Estimates

| Source | Headline claim | Caveats |
| --- | --- | --- |
| GeSI SMARTer2030 (2015, with Accenture) | ICT could enable roughly a 20% reduction of projected 2030 business-as-usual global emissions (about 12 GtCO2e), roughly ten times ICT's own projected footprint | Top-down, industry-commissioned; business-as-usual baseline and rebound treatment have been criticized |
| GSMA enablement reports (2019 onward) | Mobile-enabled emissions reductions estimated at about ten times the mobile industry's own footprint | Industry-produced; relies on attributing savings to mobile connectivity |
| IEA, *Digitalization and Energy* (2017) | Digital technologies could reduce energy use in some sectors but the net depends on rebound and policy | Describes scenarios and uncertainty; not a net forecast |
| IEA, *Energy and AI* (2025) | Widespread adoption of existing AI applications could yield emissions reductions by 2035 that exceed data center emissions, but this is not assured | Scenario-based; assumes adoption and does not guarantee realization [Unverified for current edition] |
| Rolnick and colleagues, *Tackling Climate Change with Machine Learning* (2019, later versions) | Catalogs ML application areas for mitigation and adaptation | A survey of opportunities; not a net accounting |

#### Critiques and Review Literature

| Source | Main point |
| --- | --- |
| Bieser and colleagues (2023), review of ICT footprint and abatement assessments | Assessments of abatement potential vary widely and often use inconsistent boundaries, baselines, and rebound treatment |
| Freitag and colleagues (2021), *Patterns* | Critiques estimates and trends in ICT climate impact, including optimistic enabling claims and reliance on efficiency trends |
| Coroama and Mattern (2019) and related work on digital rebound | Argue that systemic rebound and induction are underrepresented in digitalization narratives |
| Kaack and colleagues (2022) | Distinguish compute impacts, application impacts, and system-level impacts of AI, and show that system-level effects are rarely assessed |
| Lange, Pohl, and Santarius (2020) | Examine how digitalization may increase or decrease energy demand through mechanisms that include rebound |

#### Recurring Patterns in the Evidence

- Top-down estimates report large potentials. Bottom-up and ex-post evidence is thinner and more mixed.
- Baselines are often business-as-usual projections that are not documented or stress-tested.
- Rebound and induction are frequently omitted or treated qualitatively.
- Industry-commissioned studies dominate the enabling literature, which creates conflict-of-interest risk.
- Potential savings are often reported as if realized.
- Individual studies are rarely validated against observed national or sector emissions.

[Inference] Taken together, these patterns suggest that large aggregate enabling claims should be read as upper-bound scenarios. Specific, well-measured applications (for example, certain building controls or logistics optimizations) have better evidence than economy-wide figures.

---

### AI-Specific Considerations

AI intensifies the enabling debate because it adds both a growing compute footprint and a broad claim of application benefits.

| Issue | Explanation |
| --- | --- |
| Counterfactual choice | The relevant baseline is often conventional software or a simpler model, not a manual process. Savings attributable to AI specifically may be much smaller than savings attributable to digitalization in general |
| Compute footprint | Training and inference add first-order emissions that must be counted in the solution scenario |
| Machine-driven demand | Automated invocation can expand usage with no natural ceiling, which raises rebound risk |
| Induction | AI can reduce costs in carbon-intensive industries (for example, extraction), producing negative enabling effects |
| Realization gap | Potential from grid forecasting, materials discovery, or efficiency control depends on adoption, regulation, and investment |
| Attribution | Savings from climate science or discovery are diffuse and hard to allocate |
| Measurement | Ex-post validation of AI-enabled reductions is rare. Claims should be separated into pilot-measured and extrapolated values |

A defensible AI enabling claim states the non-AI alternative, includes compute emissions, reports adoption evidence, and separates measured from extrapolated savings.

---

### Reporting and Communication

#### Do and Do Not

| Do | Do not |
| --- | --- |
| Report avoided emissions separately from the inventory | Subtract avoided emissions from Scope 1, 2, or 3 totals |
| Report the gross inventory and ICT footprint in full | Use avoided emissions to claim "net-zero" or "carbon-neutral" status |
| State the reference scenario, functional unit, boundary, and time horizon | Hide the baseline or compare against a worst-case alternative |
| Include rebound and induction, or state that they were not assessed | Present potential savings as realized outcomes |
| Present ranges and uncertainty | Present single-point values with false precision |
| Disclose attribution rules and avoid double counting | Claim 100% of savings shared with other actors |
| Distinguish measured from modeled values | Extrapolate from pilot results without stating the assumptions |
| Obtain independent review for external claims | Aggregate unlike solutions into one total without method |

#### Illustrative Disclosure Template

The following reviewable structure is illustrative. All values are placeholders.

```yaml
avoided_emissions_disclosure:
  version: 1
  solution: "video conferencing service"
  functional_unit: "one meeting held"
  period: "2026"
  boundary:
    includes: ["devices (allocated embodied)", "networks", "data centers", "end-of-life"]
  reference_scenario:
    description: "share of meetings that would otherwise require travel"
    type: "status quo"
    dynamic: false
    justification: "customer survey and booking data"
  parameters:
    displacement_rate: {value: 0.30, basis: "survey", range: [0.05, 0.60]}
    rebound_fraction: {value: 0.25, basis: "literature", range: [0.10, 0.50]}
  results_t_co2e:
    displaced: 1500
    rebound: 375
    ict_footprint: 20
    net_avoided: 1105
    claimable_share: {alpha: 0.5, value: 552.5}
  separate_from_inventory: true
  inventory_netting: false
  attribution_rule: "shared equally with customer organization"
  uncertainty_method: "sensitivity analysis over displacement and rebound ranges"
  review: {type: "independent critical review", standard: "ISO 14071"}
  limitations: ["reference scenario is hypothetical", "induced demand not modeled"]
```

---

### Governance and Strategy

| Principle | Practice |
| --- | --- |
| Footprint first | Reduce the ICT sector's own absolute emissions before relying on enabling claims. Enabling benefits do not justify unlimited growth of the footprint |
| Treat avoided emissions as decision support | Use them to prioritize solutions and investments, not to offset or net against the inventory |
| Pair enablement with limits | Enabling effects are strongest when complemented by caps, carbon prices, or regulation that stop savings being re-spent on additional consumption |
| Lock in savings | After optimization, retire freed capacity (energy, hardware, fleets) instead of reallocating it to new load |
| Screen for induction | Assess whether the solution also increases emissions in other sectors, including carbon-intensive customers |
| Validate ex post | Monitor outcomes and compare them against projections, then revise claims |
| Prefer measured over modeled | Use telemetry and metering from deployments, and be clear when values are extrapolated |
| Avoid double counting | Agree attribution rules across the value chain |
| Align with absolute targets | Report gross emissions reductions toward science-based targets, and report avoided emissions separately |

[Inference] Whether avoided-emissions metrics increase or reduce real-world emissions depends on how they are used: as a tool for prioritizing effective solutions, or as a way to excuse growth in the reporting entity's own emissions.

---

### Pitfalls and Greenwashing Risks

| Pitfall | Explanation |
| --- | --- |
| Netting against the inventory | Subtracting avoided emissions from reported emissions conflates a counterfactual with measured emissions |
| Favorable baseline selection | A weak or outdated alternative inflates savings |
| Ignoring the ICT footprint | Omitting embodied device and data center emissions overstates net benefit |
| Ignoring rebound and induction | Savings may be re-spent, or ICT may support higher-emitting activity elsewhere |
| Potential presented as realized | Ex-ante scenarios reported as achieved outcomes |
| Static baseline over a long life | Overstates savings as grids and technologies decarbonize |
| Double counting | Multiple actors claim the same savings |
| Misleading ratios | A high enabling ratio presented as proof of net benefit |
| Scale extrapolation | Pilot results applied economy-wide without evidence of generalizability |
| Customer-driven savings claimed by vendor | The vendor claims reductions the customer would have achieved anyway |
| Sectoral cherry-picking | Reporting positive enabling in some sectors while omitting negative ones |
| Using enabling claims to avoid reductions | Presenting handprint as a substitute for cutting the footprint |

---

### Limitations and Uncertainty

- Avoided emissions rest on hypothetical baselines, so they cannot be verified in the way inventory emissions can. The counterfactual is not observed.
- Displacement rates, rebound fractions, and persistence of savings are context-specific and often poorly measured. Values in the examples are hypothetical.
- Top-down sector estimates depend heavily on adoption scenarios and business-as-usual assumptions.
- Standards and guidance (WBCSD, GHG Protocol, IEC, ISO, EU regulation) are changing, and some details cited here come from secondary summaries. Verify against current primary texts.
- Estimates for ICT's own footprint and for enabling potential differ across studies and are periodically revised. Treat quoted numbers as indicative.
- Behavior of real systems under ICT deployment may vary significantly with regulation, prices, user behavior, and grid mix.
- Attribution is a convention and not a physical quantity, and different conventions yield different claimable shares.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "ICT's enabling effects are ten times its footprint, so it is a net climate solution." | Ratios of potential savings to footprint ignore rebound, induction, baseline credibility, and whether savings are realized |
| "Avoided emissions reduce a company's emissions." | They compare against a hypothetical scenario and do not change the company's inventory |
| "Avoided emissions can offset a company's own emissions." | Guidance and reporting frameworks treat them as a separate metric that is not netted against inventories or targets |
| "Digital substitution always saves emissions." | Substitution can be partial, trigger rebound, and add device and infrastructure footprints |
| "Optimization always lowers total emissions." | Optimization can also lower the cost of carbon-intensive activity and expand output |
| "Savings estimated at deployment persist for the whole product life." | Behavioral savings often decay, and baselines drift as energy systems change |
| "More claimants mean more verified benefit." | If shares exceed 100% in total, claims double count the same reduction |
| "Enabling effects are only positive." | Induction and systemic effects can be negative, and some frameworks ask that they be assessed |

---

**Conclusion**

Enabling effects and avoided emissions are the analytical link between the ICT footprint and the claim that digitalization supports decarbonization. The concept is useful for prioritizing solutions, but it is only as credible as its baseline, boundary, displacement and rebound assumptions, attribution rules, and uncertainty treatment. Net impact requires accounting for the ICT life cycle, positive and negative second-order effects, and systemic third-order effects. Avoided emissions must be reported separately from the inventory and never used to net out the organization's own emissions. Credible practice combines absolute reduction of the ICT footprint, transparent and independently reviewed avoided-emissions estimates, ex-post validation, and complementary measures such as caps and capacity retirement that prevent enabled savings from being re-spent.

**Related Topics**

- Rebound effects and the Jevons Paradox in digital systems
- Dematerialization, decoupling, and digital sufficiency
- Life cycle assessment of ICT and embodied emissions
- GHG Protocol Scope 1, 2, and 3 accounting and the inventory boundary
- WBCSD Guidance on Avoided Emissions and IEC 63372
- Handprint and footprint frameworks
- ITU-T L.1480 and ICT enabling-effect methodologies
- AI energy consumption and AI for climate applications
- Science-based targets and gross-emissions reduction pathways
- Green claims regulation and greenwashing risk
- Consequential LCA and counterfactual baselines
- Smart grids, building automation, and logistics optimization
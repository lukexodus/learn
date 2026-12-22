## Tesla Vertical Integration Strategy


### Introduction and Scope

Tesla is the most prominent contemporary example of **selective, control-point vertical integration** in manufacturing. The traditional automotive architecture is tiered. The original equipment manufacturer (OEM) designs and assembles the vehicle, Tier 1 suppliers deliver complete systems, and Tier 2 and Tier 3 suppliers provide components and materials. Tesla moved a growing share of these layers inside one enterprise boundary: process equipment, large castings, battery cells and cell materials, power electronics, software, AI training compute, chip design, direct sales, service, and charging.

The integration is not total. Tesla still buys cells, semiconductors, raw ores, and many vehicle components. One analyst framing describes Tesla as integrated around selected control points rather than in a clean textbook sense. [logisticsviewpoints](https://logisticsviewpoints.com/2026/04/20/what-tesla-reveals-about-vertical-integration-in-supply-chains/)

This reference covers:

- Foundational concepts and the economic logic of make-versus-buy decisions
- The layer-by-layer integration map, from materials to customer relationship
- The quantitative economics: breakeven volume, learning curves, and risk-adjusted value
- How the strategy evolved from the early outsourced Roadster era to the 2026 battery-materials and semiconductor build-out
- Failure modes, trade-offs, and lessons for supply chain architects

**Key Points**

- Tesla integrates where it believes a capability is **strategically differentiating**, **supply-constrained**, or **tightly coupled** to its product architecture. It does not integrate uniformly.
- Integration works economically only above a **breakeven volume** and at sufficient **capacity utilization**. Below that, fixed costs dominate and it becomes a liability.
- The strategy has moved upstream over time, from vehicle assembly toward cells, cell materials, lithium refining, and semiconductors.
- Several initiatives have been slower or less successful than announced, including the 4680 cell ramp and the early Model 3 automation strategy. Announced targets should be separated from demonstrated output.
- Many 2026 figures in public coverage come from company shareholder updates, secondary analyses, or press reports. Treat unconfirmed capacity and cost numbers as approximate.

### Foundational Concepts

**Vertical integration**: Bringing activities that were previously performed by other firms in the value chain inside the company. **Backward integration** moves toward suppliers (materials, components). **Forward integration** moves toward customers (sales, service, charging).

**Make-versus-buy**: The decision between producing an input internally and purchasing it from the market. It depends on cost, capability, strategic control, risk, and flexibility.

**Transaction cost economics (TCE)**: A framework associated with Oliver Williamson. Firms integrate when market transactions are costly because of **asset specificity** (investments valuable only to one relationship), **uncertainty**, and **frequency**. Specific assets create **hold-up risk**, where one party exploits the other's lock-in.

**Degree of vertical integration (DVI)**: A common measure is value added divided by revenue. Definitions vary across studies, so any single-number claim about a company's integration percentage depends on the method.

$$\text{DVI} = \frac{\text{Revenue} - \text{Purchased inputs}}{\text{Revenue}}$$

**Tapered integration**: Producing part of an input internally while buying the rest. This gives cost benchmarking, a supply fallback, and volume flexibility.

**Quasi-integration**: Control without ownership, such as long-term contracts, joint ventures, equity stakes, or co-located supplier operations.

**Control point**: A step in the chain where ownership gives disproportionate leverage over cost, performance, speed of iteration, or supply security.

**Regionalization**: Building supply chains that are substantially self-contained within a trade region to reduce exposure to tariffs, export controls, and long logistics.

**Learning curve (Wright's law)**: Unit cost falls by a roughly constant percentage each time cumulative production doubles.

### Strategic Rationale: Why Tesla Integrates

| Driver | Mechanism | Tesla illustration | Principal risk |
| --- | --- | --- | --- |
| Cost reduction | Remove supplier margin, redesign across interfaces | Large single-piece castings, in-house cell materials | Capital sunk before volume exists |
| Speed of iteration | Collapse design, tooling, and production feedback loops | Process equipment built by an owned automation unit | Internal bottlenecks replace supplier ones |
| Supply security | Avoid dependence on constrained or geopolitically exposed suppliers | Lithium refining, cathode materials, own chip design | Execution failure leaves neither supply source |
| Product architecture | Enable designs that need cross-domain optimization | Structural battery pack, software-defined vehicle | Rigid coupling reduces flexibility |
| Data and customer relationship | Own sales, service, and software update channels | Direct sales, over-the-air updates, Supercharger network | Regulatory limits on direct sales in some regions |
| Strategic optionality | Reuse assets across vehicles, energy storage, and robotics | Cell capacity serving cars and stationary storage | Diversification dilutes focus |

Tesla's own investor communications reflect this logic. The company's Q1 2026 shareholder update says it is making investments to secure access to key materials and components in each region across vehicle, energy and AI, and that it has announced further regionalization and vertical integration of critical supply chains. Its quarterly SEC filing lists vertical integration of its battery and semiconductor supply chains as a means of pursuing cost reductions and operational efficiencies. [sec](https://www.sec.gov/Archives/edgar/data/0001318605/000162828026026551/exhibit991.htm)[sec](https://www.sec.gov/Archives/edgar/data/0001318605/000162828026066775/tsla-20260930.htm)

### Integration Map Across the Value Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Tesla Integration Map by Value Chain Layer (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Tesla Integration Map by Value Chain Layer (svg_diagram)</text>
<text x="450" y="52" text-anchor="middle" font-size="13" fill="#111111">Material and product flow (left to right)</text>
<rect x="15" y="70" width="135" height="190" rx="8" fill="#f2f2f2" stroke="#555555" stroke-width="2" stroke-dasharray="2,4" />
<text x="82" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Raw Materials</text>
<text x="82" y="122" text-anchor="middle" font-size="11" fill="#111111">Spodumene ore,</text>
<text x="82" y="138" text-anchor="middle" font-size="11" fill="#111111">nickel, graphite,</text>
<text x="82" y="154" text-anchor="middle" font-size="11" fill="#111111">phosphate</text>
<text x="82" y="236" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Purchased</text>
<rect x="162" y="70" width="135" height="190" rx="8" fill="#eaf5ea" stroke="#3b7a3b" stroke-width="2" stroke-dasharray="8,4" />
<text x="229" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Materials Processing</text>
<text x="229" y="122" text-anchor="middle" font-size="11" fill="#111111">Lithium hydroxide</text>
<text x="229" y="138" text-anchor="middle" font-size="11" fill="#111111">refinery, cathode</text>
<text x="229" y="154" text-anchor="middle" font-size="11" fill="#111111">material, dry-</text>
<text x="229" y="170" text-anchor="middle" font-size="11" fill="#111111">electrode process</text>
<text x="229" y="236" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Owned, ramping</text>
<rect x="309" y="70" width="135" height="190" rx="8" fill="#eaf5ea" stroke="#3b7a3b" stroke-width="2" stroke-dasharray="8,4" />
<text x="376" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Cells and Packs</text>
<text x="376" y="122" text-anchor="middle" font-size="11" fill="#111111">4680 (Texas),</text>
<text x="376" y="138" text-anchor="middle" font-size="11" fill="#111111">LFP (Nevada),</text>
<text x="376" y="154" text-anchor="middle" font-size="11" fill="#111111">plus supplier</text>
<text x="376" y="170" text-anchor="middle" font-size="11" fill="#111111">cells, pack assembly</text>
<text x="376" y="236" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Hybrid (tapered)</text>
<rect x="456" y="70" width="135" height="190" rx="8" fill="#fdf1e0" stroke="#b36b00" stroke-width="3" />
<text x="523" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Manufacturing</text>
<text x="523" y="122" text-anchor="middle" font-size="11" fill="#111111">Vehicle and energy</text>
<text x="523" y="138" text-anchor="middle" font-size="11" fill="#111111">assembly, large</text>
<text x="523" y="154" text-anchor="middle" font-size="11" fill="#111111">castings, process</text>
<text x="523" y="170" text-anchor="middle" font-size="11" fill="#111111">equipment</text>
<text x="523" y="236" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Owned</text>
<rect x="603" y="70" width="135" height="190" rx="8" fill="#e8eef7" stroke="#335c99" stroke-width="2" stroke-dasharray="8,4" />
<text x="670" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Software and Silicon</text>
<text x="670" y="122" text-anchor="middle" font-size="11" fill="#111111">Firmware, driving</text>
<text x="670" y="138" text-anchor="middle" font-size="11" fill="#111111">software, AI training</text>
<text x="670" y="154" text-anchor="middle" font-size="11" fill="#111111">compute, chip design</text>
<text x="670" y="170" text-anchor="middle" font-size="11" fill="#111111">(foundries external)</text>
<text x="670" y="236" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Design owned</text>
<rect x="750" y="70" width="135" height="190" rx="8" fill="#f3e8f7" stroke="#7a3b99" stroke-width="3" />
<text x="817" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Customer Layer</text>
<text x="817" y="122" text-anchor="middle" font-size="11" fill="#111111">Direct sales,</text>
<text x="817" y="138" text-anchor="middle" font-size="11" fill="#111111">service, charging,</text>
<text x="817" y="154" text-anchor="middle" font-size="11" fill="#111111">insurance, owned</text>
<text x="817" y="170" text-anchor="middle" font-size="11" fill="#111111">robotaxi fleet</text>
<text x="817" y="236" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Mostly owned</text>
<line x1="150" y1="165" x2="160" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arrT)" />
<line x1="297" y1="165" x2="307" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arrT)" />
<line x1="444" y1="165" x2="454" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arrT)" />
<line x1="591" y1="165" x2="601" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arrT)" />
<line x1="738" y1="165" x2="748" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arrT)" />
<line x1="817" y1="290" x2="523" y2="290" stroke="#7a3b99" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrT)" />
<text x="670" y="312" text-anchor="middle" font-size="12" fill="#111111">Fleet data and customer feedback to software and manufacturing</text>

<text x="15" y="350" font-size="13" font-weight="bold" fill="`#111111`">Legend (border style shows ownership depth)</text>

<rect x="15" y="362" width="60" height="26" rx="4" fill="`#ffffff`" stroke="`#111111`" stroke-width="3" />

<text x="85" y="380" font-size="12" fill="`#111111`">Solid thick: owned and operated</text>

<rect x="330" y="362" width="60" height="26" rx="4" fill="`#ffffff`" stroke="`#111111`" stroke-width="2" stroke-dasharray="8,4" />

<text x="400" y="380" font-size="12" fill="`#111111`">Dashed: partial, hybrid, or ramping</text>

<rect x="650" y="362" width="60" height="26" rx="4" fill="`#ffffff`" stroke="`#111111`" stroke-width="2" stroke-dasharray="2,4" />

<text x="720" y="380" font-size="12" fill="`#111111`">Dotted: purchased</text>

<text x="450" y="425" text-anchor="middle" font-size="12" fill="`#111111`">Classification is a simplified synthesis. Ownership depth varies by product, region, and year.</text>

</svg>

### Evolution Timeline

```mermaid
timeline
    title Tesla Vertical Integration Milestones (dates approximate)
    2008 to 2012 : Roadster built on an outsourced glider : Fremont plant acquired in 2010 : First Superchargers in 2012
    2014 to 2017 : Gigafactory 1 with Panasonic : SolarCity acquisition and Grohmann Engineering : Direct insurance launched in 2017
    2018 to 2020 : Model 3 over-automation difficulties : In-house self-driving computer in 2019 : Maxwell dry-electrode acquisition : Battery Day in 2020
    2021 to 2023 : Chip shortage firmware rewrites : Giga casting scaled : NACS charging standard opened in 2022 : Lithium refinery construction starts in 2023
    2024 to 2025 : 4680 ramp tied to Cybertruck : Samsung foundry agreement for AI6 : Dojo reportedly wound down
    2026 : Lithium refinery operational : Cathode and LFP ramp : Terafab announced : AI5 taped out
```

#### Phase 1: Outsourced Origins (2003–2012)

Early Tesla relied on partners for much of the vehicle. The Roadster used a body platform sourced from another manufacturer, with Tesla's own battery pack and powertrain. The purchase of the Fremont plant in 2010 gave Tesla control of final assembly. The first Superchargers (2012) began the forward integration into charging.

#### Phase 2: Scale Through Partnership and Acquisition (2014–2017)

Gigafactory 1 in Nevada was a quasi-integration model, co-developed with Panasonic for cylindrical cells. Tesla also acquired SolarCity and the automation firm Grohmann Engineering, which became its in-house factory equipment capability. Direct insurance followed in 2017.

#### Phase 3: Over-Automation and Correction (2018–2020)

During the Model 3 ramp, Tesla attempted a highly automated final assembly process and encountered serious bottlenecks. Management later acknowledged that excessive automation had been a mistake. This episode is a standard example that **integration and automation raise execution risk as well as potential efficiency**. In this period Tesla also moved to its own self-driving computer and acquired Maxwell Technologies for dry-electrode battery technology.

#### Phase 4: Integration as Resilience (2021–2023)

During the global semiconductor shortage, Tesla's ability to rewrite vehicle firmware to support alternate chips was cited as a benefit of owning the software stack. [Inference] This supports a view that software ownership acts as a form of supply chain flexibility. Large single-piece castings, a lithium refinery start, and opening its charging connector standard to other OEMs followed.

#### Phase 5: Materials and Silicon Integration (2024–2026)

Integration moved upstream into materials processing and downstream-adjacent into chips and compute, as detailed in the sections below.

### Layer-by-Layer Analysis

#### Layer 1: Manufacturing Process and Equipment

- **Giga casting**: Tesla adopted very large high-pressure die casting machines to produce major underbody sections as single parts instead of assemblies of dozens of stamped pieces. Company claims cite large reductions in part count, robot count, and floor space. Realized benefits vary by model and plant.
- **In-house automation**: An owned equipment unit lets Tesla co-design products and production lines and iterate on tooling without negotiating with external integrators.
- **Product architecture coupling**: The structural battery pack and integrated castings only pay off when product design and process design are developed together. This is a **design-process coupling** that suppliers cannot easily replicate on a purchase order.
- **Diffusion risk**: Casting approaches have since been adopted by other automakers, so process advantages erode unless continuously renewed.

#### Layer 2: The Battery Value Chain

The battery chain is the most capital-intensive integration effort and the one most visibly changing during 2026.

- Tesla's lithium refinery near Robstown, Texas broke ground in May 2023 and was operational by January 2026. Tesla describes it as the first spodumene to lithium hydroxide refinery in North America. Sources differ on the exact start month, so treat it as early 2026. [Substack](https://christopherchico.substack.com/p/tesla-is-quietly-building-the-most)[sec](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003837/exhibit991.htm)
- At Giga Texas, the first large-scale cathode active material facility in North America started operating in August 2026, but still depends on imported precursor material, except for lithium hydroxide. [Substack](https://michaelsura.substack.com/p/tesla-deepens-vertical-integration)
- For 4680 cells, Tesla reports producing both anode and cathode with its dry-electrode process in Austin. [sec](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003837/exhibit991.htm)
- In Nevada, the LFP (lithium iron phosphate) line runs on equipment acquired from CATL rather than proprietary technology. Tesla also reports that it has shipped its first Megapacks made solely with its own LFP cells. [Substack](https://christopherchico.substack.com/p/tesla-is-quietly-building-the-most)[sec](https://www.sec.gov/Archives/edgar/data/0001318605/000162828026066738/exhibit9914.htm)
- Tesla's Q3 2026 update lists the following installed or expected annual capacities: LFP in Nevada at 7 GWh (early ramp), 4680 in Texas above 40 GWh (production), cathode materials at 10 GWh (early ramp), lithium refining at 30 GWh (early ramp), and a 4680 line in Berlin under construction. The same document cautions that installed capacity does not equal current output. [sec](https://www.sec.gov/Archives/edgar/data/0001318605/000162828026066738/exhibit9914.htm)
- The 4680 story is mixed. Tesla framed putting 4680 cells back into some Model Y packs as supply chain diversification against tariff and trade-barrier risk, and one analysis noted that the Cybertruck, the main 4680 vehicle, sold below production capacity. This illustrates **demand-side risk to integrated assets**: if the product that anchors the cell line underperforms, utilization suffers. [electrek](https://electrek.co/2026/01/28/tesla-puts-4680-battery-cells-back-in-model-y/)[Substack](https://christopherchico.substack.com/p/tesla-is-quietly-building-the-most)

**Tapered integration in practice**: Tesla continues to buy cells from established suppliers (historically Panasonic, LG Energy Solution, and CATL) while building its own cell and materials capacity. This keeps a supply fallback and a cost benchmark.

**Technical enabler**: Dry-electrode coating removes the solvent-based slurry and drying steps from electrode production. In-house cathode powder allows particle properties to be tuned for that process [Inference]. Cost reductions attributed to the process are company projections and remain unverified at scale. Whether dry electrode will work well for LFP is uncertain.

**Rationale for energy storage**: Stationary storage (Megapack) provides a second outlet for cell capacity, so the cell investment is not tied only to vehicle demand.

#### Layer 3: Powertrain and Power Electronics

Tesla designs and produces its own motors, inverters, and battery management systems, which allows tight control of efficiency and thermal behavior. Semiconductor devices inside those systems are still purchased, so this layer is integrated at the design and assembly level, not at the device-fabrication level.

#### Layer 4: Software, Compute, and Silicon

- **Vehicle software and firmware**: Tesla owns the operating software and update pipeline, which supports over-the-air improvements and fast adaptation to substitute parts.
- **AI compute for training**: Tesla's quarterly update describes Cortex training clusters at Giga Texas, and a plan to reach 400 MW of AI training compute by year-end 2026. [sec](https://www.sec.gov/Archives/edgar/data/0001318605/000162828026066738/exhibit9914.htm)
- **Chip design**: Tesla designs its own inference chips. The AI5 chip taped out in April 2026, with small quantities expected in 2026 and volume production in 2027, built by TSMC and Samsung rather than at Terafab. The AI6 chip was reportedly delayed by roughly six months because Samsung's 2nm production slipped. [Wikipedia](https://en.wikipedia.org/wiki/Terafab)[electrek](https://electrek.co/2026/03/22/tesla-spacex-terafab-chip-factory-ai-desperation/)
- **Fabrication ambitions (Terafab)**: At the January 28, 2026 earnings call, Musk said Tesla would need its own chip fab or face a supply constraint within three to four years. Terafab was announced on March 21, 2026 as a joint venture involving Tesla, SpaceX, and xAI. Tesla is building a smaller research fab on the North Campus of Giga Texas, which Musk described in April as costing roughly $3 billion and capable of a few thousand wafers per month. Tesla says it plans to start commissioning equipment at the Austin fab in 2027. [TERAFAB Launched. Here Is What Elon Musk Actually Built. — FinTech Weekly +3](https://www.fintechweekly.com/news/terafab-launch-tesla-spacex-xai-chip-factory-austin-march-2026)
- **Skepticism**: Morgan Stanley estimated the total cost could reach $35 to $40 billion and cautioned that chips would not come out of Terafab before 2028 even in an optimistic case. Headline budget figures for the project conflict across sources [Unverified], and the scope and ownership split among the partners may change. [futuristspeaker](https://futuristspeaker.com/future-of-work/terafab-the-worlds-next-generation-chip-factory/)
- **Dojo**: Tesla's custom training-chip effort was reported to have been wound down in 2025, and later references to a follow-on have appeared. Its current status is [Unverified].

**Architectural observation**: Chip integration is the clearest example of a **capability gap risk**. Tesla has substantial design capability, but leading-edge fabrication is a different skill with extreme capital intensity and yield learning. This is the point where the "integrate when you have the capability" test is least clearly satisfied.

#### Layer 5: Forward Integration (Sales, Service, Charging, Fleet)

- **Direct sales and service**: Tesla sells directly to customers, which gives it pricing control, a direct demand signal, and customer data. Some jurisdictions restrict manufacturer-direct sales, so this varies by region.
- **Charging network**: Tesla's 2025 annual report describes a global Supercharger footprint alongside manufacturing across North America, Europe, and Asia. The company's connector standard was later opened to other manufacturers, turning an owned asset into an industry standard that other OEMs access. [logisticsviewpoints](https://logisticsviewpoints.com/2026/04/20/what-tesla-reveals-about-vertical-integration-in-supply-chains/)
- **Owned fleet allocation**: Tesla's outlook language says deliveries and deployments depend on demand, supply chain readiness, and allocation between sales to customers and use in its owned and operated fleet. This shows forward integration into operating the product itself. [sec](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003837/exhibit991.htm)
- **Insurance and financing**: These add data advantages and cross-selling, with their own regulatory and risk-management burdens.

### Decision Framework: Make, Buy, or Ally

```mermaid
flowchart TD
    A["Candidate input or process"] --> B{"Differentiating or tightly coupled to product architecture?"}
    B -- No --> C{"Competitive, deep supplier market?"}
    C -- Yes --> D["Buy with dual sourcing"]
    C -- No --> E{"Supply risk severe?"}
    E -- Yes --> F["Qualify second source or ally via contract or joint venture"]
    E -- No --> D
    B -- Yes --> G{"Internal capability or acquirable capability?"}
    G -- No --> H["Partner or buy, invest in design ownership only"]
    G -- Yes --> I{"Volume above breakeven with adequate utilization?"}
    I -- No --> J["Taper: small internal line plus supplier purchases"]
    I -- Yes --> K["Integrate"]
    K --> L["Monitor utilization, learning rate, and supplier benchmark"]
    J --> L
```

### Economic Mechanics

#### Make-versus-Buy Breakeven

If the purchase price is $p$ per unit, the internal variable cost is $v$, and the annualized fixed cost (capital charge plus fixed operating cost) is $F$, then in-house production is cheaper when annual volume $Q$ exceeds:

$$Q^* = \frac{F}{p - v}$$

The effective internal unit cost at volume $Q$ is:

$$c(Q) = v + \frac{F}{Q}$$

Capacity utilization is $u = Q/K$, where $K$ is installed capacity. Underutilization raises $c(Q)$ sharply because $F$ is spread over fewer units.

#### Learning Curve

With learning rate $r$ per doubling of cumulative output:

$$C(Q_{cum}) = C_0 \left(\frac{Q_{cum}}{Q_0}\right)^{\log_2(1-r)}$$

Integration lets the firm capture learning on a process it controls, but only if cumulative volume actually accumulates.

#### Expected Disruption Loss

With annual disruption probability $\lambda$, outage duration $T$ weeks, and weekly margin at risk $m$:

$$E[L] = \lambda \cdot T \cdot m$$

A supply-security investment is justified, at least on this narrow measure, when the reduction in $E[L]$ exceeds its annual cost.

**Example**

```python
import math

# 1. Make-versus-buy breakeven (illustrative numbers, not Tesla actuals)
price_buy = 80.0      # $/kWh purchased cell price
var_make = 62.0       # $/kWh variable cost if made in-house
fixed_make = 400e6    # $/year annualized capital charge and fixed operating cost

breakeven_kwh = fixed_make / (price_buy - var_make)
print(f"Breakeven volume: {breakeven_kwh / 1e6:.1f} GWh/year")
for gwh in (10, 20, 30, 40):
    net = gwh * 1e6 * (price_buy - var_make) - fixed_make
    print(f"{gwh:>3} GWh/year -> net benefit of making: {net / 1e6:+8.1f} ($M)")

# 2. Learning-curve effect on in-house variable cost (10% decline per doubling)
base_cum_gwh, learning_rate = 10.0, 0.10
for cum in (10, 20, 40, 80):
    cost = var_make * (1 - learning_rate) ** math.log2(cum / base_cum_gwh)
    print(f"Cumulative {cum:>2} GWh -> variable cost ${cost:.2f}/kWh")

# 3. Expected annual disruption loss with and without mitigation
weekly_margin_at_risk = 150.0   # $M per week of lost output
outage_weeks = 8
p_single_source, p_mitigated = 0.05, 0.01
mitigation_cost = 25.0          # $M/year: second-source qualification plus buffer stock

loss_before = p_single_source * outage_weeks * weekly_margin_at_risk
loss_after = p_mitigated * outage_weeks * weekly_margin_at_risk
net_mitigation = loss_before - loss_after - mitigation_cost
print(f"Expected loss, single source: {loss_before:.1f} $M/year")
print(f"Expected loss, mitigated: {loss_after:.1f} $M/year")
print(f"Net benefit of mitigation: {net_mitigation:+.1f} $M/year")
```

**Output**

```plaintext
Breakeven volume: 22.2 GWh/year
 10 GWh/year -> net benefit of making:   -220.0 ($M)
 20 GWh/year -> net benefit of making:    -40.0 ($M)
 30 GWh/year -> net benefit of making:   +140.0 ($M)
 40 GWh/year -> net benefit of making:   +320.0 ($M)
Cumulative 10 GWh -> variable cost $62.00/kWh
Cumulative 20 GWh -> variable cost $55.80/kWh
Cumulative 40 GWh -> variable cost $50.22/kWh
Cumulative 80 GWh -> variable cost $45.20/kWh
Expected loss, single source: 60.0 $M/year
Expected loss, mitigated: 12.0 $M/year
Net benefit of mitigation: +23.0 $M/year
```

All values are illustrative and rest on the stated assumptions. They do not represent Tesla's actual costs, prices, or volumes. Real behavior varies with yields, ramp speed, input prices, and demand.

**Key Points**

- Integration is a bet on **volume and utilization**. In this example, a 10 GWh/year internal line loses money, while a 40 GWh/year line earns a net benefit.
- Learning-curve gains are real only if cumulative output grows. A line that runs below capacity both raises fixed-cost absorption per unit and slows learning.
- Supply security has a separate value that can justify tapered integration even when pure unit cost does not.

### What Remains Outsourced: The Residual Tier Structure

| Category | Typical sourcing | Reason for outsourcing |
| --- | --- | --- |
| Raw ores and minerals | Purchased (for example, spodumene from Canada for the refinery) | Mining is capital- and permit-intensive, and not a Tesla core competence |
| Precursor cathode materials | Largely imported at present | Deep specialized supplier base, with partial dependency noted in 2026 |
| Cells (high volume) | Mix of own production and suppliers such as Panasonic, LG Energy Solution, and CATL | Tapered integration for fallback and benchmarking |
| LFP production equipment | Acquired from an existing supplier (CATL) | Faster than developing process technology from scratch |
| Leading-edge chips | External foundries (TSMC, Samsung) | Fabrication capability is still being built |
| Many vehicle components (glass, tires, seats, subassemblies) | Purchased from multi-tier supplier network | Commodity-like or not differentiating [Inference] |
| Logistics and transport | Largely third-party | Asset-light and competitive markets |

**Architectural implication**: Tesla compresses the tier structure at selected points, shrinking the number of external layers between raw material and finished product. It does not eliminate those layers everywhere. **Visibility into Tier 2 and Tier 3** remains important at the points where Tesla stays dependent, such as precursor materials and foundry capacity.

### Comparison with Other Integration Models

| Dimension | Tesla | Traditional Western OEM | Toyota-style keiretsu | BYD |
| --- | --- | --- | --- | --- |
| Ownership of suppliers | Selective, growing upstream | Low (spun off in prior decades) | Equity ties and long-term relationships (quasi-integration) | High, including cells and semiconductors |
| Battery chain | Building toward materials, cells, and packs | Mostly purchased or joint ventures | Joint ventures and partner suppliers | Deep, including upstream materials (per one industry comparison) |
| Software and electronics | Heavily in-house | Increasingly in-house, historically supplier-led | Mixed | Strong in-house |
| Sales channel | Direct | Franchised dealers | Dealer network | Mixed, expanding direct elements |
| Primary risk | Capital intensity, execution | Dependence and slower iteration | Complexity, supplier lock-in | Scale and geopolitical exposure |

One industry analysis notes that Tesla follows BYD in battery vertical integration, with BYD controlling upstream mining, processing, and localized manufacturing. The comparison is directional. Exact integration depth varies by period and component. [Substack](https://michaelsura.substack.com/p/tesla-deepens-vertical-integration)

### Risks, Failure Modes, and Trade-Offs

| Risk or tension | Description | Mitigation pattern |
| --- | --- | --- |
| **Capital intensity** | Large fixed investments before volume and yield are proven | Phase investments, use pilot lines, and track utilization targets |
| **Underutilization** | Demand shortfall at the anchoring product strands capacity | Multi-product use of cells (vehicles plus storage) and tapered volumes |
| **Execution and ramp risk** | New processes (dry electrode, large castings, over-automation) can ramp slowly | Stage-gate ramps and retain fallback suppliers |
| **Capability gaps** | Owning a layer without deep expertise, such as fabs | Partnerships, acquisition of expertise, and external foundries in the interim |
| **Technology lock-in** | Internal process becomes obsolete as chemistry or architecture changes | Modular lines and chemistry flexibility (high-nickel plus LFP) |
| **Concentration of dependency** | Integrated hubs (for example one Texas campus) concentrate site, weather, and regulatory risk | Regional replication and geographic diversification |
| **Residual upstream dependency** | Imported precursor materials or foundry capacity remain bottlenecks | Multi-sourcing and visibility beyond Tier 1 |
| **Regulatory and policy exposure** | Direct sales laws, subsidy rules, tariffs, and export controls | Regionalization and policy monitoring |
| **Management bandwidth** | Many simultaneous ambitious programs compete for attention and capital | Prioritization and transparent milestones |
| **Announcement-to-delivery gap** | Public targets can precede demonstrated output | Track measured output, yield, and cost, not only announced capacity |

**Financial context**: One summary of Tesla's results reports that automotive sales revenue fell 9% to $65.82 billion in 2025. Heavy integration investment during softer vehicle revenue raises the stakes on returns. Reported 2026 capital spending figures vary by source and are [Unverified]. [thestrategystory](https://thestrategystory.com/blog/tesla-business-strategy-2026/)

### Design Patterns and Lessons for Architects

#### Pattern 1: Integrate at Control Points, Not Everywhere

Select layers where ownership yields leverage over cost, speed, or supply. Leave commodity-like, competitive layers to the market.

#### Pattern 2: Taper Instead of Switching

Retain external suppliers alongside internal production. The external supply provides a cost benchmark, a fallback, and volume flexibility during the internal ramp.

#### Pattern 3: Match Integration to Capability

Test whether the firm has or can acquire the skills for the layer. Acquire, partner, or design-only (fabless) when the gap is large.

#### Pattern 4: Size Against Breakeven and Utilization

Model $Q^*$ under conservative demand. Include a second outlet for capacity, such as stationary storage for cells, to reduce stranded-asset risk.

#### Pattern 5: Use Software as a Substitution Layer

Owning the software stack can make hardware substitution faster, as in firmware rewrites to accommodate alternative chips during a shortage. Behavior varies by system.

#### Pattern 6: Regionalize Critical Chains

Build regional self-sufficiency for materials and components that face tariff or export exposure, accepting duplicated assets in exchange for resilience.

#### Pattern 7: Preserve Tier 2 and Tier 3 Visibility

Integration does not remove dependency on upstream constraints, such as precursor chemicals or foundry capacity. Maintain visibility and contracts there.

#### Pattern 8: Separate Announcements from Evidence

Track installed capacity, measured output, yield, and cost per unit as distinct metrics, and review them against a schedule.

### Evaluation Blueprint for an Integration Decision

1. **Define the control point**: State what cost, speed, supply, or quality advantage ownership is expected to deliver.
2. **Assess transaction conditions**: Rate asset specificity, uncertainty, and frequency. High specificity strengthens the case for integration.
3. **Evaluate capability**: Identify internal skills, acquirable skills, and partner options.
4. **Model economics**: Compute $Q^*$, unit cost under different utilization levels, and the learning curve. Run downside demand scenarios.
5. **Quantify risk**: Compute expected disruption loss with and without integration, and include execution-failure scenarios.
6. **Select the form**: Choose among full ownership, tapered integration, joint venture, long-term contract, or design-only.
7. **Stage the investment**: Use pilot lines with predefined gates for yield, cost, and volume.
8. **Maintain fallbacks**: Keep qualified alternative sources until internal output is stable.
9. **Monitor and reassess**: Track utilization, learning rate, supplier benchmark, and technology change. Be ready to taper or divest.

| KPI | Definition |
| --- | --- |
| Capacity utilization | Output divided by installed capacity |
| Yield | Good output divided by total output started |
| Cost per unit versus external benchmark | Internal fully loaded cost compared with the best purchase price |
| Time to ramp | Time from start of production to target rate |
| Supply coverage ratio | Share of requirement met by internal plus qualified external sources |
| Days of critical-material cover | Inventory divided by average daily consumption |

### Common Misconceptions

- **"Tesla makes everything itself."** Tesla buys many inputs, including raw ores, cells from several suppliers, precursor materials, many vehicle components, and chips from external foundries. Circulating integration percentages (such as 87%) rely on unclear definitions and are [Unverified].
- **"Vertical integration always lowers cost."** It lowers cost only above breakeven volume with adequate utilization and learning. Below that it raises unit cost.
- **"Integration eliminates supply risk."** It shifts risk. Execution failure, concentration at one site, and residual upstream dependencies remain.
- **"Announced capacity equals output."** Installed capacity is not production. Tesla's own updates include this caveat.
- **"Software ownership and hardware ownership are the same strategy."** Software integration is cheaper and faster to change and offers different flexibility than capital-heavy materials and fab investments.
- **"The model is universally replicable."** It depends on capital access, a high-volume anchor product, in-house talent, and tolerance for execution risk.

### Review Questions

1. Name the six layers in the integration map and identify which are owned, hybrid, or purchased.
2. Using the breakeven formula, explain why the net benefit of an in-house cell line changes sign as volume increases.
3. How does tapered integration reduce risk during a ramp, and what does it cost?
4. Why is semiconductor fabrication a harder integration problem than chip design?
5. How did Tesla's software ownership contribute to supply resilience in a chip shortage?
6. What should an architect measure to separate announced integration from realized integration?
7. Explain how a second outlet for capacity (stationary storage) alters the risk of a cell investment.

**Conclusion**

Tesla's vertical integration strategy demonstrates that the supply chain boundary is a design variable. By integrating selectively at control points, Tesla compressed interfaces, sped up iteration, and extended its influence from assembly into materials, compute, and the customer relationship. The same strategy raises fixed costs, execution risk, and management complexity, and several initiatives have ramped more slowly than announced. For architects, the durable lessons are to integrate only where control creates measurable advantage, to size every integration against breakeven volume and utilization, to keep tapered fallbacks and upstream visibility, and to track realized output rather than announced capacity.

**Related Topics**

- Transaction Cost Economics and Asset Specificity
- Make-versus-Buy Decision Models
- Tapered Integration and Quasi-Integration Structures
- Battery Supply Chain Tiers: Mining, Refining, Cathode, Cell, and Pack
- Semiconductor Supply Chain Tiers: Fabless Design, Foundry, and Packaging
- Learning Curves and Experience Effects in Manufacturing
- Regionalization, Tariffs, and Supply Chain Resilience
- Supply Chain Visibility Beyond Tier 1
- Comparative Case Studies: BYD Integration, Toyota Keiretsu, and Apple Supplier Model
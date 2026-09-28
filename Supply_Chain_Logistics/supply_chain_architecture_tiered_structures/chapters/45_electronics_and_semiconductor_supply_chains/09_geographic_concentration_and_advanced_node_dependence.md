## Geographic Concentration and Advanced Node Dependence

### Definition and Scope

**Geographic concentration** in semiconductor supply chains refers to the degree to which critical manufacturing capability — particularly leading-edge wafer fabrication — is clustered within a small number of countries or even individual facilities, rather than distributed broadly across the global economy. **Advanced node dependence** describes the specific vulnerability created when the most technologically demanding, highest-performance chips (required for applications such as artificial intelligence accelerators, high-performance computing, and leading-edge mobile processors) can only be manufactured at a small number of process nodes controlled by an even smaller number of qualified suppliers.

This topic sits at the intersection of the technical and commercial structures documented throughout this chapter — fabless/foundry business models, the equipment/materials/gases/chemicals tier, and allocation dynamics — but examines them specifically through the lens of **where** critical capability physically resides and what that concentration means for supply chain resilience.

### Current Market Structure

The leading-edge foundry market remains highly concentrated: TSMC is expected to expand its foundry market share to roughly 44% of the broader Foundry 2.0 market in 2026, and by narrower foundry-revenue-only measures commands a substantially larger share of overall foundry revenue, on the order of 70%+ according to some industry trackers, reflecting sustained full utilization at advanced nodes. Both TSMC and Samsung have now entered the 2nm gate-all-around (GAA) production era, with Samsung initiating 2nm GAA mass production in November 2025 and pushing yields to roughly 70% by early 2026, a significant recovery from earlier yield struggles at advanced nodes. Intel and Samsung both reached market with 2nm-class devices in Q1 2026, with Intel's Panther Lake and Samsung's Exynos 2600, while TSMC's first 2nm device volume shipments were expected somewhat later, indicating the leading-edge competitive landscape remains dynamic even as TSMC retains a dominant capacity and share position.

Demand from AI GPU and ASIC customers continues to outstrip available advanced-node capacity: TSMC has informed major customers that it cannot provide as much production capacity as they want, a supply constraint extending to top-tier clients across the industry, illustrating that even the dominant leading-edge supplier cannot fully satisfy current demand. [Unverified: market share figures and yield percentages are reported inconsistently across data providers and change quarter to quarter; figures cited here reflect early-to-mid 2026 reporting and should be verified against current sources for time-sensitive analysis.]

```mermaid
flowchart TD
    D[Global AI/HPC/Mobile Demand] --> LE[Leading-Edge Node Capacity:<br/>Concentrated in Few Fabs/Countries]
    LE -->|Structurally cannot expand quickly| D
    LE --> EUV[EUV Lithography:<br/>Single-supplier equipment dependency]
    LE --> GEO[Geographic Concentration:<br/>Small number of countries]
    GEO -.->|Natural disaster, geopolitical, infrastructure risk| DISRUPT[Concentrated Disruption Risk]
    EUV -.->|Export control exposure| DISRUPT
```

### Why Advanced Nodes Concentrate So Severely

The concentration at leading-edge process nodes is not incidental but structurally determined by the extreme capital intensity and technical difficulty documented in the equipment, materials, gases, and chemicals tier of this chapter. **Extreme Ultraviolet (EUV) lithography** — required for the most advanced nodes — is supplied by an extremely limited number of manufacturers globally, meaning any company wishing to operate a leading-edge fab depends on this same narrow equipment supply base regardless of its own capital resources or ambition. This creates a compounding concentration effect: geographic concentration of fabs is itself downstream of geographic and corporate concentration in the equipment tier that makes those fabs possible.

$$\text{Advanced Node Access} = f(\text{EUV Access}) \times f(\text{Process Know-How}) \times f(\text{Capital})$$

All three factors are simultaneously scarce, meaning a new entrant cannot simply substitute abundant capital for missing equipment access or process expertise — each factor independently gates the ability to compete at the leading edge, reinforcing rather than diluting concentration over time.

### Mature Node Dynamics as a Contrasting Case

Notably, geographic and supplier concentration is far less severe at **mature process nodes** (older, less technically demanding process generations still widely used for power management, analog, and many non-performance-critical applications). Mature-node foundries such as SMIC have grown production even while lacking EUV lithography access, since mature nodes can be manufactured using older 193nm immersion deep ultraviolet (DUV) lithography techniques with multi-patterning approaches, at the cost of additional mask layers, cycle time, and yield relative to EUV-based advanced-node production. This split matters structurally: mature-node capacity has broadened across more geographies and suppliers even as advanced-node capacity has remained tightly concentrated, meaning the correct assessment of "semiconductor supply chain concentration risk" depends heavily on which specific node tier a given program actually requires.

Notably, mature-node capacity has itself become supply-constrained recently, not from a capability bottleneck but because advanced-node AI and HPC demand has been staying supply-constrained, pulling fab investment and capacity attention toward advanced nodes and leaving less mature-node capacity available for the substantial volume of "boring" components — power management ICs, power discretes, and similar parts — that populate the vast majority of the world's electronic products, illustrating an indirect concentration-risk spillover from the advanced-node bottleneck into ostensibly less-concentrated mature-node categories.

### Risk Categories Arising from Concentration

**Natural disaster exposure.** Geographic clustering of fab capacity in specific regions creates correlated exposure to natural disasters — a recent example being a Taiwan earthquake that caused brief stoppages and minor wafer scrap in northern fabs, though in that instance assessed as having minimal overall financial and operational impact given available spare capacity for makeup production. Even a "minimal impact" event of this kind illustrates the underlying structural exposure: any single natural disaster event in a concentrated fab region carries the potential to disrupt an outsized share of global leading-edge supply simultaneously.

**Export control and geopolitical exposure.** Because leading-edge lithography equipment supply is concentrated among a very small number of companies, export control policy targeting equipment sales to specific countries or companies can materially reshape which regions can access advanced-node manufacturing capability, as illustrated by SMIC's continued lack of EUV access constraining it to DUV multi-patterning approaches for its most advanced available processes. This dynamic means geographic concentration risk in semiconductors is not purely a commercial/capacity question but is substantially shaped by ongoing government policy that can change independent of underlying market economics.

**Capacity allocation correlation risk.** Because a small number of leading-edge fabs serve an enormous, diverse global customer base simultaneously, disruption or allocation tightening at any single facility propagates correlated risk across many otherwise-unrelated end markets and programs — directly compounding the allocation and long lead time dynamics documented elsewhere in this chapter, but with the added dimension that the affected supplier base is geographically, not just commercially, concentrated.

### Strategic Responses and Diversification Efforts

**Geographic diversification of fab construction.** Significant new fab construction investment has been directed toward expanding advanced-node manufacturing capability outside the traditionally dominant concentration regions, driven substantially by government industrial policy and customer risk mitigation interest rather than purely organic commercial expansion. [Inference: the pace and ultimate success of geographic diversification efforts varies by program and region and remains an evolving, actively developing situation rather than a settled outcome as of any specific point in time.]

**IDM resurgence at the leading edge.** Intel's re-entry into competitive leading-edge foundry manufacturing, alongside its own IDM production, represents a strategic effort to diversify the leading-edge supplier base beyond the historically dominant concentration, with major foundry clients anticipated to ramp production over the following several years as this capacity matures.

**Long-term capacity agreements across multiple geographies.** Fabless and IDM customers increasingly pursue multi-region sourcing agreements, splitting critical production commitments across geographically distinct facilities where technically and commercially feasible, applying the same long-term capacity agreement risk mitigation logic documented under allocation dynamics but explicitly optimized for geographic risk diversification rather than pure supply assurance.

### Common Design Errors in Managing Geographic Concentration Risk

- Treating "semiconductor supply chain risk" as a single undifferentiated category, without distinguishing the substantially different concentration profiles of advanced-node versus mature-node capacity
- Underestimating correlated disruption risk when a program's entire advanced-node supply depends on a single facility or tightly clustered regional fab base
- Failing to monitor export control policy developments as an ongoing, evolving risk factor rather than a fixed constraint, given how quickly regulatory scope can change
- Assuming geographic diversification of fab construction resolves concentration risk on a near-term timeline, when new fab qualification and ramp-to-volume realistically requires a multi-year horizon
- Neglecting to assess how mature-node capacity competition from AI-driven advanced-node demand growth can indirectly tighten supply for ostensibly unrelated, lower-technology component categories

**Related Topics:**

- Extreme Ultraviolet Lithography Technology and Supplier Concentration
- Export Control Regimes Affecting Semiconductor Equipment and Materials
- Allocation and Long Lead Time Dynamics
- Fabless, Foundry, Integrated Device Manufacturer, and Outsourced Assembly Structures
- Equipment, Materials, Gases, and Chemicals Tiers
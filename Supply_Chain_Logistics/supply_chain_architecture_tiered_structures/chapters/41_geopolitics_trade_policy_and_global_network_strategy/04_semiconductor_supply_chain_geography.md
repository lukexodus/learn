## Semiconductor Supply Chain Geography


### Definition and Context

Semiconductor supply chain geography describes the extreme spatial concentration of chip design, fabrication, equipment, materials, and packaging capability across a small number of countries and firms, and the resulting architectural implications for any tiered network that depends on semiconductor inputs (which, in modern manufacturing, is nearly every industry). Unlike most raw materials, semiconductor production concentration exists at *multiple, independent chokepoints* along the value chain simultaneously, meaning diversifying one stage does not reduce dependency at another.

### The Multi-Stage Chokepoint Map

Each stage of the chain has a dominant holder, and each holder sits inside a different jurisdiction with different interests. [wrightresearch](https://www.wrightresearch.in/blog/who-controls-the-semiconductor-supply-chain-in-2026/)

| Stage | Primary Holder(s) | Concentration | Principal Exposure |
| --- | --- | --- | --- |
| Leading-edge logic fabrication | Taiwan (TSMC) | Taiwan produces about 90% of the world's most advanced logic chips | Single-territory geopolitical/military risk |
| EUV lithography equipment | Netherlands (ASML) | ASML in the Netherlands is the sole supplier of extreme ultraviolet lithography systems | Export-control chokepoint; single supplier globally |
| High bandwidth memory (HBM) | South Korea (Samsung, SK hynix) | Samsung and SK hynix together hold roughly 80% of high bandwidth memory output | Regional energy-import dependency, memory-specific concentration |
| Chip design / EDA tools | United States | United States headquartered companies generated 53.4% of global semiconductor sales in 2025 and dominate design software | Extraterritorial reach of licensing/export rules |
| Upstream materials (rare earths, tungsten, gallium) | China | China holds the upstream materials position, with about 79% of tungsten mine production | Materials export licensing used as policy instrument |
| Assembly, test, and packaging | ASEAN, China, Taiwan | Majority of global back-end capacity | Scarce packaging talent in US/Europe |

### Structural Divergence: Advanced vs. Mature Nodes

A key architectural fact is that "semiconductor geography" is not one map but two, splitting along process node maturity: advanced logic nodes below roughly 20 nanometers remain concentrated in Taiwan and the United States, dominated by companies such as TSMC, Samsung, and Intel, while the majority of mature-node semiconductor production—covering analog chips, power devices, microcontrollers, automotive semiconductors, and many industrial components—is rapidly consolidating in mainland China. Mainland China's share of global 12-inch wafer fabrication capacity is projected to rise to roughly 25 percent by 2026, surpassing both South Korea and Taiwan, driven partly by strategic efforts to localize supply chains following U.S. export controls. [Dr. Robert Castellano's Semiconductor Deep Dive Newsletter +3](https://drrobertcastellano.substack.com/p/semiconductor-manufacturing-is-splitting)

This means a supply chain architect must classify semiconductor dependency by **node tier**, not just by "semiconductors" as a monolithic category—an automotive microcontroller and an AI accelerator face entirely different geographic risk profiles.

### Reshoring and Capacity Diversification in Progress

Geographic diversification of *advanced* fabrication is underway but slow: Taiwan's foundry industry would see a bigger market share decline of 14 percentage points to 66 percent in 2026 from 80 percent now in the advanced chips area, with the US would see its market share jump to 12 percent in 2026, from a very minimal share, in the advanced chips segment. However, despite the market share loss, Taiwan will continue to play a critical part in the world's semiconductor supply chain as the world's most advanced chips will still be made in Taiwan. Notably, the chipmaker's Arizona plant is to start making 4-nanometer chips—a less advanced node than Taiwan's frontier production, illustrating that reshored capacity typically lags the geographic origin's leading edge. [taipeitimes.com +3](https://www.taipeitimes.com/News/biz/archives/2023/05/26/2003800439)

Meanwhile, TSMC continues concentrating its most advanced capability at home: TSMC could have up to 10 fabs across Taiwan's northern, central, and southern science parks, with cutting-edge nodes—including 2nm, A16, and A14—along with advanced packaging capacity remain TSMC's primary focus. South Korea is pursuing a parallel domestic buildout: the Yongin Semiconductor Cluster, combining Samsung and SK hynix investment, was formally designated as a national industrial complex, targeting the world's largest semiconductor cluster with six large fabs, three power plants, and 60+ suppliers. [About TrendForce News +2](https://www.trendforce.com/news/?p=53472)

### Architectural Implications for Tiered Networks

**Key Points**

- **Node-tier risk classification**: dependency mapping must segment components by process node (leading-edge vs. mature), since geographic risk and mitigation options differ sharply between them
- **Equipment-tier dependency**: even geographically diversified fabrication remains dependent on a small number of equipment suppliers (lithography, deposition, etch), meaning fab-location diversification alone does not eliminate upstream equipment chokepoint risk
- **Dual-sourcing across node generations**: qualifying a design against both a leading-edge and a "good enough" mature-node fabrication path provides resilience where leading-edge sourcing is disrupted
- **Packaging and back-end visibility**: back-end assembly/test/packaging concentration is often under-mapped relative to front-end fabrication, despite being an equally real bottleneck
- **Capital-intensity awareness**: new fab capacity is extremely slow and costly to bring online, meaning diversification commitments must be made years ahead of anticipated need

### Semiconductor Dependency Assessment Workflow

```mermaid
flowchart TD
    A[Identify Semiconductor Content in Product BOM] --> B[Classify by Process Node Tier]
    B --> C{Leading-Edge Node?}
    C -->|Yes| D[Map Single-Territory Fab Concentration Risk]
    C -->|No / Mature Node| E[Map Regional Consolidation Risk]
    D --> F[Assess Equipment-Tier Chokepoints: Lithography, Deposition]
    E --> F
    F --> G[Assess Packaging / Back-End Tier Concentration]
    G --> H{Diversification Feasible?}
    H -->|Yes| I[Qualify Alternate Fab / Node / Region]
    H -->|No| J[Strategic Stockpile or Long-Term Capacity Co-Investment]
    I --> K[Ongoing Export-Control and Capacity Monitoring]
    J --> K
```

### Example: Dependency Reduction for an Industrial Electronics Manufacturer

A manufacturer of industrial control systems maps its semiconductor content and finds two distinct exposure profiles: high-performance AI-adjacent components sourced at leading-edge nodes concentrated in Taiwan, and commodity microcontrollers sourced from mature-node fabs increasingly consolidated in China.

1. For the leading-edge components, the architecture team confirms no near-term alternate-region fabrication exists at equivalent node maturity; response is limited to long lead-time buffer inventory and monitoring of emerging non-Taiwan advanced capacity (e.g., reshored fabs)
2. For mature-node microcontrollers, the team qualifies a second supplier fabricating an equivalent part at a facility outside the concentrated region, accepting a modest unit cost premium
3. Equipment-tier review confirms both fab options rely on the same handful of lithography and deposition equipment vendors—this residual risk is logged as unmitigable at the company's scale and flagged for industry-consortium monitoring
4. Packaging is separately reviewed; back-end test/assembly for both component types routes through the same regional cluster, prompting a request for the supplier to disclose alternate back-end sites

[Inference] The specific sourcing outcomes and feasibility judgments in this example are illustrative; actual alternate-fab availability, node equivalence, and cost premiums are highly specific to the component and change as new capacity comes online.

### Metrics for Semiconductor Geography Risk

- Percentage of semiconductor-content spend mapped by process node tier and fabrication region
- Percentage of critical components with a qualified second-source fab in a different geographic region
- Equipment-tier concentration exposure (number of critical process steps reliant on a single equipment vendor)
- Lead time and capital commitment required to activate any identified alternate-region fabrication option

### Common Pitfalls

- Treating "semiconductors" as a single risk category rather than segmenting by process node tier, masking very different geographic exposure profiles
- Diversifying fab location while ignoring that the new fab still depends on the same concentrated equipment and materials tiers
- Underestimating multi-year-to-decade lead times for new leading-edge fab capacity, leading to unrealistic diversification timelines
- Overlooking back-end packaging and test concentration while focusing exclusively on front-end fabrication geography

**Related Topics**

- Strategic Dependencies and Critical Minerals
- Geoeconomic Fragmentation and Supply Chain Reconfiguration
- Export Control and Sanctions Screening Architecture
- Deep-Tier Supplier Visibility and Mapping Methodologies
- Capital-Intensive Capacity Investment and Offtake Agreements
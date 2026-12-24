## Fabless, Foundry, Integrated Device Manufacturer, and Outsourced Assembly Structures


### Definition and Scope

The semiconductor industry's tiered supply chain structure is organized around a fundamental strategic question every chip company must answer: **which stages of the design-to-delivered-chip process will the company own itself, and which will it outsource to specialized partners?** Four dominant business models have emerged from this question — **fabless**, **foundry**, **Integrated Device Manufacturer (IDM)**, and **Outsourced Semiconductor Assembly and Test (OSAT)** — and understanding how they interlock is foundational to understanding why semiconductor supply chains are tiered so differently from conventional manufacturing industries.

### The Four Core Business Models

**Fabless companies** design integrated circuits but own no wafer fabrication facilities ("fabs") of their own. They outsource physical chip manufacturing entirely to third-party foundries while retaining ownership of chip architecture, intellectual property, and the customer relationship. This model allows fabless firms to avoid the enormous capital expenditure of building and operating leading-edge fabs — often several billion dollars per facility — while focusing resources on design innovation.

**Foundries** are pure-play manufacturing specialists that fabricate chips designed by other companies (fabless customers) without designing or selling their own branded chip products. A foundry's business is manufacturing capacity and process technology, sold as a service across many different fabless customers simultaneously.

**Integrated Device Manufacturers (IDMs)** own the entire chain themselves — design, fabrication, and typically assembly/test — integrated within a single company. Historically the dominant model across the semiconductor industry before the fabless/foundry split became widespread, IDMs retain full internal control over process technology, capacity allocation, and product roadmap without depending on external manufacturing partners.

**Outsourced Semiconductor Assembly and Test (OSAT)** providers specialize in the back-end stages of chip production — packaging the fabricated silicon die into its final protective housing and performing electrical testing — for fabless companies, foundries, and IDMs that choose not to perform these stages in-house.

### Why This Structure Emerged: Capital Intensity and Specialization

The fabless/foundry split emerged primarily because **wafer fabrication capital intensity scaled far faster than design capital intensity** as process nodes advanced. Building and equipping a leading-edge fab became so expensive that only a small number of companies globally could justify the investment, while chip design — though still costly — remained tractable for a much broader base of companies without owning manufacturing. This bifurcation created the tiered structure: fabless companies could specialize purely in architecture and design differentiation, while foundries could achieve manufacturing scale economies by serving many fabless customers across a shared, amortized capital base.

```mermaid
flowchart TD
    subgraph Fabless_Model["Fabless Model"]
    FD[Fabless Company: Design + IP] -->|Sends design/GDSII| F[Foundry: Wafer Fabrication]
    F -->|Fabricated wafer| O[OSAT: Assembly + Test]
    O -->|Packaged, tested chip| FD
    end
    subgraph IDM_Model["IDM Model"]
    IDM[Integrated Device Manufacturer] -->|Design| IDM
    IDM -->|Internal fab| IDM
    IDM -->|Internal or outsourced assembly/test| IDM
    end
```

### Structural Comparison

| Dimension | Fabless | Foundry | IDM | OSAT |
| --- | --- | --- | --- | --- |
| Owns design IP | Yes | No (typically) | Yes | No |
| Owns wafer fab | No | Yes | Yes | No |
| Owns assembly/test | Sometimes (outsourced to OSAT) | No | Often (or outsourced) | Yes |
| Capital intensity | Lower | Very high | Very high | Moderate-high |
| Customer relationship | Direct to end market | B2B (serves fabless/IDM customers) | Direct to end market | B2B (serves fabless/foundry/IDM) |
| Primary competitive lever | Design innovation, architecture, IP | Process technology, yield, capacity | Full-stack control, roadmap integration | Packaging technology, cost, throughput |

### The Foundry Tier as Shared Infrastructure

Foundries occupy a structurally unusual position in the tiered supply chain: they are simultaneously a **Tier 1 manufacturing supplier** to any individual fabless customer, and a **shared, capacity-constrained industry utility** serving hundreds of fabless customers concurrently. This creates supply chain dynamics not seen in conventional single-customer tiered manufacturing:

- **Capacity allocation risk**: During periods of high demand, foundries must allocate limited wafer start capacity across competing fabless customers, meaning even well-managed fabless companies can face supply constraints driven entirely by other customers' demand rather than their own order behavior.
- **Process node concentration**: Leading-edge process nodes are concentrated among an extremely small number of foundries globally, creating severe sole-source or near-sole-source dependency for fabless companies requiring cutting-edge performance.
- **Long capacity commitment cycles**: Because fab capacity expansion requires years of lead time and billions in capital investment, fabless companies increasingly enter long-term capacity reservation agreements and prepayment arrangements with foundries to secure future supply — shifting some of the foundry's traditional capital risk back onto its fabless customer base.

### Design-Manufacturing Interface: The Process Design Kit

The technical interface enabling the fabless/foundry split to function is the **Process Design Kit (PDK)** — a foundry-provided package of technology files, device models, and design rules that allows a fabless company's design team to create a chip layout that will manufacture correctly on that specific foundry's specific process node, without the fabless company needing direct visibility into the foundry's proprietary process technology itself. This abstraction layer is what allows design and manufacturing to be organizationally and even geographically separated while still producing functionally correct silicon — analogous in function to how interface control documents govern the boundary between government-furnished and contractor-furnished equipment in defense programs, translated into semiconductor design terms.

### The OSAT Tier and Back-End Specialization

OSAT providers have grown in strategic importance as chip packaging has evolved from a commodity back-end step into an active performance-differentiating technology, particularly with the rise of **advanced packaging** techniques (2.5D/3D integration, chiplets, fan-out wafer-level packaging) that increasingly determine overall system performance as much as the underlying silicon process node itself. This has shifted some OSAT relationships from purely transactional outsourcing toward deeper technical co-design partnerships, especially for high-performance computing and AI accelerator products where package-level integration is now a primary design lever.

### Hybrid and Evolving Models

**Fab-lite IDMs** retain some internal fabrication capacity (typically for legacy or specialty processes) while outsourcing leading-edge production to foundries, blending IDM and fabless characteristics to balance capital efficiency against strategic control.

**Foundries with design services**: Some foundries have expanded into offering design enablement services beyond the traditional PDK, moving incrementally toward the fabless company's traditional territory while still not competing directly with branded chip sales.

**Vertical integration by fabless leaders**: Some large fabless companies have made substantial capacity prepayment and even direct capital investment in foundry expansion, blurring the traditional risk-allocation boundary between the fabless and foundry tiers without becoming full IDMs themselves.

### Geographic and Geopolitical Concentration

The foundry tier, particularly at leading-edge process nodes, exhibits extreme geographic concentration, which has become a subject of significant government industrial policy attention given the strategic and defense-relevant applications of advanced semiconductors. [Unverified: specific market share figures and the pace of new fab construction change frequently and should be verified against current sources for any time-sensitive analysis.] This concentration means the fabless/foundry tiered structure carries geopolitical supply chain risk considerations that layer on top of the conventional commercial capacity and process risk already inherent in the model.

### Common Design Errors in Fabless/Foundry Supply Chain Structuring

- Treating foundry capacity as a purely transactional spot-market resource rather than recognizing the multi-year capacity planning and relationship investment leading-edge nodes require
- Underestimating advanced packaging (OSAT-tier) technology as a commodity back-end step when it has become a genuine performance and cost differentiator requiring early co-design engagement
- Single-sourcing a leading-edge process node without contingency planning, given the extremely limited number of qualified alternate foundries at the cutting edge
- Failing to account for Process Design Kit version dependencies when planning a design migration between foundries or process nodes, which can trigger substantial redesign effort
- Overlooking geopolitical and geographic concentration risk in foundry and OSAT sourcing decisions for programs with defense, critical infrastructure, or export-control sensitivity

**Related Topics:**

- Process Design Kits and Design-Manufacturing Interface Standards
- Advanced Packaging: Chiplets, 2.5D/3D Integration, Fan-Out Wafer-Level Packaging
- Semiconductor Capacity Allocation and Long-Term Supply Agreements
- Geopolitical Concentration Risk in Leading-Edge Wafer Fabrication
- Diminishing Manufacturing Sources in Electronics Components
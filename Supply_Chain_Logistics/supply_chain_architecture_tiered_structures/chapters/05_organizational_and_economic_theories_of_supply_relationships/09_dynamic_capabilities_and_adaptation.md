## Dynamic Capabilities and Adaptation


### Overview

Dynamic Capabilities theory, formalized primarily by Teece, Pisano, and Shuen (1997) and extended by Teece (2007), addresses how firms build, integrate, and reconfigure internal and external competences to address rapidly changing environments — a direct extension of the Resource-Based View (RBV) that addresses the RBV's relative silence on *how* firms adapt resource stocks over time. Where the RBV explains sustained advantage through possession of valuable, rare, inimitable, non-substitutable (VRIN) resources at a point in time, dynamic capabilities theory explains how firms **renew** that resource base as environments shift, making it especially relevant to supply chain contexts characterized by volatility, disruption, and technological change.

### Core Definition

Teece defines dynamic capabilities as:

> the firm's ability to integrate, build, and reconfigure internal and external competences to address rapidly changing environments

This is distinguished from **ordinary (operational) capabilities** — the capacity to perform current activities efficiently ("doing things right") — versus dynamic capabilities, which govern the capacity to change those activities ("doing the right things over time" as conditions shift).

### The Three Clusters of Dynamic Capabilities (Teece, 2007)

```mermaid
graph TD
    A[Dynamic Capabilities] --> B[Sensing]
    A --> C[Seizing]
    A --> D[Transforming / Reconfiguring]
    B --> B1[Identifying and assessing opportunities and threats]
    C --> C1[Mobilizing resources to capture value from opportunities]
    D --> D1[Continuous renewal, redeployment, and recombination of assets]
    B1 --> E[Sustained Competitive Advantage Under Change]
    C1 --> E
    D1 --> E
```

#### 1. Sensing

The capacity to scan, search, create, learn, and interpret information to identify opportunities and threats before they become obvious to competitors. Encompasses market intelligence, technology scouting, and understanding of latent customer needs.

#### 2. Seizing

Once an opportunity is sensed, the capacity to mobilize resources to address it and capture value — includes business model design, investment decision-making, and organizational commitment to a chosen course of action, avoiding the trap of sensing without decisive action.

#### 3. Transforming (Reconfiguring)

The continual capacity to recombine and reconfigure assets and organizational structures as the firm grows and as markets/technologies change, including decentralization, co-specialization of assets, and knowledge management to prevent path dependency and rigidity.

### Microfoundations

Teece emphasizes that dynamic capabilities rest on specific, identifiable organizational and managerial processes and structures (microfoundations) rather than being abstract, unobservable meta-capacities:

- **Sensing microfoundations**: R&D processes, scanning technological/market developments, tapping supplier and complementor innovation
- **Seizing microfoundations**: delineating customer solutions and business models, selecting decision-making protocols, building loyalty and commitment among partners
- **Transforming microfoundations**: decentralization and near-decomposability of organizational structure, governance mechanisms that maintain co-specialization, knowledge management to combat rigidities

### Ordinary vs. Dynamic Capabilities — Distinction

| Dimension | Ordinary (Operational) Capabilities | Dynamic Capabilities |
| --- | --- | --- |
| Purpose | Efficient execution of existing activities | Adaptation and reconfiguration of the resource base |
| Time orientation | Present-focused | Future-oriented, anticipatory |
| Example in operations | Executing a standard production/logistics process reliably | Redesigning the supply network in response to a demand or supply shock |
| Relation to advantage | Necessary but not sufficient for sustained advantage in changing environments | Source of *sustained* advantage precisely because environments change |
| Risk if absent | Inefficiency in current operations | Strategic obsolescence, rigidity ("competency traps") |

### Dynamic Capabilities and the RBV — Theoretical Positioning

| Dimension | Resource-Based View | Dynamic Capabilities |
| --- | --- | --- |
| Core question | What resources produce advantage? | How are resources renewed/recombined as conditions change? |
| Environmental assumption | Often implicitly assumes relatively stable environments | Explicitly addresses high-velocity, changing environments |
| Static vs. process orientation | Largely static (resource stock at a point in time) | Explicitly process-oriented (capability as ongoing activity) |
| Relation | Dynamic capabilities theory is generally framed as extending, not replacing, the RBV | — |

### Application to Supply Chain Adaptation and Resilience

Dynamic capabilities theory has become a leading lens for supply chain resilience and agility research, reframing supply chain risk management from a static risk-mitigation exercise toward an ongoing organizational capacity for reconfiguration.

| DC Cluster | Supply Chain Manifestation |
| --- | --- |
| **Sensing** | Real-time supply chain visibility platforms, control towers, demand-sensing analytics, supplier risk monitoring (financial health, geopolitical exposure, weather/logistics risk feeds) |
| **Seizing** | Rapid supplier qualification and onboarding processes, pre-negotiated contingency contracts, flexible manufacturing/dual-sourcing arrangements activated on short notice |
| **Transforming** | Reconfiguring network topology (nearshoring, reshoring, supplier base diversification), redesigning product architecture for component substitutability, renegotiating tiered supplier relationships in response to structural shifts |

**Illustrative case pattern**: firms demonstrating strong supply chain dynamic capabilities during major disruptions (e.g., COVID-19-era semiconductor shortages, 2011 Thailand floods affecting hard-drive supply, 2021 Suez Canal blockage) typically exhibited rapid sensing (early visibility into upstream tier disruption), decisive seizing (pre-approved alternate suppliers or logistics routes activated quickly), and subsequent transforming (permanent diversification of the affected supply base) — as opposed to firms with strong operational capabilities but weak dynamic capabilities, which executed existing processes efficiently but were slow to reconfigure when those processes became unfit for the new environment.

### Supply Chain Agility, Resilience, and Robustness — Related but Distinct Constructs

| Construct | Definition | Relation to Dynamic Capabilities |
| --- | --- | --- |
| **Agility** | Speed and flexibility of response to short-term demand/supply changes | An operational manifestation enabled by dynamic capabilities |
| **Resilience** | Capacity to absorb disruption and recover, often to an improved state | Reflects the "transforming" cluster applied to disruption-driven reconfiguration |
| **Robustness** | Capacity to maintain performance without needing to change, despite disturbance | More closely aligned with ordinary capability strength (redundancy, buffers) than dynamic capability |

[Inference: this three-way distinction is a widely used framework in supply chain resilience literature synthesizing multiple sources rather than a single canonical citation]

### Path Dependency and Capability Rigidity — The Adaptation Challenge

Dynamic capabilities theory explicitly addresses why firms with historically strong operational capabilities can become poor adapters: capabilities that generated past success create **path dependency**, sunk investments, and organizational routines resistant to change (sometimes termed "competency traps" or "core rigidities," building on Leonard-Barton, 1992). In supply chain contexts, this explains phenomena such as:

- Firms deeply optimized for lean, single-source, low-inventory models being structurally slow to pivot toward resilience-oriented redundancy when environmental volatility increases
- Legacy IT/ERP infrastructure investments constraining the speed of supply network reconfiguration

### Building Supply Chain Dynamic Capabilities — Illustrative Mechanisms

```mermaid
graph LR
    A[Environmental Volatility Increases] --> B[Sensing: Visibility & Risk Monitoring Investment]
    B --> C[Seizing: Contingency Contracts, Flexible Capacity]
    C --> D[Transforming: Network Reconfiguration, Diversified Sourcing]
    D --> E[Renewed Resource Base Fit to New Environment]
    E -.ongoing cycle.-> A
```

Organizational enablers commonly associated with stronger supply chain dynamic capabilities:

- Cross-functional integration between procurement, sales/operations planning, and risk management functions
- Digital investment enabling real-time, multi-tier visibility (linking to Institutional Theory's mimetic pressure toward such platform adoption)
- Decentralized decision authority permitting rapid local response without requiring lengthy central approval
- Deliberate scenario planning and simulation capacity (digital twins) supporting the sensing function

### Critiques and Boundary Conditions

- **Definitional ambiguity and tautology risk** — critics note the framework can become circular (successful firms are said to have strong dynamic capabilities; dynamic capabilities are inferred from success), a widely acknowledged methodological challenge in operationalizing the construct empirically
- **Measurement difficulty** — dynamic capabilities are processes, not discrete assets, making them harder to observe and quantify than RBV-style resource stocks
- **Not costless** — building sensing, seizing, and transforming capacity requires ongoing investment; excessive investment in adaptability can itself erode operational efficiency, echoing a broader agility-efficiency trade-off that firms must consciously manage
- Behavior and outcomes attributed to dynamic capabilities may vary substantially by industry clockspeed, regulatory environment, and the specific nature of the disruption faced; general theoretical mechanisms are well established, but predictive precision for any specific firm/disruption pairing is limited

**Related Topics**

- Resource-Based View and VRIN Resource Framework
- Contingency Theory and Fit
- Supply Chain Resilience and Disruption Response Strategy
- Organizational Learning and Absorptive Capacity
- Digital Supply Chain Twins and Control Towers
- Relational View and Relational Rents
- Ambidexterity: Exploration vs. Exploitation
- Core Rigidities and Path Dependency (Leonard-Barton)
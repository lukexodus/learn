## Supply Chain Planning Architecture


### Overview

Supply Chain Planning (SCP) architecture refers to the layered system design that connects demand signals, supply constraints, and execution systems into a coordinated planning capability. Modern SCP architectures — often called Advanced Planning Systems (APS) or Supply Chain Planning Suites — sit above transactional ERP systems, performing optimization and simulation that ERP's transactional engines are not designed to do.

**Key Points**

- ERP is optimized for transaction processing (orders, postings, inventory moves); APS is optimized for optimization and simulation over large solution spaces
- SCP architecture is typically organized into planning horizons: strategic, tactical, and operational
- Most modern suites (SAP IBP, Kinaxis RapidResponse, o9 Solutions, Blue Yonder, OMP) share a common conceptual layering even though implementation differs significantly

### The Planning Horizon Hierarchy

| Horizon | Time Range | Decisions | Typical Module |
| --- | --- | --- | --- |
| Strategic | 1–5 years | Network design, capacity investment | Network Design / Strategic Planning |
| Tactical | 3–18 months | Aggregate demand/supply balancing | Sales & Operations Planning (S&OP) |
| Operational | Days–13 weeks | Detailed scheduling, allocation | Supply Planning, Production Scheduling |
| Execution | Real-time–days | Order commitment, exception handling | ATP/CTP, Control Tower |

This hierarchy is often visualized as a planning pyramid, where decisions cascade downward as constraints, and actuals feed upward as signals for re-planning.

#### Diagram: Planning Horizon Pyramid (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Planning Horizon Pyramid (svg_diagram)</text>
<polygon points="350,50 450,140 250,140" fill="#dbeafe" stroke="#2563eb" />
<text x="350" y="105" text-anchor="middle" font-size="12" font-weight="bold">Strategic</text>
<text x="350" y="122" text-anchor="middle" font-size="10">Network Design</text>
<polygon points="250,140 450,140 500,220 200,220" fill="#e0e7ff" stroke="#4f46e5" />
<text x="350" y="185" text-anchor="middle" font-size="12" font-weight="bold">Tactical</text>
<text x="350" y="202" text-anchor="middle" font-size="10">S&amp;OP / Demand-Supply Balance</text>
<polygon points="200,220 500,220 550,300 150,300" fill="#fef3c7" stroke="#d97706" />
<text x="350" y="265" text-anchor="middle" font-size="12" font-weight="bold">Operational</text>
<text x="350" y="282" text-anchor="middle" font-size="10">Supply Planning / Scheduling</text>
<polygon points="150,300 550,300 600,360 100,360" fill="#dcfce7" stroke="#16a34a" />
<text x="350" y="335" text-anchor="middle" font-size="12" font-weight="bold">Execution</text>
<text x="350" y="352" text-anchor="middle" font-size="10">ATP/CTP, Order Commitment</text>
<line x1="620" y1="360" x2="620" y2="60" stroke="#333" stroke-width="1.5" marker-end="url(#arrowh)" />
<text x="640" y="200" font-size="11" transform="rotate(-90 640,200)">Actuals feed upward</text>
</svg>

### Core Architectural Layers

#### 1. Data Integration Layer

Aggregates data from ERP, MES, CRM, POS, and external sources (supplier EDI, weather, market indices) into a unified planning data model.

**Key Points**

- Often built on an **in-memory columnar data model** (Kinaxis, SAP IBP on HANA) for fast what-if simulation
- Requires master data harmonization: unit of measure, calendar alignment, location/site hierarchies
- Batch (nightly ETL) vs. near-real-time (event streaming) integration determines how "live" planning decisions can be

#### 2. Planning Engine / Optimization Layer

The computational core — contains the solvers and algorithms that generate plans.

| Engine Type | Technique | Typical Use |
| --- | --- | --- |
| Heuristic Solvers | Rule-based, greedy allocation | Fast operational planning, allocation |
| Linear/Mixed-Integer Programming (LP/MIP) | Mathematical optimization | Network design, production optimization |
| Constraint-Based Propagation | Concurrent constraint solving | Kinaxis-style "what-if" simulation |
| Statistical/ML Forecasting | Time-series models, ML regressions | Demand planning |
| Stochastic/Monte Carlo | Simulation under uncertainty | Safety stock, risk-pooling analysis |

**Example**

A supply planning MIP formulation for single-echelon capacitated production planning:

$$\min \sum_{t} \left( c_p x_t + c_h I_t + c_b B_t \right)$$

Subject to:

$$I_{t-1} + x_t - d_t = I_t - B_t \quad \forall t$$



$$x_t \leq \text{Capacity}_t \quad \forall t$$

Where $x_t$ is production quantity in period $t$, $I_t$ is ending inventory, $B_t$ is backorder quantity, $d_t$ is demand, and $c_p, c_h, c_b$ are production, holding, and backorder costs respectively.

#### 3. Modeling / Master Data Layer

Represents the supply chain network as a solvable model: nodes (plants, DCs, suppliers), arcs (transportation lanes, transfer routes), and resources (capacity, labor, tooling).

- **Bill of Distribution**: models how inventory flows between echelons
- **Resource Calendars**: shift patterns, downtime, capacity availability
- **Sourcing Rules**: preferred/alternate supplier or plant assignment logic

#### 4. Collaboration & Workflow Layer

Provides the human-in-the-loop processes for consensus planning — most notably **Sales & Operations Planning (S&OP)** and its evolved form, **Integrated Business Planning (IBP)**.

```mermaid
flowchart TD
    A[Demand Review] --> B[Supply Review]
    B --> C[Financial Reconciliation]
    C --> D[Executive S&OP / IBP Meeting]
    D --> E[Consensus Plan Approved]
    E --> F[Plan Published to Execution Systems]
    F -.Actuals Feedback.-> A
```

#### 5. Execution Interface Layer

Publishes approved plans back to ERP/MES as planned orders, purchase requisitions, and production schedules, and provides Available-to-Promise (ATP) / Capable-to-Promise (CTP) logic for order commitment.

### Key Functional Modules

**Demand Planning**

- Statistical forecasting (moving average, exponential smoothing, ARIMA) plus increasingly ML-based demand sensing
- Forecast consumption logic: how actual orders "consume" the statistical forecast bucket-by-bucket

**Supply Planning**

- Distribution Requirements Planning (DRP) for multi-echelon inventory flow
- Finite/infinite capacity planning
- Multi-echelon inventory optimization (MEIO) for safety stock placement across the network

**Production Planning & Scheduling**

- Finite-capacity scheduling with sequence-dependent setup times
- Often delegates detailed floor-level sequencing to APS-specific scheduling engines distinct from the broader SCP suite

**Inventory Optimization**

- Safety stock calculation under service-level targets

$$SS = z \cdot \sigma_{LT} \cdot \sqrt{L}$$

Where $z$ is the service level factor (from the standard normal distribution), $\sigma_{LT}$ is demand standard deviation during lead time, and $L$ is lead time.

**Sales & Operations Planning (S&OP) / IBP**

- Reconciles demand, supply, and financial plans into one consensus number
- IBP extends S&OP with continuous, more frequent re-planning and tighter financial integration

### Architectural Patterns: Centralized vs. Federated

| Pattern | Description | Trade-off |
| --- | --- | --- |
| Centralized (Single Instance) | One planning engine serves the entire enterprise | Simplicity, single source of truth; can become a scaling/performance bottleneck |
| Federated (Multi-Instance) | Regional/BU-specific planning instances synchronized at higher tiers | Scales organizationally; requires strong master data governance across instances |
| Control Tower Overlay | Lightweight monitoring/exception layer sitting atop multiple planning systems | Provides visibility without replacing underlying systems; adds another integration point |

### Integration with ERP

**Key Points**

- SCP consumes from ERP: sales orders, inventory positions, BOMs/routings, purchase order status
- SCP publishes to ERP: planned orders, purchase requisitions, production orders, allocation decisions
- Integration cadence matters: batch-nightly sync is common for stable industries; near-real-time sync is increasingly required in volatile demand environments [Inference — the trend toward real-time sync is well-documented in vendor literature, but the necessity varies by industry volatility]

```mermaid
flowchart LR
    ERP[ERP: Orders, Inventory, BOM] -->|Extract/Sync| SCP[SCP/APS Planning Engine]
    SCP -->|Optimized Plan| ERP2[ERP: Planned Orders, PRs]
    SCP --> Control[Control Tower / Exception Mgmt]
    Control -->|Alerts| Planner[Human Planner]
    Planner -->|Overrides| SCP
```

### Cloud and In-Memory Computing Trends

- Modern SCP suites (SAP IBP, o9, Kinaxis, Blue Yonder Luminate) are predominantly delivered as cloud-native, multi-tenant SaaS
- **In-memory computing** (e.g., SAP HANA underlying IBP) enables rapid recalculation of full network plans for interactive scenario/what-if analysis, replacing older batch-only MRP-style regeneration cycles
- **Digital Twin** concepts are increasingly layered onto SCP architecture, modeling the physical supply chain network for simulation before committing changes to the live plan [Speculation — the maturity and adoption rate of true digital-twin capability varies widely across vendors and is still an evolving capability as of general industry awareness]

### Common Implementation Challenges

- **Master Data Fragmentation**: inconsistent location codes, calendars, and UoM across legacy ERP instances feeding one SCP layer
- **Latency Mismatch**: SCP models running on stale ERP extracts produce plans misaligned with current shop-floor reality
- **Over-Engineering the Model**: excessive granularity (SKU-location-day) can make optimization computationally intractable; aggregation strategies (e.g., planning at product family level) are often necessary
- **Change Management**: S&OP/IBP processes fail more often due to organizational adoption issues than technical ones

### Best Practices

- Align planning horizon granularity to the decision being made — don't plan safety stock daily if replenishment lead time is measured in weeks
- Establish clear master data ownership before implementation, not during
- Treat the SCP-ERP integration cadence as a business decision, not merely a technical default
- Build exception-based workflows (control towers) rather than requiring planners to review every plan line

**Related Topics**

- Sales & Operations Planning (S&OP) vs. Integrated Business Planning (IBP)
- Multi-Echelon Inventory Optimization (MEIO)
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Logic
- Demand Sensing and ML-Based Forecasting
- Control Tower and Exception Management Design
- Master Data Governance for Multi-Instance Planning Architectures